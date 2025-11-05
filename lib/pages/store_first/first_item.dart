import 'package:flutter/material.dart';
import 'package:my_store/db_store/store_entity.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:get/get.dart';

class FirstItem extends StatelessWidget {
  const FirstItem(this.entity, this.onTap, {super.key});

  final StoreEntity entity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        child: <Widget>[
          <Widget>[
            ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  entity.image,
                  width: 88,
                  height: 88,
                  fit: BoxFit.cover,
                )),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: <Widget>[
              Text(
                entity.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                entity.specification,
                style: const TextStyle(fontSize: 12, color: Color(0xff3277fa)),
              ),
              <Widget>[
                Expanded(
                  child: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 4),
                      child: const Text(
                        'Product',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ).decorated(
                        color: const Color(0xffffeaea),
                        borderRadius: BorderRadius.circular(4)),
                    const SizedBox(
                      width: 2,
                    ),
                    Expanded(child: Text(
                      entity.productionDateStr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ))
                  ].toRow(),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: <Widget>[
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                    child: const Text(
                      'Entering',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ).decorated(
                      color: const Color(0xffeafff2),
                      borderRadius: BorderRadius.circular(4)),
                  const SizedBox(
                    width: 2,
                  ),
                  Expanded(child: Text(
                    entity.createdTimeStr,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ))
                ].toRow())
              ].toRow()
            ].toColumn(crossAxisAlignment: CrossAxisAlignment.start))
          ].toRow(),
          const SizedBox(
            height: 10,
          ),
          <Widget>[
            <Widget>[
              const Text(
                'Out:',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                entity.outDateStr,
                style: const TextStyle(fontSize: 12),
              )
            ].toRow(),
            <Widget>[
              const Text(
                'Validity period:',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                '${entity.shelfLife}Day',
                style: const TextStyle(fontSize: 12),
              )
            ].toRow(mainAxisAlignment: MainAxisAlignment.end)
          ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
        ].toColumn(),
      )
          .decorated(
              color: Colors.white, borderRadius: BorderRadius.circular(10))
          .marginOnly(bottom: 10)
          .gestures(onTap: () {
        onTap();
      }),
      Positioned(
        top: 0,
        right: 0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            entity.isOn == 0 ? 'Remove' : 'In',
            style: const TextStyle(color: Colors.white,fontWeight: FontWeight.w500),
          ),
        ).decorated(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4), bottomLeft: Radius.circular(4)),
            color: entity.isOn == 0 ? Colors.grey[300] : const Color(0xff33c558)),
      )
    ].toStack();
  }
}
