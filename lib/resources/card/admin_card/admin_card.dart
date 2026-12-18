// import 'package:flutter/material.dart';
//
// import '../color/admin_color.dart';
//
//
//
// class AppCard extends StatelessWidget {
//   final Map<String, dynamic> app;
//
//   const AppCard({
//     super.key,
//     required this.app,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 95,
//       padding: const EdgeInsets.symmetric(
//         vertical: 16,
//         horizontal: 12,
//       ),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(.12),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CircleAvatar(
//             radius: 22,
//             backgroundColor: app["color"].withOpacity(.15),
//             child: Image.asset(
//               app["icon"],
//               width: 24,
//               height: 24,
//               errorBuilder: (_, __, ___) => Icon(
//                 Icons.apps,
//                 color: app["color"],
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             app["title"],
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontWeight: FontWeight.w600,
//               fontSize: 13,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class FrequentlyVisitedCard extends StatelessWidget {
//   final Map<String, dynamic> item;
//
//   const FrequentlyVisitedCard({
//     super.key,
//     required this.item,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.surface(context),
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(.10),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 24,
//             backgroundColor: item["color"].withOpacity(.12),
//             child: Icon(
//               item["icon"],
//               color: item["color"],
//             ),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//               CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   item["title"],
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 15,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   item["subtitle"],
//                   style: const TextStyle(
//                     color: Colors.grey,
//                     fontSize: 13,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//            Icon(
//             Icons.arrow_forward_ios,
//             size: 16,
//             color: AppColors.grey(context),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
// class ActivityCard extends StatelessWidget {
//   final Map<String, dynamic> activity;
//
//   const ActivityCard({
//     super.key,
//     required this.activity,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.surface(context),
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.grey(context),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CircleAvatar(
//             radius: 22,
//             backgroundColor:
//             AppColors.primary(context),
//             child: Icon(
//               activity["icon"],
//               color: AppColors.primary(context),
//               size: 22,
//             ),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//               CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   activity["title"],
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   activity["time"],
//                   style: TextStyle(
//                     color: Colors.grey.shade600,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }