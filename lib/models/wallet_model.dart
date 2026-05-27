import 'package:flutter/material.dart';
class WalletModel {
  final String id;
  final String ownerId;
  final String ownerType;
  final double balance;
  final double cashback;
  final DateTime updatedAt;

  const WalletModel({
    required this.id,
    required this.ownerId,
    required this.ownerType,
    this.balance = 0.0,
    this.cashback = 0.0,
    required this.updatedAt,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id'] as String,
      ownerId: json['ownerId'] as String,
      ownerType: json['ownerType'] as String,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      cashback: (json['cashback'] as num?)?.toDouble() ?? 0.0,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ownerId': ownerId,
      'ownerType': ownerType,
      'balance': balance,
      'cashback': cashback,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  double get totalBalance => balance + cashback;
}

class TransactionModel {
  final String id;
  final String walletId;
  final String? bookingId;
  final String type;
  final double amount;
  final String? description;
  final String? referenceId;
  final DateTime createdAt;

  const TransactionModel({
    required this.id,
    required this.walletId,
    this.bookingId,
    required this.type,
    required this.amount,
    this.description,
    this.referenceId,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      walletId: json['walletId'] as String,
      bookingId: json['bookingId'] as String?,
      type: json['type'] as String,
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String?,
      referenceId: json['referenceId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'walletId': walletId,
      'bookingId': bookingId,
      'type': type,
      'amount': amount,
      'description': description,
      'referenceId': referenceId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  bool get isCredit => type == 'CREDIT' || type == 'CASHBACK';
  bool get isDebit => type == 'DEBIT';
  String get amountDisplay => isCredit ? '+₹${amount.toStringAsFixed(0)}' : '-₹${amount.toStringAsFixed(0)}';

  IconData get typeIcon {
    switch (type) {
      case 'CREDIT':
        return Icons.arrow_downward_rounded;
      case 'DEBIT':
        return Icons.arrow_upward_rounded;
      case 'CASHBACK':
        return Icons.card_giftcard_rounded;
      case 'REFUND':
        return Icons.replay_rounded;
      case 'WITHDRAWAL':
        return Icons.account_balance_rounded;
      default:
        return Icons.receipt_rounded;
    }
  }
}
