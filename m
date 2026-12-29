Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527459;
	b=O+9JJsxoFeBxrNozvPQkG95YuJ4K4gHPKQHJY1mm6ALDOZVofsoIwbBDMLTpUCgk7Tv6
	 SWcRQC09Uepv17Ebgvrc6vAvZc/2MPJGTGFCpXEKDUmoNYs0fjTv+S80+Bgst72Wjgfay
	 xtjXvy1N4stNpJKtnsHJ6ue9wyT5R85K3qaGVplRcY5o0X9F6Ekt1c4OWNr5rSRm9A1mZ
	 3sozPUa/2e89+7faCmA9VhNcaTSYeF5VGRPfPLcuWEN9m7c1IelOaJKWDaYs+AOv0tYZb
	 62qYrfCqSvWjCLrc6/uAOFMm15K3440shRuhguTrxbZhFfAo/pC4cgD5zE5H2Si6nlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527459;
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
	bh=6dizgpMDaFy1ITaFiRxsR+g2hGO5KSJiuurYkd4/bc4=;
	b=RXsWyrHKT0B48v41Afgg9oL9o15sv7xuE5trLVDnUInaL+dDuIKdXHbqCJ6K83yh3I6f
	 M3xk1qwN0uylkzcpPkEztQJ+8r7T/WUNuQFGWBiaJy1Zhv7BhuG3xNtSgZ+1pfDdUURdX
	 eC4lfZuaNAEOp2d9jT4n8ExPo9o94g3wfLPUoceu343ben6uRtxvsWz5sGYASOrW4kSgs
	 deWK5AoMn0uiT6J4L1jodpB7IXSJ2g1azA2ErE0XzJ7QcrUEIPN8US4dtsh6mqX/ZXwmC
	 RdfgcQr3XdCco7P99NNSXBBUnVqvHRW4B7AbesIJ5qRPRHQfKPlbRMNoUQGxLVWQkoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MXPOASLO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.0
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012000.outbound.protection.outlook.com [52.101.43.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC81606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MXPOASLO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WPmNoiQ0tFkVNHDvsjWQxp461OZZxz24Rm3vdwDYiQ0RvbXSDfBV8mlthutYzqf0uoKpKCX2mb22ccfXiHJ1s0Vj4D+M5q3xJjt3k2R76LnFBbUePCZWKzvSx+wOdbhRpWnlxln0T/54SLiV2SeQRRqUID8FU/r6QdOmO4GsNLpO/thvvdyhFWY6tk6rwmlIvwc+eE1BSR5lePK/rJ+TFePus+966U3kXCmpBl/vdAkZpar4g1XHldZtBxZaGs8hxLdfr9UkDZv5JWl0Lt5kEdH/Rg77OB0Q8dMiHwnMKEnGiY90djscwW/h2fWpt7uWn8s/jVxqmpqxthorlS+T2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6dizgpMDaFy1ITaFiRxsR+g2hGO5KSJiuurYkd4/bc4=;
 b=mMabZRzT//x27sPFdGCnPc0bKb77J2d+RyuvN/4mcMxjhut9QgOjH61a46tG8Jr+vnx1KqVcfXx3bN1dGk3DcvJzTACBDaKMrJ9hSbsw4Zr485S0i6NkM9giAUTQZisdrEMjauDAOL3+VQZqIxKgL9IrDSRdQdv8aZOVU0FWEzyUUwi1+Qgv2hIuT057KxJL6tIm8ePDmC/PfGsNIbun65wjoxiBaycZf6dowyrOq2tbrqBEDt1jsPfR8nQtjRcqf69q3GAao/A1aAnFElHFZ2GrVl7+Lbd69dMDeFsU4rgqSF5olLkeRPv5eO3GwwXLCqFqTgi6u85Kpjtu3X+17g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6dizgpMDaFy1ITaFiRxsR+g2hGO5KSJiuurYkd4/bc4=;
 b=MXPOASLOqv7TwO1wt5hTkseREq13WZLSieX8Z5kBZYXacsUmW6R+NYVMr/ik77AUHgAVMk5Et7le0uzeyNce7Sb3jzhTFT6ZkWorwcdVt6bv4M85wvBZsJd8Ks3Jn1PwXkDMSDBaG/usgTH60i4h0n07FHt32vpL4L4nnn8rahy+Uh3fXzv5tb7CxI8PZqG8fcFBtRX+vCeX+VRWyzGHoF/lmPY9/P7dlSPUYo6hwUjnE0Qqpm9A4sMra61/+oe6ksT1OcYy6rpjOS3c4L7gVnEVhjY7dD+XoGenB0kWhh2gEcgN4VNXBMT7GG5f7x6iCCpwBszjMfxAwKbjXSM2Pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by PH7PR12MB7186.namprd12.prod.outlook.com
 (2603:10b6:510:202::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:57:36 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:57:36 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: Tony Luck <tony.luck@intel.com>
Cc: Kai-Heng Feng <kaihengf@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH ras-tools 2/3] einj: let callers check error types and handle write failures
Date: Tue, 29 Dec 2026 14:57:21 +0800
Message-ID: <20261229065722.21073-3-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229065722.21073-1-kaihengf@nvidia.com>
References: <20261229065722.21073-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0053.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::10) To CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6)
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
X-MS-Office365-Filtering-Correlation-Id: 0bb4b3ea-923e-4a5f-2850-08df6579052a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	c2ADNK17mkqTXoulLbtKn+csT/nWfh3vM1Oi/lCGPSYm1Zg490fdq2elIjd9IJ0EeYjkfJWRf8oF36h6zswHLmKOlq5gkchV/0K8athTL7CF+eIvbDdPCX6xpSC3M5Sb/3NmSRh5rgQuwq2wBRnBeXBfDXxj6SctYJMdq+MhYQgAWywV73jkrMFP2xByUyTTWrwschMds3QRcIw0/hg6N5/ouQ1nKav4zMJJa045bUfdwn1LuBT4pnbkx4lJb3/7f8XmkNohb9EvgRl+4Jv/0hVTn7q+crk7aKyYDq8E2C658EWkJWvNYSEU6n5SCd9xKNDarz5/g3iaNFOCCQWP1xQaz38HYFwrSAmHJtkAe1nQwcg5ngHfUlUgKb1nEwxXeQDNaQMLRnMINdAY113K0HQn9WbiapB5l9FAsmO23r+hl6n+7hBpFF+PtjdtXmXYi8feJCnNr6KTfqgTf8Qbftx2jtu7M2Sd58jm+UK2iSFNoWiBYK+MhTgFYoA1cq7eZidADaIawZjsdztbhHGxfNBV4wQkwQjU9IJa4+EoJuEAUFwbUHf0scZb+UF7H01Ie2IZRPV2BoBqzMtyzRpD5OzjSHbgua37iRE4H6+qZ5CtfQAvt5kt7cFFe76/NM/Izkxe7ftZ9MhCiAMq5CaxtqUanFtt1KBszgBGvCZyotg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hxBSYfWRxTdAe61clJ7vDMxDN3k3iJHDsUwT6Gmaa2n6c4iQyuLMGR/uXtHO?=
 =?us-ascii?Q?vZ7q25p7gTPJP94S1kB21NfN6ARFOQWt47zNmBsr2zUQeE41k63k0dxBoUUg?=
 =?us-ascii?Q?5P7HXh2QZ4jcezmbMUrGqSF6hcTRXLgo69zWIxbVToO4kunqVDfH51eSRxn/?=
 =?us-ascii?Q?r/CHgrH7db4qlYMfhTYuQ5c2T/Zryr4494FOdlTPSmJ0ogIx2Ub5o0YHWojL?=
 =?us-ascii?Q?AuBHzI3Oq4ifmNzyM97/XYWjHGmV1J082BJTqlC/R4lyyJO7Wvf925T6npOc?=
 =?us-ascii?Q?U5pLaXYmwvGckXyw5ghyIMze3axaQBTdNapuUwO3mCwxaNR2i2eKRVUmF8xb?=
 =?us-ascii?Q?53PtXD1+UzJfuk2qSVkfiXLk6LqMn5JdgPFNnmQIgjBDtJGyQ+WMmD8hm+NF?=
 =?us-ascii?Q?F/27vz8rSpNwNsXEH0TBBg7Q+BmqsnZQQ6rR5hD4NH5DJrNc8xNLDSpy40It?=
 =?us-ascii?Q?9DrHB8pPy+qBRvJlsYF8I6GuwHjAxy1OaFvNrbMAw4suJjT2MvFUBneT/8y1?=
 =?us-ascii?Q?qttYaG+7GPIvyhUqrexgpwK1j+1t2gwWnU0impa1VvGM87/75NiQG7bhOYxx?=
 =?us-ascii?Q?epvmHO5BDJQNvEEFBZSWzP+I2pG4Ew7ddiUTCxjfUubQ8ki5BPCCMrXBeizV?=
 =?us-ascii?Q?DMgAuymYjcOFCsWHBcsRYocZPfC7v9LlyCcWNuRUnX/ay5wpYUlTH2G7OFGV?=
 =?us-ascii?Q?iAokoH8J4MRuVQaJD+tHRTwHV9j6PfF5385nwkxRbsiSUW48nEDYRihCSAcv?=
 =?us-ascii?Q?AoYHVIDSkCqu3W427faXdvJacDT9N1eziHZ0eHdL/7xpfNaynsyM7ErBLjER?=
 =?us-ascii?Q?gK6qhCa7t4KNTcVNe1XElpLFXeNwZsHnR1rLKCwHB1emdXvZmq2W4NbzQzWU?=
 =?us-ascii?Q?QRAFKTq/ZHFi6dMOqB/EgGIr4S4U4dJ7Ztt6AbWesPNXGYZtEblz7p3Q7E/m?=
 =?us-ascii?Q?M3gTy6xVaakWPadN4ANLYqQyuILo5UTlJHj89/t41FlLGoEueCW+DP2dotHS?=
 =?us-ascii?Q?hbv5RIMfm31ZRG3PH+H+4gIc0xOVFlN2VZ8YifAwdpBjRbOnu7RvoaYc30Sf?=
 =?us-ascii?Q?ZuMaHA5WPemDRRgQyFqZyBQv1kehkSqx0MmFAZgGU5MPspVRriWCCVUTMYxt?=
 =?us-ascii?Q?MVs9uXbRsCmhrSw7uVtznojMbPJI/ITk312V2PDBIQ86A1Q7nJQcZ+vB71PK?=
 =?us-ascii?Q?C2jzxuMHJnRlADNouhFt88tTNU3nOwC0MCmWBZ21XjC5990kgPsMaebdtxuZ?=
 =?us-ascii?Q?OmtGKo2xB5agZQu0d92xYwb8RqE2XehQy77v0N8MhxYvfR4duhW595SZB9xl?=
 =?us-ascii?Q?NxBig/Rhz0Z9s4bcb1W0u5ol6tgDeEPxC9dSD8DcjVy1p9LPkWZVGAZXHfQi?=
 =?us-ascii?Q?oPHQd3wfSre+EFjppIW09RnKI7wal7z6e4CQf2NXmYkRHEugClBpevXkbmTe?=
 =?us-ascii?Q?+1L1ekyMhd541SPfW2CAOarV4V+c86aWrJSTatPmAsb/aLjCUsty28+3WHa0?=
 =?us-ascii?Q?vvRx7wtw4eJZ4MEsPiwhD7b/1RssL3mkClkBQBiphwjuQyotibXckO2RDi+S?=
 =?us-ascii?Q?SOMmzDIWvv7lABPkhRehM3Vme2zTfyaAFtzBwyNvNtejvqh+kBZvw0BnCOMr?=
 =?us-ascii?Q?Hr1niJIJJ4+goBQ3GjSBARt6gU1pHaMEhlCzTav6F7xFQlVC2MK3u3b+8cy9?=
 =?us-ascii?Q?KBBeSh6pU8xS6NG9R0YDxFlxg3FiFnnvm9xplf2/n7pphi27OHN+ZxHJFeG5?=
 =?us-ascii?Q?jmbxiCaTLQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bb4b3ea-923e-4a5f-2850-08df6579052a
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:57:36.4403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IZT9pE8d7Wpae9HIRGsRZuBoFKq+mN9mH/L7dknEhWYxa9mENwdUwT1o/FNg18aNRjhtXcKUilfss/YalXk0Ow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7186

