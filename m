Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456147;
	b=gL+l1gLYfllTg2S9dzpeS9cMPyKS5IkalsuLzlefXwI03FqW7JhM7LB17JT7RlN74tx1
	 f2jsueW8dwk0ZIJ/xdB8BATeFWFV4Q6/6FfFDMcrrY758kiYLqj1DJpWHABPakfONsAPH
	 WLBIHeZK35uBo/a/AAcJ7eWjPL6MmRn8C7+Dn6SCsfwqBb/0Pguz+p+JX4fS/qUtNLWpj
	 Af30SrXGEcIpEcjX7xoydOTDZSWvbBcZ26HWU/T/5jk1OciYt9Folj54N1ANc4Yc7ML0B
	 m6OET18NXtDw8vqgXCED7h3Xuh7ALhyaWo5q2A2fnbiR6P04+ZMa8kubwvSlclEEkwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456147;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TIDt3IuvcUKgj60dKgA7D/IusmjMiOGqePQ3ToQplwQ=;
	b=HtmgaC4jnnfGndMJWQqdEq3LvoHKmOY5UVLwh7IkAv7tZxNOQ9cHWibD6Ef1KGLwp2ID
	 DFhXVJDyswBJQ2QmXmZAzWjxuxMH8Nic5in6UQ/k/qBRiOmuZLVPFLyT2qOI1uXoukp4h
	 I15Rl5XESrC3/UNLcDFJWXtFib8PxeCHSPY43vDser831JpyoOmQu/z+t0zIp8fzxJl6Q
	 +mtvf78vDIlR4gzT3v7s82CUngVr9NgOsM14rRjj7exU6Y7+MZt0QioDIrI5SMNvsdKFH
	 B7KUTFLPMAnJePv3lrhw1+Am1foLYWb51yBdWx8xzs01O2MPkocHLb0zOdz5M/g/oEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jbAuv9X1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.20
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010020.outbound.protection.outlook.com [52.101.85.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36293606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36293606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jbAuv9X1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RyTdMdWCeNQzzv0M5P7dMbxZdq8kMM2hTWri8r5pDMihjCJCv+xWRMX/dllE7xm6XooXrJ23nW2p4w+9xkM27yMcqDpFHaeiJUt8VeHscP0fmKHJ+qVpesR7ihj933aVaL1g7XzzSnijpe7HFQeP8urym2QGWkOb23EyYyEPRLiY+SMjAG/Ac7EACM/P1blqbroNt+GwMtFeE7Cx7e6WVg86uMT64iNEWb9e32RXNISEdRfZCnMyodx2xs9nCUXvm2mIpggqoZ0VErehq9y85do0BvaX4P44IpnA3sTdMHKEB/g+VLgSB7bXQTW8pnFGfmcFUIbExiUsWv1w4t+ciQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TIDt3IuvcUKgj60dKgA7D/IusmjMiOGqePQ3ToQplwQ=;
 b=Q7iAGONbhZjkxrnOVF8O17jb6qj3n4a9fwyYqh10Qyo4fT8roBs5As6oj35glZBxTTbuNCKtkqjDR6dM2SOcH3JU58DPPM7s2AhDzsFfbQ0q47qrovnjEQI7Emn0yGdYtZye3WF0M+ufYUZJCjkH8PnyiMFUJa2J/+D6uMjw4iChTatekGb6dpwJMl2wcFD00xgu2jsIfZGzebC9nhl8VqxVyTw/GG9HqKeNWtrt+y95HkQWkW+w8kvnIJuk2lJi9Kcd387NabFj45wXAr0H7gADxRq7bEY+6b3fel46+jEhxJdPzpNemgBAi/bxEGBkjE6hOWC0QzHxbY4eKaUH6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TIDt3IuvcUKgj60dKgA7D/IusmjMiOGqePQ3ToQplwQ=;
 b=jbAuv9X1gF8j0vTR8oW1OTobjE9TpomdydbC6du0TV0f86/cW4YlB6WgcR5Q2KRHHgP2dU1uHZWZMnOdHS97iQopP2mjoSxPGQLc8CoVys3ZQrwCIr37JcDV1yt+KOayE1w4GZX6NY9QE3R7dfAuca/SOoLKBZ49G+ek2jHAh/GWNjuNnFNcaLbot/jlFLlXUNLugKcqnwOx17O7QdK92X6YJ13wau4sfeOX2ap9TiyILB/Uls0dgItJ6R+AvsxcVhzKnHqKoBShJaXd2hO32bWsgt3jeFNbe/Rr9wOk6Rxm3m3XiG0NRiVITNyjH0Ku4BZjmh1EZuQNki7WoM/aug==
Received: from CH2PR20CA0029.namprd20.prod.outlook.com (2603:10b6:610:58::39)
 by CY1PR12MB9699.namprd12.prod.outlook.com (2603:10b6:930:108::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:09:03 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::82) by CH2PR20CA0029.outlook.office365.com
 (2603:10b6:610:58::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:09:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:09:02 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:47 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:43 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:08:37 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH 2/4] gpu: nova-core: fwsec: parse the microcode descriptor once
Date: Mon, 28 Dec 2026 13:08:16 +0200
Message-ID: <20261228110818.3098203-3-zhiw@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228110818.3098203-1-zhiw@nvidia.com>
References: <20261228110818.3098203-1-zhiw@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|CY1PR12MB9699:EE_
X-MS-Office365-Filtering-Correlation-Id: 32029e5a-f2ca-4a6a-1813-08df64d2fb3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	kclcK7PBnlK7U8uXSZdjkA1WMjELHBfmIBPNUPQ8SNMWzn+/uozMxvC3cPRPCaVVciZwNNeirzpDOlftyk5rTZOav3Mv6ZIdXT9/BOAI7nEUbCNseIqroZdUFGj6zHnIPxtVS+3kOyQ5t1gVN3/X40QL6CO1ctUVyOogS7+R7TWQyc/NlXG/GSZs3dlhfzsQjk09P/Cl641c2A7OKvoCeFUBHdyRtqvYeLcB9HAGUbErEZpgsxEwvxbdFZKwW1Eg2itvo40Y6GnOd+5MXLNH+qPscAFBks7oy3CTf5TiGWOL91/738ZQWJu7eLXxd+fWUIbcsBgQCdcY26jQvBMNOb125OtmEMb5FIc/RftxGbHNUHDwJ83CopB14q+LovSA2FPVy5DGC9huHY4nHb9dOVq/BT99LvHeROLfwCkbInracv2FJqLzmc9Zbws801YbiLuqQoDxCqMyEMxk3SQLJRFGnTgdPVYgF8of3Xa6C/Jf2Ar+5zV7xYerZic6RpHafhC/ht12L9EOTSLxgSg47iKP8ziwhtesM/xstM6SMC5h3ZMOhLjoUEY+ROGHREOLJGnRKMMELQl52fJLj9WF0FQXxWtZj9ve5bW9xfiv7GRaznufC9O9+IWD6gBCkEd8PoQljSzQLQ+50BtaRWm3KWaDd4d6wxYtsVvNUDGaWtsti/Lz6czz5UFxGAYAg7DFU6X8Z4MakOBSY2ckkf3U9A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OdCFH0OnDJm/C2bJLYlHWaGTnIGdUqhUAMUOA+eUipJcaceVtAf8sYzMiXglLAvKxrP06+gK1m7Y0LHshqtBgOA8EEVQ9OOAUJMxSH41V9Ye5xXWY730+0gWxV7vzysdbpb/enVf2EezV/kQjMYFSXtpuFG1TGFVJJW749NW8/CgBXQXesHFIVoCzWQSNFWHPfV5yPm/mJdcdE7OHFJjHm3J5gg/BFkPkm7g87dUK9NTYh0sIsKFyAnt4nJP/2/lhYQovp9l41RML3yWlr01NtXDySjsMC7493XzvT4iSPyvunJFCE8ytIFPnCmqFaJw38WOQ+DZVFUf1hFBu2W/awXo0MopOYF1/O5js5idcZM+SC8MX1DAqLURBgnd8Z4ZUCYPnYxbC8bENqVK2s8RGy3KlQNZapvTr4rfY7WM6NiVkj2nG3t0kSbSlDQLPuhf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:09:02.9180
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32029e5a-f2ca-4a6a-1813-08df64d2fb3d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9699

FwSecBiosImage::header() parses the descriptor on every call. It reads the
version byte, does some checks of length and copies the part of the
descriptor according to the image format.

new_fwsec() calls it to locate the microcode. Its caller,
FwsecFirmware::new(), calls it to decide whether to patch in a signature.

Parse the descriptor once in FwsecFirmware::new() and pass a reference to
new_fwsec() to avoid the second parse.

No functional change is intended.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
 drivers/gpu/nova-core/firmware/fwsec.rs | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index cf339825ec76..3f5a1e5fd9cd 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -205,10 +205,9 @@ fn boot_addr(&self) -> u32 {
 }
 
 impl FirmwareObject<FwsecFirmware, Unsigned> {
-    fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
-        let desc = bios.fwsec_image().header()?;
+    fn new_fwsec(data: &[u8], desc: &FalconUCodeDesc, cmd: FwsecCommand) -> Result<Self> {
         let mut ucode = KVVec::new();
-        ucode.extend_from_slice(bios.fwsec_image().ucode(&desc)?, GFP_KERNEL)?;
+        ucode.extend_from_slice(data, GFP_KERNEL)?;
 
         let hdr_offset = desc
             .imem_load_size()
@@ -313,10 +312,11 @@ pub(crate) fn new(
         bios: &Vbios,
         cmd: FwsecCommand,
     ) -> Result<Self> {
-        let ucode = FirmwareObject::<Self, _>::new_fwsec(bios, cmd)?;
+        let image = bios.fwsec_image();
+        let desc = image.header()?;
+        let ucode = FirmwareObject::<Self, _>::new_fwsec(image.ucode(&desc)?, &desc, cmd)?;
 
         // Patch signature if needed.
-        let desc = bios.fwsec_image().header()?;
         let ucode_signed = if desc.signature_count() != 0 {
             let sig_base_img = desc
                 .imem_load_size()
@@ -357,8 +357,7 @@ pub(crate) fn new(
             };
 
             dev_dbg!(dev, "patching signature with index {}\n", signature_idx);
-            let signature = bios
-                .fwsec_image()
+            let signature = image
                 .sigs(&desc)
                 .and_then(|sigs| sigs.get(signature_idx).ok_or(EINVAL))?;
 
-- 
2.56.1

