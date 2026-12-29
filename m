Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527455;
	b=mPAd9pb2vra7t/hKbHG71cLS4z7y0crqS8pA4yT5/5Nd+epA9rZq6XuBo/H3AfLyjHQR
	 ycX6B0Rv/WaBD+CGZ5juvg0/HOYu4KKhkiHSiLWQQZRzMZQvIb6dsf76AschHIBbnecyh
	 /yXmlyZPsWPVKvQA29zB8s77MCS89f9mTcXbsog+qDx1PQW3AfFDJtYuILlM10BWyYTqY
	 IGtWyz9ZM7DtDT396YPcny0T9M/PWNxuOWSs2FYrYLkFOKCZaVZrIel0Ai1Dnsip//eEE
	 foMnIv43S3uOGjNTemg+NEQ/uO+WTHuI1yYSrcjwGLMDGrx3WLAcLONhtnIfqh4aDnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527455;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mDGYIENo2llFDRngnoH/Sm0ZOd3xE4JVHKAp55Yy8Gg=;
	b=ddzip33ZN6HtDrw929wWGY+8Xq7iws9ZYUtaFMe9br6JsFnWCX8uuHaz3vinVtmEhzZh
	 m2tVLo3XalNsnWs+eEo8Ixu5LUZwuB6clhdjtCXHb/wBn63yajq7LXajD0Y/6ESb//SsD
	 cGQJxZy8sdsXqALBoAQ/+rGm02DzXCH+0DVjrO6kOohsN2f6xTfkrc/zhSeHrXey0LwWE
	 kY7hufdBi4xuk9ugd3PWUczemPJXUQLmrMDbtvcQ6c6KhG3RxkfOAzn8+KvOCxWM9JqwY
	 TqBDeRF9zq4YwFNE3ymn59oJgJTGGe13L+1pxG/2ff+84tU1SdNzLbri/U8uPU9WEsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PdoAplGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012017.outbound.protection.outlook.com [52.101.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EACD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EACD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PdoAplGT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SGSgF1sgxQZtJWHAZTxXfLXv5cCOKjrWzF/8EH+OjrQmKR4pugPellowTJY9z8Vlr9dwGcfVf6FZYonYAT1YxJBpj6nEvXaRm1dpig2oBg2gTHlWXL9SJb9xM3D4LpsXz9jyLReVduyGRBLB+fXZYPhwcO5jZE5Q/tKrsosUTP+coFyuv+zSD467TSUN7iZP5w3oDw/dN7IicLNBTFo+GfothDy63adbjSMXnnk/ZUulPoOY/sA2ehcoQnZN5/EtF8qwiukkgJFsWrPAun0TLkVnrbVFMMWZPLwxsYqHvTsGDAhXrGjaZAwpqNNnZ+riRgeAP3n/HYo04zSc0M3SFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mDGYIENo2llFDRngnoH/Sm0ZOd3xE4JVHKAp55Yy8Gg=;
 b=Zv3ryCNt6rwk9Cw1/OkobCU1snDUX/MYYBCTPjluIPEb0Am4xE4pjDMllyb4SHBOHyDQMhgwy7Rc823YftSRUHDrpvnUrLX2ODRl4EaibGwxVxuZVqm1VI/1e3tWh0PS2cwO9XXHXArl6OHv9Huocg3R8mNDGNisNE4GxdarzANmzlIJChLvDLRnmGSfFrxndQCDJlGUXDHpXKWO0EvriNhNvWN2nsbYf+AuSyec8k7o9jtu1bIEgBxM5wg8ziZhfPOzwSj2velgcvbR2894hjl4QxtNtzxfhDENB5EONjrzzqa6RCVWFypkVVxj/tnEbZ9RjPesHxzfqCT4iAUetA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mDGYIENo2llFDRngnoH/Sm0ZOd3xE4JVHKAp55Yy8Gg=;
 b=PdoAplGTdf+6w/XepzVmxaRmiOTZruV5+W+yl/xWrdNcACvF7tsnNFfEDm57UTeQ4OHFV2INSPRSWILgY4VzRxCx7GErRo5O9xOvqT93TNMIR36gyEKKyZShuWxDzS6FWWRFNBVwINMUDPHKblHuc2FcfWe43MXfFLtiJGQlJVOAR+LiB2HwBfPjCeeCAOURwdGpwr0cZX9tXTptEkpOYdgcdygqeiybPqwJLumzVsFYUfbFX1shYFAv7JlfxFK3WXH0kshXNqmUNWPH1GE6nzU5TcvSgxuMMjM3f4q3Bn9yoMVxEHZn1Jl19fhupRiFstSD5ismTLIZmfVmdjL/wg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by PH7PR12MB7186.namprd12.prod.outlook.com
 (2603:10b6:510:202::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:57:31 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:57:31 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: Tony Luck <tony.luck@intel.com>
Cc: Kai-Heng Feng <kaihengf@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH ras-tools 1/3] einj: allow overriding the sysfs root at build time
Date: Tue, 29 Dec 2026 14:57:20 +0800
Message-ID: <20261229065722.21073-2-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229065722.21073-1-kaihengf@nvidia.com>
References: <20261229065722.21073-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0058.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:8::9)
 To CHAPR12MB999224.namprd12.prod.outlook.com (2603:10b6:610:302::6)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|PH7PR12MB7186:EE_