wfile() rejects error types missing from available_error_type and
exits on write failure. A vendor-defined type may be absent from
that list, and a caller that changes several controls needs to
restore them if a write fails.

Expose the error type lookup separately. Match the V2_ prefix as
well as the numeric value so a caller can check a saved selector
against the correct set of error types before restoring it.

Add einj_write_text() to return errors to the caller. Treat a short
write as EIO since retrying could repeat an injection. Keep the type
check, compatibility handling and exit on failure in wfile().

Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 einj.c | 70 +++++++++++++++++++++++++++++++++++++++-------------------
 einj.h |  6 ++++-
 2 files changed, 52 insertions(+), 24 deletions(-)

diff --git a/einj.c b/einj.c
index bb46405..23d836b 100644
--- a/einj.c
+++ b/einj.c
@@ -5,6 +5,9 @@
  * Author: Tony Luck
  */
 
+#include <ctype.h>
+#include <fcntl.h>
+
 #include "einj.h"
 
 struct error_type error_types[] = {
@@ -23,37 +26,62 @@ struct error_type error_types[] = {
 	{ -1, NULL }
 };
 
-int check_errortype_available(char *file, unsigned long long val)
+bool einj_type_available(unsigned long long type, bool v2)
 {
 	FILE *fp;
-	int ret = -1;
-	unsigned long long available_error_type;
-
-	if (strcmp(file, EINJ_ETYPE) != 0)
-		return 0;
+	char *line = NULL;
+	size_t size = 0;
+	bool found = false;
 
 	fp = fopen(EINJ_ETYPE_AVAILABLE, "r");
 	if (!fp) {
-		fprintf(stderr, "%s: cannot open '%s'\n", progname, file);
-		exit(1);
+		perror(EINJ_ETYPE_AVAILABLE);
+		return false;
 	}
 
-	while (fscanf(fp, "%llx%*[^\n]", &available_error_type) == 1) {
-		if (val == available_error_type) {
-			ret = 0;
+	while (getline(&line, &size, fp) >= 0) {
+		bool line_v2 = !strncmp(line, "V2_", 3);
+		char *value = line_v2 ? line + 3 : line;
+		char *end;
+
+		if (line_v2 != v2 || !isxdigit((unsigned char)*value))
+			continue;
+		errno = 0;
+		if (strtoull(value, &end, 16) == type && !errno &&
+		    (!*end || isspace((unsigned char)*end))) {
+			found = true;
 			break;
 		}
 	}
-
+	free(line);
 	fclose(fp);
-	return ret;
+	return found;
+}
+
+int einj_write_text(const char *file, const char *value, int flags)
+{
+	size_t len = strlen(value);
+	ssize_t written;
+	int fd, error;
+
+	fd = open(file, O_WRONLY | O_TRUNC | flags, 0666);
+	if (fd < 0)
+		return -1;
+	written = write(fd, value, len);
+	if (written == (ssize_t)len)
+		return close(fd);
+
+	error = written < 0 ? errno : EIO;
+	close(fd);
+	errno = error;
+	return -1;
 }
 
 void wfile(char *file, unsigned long long val)
 {
-	FILE *fp;
+	char value[2 + 2 * sizeof(val) + 2];
 
-	if (check_errortype_available(file, val) != 0) {
+	if (!strcmp(file, EINJ_ETYPE) && !einj_type_available(val, false)) {
 		fprintf(stderr, "%s: no support for error type: 0x%llx\n", progname, val);
 		exit(1);
 	}
@@ -63,14 +91,10 @@ void wfile(char *file, unsigned long long val)
 		return;
 #endif
 
-	fp = fopen(file, "w");
-	if (fp == NULL) {
-		fprintf(stderr, "%s: cannot open '%s'\n", progname, file);
-		exit(1);
-	}
-	fprintf(fp, "0x%llx\n", val);
-	if (fclose(fp) == EOF) {
-		fprintf(stderr, "%s: write error on '%s'\n", progname, file);
+	snprintf(value, sizeof(value), "0x%llx\n", val);
+	if (einj_write_text(file, value, O_CREAT)) {
+		fprintf(stderr, "%s: cannot write '%s': %s\n",
+			progname, file, strerror(errno));
 		exit(1);
 	}
 }
diff --git a/einj.h b/einj.h
index 1a531ce..2ecd951 100644
--- a/einj.h
+++ b/einj.h
@@ -18,6 +18,7 @@
 #include <linux/version.h>
 #include <sys/mman.h>
 #include <string.h>
+#include <stdbool.h>
 #include <stdint.h>
 #include <errno.h>
 
@@ -49,10 +50,13 @@ struct error_type {
 	char *type_name;
 };
 
-int check_errortype_available(char *file, unsigned long long val);
+bool einj_type_available(unsigned long long type, bool v2);
 
 void wfile(char *file, unsigned long long val);
 
+/* Write one complete control value. Add O_CREAT only where needed. */
+int einj_write_text(const char *file, const char *value, int flags);
+
 int is_einj_support(void);
 
 int is_privileged(void);
-- 
2.54.0 (Apple Git-157)

