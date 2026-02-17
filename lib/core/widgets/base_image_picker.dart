import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class BaseImagePicker extends StatefulWidget {
  const BaseImagePicker({
    super.key,
    required this.child,
    this.imagePlacholder,
    this.addImageButton,
    this.onImagePicked,
    this.types = const [
      BaseImagePickerType.gallery,
      BaseImagePickerType.camera,
    ],
    this.imageNumber = BaseImagePickerNumber.multiple,
    this.withReplaceChild = true,
    this.pickerBottomSheetStyle,
  });

  final Widget child;
  final Widget Function(String path)? imagePlacholder;
  final Widget? addImageButton;
  final void Function(List<String> paths)? onImagePicked;
  final List<BaseImagePickerType> types;
  final BaseImagePickerNumber imageNumber;
  final bool? withReplaceChild;
  final PickerBottomSheetStyle? pickerBottomSheetStyle;
  @override
  State<BaseImagePicker> createState() => _BaseImagePickerState();
}

class _BaseImagePickerState extends State<BaseImagePicker> {
  late ImagePicker _imagePicker;
  List<String> _images = [];
  late PickerBottomSheetStyle _pickerBottomSheetStyle;

  @override
  void initState() {
    super.initState();
    _imagePicker = ImagePicker();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pickerBottomSheetStyle =
        widget.pickerBottomSheetStyle ??
        PickerBottomSheetStyle(
          title: "add_image".tr(),
          backgroundColor: Theme.of(context).colorScheme.surface,
          borderRadius: 12,
          padding: 20,
          buttonColor: Colors.transparent,
          buttonRadius: 12,
          textColor: Theme.of(context).colorScheme.onSurface,
          borderColor: Colors.grey.shade200,
        );
  }

  @override
  Widget build(BuildContext context) {
    return _buildImagePickerWidget();
  }

  Widget _baseImagePickerBottomSheet() {
    return Column(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _pickerBottomSheetStyle.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        5.height,
        if (widget.types.contains(BaseImagePickerType.gallery)) ...[
          _methodCard(context, "from_gallery".tr(), Icons.image_outlined, () {
            if (widget.imageNumber == BaseImagePickerNumber.multiple) {
              _imagePicker.pickMultiImage().then((value) {
                setState(() {
                  _images.addAll(value.map((e) => e.path));
                  widget.onImagePicked?.call(_images);
                  Navigator.pop(context);
                });
              });
            } else {
              _imagePicker.pickImage(source: ImageSource.gallery).then((value) {
                setState(() {
                  if (value != null) {
                    _images.add(value.path);
                    widget.onImagePicked?.call(_images);
                    Navigator.pop(context);
                  }
                });
              });
            }
          }),
        ],
        if (widget.types.contains(BaseImagePickerType.camera)) ...[
          _methodCard(
            context,
            "from_camera".tr(),
            Icons.camera_alt_outlined,
            () {
              _imagePicker.pickImage(source: ImageSource.camera).then((value) {
                setState(() {
                  if (value != null) {
                    _images.add(value.path);
                    widget.onImagePicked?.call(_images);
                    Navigator.pop(context);
                  }
                });
              });
            },
          ),
        ],
      ],
    ).paddingAll(20);
  }

  Widget _methodCard(
    BuildContext context,
    String title,
    IconData icon,
    Function() onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _pickerBottomSheetStyle.buttonColor,
          border: Border.all(color: _pickerBottomSheetStyle.borderColor),
          borderRadius: BorderRadius.circular(
            _pickerBottomSheetStyle.buttonRadius,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: _pickerBottomSheetStyle.textColor),
            8.width,
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: _pickerBottomSheetStyle.textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePickerWidget() {
    if (_images.isEmpty || widget.withReplaceChild == false) {
      return GestureDetector(
        onTap: () {
          showModalBottomSheet(
            backgroundColor: _pickerBottomSheetStyle.backgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                _pickerBottomSheetStyle.borderRadius,
              ),
            ),
            context: context,
            builder: (context) => _baseImagePickerBottomSheet(),
          );
        },
        child: widget.child,
      );
    }
    return widget.imageNumber == BaseImagePickerNumber.multiple
        ? Align(
            alignment: AlignmentDirectional.centerStart,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 12,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => _baseImagePickerBottomSheet(),
                      );
                    },
                    child:
                        widget.addImageButton ??
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.add),
                        ),
                  ),
                  ..._images.reversed.map(
                    (e) => InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ImagePreview(
                              paths: _images,
                              onDelete: (List<String> paths) {
                                setState(() {
                                  _images = paths;
                                  widget.onImagePicked?.call(_images);
                                });
                              },
                            ),
                          ),
                        );
                      },
                      child: _buildImagePlaceholder(e),
                    ),
                  ),
                ],
              ),
            ),
          )
        : InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ImagePreview(
                    paths: _images,
                    onDelete: (List<String> paths) {
                      setState(() {
                        _images = paths;
                        widget.onImagePicked?.call(_images);
                        log("paths: $_images");
                      });
                    },
                  ),
                ),
              );
            },
            child: _buildImagePlaceholder(_images.first),
          );
  }

  Widget _buildImagePlaceholder(String path) {
    if (widget.imagePlacholder != null) {
      return widget.imagePlacholder!.call(path);
    } else {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CustomImage(
          image: path,
          height: widget.imageNumber == BaseImagePickerNumber.multiple
              ? 100
              : 200,
          width: widget.imageNumber == BaseImagePickerNumber.multiple
              ? 100
              : double.infinity,
        ),
      );
    }
  }
}

