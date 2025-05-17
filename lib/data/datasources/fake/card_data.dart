import 'package:flutter/material.dart';
import '../../models/card_model.dart';

class CardData {
  static final List<CardInfo> cards = [
    CardInfo(
      name: "PayPal",
      imageUrl: "assets/images/paypal.png",
      email: "andrew.ainsley@yourdomain.com",
    ),
    CardInfo(
      name: "Google Pay",
      imageUrl: "assets/images/googlepay.png",
      email: "andrew.ainsley@yourdomain.com",
    ),
    CardInfo(
      name: "Apple Pay",
      imageUrl: "assets/images/applepay.png",
      email: "andrew.ainsley@yourdomain.com",
    ),
    CardInfo(
      name: "Mastercard",
      imageUrl: "assets/images/mastercard.png",
      email: "•••• •••• •••• •••• 4679",
    ),
    CardInfo(
      name: "Visa",
      imageUrl: "assets/images/visa.png",
      email: "•••• •••• •••• •••• 5567",
    ),
    CardInfo(
      name: "American Express",
      imageUrl: "assets/images/american.png",
      email: "•••• •••• •••• •••• 8456",
    ),
  ];
}
