import 'package:flutter/material.dart';

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const PaginationWidget({
    Key? key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  }) : super(key: key);

  Widget _buildPageButton(int page) {
    return InkWell(
      onTap: () => onPageChanged(page),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          '$page',
          style: TextStyle(
            color: page == currentPage ? Colors.purple : Colors.black,
            fontWeight: page == currentPage ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Text('...'),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pageButtons = [];

    if (totalPages <= 5) {
      for (int i = 1; i <= totalPages; i++) {
        pageButtons.add(_buildPageButton(i));
      }
    } else {
      if (currentPage > 3) {
        pageButtons.add(_buildPageButton(1));
        pageButtons.add(_buildEllipsis());
      }
      for (int i = currentPage - 2; i <= currentPage + 2; i++) {
        if (i > 0 && i <= totalPages) {
          pageButtons.add(_buildPageButton(i));
        }
      }
      if (currentPage < totalPages - 2) {
        pageButtons.add(_buildEllipsis());
        pageButtons.add(_buildPageButton(totalPages));
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (currentPage > 1)
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => onPageChanged(currentPage - 1),
          ),
        ...pageButtons,
        if (currentPage < totalPages)
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () => onPageChanged(currentPage + 1),
          ),
      ],
    );
  }
}
