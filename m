Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797938826;
	b=o+jGv+g42U4FMSVAh1acikMeH7etYP/OUzlJ89jOnaw5r9DgPBrqyJAP04AegioHFtk7
	 ITSohcxiM2QgaTP4sUESjkGVyG7GE/kszsnjrzOwxTlnBym8beGCDM0GSuq5Spqh8lMLX
	 Bh0raOtsOmU/bXkB6vzP/M/HX//LFe0StJTOKLNw4pFajHeY2bq0wEtJ/fZb8QuMr/Ju4
	 Dxp5oEYJVM5vd4bnxmYXAYbxcEeJW/5wGGx/kEmzicUru92Jp4AdwXYWioiGoYb6g4ht/
	 qBdNzNlB2bCHwyX7KmlO/FxSyJv0lQaBnr78sEY6oouh/B+/CLppp2zMO3l3HiLGZog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=1mJ6+hvfLQYh47TOuFDYouu6jv5Mf3L35if7KSaMhHQ=;
	b=QHQ8r9OcRM3EuK1sKprC/gtx21RZgrPw4L9TC6QvM9opphIXYdH+NX2uYzMB8fpbpt1t
	 TmpkFDavdBEuGKVvn6BeC+Utz/0/UBcKbuhnKkt1bzjJwW6aD39VT9vUkscxVN7+V4rD7
	 nTeZS3Zjj6PX0BNg/pjyg1T3JbJxSYL9j/90WU9AUF7jzrx3dDUohlL0PbXXoSicUKjMJ
	 RZGqQPnbIrjBSFdaNBjna4jhAZPVmHMYQOBeH5NnN/5RUJYjxNUOjMV33lxMwvvNsZZjS
	 jxdB54Wtyfrht2+uMQ7lQFU2+YO8B3OqOpdcoJ1qITDND8TH1Zh1Ndb5DSDcVTgVjiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=tVmhg7Be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.66
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012066.outbound.protection.outlook.com [40.93.195.66])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955E3606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955E3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=tVmhg7Be
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tqD4LqO4kGjvxyx3/TP9HxBiOzjKOWELqqtcYYi1u8PgTjSrSQ0U6dz8W36EKlQgPNr2F0c3HOU1s1HT/Vi+A7W2J7hnPBd71eWQiyeOdO2YRJf0wTfOpEDQRS4T4ZyI4jyFDJSvJRer3y2sCvTf7WrgDGe4th1n2SSn/AwwmfhaeXMMTeOUkq2QDRN512vm310ll6SXOKX4Mt6cvt0Wv3Kx4cJYT1DNRSc3mInnSlXGvxE+FNY+NvUWxf/E+WfAjLxU6Cnk3XemB6K/Wtf6fChhqpl30ydsGgpyX2gBrZ6KHKBfPW/ErXVeJUbrkpp3EYDvN3WPAQEuhY7DkWXtmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1mJ6+hvfLQYh47TOuFDYouu6jv5Mf3L35if7KSaMhHQ=;
 b=e8PD8xsQ1VMS21ctILI3jKuPe6NU5KBGe7wDRcujyBWDXcj1xcTihlfRIgFoNF0v9yi9rXLgszt/AESHBJtntLQ2BT73oI2HkxkLhuZfpTgkD8i8faKpnwRnpjZSA9TUEpBpRWNBw3lYVlvAxjcZ+VmuHHWKiIoe7Z7mtz8EVOlpVE9DbHkI8WDEptqvqoBbwrvMT8TekBWoejage/ISLwCkRs3pH4imAU4/QuY6PaxhgbWrK3zj/h+qEIc60tY3v2CwbkcMBlgjtmIjF8Ra0KdWHUtnxkLpbCP5zDbRRfvmD5q4a+Mbh65c47r0UmZdsv+h3ataFuGbCqLJZi6Lig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1mJ6+hvfLQYh47TOuFDYouu6jv5Mf3L35if7KSaMhHQ=;
 b=tVmhg7Be6PIzlKhmG0rVWMPCTyuGSIrSzyPaakvq0f27LZO3W7eTcuGQNpgq4SHtu7AzWEVDC92ocmkeeYqnSUJ+6Cm/Lqv2UyjHJ4BpSf3oxkX28Q1WXia4mIBg5BbnYl2rTAe84U9vIl87ra0spBYTyXVamQnlVe/pJUeaIIMU9IsOywy+aoZcpeOcjmX7SJPR/gcYboJxgE3M/dsQeyyiWRTWV7yvCBBmjlqioNLUx0xbfXltE6Z5I6NArdXiII3TodEkLL9/ZdAA0zbNGuDBlBCSa8hmQbqWHQaY3GYLbGAms5yxSI9EoeRadH2NHRwdU4d9O9XiphWCAcJf2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by PH7PR03MB7367.namprd03.prod.outlook.com (2603:10b6:510:2f5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 11:26:58 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:26:58 +0000
From: hang.suan.wang@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com,
	chee.nouk.phoon@altera.com,
	adrian.ho.yin.ng@altera.com
Subject: [PATCH v1 2/2] firmware: socfpga-fcs: add chip_id and jtag_idcode sysfs attributes
Date: Tue, 22 Dec 2026 03:26:54 -0800
Message-Id: <20261222112654.3981696-3-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261222112654.3981696-1-hang.suan.wang@altera.com>
References: <20261222112654.3981696-1-hang.suan.wang@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0219.namprd03.prod.outlook.com
 (2603:10b6:303:b9::14) To DS3PR03MB097838.namprd03.prod.outlook.com
 (2603:10b6:8:546::7)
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|PH7PR03MB7367:EE_
X-MS-Office365-Filtering-Correlation-Id: ffef9604-65a1-42a1-1273-08df601e7dd5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|55112099003|261026121527099003|10067099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	GW3M4JlMYYy7OwXkrbyvxaMFET4k/QoY/5nSmsYNu66cuhCWZJZZIs35orFoMA98CmAqgC8QxlZ34waRw47WqDD1zZcq/Kab5VcDLLuPhTYPKzskF073SzosWfc6ngimSK7IkBwFTbMV8ZdDlDB6BYHeAlgDHlqnJCTEENS+7K4ifi9XgunSKjynd0bBu/d9d4gdA7h2anfQUcZSilqZDQkI+2Irp2y1CQlXgUh+lptAPtDfTwxWKbRCbtmAQvYFQkqOChhyDLG+KvH9S/9AJ/PF2D4jnb6wCxIdaVGA8QxJEL1U2K2MbMTTIMu/y0dLNLXMRxFglSU0YzmW5umbuOanF/uz16hUlQATGBFJpIi82SgAm17Oo1Dzk22v9Ma0W4irghx63OYe7EaNU2ncPsXR3ImJH0i0FY9sWTANIhs7Dkow+r1DuMHJZtJVR6XQqpTBqxs5wA4rTY6g5Epc5ZW30cFXCByD0pzTHeTzWPNJ2g1hTarrXhA/s3Bmbj4P+Rg8NE0UPheNxE9is+EsWmYceVSJcZ4dO8gvmYypMNmvNhSg7ckp/fVo3q89NrAnsUk1e+3NRo8cu0wNOV6I1yS+f85sRJq/jx5WK9rJmOHf8HPx8favIJfAOVXZl4fVdSEBXPX/a0GiiHsc4tDGdgCqtaBtzhqGkvwd4K6i+6U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(55112099003)(261026121527099003)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Tf1R60zwV9A6sEjjaiG4VfOxyIywWWacBXevRf2/gBoUnWjdirfq0li5lp9j?=
 =?us-ascii?Q?Z7SGm61NimzxLrdb/wLyNlt125VQPkfibwkH36pz4Q5x+sUOJbh/so0wOwnb?=
 =?us-ascii?Q?ffCdyuyXUhb4rCCropBRA3n0NgSuVHqJ9eGIBPAwuacq8NsvnxqjYjUl32Ci?=
 =?us-ascii?Q?AkU8T2R4EPwBwxwg7ye2cp1wCUrfbZcOvH64JwGkvJoEs0G2MjmBGv0WLKFj?=
 =?us-ascii?Q?zzwemn8liZCRiMAdv7a55rD4BIkQXZvsntMJahsvWQdBHVZ7YSvwDt6/qfA5?=
 =?us-ascii?Q?I0mVsd3AgBA+lXCK+7cyn6SGlvFA7oeqxlbVgcGm2OmO6Tvd+Ww58QwVu5ze?=
 =?us-ascii?Q?xSFsq+TEqNOa8mx23uC/2hFIFZ9UkwhMv/eps4SsCtzHwaFMq6KPfC6zhGY0?=
 =?us-ascii?Q?LGtZ2R3mc46gb+NwYw0RE/3ccWywE0izV2duxa03xuVWKnoyRwJwV+VyGect?=
 =?us-ascii?Q?YqblFTWTqHEXK78Ucq3u6cb6K0V4MEcoDQQ099yMWOJoEOE4zQ+FWkQTPLyz?=
 =?us-ascii?Q?Bd15WwTTLNqIf+OUmxuseGfRH3a/feaoqW6D9/onNvadU8BRM11T8uPQs+yU?=
 =?us-ascii?Q?BywRe7NJkSxLdsT8Kz1lC4Gd+LaQ362vcE0j9g3QXqovXQ76ITMMKhBIfQJ/?=
 =?us-ascii?Q?c+TvZAfAPWUml1YoOsVvrZcYYhy+fmUeiuZuLopTPotFgcqijp7s1c5Z0djt?=
 =?us-ascii?Q?TwRoPVUjW8lBQ56Xpx+nUghWT7RrHR7sskm2g+FR0borOsDd6hh7XZODIJM3?=
 =?us-ascii?Q?2GzWsS7Qb9qO7ShQgYjk7E9TWLrv16PZ3FgZHPVEixgU2FEEkYjbCdHNDYQA?=
 =?us-ascii?Q?fhMyVY/i14OQ5J8mNKT+O78mReuxPbUnyZqTlj7m/ErTOUyTxw0EHVaqImY+?=
 =?us-ascii?Q?NFe1vzbI8xRo50nhhaDuet8LssV89VU83QMB2ffW2aSCQEynbOPo1Vbxm+R1?=
 =?us-ascii?Q?e1sEVxj7WZ/TGkTI1LDXOE6CzO2N1HcOxoLlFIe7Xfug/ea0iJnijVtg3wlh?=
 =?us-ascii?Q?OJhros/1ktXQToikh2t10xV+O7ZylHvJVJmO8bcFhM7mGSEtFTwivtQrVMAQ?=
 =?us-ascii?Q?nDQiqKkZl+xXg0BPXapSZ5I4Beo4B1XmbtY3OMI7nVdBkUNWizz2Dl7Y/4PZ?=
 =?us-ascii?Q?x41PqJyNm4BXAbWtNlMaAHDfNJgXwAYPx8nnJdRFLFQFkzEgdn2teKZLqQ9d?=
 =?us-ascii?Q?BWfOL3fnfsulKnV3W1Iu881lH+q/SPMuOMxvBm1m/+fxg1mKTdbYkDli8glI?=
 =?us-ascii?Q?e+fjr6jZwUjQvgG4HVefQypxqAMlqFw71yquYmDbLqzO0xBbN/nzoZKOTbes?=
 =?us-ascii?Q?EiADu9RYhKBifu19sDNstY2Z5VPXQTHAYOqzevmMvuxq+g9ns8cznA7ElvsS?=
 =?us-ascii?Q?VoCv4KLjcX2UTt0EUgpNWvUaZ4+FfTzUdJDbfsF1Ls1/lDNNyih+FOOEs49I?=
 =?us-ascii?Q?YBu6fTIRg0gu9FedpewJ8qiSozcNEW6esSe4iIv6XuxptLGSrlP1p5fIJBMo?=
 =?us-ascii?Q?CKyGh72OPzQ5HwQXe0ZSQD5amOT5+vAQldOApnCfuaHPNCxEdZ6wjz/iH4ns?=
 =?us-ascii?Q?iyLvtRb86KEgop1X+DX6qjPAZV2Uo3AFiyCUsczMtMnY7PH5+nsUjL9gHQF3?=
 =?us-ascii?Q?AG2sTRztMxgjUHngKfqKcXZ8sTyuU/xsOGShr5BYUKATobTHw0EPxIgrmE/2?=
 =?us-ascii?Q?F5pfH8RycJ7/QjBwaWkbtxRQ9RC7MptWySseQQduQZNh3xum1oAJpK4gMS1n?=
 =?us-ascii?Q?+ff4tsdwTQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffef9604-65a1-42a1-1273-08df601e7dd5
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:26:58.7051
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: djuGsjRWWlByw9ZsXVIg+2Xe47yET+oXPoO3k832sguR0IjOi5dQdrpHn3KPfEBQurp6LJfVrTMVaYlXH+1rOIRncVdBBEPaY9bU1Lzg/q0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7367

From: Hang Suan Wang <hang.suan.wang@altera.com>

Query read-only, immutable device identity information, such as
the silicon chip ID and JTAG IDCODE, from the Secure Device
Manager (SDM).

Retrieve the 64-bit chip ID and 32-bit JTAG IDCODE at probe time
using the stratix10-svc COMMAND_FCS_GET_CHIP_ID and
COMMAND_FCS_GET_IDCODE commands. Record the second response word
as well, so the full 64-bit chip ID can be assembled.

Cache both values for the lifetime of the device and expose them
as the root-only, read-only sysfs attributes chip_id and
jtag_idcode. A failed query is non-fatal; reading the
corresponding attribute returns -ENODATA.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 .../sysfs-devices-platform-stratix10-fcs      |  23 ++++
 drivers/firmware/socfpga-fcs-core.c           | 102 ++++++++++++++++++
 drivers/firmware/socfpga-fcs.c                |  48 +++++++++
 include/linux/firmware/intel/socfpga-fcs.h    |  11 ++
 4 files changed, 184 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs b/Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
index 1b23db16331e..b1ca2fd3fa73 100644
--- a/Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
+++ b/Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
@@ -19,3 +19,26 @@ Description:
 
 		A read fails with ENODATA when that probe-time query produced
 		no version.
+
+What:		/sys/devices/platform/stratix10-fcs.0/chip_id
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Hang Suan Wang <hang.suan.wang@altera.com>
+Contact:	Genevieve Chan <genevieve.chan@altera.com>
+Description:
+		(RO) 64-bit chip ID reported by the Secure Device Manager,
+		as "0x" followed by 16 hexadecimal digits. Queried once
+		while probing. Readable by root only, as it may identify
+		an individual device. A read fails with ENODATA when that
+		query produced no value.
+
+What:		/sys/devices/platform/stratix10-fcs.0/jtag_idcode
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Hang Suan Wang <hang.suan.wang@altera.com>
+Contact:	Genevieve Chan <genevieve.chan@altera.com>
+Description:
+		(RO) 32-bit JTAG IDCODE of the device, as "0x" followed by
+		8 hexadecimal digits. Readable by root only. Queried once
+		while probing. A read fails with ENODATA when that query
+		produced no value.
diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfpga-fcs-core.c
index 365cafb46545..677002e20e6d 100644
--- a/drivers/firmware/socfpga-fcs-core.c
+++ b/drivers/firmware/socfpga-fcs-core.c
@@ -161,6 +161,8 @@ static int fcs_svc_send_async(struct socfpga_fcs_priv *priv,
 	 */
 	if (data.kaddr1)
 		priv->resp = lower_32_bits(*(unsigned long *)data.kaddr1);
+	if (data.kaddr2)
+		priv->resp_2 = lower_32_bits(*(unsigned long *)data.kaddr2);
 
 	if (data.status)
 		dev_err(priv->client.dev, "SDM mailbox status 0x%x\n", data.status);
@@ -200,6 +202,7 @@ static int fcs_svc_send_request(struct socfpga_fcs_priv *priv,
 
 	priv->status = 0;
 	priv->resp = 0;
+	priv->resp_2 = 0;
 
 	switch (command) {
 	case FCS_DEV_CRYPTO_OPEN_SESSION:
@@ -219,6 +222,16 @@ static int fcs_svc_send_request(struct socfpga_fcs_priv *priv,
 		msg->command = COMMAND_SMC_ATF_BUILD_VER;
 		break;
 
+	case FCS_DEV_GET_CHIP_ID:
+		dev_dbg(priv->client.dev, "Sending command: COMMAND_FCS_GET_CHIP_ID\n");
+		msg->command = COMMAND_FCS_GET_CHIP_ID;
+		break;
+
+	case FCS_DEV_GET_IDCODE:
+		dev_dbg(priv->client.dev, "Sending command: COMMAND_FCS_GET_IDCODE\n");
+		msg->command = COMMAND_FCS_GET_IDCODE;
+		break;
+
 	case FCS_DEV_SDOS_DATA_EXT:
 		if (!params) {
 			ret = -EINVAL;
@@ -580,6 +593,40 @@ int fcs_get_atf_version(struct socfpga_fcs_priv *priv, u32 *version)
 	return 0;
 }
 
+/**
+ * fcs_get_chip_id() - return the cached device chip ID
+ * @priv: state returned by fcs_init()
+ * @chip_id: receives the 64-bit chip ID
+ *
+ * Return: 0 on success, -ENODATA if no chip ID was obtained.
+ */
+int fcs_get_chip_id(struct socfpga_fcs_priv *priv, u64 *chip_id)
+{
+	if (!priv->chip_id_valid)
+		return -ENODATA;
+
+	*chip_id = priv->chip_id;
+
+	return 0;
+}
+
+/**
+ * fcs_get_jtag_idcode() - return the cached JTAG IDCODE
+ * @priv: state returned by fcs_init()
+ * @idcode: receives the 32-bit JTAG IDCODE
+ *
+ * Return: 0 on success, -ENODATA if no IDCODE was obtained.
+ */
+int fcs_get_jtag_idcode(struct socfpga_fcs_priv *priv, u32 *idcode)
+{
+	if (!priv->jtag_idcode_valid)
+		return -ENODATA;
+
+	*idcode = priv->jtag_idcode;
+
+	return 0;
+}
+
 /**
  * fcs_sdos_output_size() - validate an SDOS input length and size its output
  * @op_mode: value 1 for encrypt, value 0 for decrypt
@@ -733,6 +780,60 @@ static int fcs_read_version_from_atf(struct socfpga_fcs_priv *priv)
 	return ret;
 }
 
+/**
+ * fcs_query_id() - run one sessionless identification command
+ * @priv: FCS private state
+ * @command: FCS_DEV_GET_CHIP_ID or FCS_DEV_GET_IDCODE
+ * @result: receives the ID value on success (32-bit for IDCODE)
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int fcs_query_id(struct socfpga_fcs_priv *priv,
+			enum fcs_command_code command, u64 *result)
+{
+	int ret;
+
+	ret = fcs_svc_send_request(priv, command,
+				   SVC_FCS_REQUEST_TIMEOUT_MS, NULL);
+	if (!ret && priv->status)
+		ret = -EIO;
+	if (ret) {
+		/* Non-fatal: sysfs reports -ENODATA for the missing value. */
+		dev_dbg(priv->client.dev, "ID query failed, cmd=%d, ret=%d\n",
+			command, ret);
+		return ret;
+	}
+
+	/* The service layer returns the low word in resp, high in resp_2. */
+	*result = priv->resp;
+	if (command == FCS_DEV_GET_CHIP_ID)
+		*result |= (u64)priv->resp_2 << 32;
+
+	return 0;
+}
+
+/**
+ * fcs_read_device_id() - query and cache the chip ID and JTAG IDCODE
+ * @priv: FCS private state
+ *
+ * Both values are fixed for the life of the device. Each is cached
+ * independently, so one failing does not hide the other.
+ */
+static void fcs_read_device_id(struct socfpga_fcs_priv *priv)
+{
+	u64 result;
+
+	if (!fcs_query_id(priv, FCS_DEV_GET_CHIP_ID, &result)) {
+		priv->chip_id = result;
+		priv->chip_id_valid = true;
+	}
+
+	if (!fcs_query_id(priv, FCS_DEV_GET_IDCODE, &result)) {
+		priv->jtag_idcode = (u32)result;
+		priv->jtag_idcode_valid = true;
+	}
+}
+
 /**
  * fcs_kref_release() - free the FCS state when the last reference is dropped
  * @kref: reference counter embedded in the FCS state
@@ -845,6 +946,7 @@ struct socfpga_fcs_priv *fcs_init(struct device *dev)
 	 * Version query failure is non-fatal; sysfs reports -ENODATA.
 	 */
 	fcs_read_version_from_atf(priv);
+	fcs_read_device_id(priv);
 
 	return priv;
 
diff --git a/drivers/firmware/socfpga-fcs.c b/drivers/firmware/socfpga-fcs.c
index c4a0c96ccca9..97b0f4de8ed1 100644
--- a/drivers/firmware/socfpga-fcs.c
+++ b/drivers/firmware/socfpga-fcs.c
@@ -36,6 +36,50 @@ static ssize_t atf_version_show(struct device *dev,
 	return sysfs_emit(buf, "%u.%u.%u\n", version[0], version[1], version[2]);
 }
 
+/**
+ * chip_id_show() - report the device chip ID
+ * @dev: pointer to fcs device
+ * @attr: device attribute
+ * @buf: pointer to character buffer to receive the chip ID
+ *
+ * Return: bytes written to @buf, or -ENODATA if no chip ID.
+ */
+static ssize_t chip_id_show(struct device *dev,
+			    struct device_attribute *attr, char *buf)
+{
+	struct socfpga_fcs_priv *priv = dev_get_drvdata(dev);
+	u64 chip_id;
+	int ret;
+
+	ret = fcs_get_chip_id(priv, &chip_id);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%016llx\n", chip_id);
+}
+
+/**
+ * jtag_idcode_show() - report the device JTAG IDCODE
+ * @dev: pointer to fcs device
+ * @attr: device attribute
+ * @buf: pointer to character buffer to receive the IDCODE
+ *
+ * Return: bytes written to @buf, or -ENODATA if no IDCODE.
+ */
+static ssize_t jtag_idcode_show(struct device *dev,
+				struct device_attribute *attr, char *buf)
+{
+	struct socfpga_fcs_priv *priv = dev_get_drvdata(dev);
+	u32 idcode;
+	int ret;
+
+	ret = fcs_get_jtag_idcode(priv, &idcode);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%08x\n", idcode);
+}
+
 /**
  * fcs_sdos() - perform an SDOS encrypt/decrypt operation
  * @priv: FCS state of the device this request arrived on
@@ -198,9 +242,13 @@ static const struct file_operations fcs_fops = {
 };
 
 static DEVICE_ATTR_RO(atf_version);
+static DEVICE_ATTR_ADMIN_RO(chip_id);
+static DEVICE_ATTR_ADMIN_RO(jtag_idcode);
 
 static struct attribute *fcs_attrs[] = {
 	&dev_attr_atf_version.attr,
+	&dev_attr_chip_id.attr,
+	&dev_attr_jtag_idcode.attr,
 	NULL
 };
 ATTRIBUTE_GROUPS(fcs);
diff --git a/include/linux/firmware/intel/socfpga-fcs.h b/include/linux/firmware/intel/socfpga-fcs.h
index 4d2d9f538b16..7e5b5e78f14b 100644
--- a/include/linux/firmware/intel/socfpga-fcs.h
+++ b/include/linux/firmware/intel/socfpga-fcs.h
@@ -105,6 +105,8 @@ struct socfpga_fcs_priv {
 	struct mutex lock;
 	int status;
 	u32 resp;
+	/* Second response word, for commands that return 64 bits. */
+	u32 resp_2;
 	u32 session_id;
 	/*
 	 * True while an SDM session is open. Guarded by @lock. Commands that
@@ -120,6 +122,11 @@ struct socfpga_fcs_priv {
 	const void *session_owner;
 	u32 atf_version[3];
 	bool atf_version_valid;
+	/* Device identification, cached once at probe; never changes. */
+	u64 chip_id;
+	bool chip_id_valid;
+	u32 jtag_idcode;
+	bool jtag_idcode_valid;
 };
 
 enum fcs_command_code {
@@ -127,6 +134,8 @@ enum fcs_command_code {
 	FCS_DEV_CRYPTO_CLOSE_SESSION,
 	FCS_DEV_SDOS_DATA_EXT,
 	FCS_DEV_ATF_VERSION,
+	FCS_DEV_GET_CHIP_ID,
+	FCS_DEV_GET_IDCODE,
 };
 
 int fcs_sdos_output_size(u32 op_mode, u32 src_len, u32 *out_len);
@@ -142,6 +151,8 @@ void socfpga_fcs_put(struct socfpga_fcs_priv *priv);
 void fcs_mark_removed(struct socfpga_fcs_priv *priv);
 
 int fcs_get_atf_version(struct socfpga_fcs_priv *priv, u32 *version);
+int fcs_get_chip_id(struct socfpga_fcs_priv *priv, u64 *chip_id);
+int fcs_get_jtag_idcode(struct socfpga_fcs_priv *priv, u32 *idcode);
 
 /*
  * Open/close a session. Only one session may be open, and only its
-- 
2.47.3

