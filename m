Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738281;
	b=fxD9A1ofyPsCaGaQ9cqLvbLHSW5/SvAdH4s3+J5wlqIOGLjGLqvBB22CVK6lC9Yx18rg
	 YfUQi4jryocIXoCP/M1Do8uoTLBSustutIVGau/oeZODf1ZmcTx65xDtY8cV0E3cO9MT+
	 UnfeB3hpHBdUwPsGh0YWdbPQHmEDY/zDFq0b1h/ovkP4xLns0jSwLFZJg0IVSyjnitGdB
	 P4Uka+hW5kl3EgCHo+mQC2K03GcfRuguiMnT9oAxl8knAyxb33w0xxNUdFWASu80BtRjR
	 YSSw6nlPfF/e0EK/lkJTVbr90qpGlPRnTtMnnUzKvts0AHcRNbs8WsXdpwe506bs6sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738281;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=X78OgUHtOVu+644OcKXmhWZuelOvcsrISvexx87Ki3E=;
	b=KxDg1sCInV4v42aoKZRwP83Z56UOlb5wEbxv1A7F01lMw9ylVzTl+qFZC0yitYPtP8TN
	 dFkjUliVsslB1QyOBgt/PNgwretbgEtZhoVryFmGlmArlPCz8Sd8QWzt5iJ+X7AU1ZvXr
	 dLB7Zg/QSvdzam8V7Ns1pnuICXb6tgj2uQUttLHhI3jVSySoy5COg/SsrHxzVxLWko5LD
	 9Dqh/SyH4XokEzk6ZeX/TOEUKoKLok+kBbVnL++tRWHNP12Kt+Q+PrtAnEPLpaJemB2E7
	 6wwene340pMU3D+trw51NKSEX7G9fIjPXiM7PbDiEkcQOE2Kjhj0wRK+usH7I4POYzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gGBOkWfK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011030.outbound.protection.outlook.com [52.103.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A1A606A31A;
	Sun, 20 Dec 2026 03:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gGBOkWfK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fQ/xpv6v9MuLT6tA7PcuuIVsIps4ugFbwZVacBQMAVpyampQ3VZQZDPAM6yjC8NYqB2zii/eZutyPTuozqdGmrVpWpF8LTnx69OVM5H0ZnIVj8Ke2ajwh91rdNUzmH9wtIU/0GqKlAFQ0+KZWkS3NmPX3vujv9enwUxxcL6/gSwMJzc5OurAjgfQCO7akiLDTjPovldiO3WUM3teB/fyXKVwTyWzId35NMFFAAZ0StaZY2L2amT2Ki/gJvh9ZCqQoZsmWr7QjTua4h0gpi8tPFB/uv2eLUdIl8fDI5zTPPuEmxi1MmzDB4xZljRhHmf81eFbd1GFGdJBi4Xrqr5zGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X78OgUHtOVu+644OcKXmhWZuelOvcsrISvexx87Ki3E=;
 b=WtzBIshVLV6qJRW93TFdy+MSExXH2JhuPvNlmIaDfAArwiyhq5v+GGlD4OSrBl5c3dOESgzLjdXnvjGz9sZRMHKCxKrgZKjJndnZKTLXq/VhFa7k71K6fWe5JZWAYxMGOCS1MdIJ51i1CKW3MeiYG9us61wlT1VLVmIEGfWfHRpF5zwUycgb1EzLbLlJfwBcGiLClkM2e3TJxDGDLa4qIAgrzPULbDvPW/jNHIJoyDnHTZmUhlzfuv7zOXixisrzo906RXmC4v4KcYLgj6JT5PXVC4ZfrZevFHpjAKKc3o6wcbfEx9GI7/UiBPrNHZg+5cgVS1am+oI/j5XOKhc6IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X78OgUHtOVu+644OcKXmhWZuelOvcsrISvexx87Ki3E=;
 b=gGBOkWfK2OtmoIJcDeE2Jqt9M+cSzoiD+nQx1tvH3vH+EmcRfpv4yFzJJHI104ZxgVC9q0RXr9CnmDrxxcHFjzUNpfcEVWX51P9wl3f1tZ3VRZsu9+W2DLcm3rCPhoVa3YpSQQYQ/63oldVnsSCMKa6UolEuvVnS5t0E2vEtmNVCVsNipqQPtUtVfiFUGDRat+bCghP5n3tx+can/iJqmcvs+XN1zf0hINgAlGlBh7TlAu485BZ1IBFqyY6P8VP5PohJwEHhFhDdjXhE1vbjRejN7+Urx02V7j6IfA6W7kTw9NRlfn9R9wOckbxNP9SqnR7E7WPzOutRWKiDo6YHdQ==
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12) by TYCPR01MB18497.jpnprd01.prod.outlook.com
 (2603:1096:405:3f2::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 03:44:35 +0000
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64]) by TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 03:44:35 +0000
From: Jianqiang Zou <jq.zou@outlook.com>
To: Justin Lai <justinlai0215@realtek.com>,
	Larry Chiu <larry.chiu@realtek.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Bin Yu <byu@xidian.edu.cn>,
	Mingyu Wang <25181214217@stu.xidian.edu.cn>,
	Xuan Tang <26031212449@stu.xidian.edu.cn>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rtase: serialize deferred transmit timeout reset