X-MS-Office365-Filtering-Correlation-Id: fd17d44c-b5af-4024-b5d9-08df65790203
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	yVLDdpzl7zYySv5rlQEs0HHBPgb+X8iN75kNDn2CdfTB6pLO4CP43o322dooSFwsC0amrhCKqI8yOC0KxPi7tH4LHk5mfXxOO2wTZBH5cdXJxUUA3oPJPMoe1+Ajo2q/Wf9qOiurfZOpieOz1D3NGQPVp88rc754eBkGaSd4Xo33VcXMbUiTRwgZukFTCbCZbcUmV6a/DGREq9sSFqPCw0W82ewbZaNuKMUIg1Sf7JA6umMYqJCjCgHSfo7smnHWl19WR2600YvvsWzNK2O+RSVlmpG5a8JIt6zd8HyhPk5r81vIrzL53kh5+jF3Iw1Ql/SZWm+j7IOpn/+d8KbNW2O2yRjQ/Uupl/20EOv1zivcHH4UpfeMTLVnsKq9ZUHwq9pEY/g1Xb0y2lSjoe4q49S0YLzYckkDE1OOz9BOFblI0jkJXzmXDjxV+42FXHO1+u5NY70G09gANzElbkGG2Q38PKblV09vyyyaYeQ68hxm8C9bgd+ARUjx1qQj0WEi6QOa7hvNLJIgBKtHQ9tSg974Knvhm8ih5Pik07gF8qsCJAwe7VGqwmL3vYpX4z/TRTKHcu58GNuhCq+aDA/PZGf/IOhHvrCciZHcMiqUbetSAgx7PBuEDzjI8UDyg6mkG5DXnNY+jZpVotRIZdh1lHe22BIht1FnJ4KorsUGsCI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dm+QfjUkDMpX+5DXCcpZfz0IAY+PrwwMs0paTG2FwO31Ju4T7jutosazF3Vu?=
 =?us-ascii?Q?Q3MWGlRjCekTUB3PR4PWRCmc26VjhPfMtnEaSdl/H75RHhniTI9QHDTVlcFr?=
 =?us-ascii?Q?qfutt2vtxl07ERXBwvjKZVvb0KNY+I2jSa7GY1rviSkSx/4pkfwTfoTU8gs7?=
 =?us-ascii?Q?dvVBfdD8wXgSvfWLFaBdaVi8xXEon7csvHt3Y7105fivs7VvMboH1PNVXauo?=
 =?us-ascii?Q?HS3RA7V0ndQuNuoplOuOkCRtZN50riRL1c23yHQ5UV8q9/ejmmUw/ciEOj0y?=
 =?us-ascii?Q?Vjp9vgVqd75f+nLb0/qMW8O326bDJ/O+JM9hQ+AKjXJDPCwEQelwsTNOPOei?=
 =?us-ascii?Q?PC3wdVdmymTAfWDy+lQfokDO6G+mNRFcMFG3Wn2pbt5p82Q9+5WEhtQw689a?=
 =?us-ascii?Q?edGniX+T+nRmotrgRghHLJjnmpHcS/AXBxW3uLU0F15WLSoKvqO7gjeL+kJn?=
 =?us-ascii?Q?HImQUnSofYqD/6JZdp+xgstxCm/viIXFUBJ7FAstyFfkrAjJ09lSJiMYAMeH?=
 =?us-ascii?Q?LVGjq3AagA5xy5LeWusb/fOivz9RS8KZ/bu9N/lvTRKfjteH6FU8XkhW+6Ql?=
 =?us-ascii?Q?v6+fPQpnjyPAni+9T23iTtpspasR0ke6V3seMKWYMgbbgX2tFCLgTTh2J+k6?=
 =?us-ascii?Q?3QENnAbrG0h6KanYIygY68gAXGZEyu6hnNE/v1+jb5HmSf5BM0PK6LYkM/8e?=
 =?us-ascii?Q?gpF3Nm8eln+cRsAV5N3s2Bvd0scpDvj5IqF/0Glz8V27dqtX+4ksX3FZjTWk?=
 =?us-ascii?Q?KcfjTLXOjsQPVyNKn+QGuTAVwYROBZBOfc5V+nBz2QmSXtBISeQnk0hnTUPB?=
 =?us-ascii?Q?9MtVU83+1t4ESukXBhhqY+DJJtw12bLFY+6OTF9L6iEvB6zZ+Jx3DVuSmxDi?=
 =?us-ascii?Q?nEPxrwafVQ8lTtkSOaqjUK2NDJoC8Ua/MBNbRr2JtMrEkQVk7LpL668bcrrj?=
 =?us-ascii?Q?/MSiwIzaxMpWaliKplwlnAmcn7eZ7fUwbW0Wn4OyS4tZLNmfn4DTqojTjhcF?=
 =?us-ascii?Q?ql6c3V/kGCUb0cRxu3BRSBWFcfblW6PituYrpPyVfseTXJgsGKo6JFs0qV5V?=
 =?us-ascii?Q?5LP/0giVZVbE+Gxy8YtrQh9LkB/OlozZaD6ZYLMfFgHYobhHE97Ym2+/u8F5?=
 =?us-ascii?Q?6S31qipNb9jPPVor+nam/y6bqKPfMDxfjeKi3JqScFr91paIlTUrW+9AvXxC?=
 =?us-ascii?Q?uTxHT0qgKEyNV/zrWiE6AMiSpokK4crNfaLGv4ogEjrxC0S1XeTYTIuH1vfD?=
 =?us-ascii?Q?bZ3Y9mhIchRzKUz0ieIyfvkd/nhEXePDSve7WpmcMP/yNapYAGhN8Xk3UKnX?=
 =?us-ascii?Q?3GZtQSg2Ai9v8hS89uNESV0t6pjTdNB1d4I1Vvhawc4cesqz0deyI3pWOmTq?=
 =?us-ascii?Q?Ca0vQ8X6XR6A/xjGGZc4zdL/hZ9G6aAx9A4N2Sz38f8bw9izcWKthaNQS2h9?=
 =?us-ascii?Q?QZUiOyBpIOQQfdXwmzUc9FsxUkODpvizBhD1jbASi4RO5K9d1v09b56ofhli?=
 =?us-ascii?Q?qDVMPHqv+sRDN98Aj7vmPlwLpfu6sEI8Y3pUCpfkZY8Ss3BVxfHv8PIVOKNw?=
 =?us-ascii?Q?9R54/630jUYR1KKAcHBmuTD0zJp2DbGJ4yeDx5TLnlwTzoHscNJ1QoPi/+AE?=
 =?us-ascii?Q?YaPDYSFvPvLr773UsOS+pnuo1z1rXgkWGrQFiZoMCBRwPe2ejTOdK18F8azb?=
 =?us-ascii?Q?c/quULYUu0ytqR4GtB3Uq7D9/b4roP+kQ/ai0AL2KjPZ2CSDYf4kQ1XDX2N/?=
 =?us-ascii?Q?Ekojp5jHdw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd17d44c-b5af-4024-b5d9-08df65790203
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:57:31.0050
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xgTOxGxnLprsdv2jJGUVsquGlOmxre00BSyEu8gEw6kMl6yuecA6Z4pGYDoi9AP/T7dVRjD2RqYl0d7UJ0K5gQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7186