enum BaseImagePickerType { gallery, camera }

enum BaseImagePickerNumber { multiple, single }

class ImagePreview extends StatefulWidget {
  const ImagePreview({super.key, required this.paths, required this.onDelete});
  final List<String> paths;
  final void Function(List<String> paths) onDelete;

  @override
  State<ImagePreview> createState() => _ImagePreviewState();
}

class _ImagePreviewState extends State<ImagePreview> {
  final PageController _pageController = PageController();
  final List<String> _paths = [];
  int _currentIndex = 0;
  @override
  void initState() {
    super.initState();
    _paths.addAll(widget.paths.reversed);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          Text(
            "${_currentIndex + 1} / ${_paths.length}",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.white),
          ).paddingHorizontal(16),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PhotoViewGallery.builder(
              scrollPhysics: const BouncingScrollPhysics(),
              builder: (BuildContext context, int index) {
                return PhotoViewGalleryPageOptions(
                  imageProvider: AssetImage(_paths[index]),
                  initialScale: PhotoViewComputedScale.contained * 0.8,
                  heroAttributes: PhotoViewHeroAttributes(tag: _paths[index]),
                );
              },
              itemCount: _paths.length,
              loadingBuilder: (context, event) => Center(
                child: Container(
                  width: 20.0,
                  height: 20.0,
                  child: CircularProgressIndicator(
                    value: event == null || event.expectedTotalBytes == null
                        ? 0
                        : event.cumulativeBytesLoaded /
                              (event.expectedTotalBytes! as num),
                  ),
                ),
              ),
              backgroundDecoration: BoxDecoration(color: Colors.black),
              pageController: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
          ),
          SafeArea(
            child: PrimaryButton(
              text: "delete".tr(),
              onPressed: () {
                if (_paths.isEmpty) {
                  context.pop();
                } else {
                  setState(() {
                    // Ensure _currentIndex is within bounds
                    if (_currentIndex >= 0 && _currentIndex < _paths.length) {
                      _paths.removeAt(_currentIndex);
                      widget.onDelete.call(_paths);

                      // Adjust _currentIndex if needed
                      if (_paths.isNotEmpty) {
                        if (_currentIndex >= _paths.length) {
                          _currentIndex = _paths.length - 1;
                        }
                      } else {
                        // If no images left, pop the screen
                        context.pop();
                      }
                    }
                  });
                }
              },
            ).paddingAll(16),
          ),
        ],
      ),
    );
  }
}

class PickerBottomSheetStyle {
  final String title;
  final Color backgroundColor;
  final double borderRadius;
  final double padding;
  final Color buttonColor;
  final double buttonRadius;
  final Color textColor;
  final Color borderColor;

  PickerBottomSheetStyle({
    required this.title,
    required this.backgroundColor,
    required this.borderRadius,
    required this.padding,
    required this.buttonColor,
    required this.buttonRadius,
    required this.textColor,
    required this.borderColor,
  });
}