Date: Sun, 20 Dec 2026 11:44:13 +0800
Message-ID:
 <TYCPR01MB11607E75C24C9F2058A1D0E01895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEYPR04CA0021.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::25) To TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12)
X-Microsoft-Original-Message-ID: <20261220034417.725-1-jq.zou@outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYCPR01MB11607:EE_|TYCPR01MB18497:EE_
X-MS-Office365-Filtering-Correlation-Id: b9416718-996a-4e84-7678-08df5e4b90ae
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|41001999006|21061999006|4140399003|25010399006|51005399006|260925184616899003|15080799012|24021099003|23021999003|12121999013|5072599009|5062599005|40105399003|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?HHn9C4rxfC/xw3qHd6QmjRerm5Qy6r1o3a/7vhtwZYGeCTI/g+L7x+UxgO2a?=
 =?us-ascii?Q?b4A5mmPkT8NsfO7pxnf4x9CIOsf8iOzVgYKdNYDJ9eA/liVZiW7IO6kdROCf?=
 =?us-ascii?Q?SeJaQe+L/MgdrusG+JuKEAYU2E+lk9EbsVQztJu/mRWJn4g2EkPRdRlqXHxK?=
 =?us-ascii?Q?5cfHa6tizkL2k6I2KqudcMS0Y7r6g7ViXXPJeLaTvG7IEsYp7dwWFF7MJl2t?=
 =?us-ascii?Q?skHnUW2CgR6aiPIajSP8r5HBQwhA/ObPUxdD823NGE4iiciQPMeuvviSQmqz?=
 =?us-ascii?Q?5FsOLIecQxrbzxJOlm3+RjUD7Woqx3nAfp9DOeiDbRP+PzDOjTsfpNA+E3k0?=
 =?us-ascii?Q?xNZ7gyVlmLA114TJoLkCXdNCKMb9jx7jBrXq2GWegHGxnQibDlScqfQ7Mey5?=
 =?us-ascii?Q?WC6cXSGFaKAfQReQBRIY5M0UZUHhSKmdVvQFIq2UAGfLCWkf2xJIDxIDyc1U?=
 =?us-ascii?Q?9Pafgt3jaiXbxB9MH2uQurCx6V5ZwCFv/4w+a/6m9wL+MHG72CEDwqJQQkY9?=
 =?us-ascii?Q?8uvSxPIhu45Ew/cZXOU0II+EAiVKFGZwmVvKaW4WuznhJ6Ti7XiaDIQuW8iP?=
 =?us-ascii?Q?Mag8/4rH3auS5wigKReX6BVubYZE/gKD4HiBYSFkjSOC1wG/tJHalsQhncls?=
 =?us-ascii?Q?GZ+iXNDDV+PFjrKwdtwwIq/d39Mqwds+vcOLUVuXNprer18gAy/AbxS0Mw8r?=
 =?us-ascii?Q?oNq+d+96WDoJI7MSRb2l2z8QqR+MFtErTaG3FkV/0xfDLDFlr/A4zajgGTgy?=
 =?us-ascii?Q?Z+togavvETU2k1I6NCTHlgmPeiOJijMRSlyeZc6WQq8AN7tFw7cLjYcDH2sn?=
 =?us-ascii?Q?3BfsmxX00uwoyEJbCvle8g9UkC0d5TU9BtV9wFsbkQQqn7tJjjq0zudzfDBI?=
 =?us-ascii?Q?Wys4UStXV+3hCAy40Lxg63N2t78UzW1C8KXS+og3V/BVHPyWn5o3LPalu5Te?=
 =?us-ascii?Q?820xOkm8zbODEOLyyEmDCoqOUv+blF8MTR2nNG3SFNc7M/SwpGxDIBmbx3MF?=
 =?us-ascii?Q?VwVLH/u29AxEAmdxKlUgdl3ePxwNBJxgUVyJKLVF7H7gppxIrl50BFyw0aMM?=
 =?us-ascii?Q?fLrxg64M?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7IVoH9/fGaMUWPefVJCYK5EXJvEa/zamoJQLou8UKVYhqsB5bJFyGLuVtwci?=
 =?us-ascii?Q?vIVgWOssiQ3rJLKVHcgAmQ9jq3YDGEt8LHCMjuKX6ZvN1jq5cKY0YPYYof97?=
 =?us-ascii?Q?cS6Cj2h2+ZgvPrUqeN753Eprr7Jsu8YZDtz6qEr5JHnwTwKEr8IAJqWsojL/?=
 =?us-ascii?Q?Daiyz2Z7lV+e5emCiKBM6IKvaomJIwhXiiVyImfSYQJIfhXjKOAKIOnzCOpk?=
 =?us-ascii?Q?3QXArUSfGToR7Lb0JClu5ZMDWi+VOxYa8q5+WNotId4MACnyKDOK+XKLDbWq?=
 =?us-ascii?Q?VQP36BFkv7LVuQb+jq/6GZORDAyEBikQLRFOE4QwxcytWR1FVhttdlSRVBFc?=
 =?us-ascii?Q?o3hhz11XCHpeqp2t4YaGUyA+auYfRa+zLT50rdtEjpFBPbC9VUJca3RjgrjZ?=
 =?us-ascii?Q?Xks5Q3GpP93r0BHBJHTuNRiTmm8wmcv9/zoVlKcox2KW52RQ3q4nzzpx+u3n?=
 =?us-ascii?Q?7ck5AJ3Dd6FYJfY3VK2xl10ZZk7kuNoCMT79nO07mF3V1NbfGDt4xjhgSODQ?=
 =?us-ascii?Q?taiSW6yfB394P6onx3iQjoig60ZZ1Fln427Y9hCgNZHdLqPdH+SpZ1CQp8fI?=
 =?us-ascii?Q?iQ+q5umSGnz0Hq1ghRST0SeHDSKoVciRaeETWUALl5GtUjd1uIle9KALLVKa?=
 =?us-ascii?Q?mkDsPGwuV46B7eJhM2AAJ9r5smquzEEzMfZeDkxY37DuJ2F4gy8jeo/mAIe/?=
 =?us-ascii?Q?NRdT5ygCG3YbD7TykTmL9LNrV+u8hMo+613b7Q4yypdsSSVLRd7B2Zs91P9w?=
 =?us-ascii?Q?LMpiIe35lntCjDRt6nGQC/UOCCb4CAc0NOW3sk8pAhxy0KsbPawI6GXe6Io3?=
 =?us-ascii?Q?DwpcIvTvCdodaZKBZkiGuiKUGsmMKLexeBZMvtZQsZ3jFL5nsYzfOKRj2/mc?=
 =?us-ascii?Q?p9UYZ3zpYayIHZD6WaO1Mk1V79W+QQCbBLekJZQkji4GbphKIJLZ0fWJNL2D?=
 =?us-ascii?Q?ibJvMbqxt26fXQF3RNtXW2KpOKyyVChvb9ASUdw8pSGVitNfbUkbPEbAuCAm?=
 =?us-ascii?Q?Q2uFcBm2qzgWoiq1Ii2/D2U5mlbKvlfhpXQ4nTsfwpkWFy5TR60bG+nD9blA?=
 =?us-ascii?Q?n75Q46N1L8nKDPpUDh/aGK1fWMzvMw/hF9VWjFzL3v/PkpY9vM22W53m/QBM?=
 =?us-ascii?Q?7v+SMpcvGhPUzlV+w3rWnAJ3hO3KPbYbbJqWm0J+7461oIlcrSntg+mw0/F3?=
 =?us-ascii?Q?6EeaQsXv/QKFvVgwAvo4LQ4jz8NydFhNOyeYIPw+QAJnLJXl6tNJKXtiRQtU?=
 =?us-ascii?Q?F47nJ9ypzv4vtCGdpJbXjMU8atZgiRWInrN9hClHfSU89WVuBDobx1p7ADnk?=
 =?us-ascii?Q?MDOT5Vf/QBowqaydEgExxA8W2syFnFOosrpncJ2F1YcMPSdFwDqtgLV8iNDA?=
 =?us-ascii?Q?wY8TcwT5hLQvUfLwRqLzDVFTu8/L?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9416718-996a-4e84-7678-08df5e4b90ae
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB11607.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 03:44:35.7626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18497