The EINJ helpers check for the ACPI EINJ table under /sys/firmware
before accessing the injection controls under /sys/kernel/debug.
Redirecting the controls alone still requires firmware to provide
the table.

Derive both paths from SYSFS_ROOT so a test build can use a simulated
EINJ interface in a QEMU guest. Default to /sys and keep the override
at build time so privileged tools need no runtime path option.

Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 einj.c |  2 +-
 einj.h | 25 +++++++++++++++----------
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/einj.c b/einj.c
index 9906a26..bb46405 100644
--- a/einj.c
+++ b/einj.c
@@ -77,7 +77,7 @@ void wfile(char *file, unsigned long long val)
 
 int is_einj_support(void)
 {
-	if (access("/sys/firmware/acpi/tables/EINJ", R_OK) == -1) {
+	if (access(SYSFS_ROOT "/firmware/acpi/tables/EINJ", R_OK) == -1) {
 		fprintf(stderr, "%s: Error injection not supported, check your BIOS settings\n", progname);
 		return 0;
 	}
diff --git a/einj.h b/einj.h
index d8f8eee..1a531ce 100644
--- a/einj.h
+++ b/einj.h
@@ -21,16 +21,21 @@
 #include <stdint.h>
 #include <errno.h>
 
-#define EINJ_ETYPE "/sys/kernel/debug/apei/einj/error_type"
-#define EINJ_ETYPE_AVAILABLE "/sys/kernel/debug/apei/einj/available_error_type"
-#define EINJ_ADDR "/sys/kernel/debug/apei/einj/param1"
-#define EINJ_MASK "/sys/kernel/debug/apei/einj/param2"
-#define EINJ_APIC "/sys/kernel/debug/apei/einj/param3"
-#define EINJ_SBDF "/sys/kernel/debug/apei/einj/param4"
-#define EINJ_FLAGS "/sys/kernel/debug/apei/einj/flags"
-#define EINJ_NOTRIGGER "/sys/kernel/debug/apei/einj/notrigger"
-#define EINJ_DOIT "/sys/kernel/debug/apei/einj/error_inject"
-#define EINJ_VENDOR "/sys/kernel/debug/apei/einj/vendor"
+#ifndef SYSFS_ROOT
+#define SYSFS_ROOT "/sys"
+#endif
+
+#define EINJ_DIR SYSFS_ROOT "/kernel/debug/apei/einj"
+#define EINJ_ETYPE EINJ_DIR "/error_type"
+#define EINJ_ETYPE_AVAILABLE EINJ_DIR "/available_error_type"
+#define EINJ_ADDR EINJ_DIR "/param1"
+#define EINJ_MASK EINJ_DIR "/param2"
+#define EINJ_APIC EINJ_DIR "/param3"
+#define EINJ_SBDF EINJ_DIR "/param4"
+#define EINJ_FLAGS EINJ_DIR "/flags"
+#define EINJ_NOTRIGGER EINJ_DIR "/notrigger"
+#define EINJ_DOIT EINJ_DIR "/error_inject"
+#define EINJ_VENDOR EINJ_DIR "/vendor"
 
 #define PRINT_INJECTING printf("injecting ...\n")
 #define PRINT_TRIGGERING printf("triggering ...\n")
-- 
2.54.0 (Apple Git-157)