From: Jianqiang Zou <jq.zou@outlook.com>

Moving the timeout reset to a work item makes the operation sleepable, but
the work no longer runs under dev_watchdog()'s TX serialization. Stop and
synchronize all TX queues before rtase_sw_reset() tears down the rings.

On suspend, detach the device and disable TX before canceling reset work.
Taking the TX locks waits for any watchdog callback already in progress,
so it cannot queue work after cancellation. Disable TX again after
cancellation because a running worker may wake queues before it exits.
The worker also skips a reset if the device is detached.

Track a reset in progress so repeated timeout callbacks do not queue
another reset while the current work is pending or running.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Signed-off-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
Co-developed-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>
---
 drivers/net/ethernet/realtek/rtase/rtase.h    |  5 +++
 .../net/ethernet/realtek/rtase/rtase_main.c   | 34 ++++++++++++++++++-
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/realtek/rtase/rtase.h b/drivers/net/ethernet/realtek/rtase/rtase.h
index 03b12d83f..8551d91a2 100644
--- a/drivers/net/ethernet/realtek/rtase/rtase.h
+++ b/drivers/net/ethernet/realtek/rtase/rtase.h
@@ -9,6 +9,9 @@
 #ifndef RTASE_H
 #define RTASE_H
 
+#include <linux/atomic.h>
+#include <linux/workqueue.h>
+
 #define RTASE_HW_VER_MASK     0x7C800000
 #define RTASE_HW_VER_906X_7XA 0x00800000
 #define RTASE_HW_VER_906X_7XC 0x04000000
@@ -334,6 +337,8 @@ struct rtase_private {
 
 	struct pci_dev *pdev;
 	struct net_device *dev;
+	struct work_struct tx_timeout_work;
+	atomic_t tx_timeout_pending;
 	u32 rx_buf_sz;
 
 	struct page_pool *page_pool;
diff --git a/drivers/net/ethernet/realtek/rtase/rtase_main.c b/drivers/net/ethernet/realtek/rtase/rtase_main.c
index e3cd4f7c1..5c01dd2d3 100644
--- a/drivers/net/ethernet/realtek/rtase/rtase_main.c
+++ b/drivers/net/ethernet/realtek/rtase/rtase_main.c
@@ -1199,6 +1199,8 @@ static int rtase_close(struct net_device *dev)
 	const struct pci_dev *pdev = tp->pdev;
 	u32 i;
 
+	cancel_work_sync(&tp->tx_timeout_work);
+	atomic_set(&tp->tx_timeout_pending, 0);
 	rtase_down(dev);
 
 	if (tp->sw_flag & RTASE_SWF_MSIX_ENABLED) {
@@ -1757,6 +1759,21 @@ static void rtase_sw_reset(struct net_device *dev)
 	netif_wake_queue(dev);
 }
 
+static void rtase_reset_work(struct work_struct *work)
+{
+	struct rtase_private *tp =
+		container_of(work, struct rtase_private, tx_timeout_work);
+
+	if (!netif_device_present(tp->dev)) {
+		atomic_set(&tp->tx_timeout_pending, 0);
+		return;
+	}
+
+	netif_tx_disable(tp->dev);
+	rtase_sw_reset(tp->dev);
+	atomic_set(&tp->tx_timeout_pending, 0);
+}
+
 static void rtase_dump_tally_counter(const struct rtase_private *tp)
 {
 	dma_addr_t paddr = tp->tally_paddr;
@@ -1856,8 +1873,16 @@ static void rtase_dump_state(const struct net_device *dev)
 
 static void rtase_tx_timeout(struct net_device *dev, unsigned int txqueue)
 {
+	struct rtase_private *tp = netdev_priv(dev);
+
+	if (!netif_device_present(dev))
+		return;
+
+	if (atomic_cmpxchg(&tp->tx_timeout_pending, 0, 1))
+		return;
+
 	rtase_dump_state(dev);
-	rtase_sw_reset(dev);
+	schedule_work(&tp->tx_timeout_work);
 }
 
 static void rtase_get_stats64(struct net_device *dev,
@@ -2414,6 +2439,8 @@ static int rtase_init_one(struct pci_dev *pdev,
 	tp->mmio_addr = ioaddr;
 	tp->dev = dev;
 	tp->pdev = pdev;
+	INIT_WORK(&tp->tx_timeout_work, rtase_reset_work);
+	atomic_set(&tp->tx_timeout_pending, 0);
 
 	/* identify chip attached to board */
 	ret = rtase_check_mac_version_valid(tp);
@@ -2547,9 +2574,14 @@ static void rtase_shutdown(struct pci_dev *pdev)
 static int rtase_suspend(struct device *device)
 {
 	struct net_device *dev = dev_get_drvdata(device);
+	struct rtase_private *tp = netdev_priv(dev);
 
 	if (netif_running(dev)) {
 		netif_device_detach(dev);
+		netif_tx_disable(dev);
+		cancel_work_sync(&tp->tx_timeout_work);
+		netif_tx_disable(dev);
+		atomic_set(&tp->tx_timeout_pending, 0);
 		rtase_hw_reset(dev);
 	}
 
-- 
2.43.0

