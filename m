Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797938825;
	b=tvMvVTQiPMkDL0WsKA3lkbbAO5S19EXHFb2baQ2jhxMh/bFhZ3e/AVHPYMQ9mQ7kRzFH
	 MbmHzyE3608iTREseoC9I4124EMrr9hRk6wFUInMAKDwfIoTrw4h1VhKVyT9hDuURLyil
	 if6P/dj7ZJY7aUgNuLYEu7nogUQG5gT5LatEUSnwN2x5Rt6A8X3dBUQBucJNRIraWRDby
	 2eHj3je3fw9lECPem0lH6sxAlBpNtW21mYn6fPCcbW+GkS5fFFSRzkTpJW4Tv+fMcYJdy
	 f5rjaQ0sR9TEeDMgWjC1MFCd/swSw3m+jzaOerfUVNnd01ZGdKveScm4fmryRAs8ndw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938825;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=JzXpMU641k19753HNj1ZuxOsakVLgw68LiGrKK1064M=;
	b=tWpz1lWVn3XtEh0P4eKJjVT1Xub20n43aFw+DwnMJ2QGnw1gsmyUVmIQPOm17zKpf2jN
	 t5JsNCuMcfWLeHTkR4JRISNicUaYM7t3qhLxfxuxQhQVbFI4EmOpZvSX4mB/jnjTUDtzb
	 dA3bQxqunDkSC+7GkMcAyJ0fZHKXCW8nL/kYl6LC786+68f1eXYjHFl04XpbAt2tERhze
	 4w97JnevyC1zDkq02t/M1KNIcoSEacarIAdigtv/vx1sp3gZvMD2RH2NnRmo9ibZfkYT8
	 /qifCVWm1NZIXt0arWrejckoz2oJDmeJljVBShGHmHhJzRtbj10WiHufwIupIb06s6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=JZN4S6nD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.66
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012066.outbound.protection.outlook.com [40.93.195.66])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B7E606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B7E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=JZN4S6nD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BMJRWvyDCXUhKngi1reCCAKRT/uLlzSXv1mTdG7UG3mhH7CeVcKUorYcr9d70Z3VxKjII9i/+iLE8rw+2eSUbXZtVmmP+Pv77+MrbpF5uxxpPoGqNqojoRJO4XBKCbJFqA3psvfjHCDPOg2VzEqMK1XYXTBNDwsjQIE5/Qve5PoM2CSGVU4PdyMpYEJ/IBHSeySh2n4vUzEpSrqNpyAIiXL0rr6oD0hcFBJehe5TYedSGopHu0O/lhQ/NfmlkUXTrTmXc7dxm3M/3UbYkwmiMyLN1Y6vtOU1/4JMt8wkfhypGPuvX7rcY8pMFS9xbTfewqZpPmb5PrxYF4yai0t4mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JzXpMU641k19753HNj1ZuxOsakVLgw68LiGrKK1064M=;
 b=V632FMAyoOykymFPAEYMmyUBfH4nNqmGsQft98MkRNM7cjgOpYDA+Z0t4A4Xrxjj9i88PLij31qp2OVz/LViCPS6UZZjTLEN1jVvGnSklizG8aoQoT7XmETqwKgbiiTaw6F8K+w89gDy0w3BWL2MYdaj+mbe240H1VFObSO2zTVh2l/7uyRixsymVPzNWQMj+6rqb1kzATPOEuUD2U7JAm1vhm4XGmgU/I8fAcZ+cg3OsbM6lQIjE7lyTcJSNWzvt2VFkJMzegRPCWAhLzrUv29e1M2nsohXPaHlJx6NCYXJbv2RTL42U6SBbHQH1QIGvdRBJbZSF0p4Tx6Q2Vanyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JzXpMU641k19753HNj1ZuxOsakVLgw68LiGrKK1064M=;
 b=JZN4S6nD6KqGHCxmYjCVlREL7fe96Wlxibo4l1FbpIE741eA7Wiyb7XLirCcQJTJ3wqboWafs9yMGG2x/9TuHVsZDO3Bi+JTCS1Lv4YPX/7r3GOdIpS5W678aEDLAwsym5yetrobws0d6WgqjTN1ha6m+kXj6lVRw7hqCXCYh0bWcUUE6ICkM5wLFBvVEgv3pqYJvxezYpCkyp/cfT+OMBz2Z/dLpAGFhpFUcAhJdIoxOqdwuL8NjESh9RoLhK5WDTy9UQkeDzdDJfYvppWpHg1TLE6B6LUAGfiG3dOT5ypv+KTUc7kaY6aZTg2x6RD8TPjiWBzs7TOOAm7puVQKMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by PH7PR03MB7367.namprd03.prod.outlook.com (2603:10b6:510:2f5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 11:26:57 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:26:57 +0000
From: hang.suan.wang@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com,
	chee.nouk.phoon@altera.com,
	adrian.ho.yin.ng@altera.com
Subject: [PATCH v1 0/2] firmware: socfpga-fcs: expose Altera FCS chip ID and JTAG IDCODE
Date: Tue, 22 Dec 2026 03:26:52 -0800
Message-Id: <20261222112654.3981696-1-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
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
X-MS-Office365-Filtering-Correlation-Id: cb2d2064-133c-4118-072b-08df601e7d13
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|55112099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	wuxvh+ApQ1eIdVO7loNT8lQkfYon/PcUFxJIl7NN2DuaC+fJldIhSoWk3SrVN2YJKFyJpBfUKelGVmCImN/C0PGVXM7I3uCU/Qd9vGaxHwn67wQzFl8ygb4QedsoG0SnXIBdWth8uqi+uXNjpuYW02NzDnpnZlsdvf7rbVydd5AKeTIy7NAnHxZOgrN/2zKw4G5miHGf4TF4rlRLgd1L0zBC8QuT4x74h9QnPbC2DNWsF8H59bI014xRXAVjKI0MC/KWTnWcudpPn/9unVqdAV38RUmkA2XkKzujwiBFimzO2VUVNlpY1BFWecnz+tSsmSPHrZ5ffpzgRqObik0uVJw/HanqlmGwWn8jZaZ5bBS2yRISt6Wb/zUVS4tW8H07nnebAlU3HDm0PRqnU+hEl+UPRQbG/JqtnPtP1FA941c4fXd8U46irZ6I2METAn5EOasmAnrOcHqQ3G3LAO0h84C25qik+sJu33FBBKNTXfhu+IQAaDkd01r3umoRPgWpGWco7LunFjwbjlHuHaAA7YCH6nNcoXQvgwYOcGF5regycsQr3bx4fyM2jyga8ucwzQOcJDohPUfnemLfelx6414Xbi4KypHHsreqy51CaQFVlOd9pi90f3N40t1X4AxHzHoy0MwBPTwX98ydwg3ZbnnsedVgZzZ8oLEgP6WJ9Tc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(55112099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BlsGkJWTVJ+fKrFilPHy+ma3NYsuvGNW4mZzEKxS/hF4SaLXW7Wu2eCeOih0?=
 =?us-ascii?Q?jZckBaQqLxy1C6Mkj9vCKDTovK9VPkSW2YuXpg1MDvvxhVl6alu0WaSjP6bu?=
 =?us-ascii?Q?Ym6wrUF6T4MSc+slfvE+m+aYheTYsJ7L/R/TxHd5ruywOSGnFV7MANEtWQ1v?=
 =?us-ascii?Q?4qItGHXqoqzALxOM67/DAOxKtirlyQw0vUQ6VYq8HZtU3RYDkEsEHIhJM4Aa?=
 =?us-ascii?Q?DK1dOUPBj2DNkKbXPJ06sfePwSGg9jDpZXFg0CCuWeB+XKqKHlqzTnGLcyuc?=
 =?us-ascii?Q?GlEwclDk3GmUOcGchltVg77KyxdW1pw9hBhx1UEuOKVu1r7BVH4/R2yx7H+3?=
 =?us-ascii?Q?MWLUGUEfRXeDELf3k9027dz4v5Dmhzs5rphdTXQtvYitrZaXj1eIAfHisMch?=
 =?us-ascii?Q?kjHFlQVOiqKmetqbYr5JjhtxVliSfWDoRp+S/fi2eVRzei6EFHNwYk7n4hNE?=
 =?us-ascii?Q?1ChP7wk1kuDhY2UQ7dP+sBvZGUSeEYw6tESTmF7/00fJv8BHxiqwNzc8qT9N?=
 =?us-ascii?Q?H8EaRTT5kXImFilvGn6PmtJ9LyjCSa/Bkbe5NAIYPMzoc5KWvFhGlkJ4mEeJ?=
 =?us-ascii?Q?h4fVGSZXNAfRdKa4nHBJF1Y/S/I94TyzmpFXP+FlsbGchcgqDAr+SsFqhZnK?=
 =?us-ascii?Q?0CyFlFa5IhM085YWySZCHPnk+vv7cqPvBckDxnOviCP4KTHmvl+PDz27SHaE?=
 =?us-ascii?Q?qe5c5a7fAym6tbnM/77D/9HsvyYl+MI8F5SUEg7RwgBXwIrczLepeJKvNcme?=
 =?us-ascii?Q?o5Yu+LeQZiR7J2+NW68h6RtLul3GqQ7aOYLwkOm6DVIE/D2XO71kcpAIEzZd?=
 =?us-ascii?Q?7pabxZ1W5u21kpBwfQThQuVForkEbD0+oeEG39fS2pVOxvPVU9a0+/zPFJwV?=
 =?us-ascii?Q?Cujvlbv75MuRPBSXUNFYVgsXXw3dYSv24i18WpVLZshoIzLGBae5/QYmgQDT?=
 =?us-ascii?Q?amYm+7iJ0j2mv+h0BzgcaFkdP+X5ErtfA7tbczcHpf6Y/KOcaqU2wVJ/upgS?=
 =?us-ascii?Q?MRVy73JjXB4KDPdtrMdR3oFp3jNyFk6NzxLLW2s8aDrs5pO7qdpJaXPzn3GM?=
 =?us-ascii?Q?CYVrQOdbddUrvytWRfOfbY+Wmg+p7ZfQml5jdTrHTQ4YWVU0zbmvb6gOY9Rd?=
 =?us-ascii?Q?eT4DM7A1ItVg18+0E1ml2RnbCgtgdfrItIyqeojpaCNdY6s09pmcUXET5Tkg?=
 =?us-ascii?Q?4UnDLwy9qFENkVchpXjZ9Kc2B+szjYQ0QZhOZ3GbdfCjRhPRELmcjzjh6lDK?=
 =?us-ascii?Q?qtkbruqAl3aCCxMb8jrZyKRTFV+hI071DdCukLCeH9L6Toe0VwSDivfjdXfH?=
 =?us-ascii?Q?Sv+gWg1TiKP9ocrcAPxUjp34bNmlmFlApKzjLxRYo8X/Qo3Ht5223Szwfr9K?=
 =?us-ascii?Q?KPqcc48zePbcKsZDK5j+Jr3guazfe/gusfn+hR4OYa0xo/1/lH+XF7ceJ6KL?=
 =?us-ascii?Q?gIQUg/FEi+7zM/rnINbSt8Ua/ygJ3eeaNrGuWhaRHrjm2GGPWIJyK6PXYAmm?=
 =?us-ascii?Q?OoUi01dXi0McSuBRl/Njn+LTeSl//htPjGXg7G2iTNref5VKbFI6uYAEQzxZ?=
 =?us-ascii?Q?7xD7UMzPVD9/nixQoOmTnEzKo1X8c9MjDj2myH2NS8CaEO7qg/LKfV4VXGyh?=
 =?us-ascii?Q?QZ+Yy6ekBMlk3gYsf2suzfahB7dfng5+hPn6W5YZgr+dFGgQsG04hIuoeKQe?=
 =?us-ascii?Q?QLXLEzjGeiDZ+yfYN6UB49erIKF2u3kq9I0Tzb59b1GGGW/i3lr/JuiuhcLW?=
 =?us-ascii?Q?vMWGnXqpVycoWqmqS9hGBv+u+SCfNSs=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb2d2064-133c-4118-072b-08df601e7d13
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:26:57.4611
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gW9DVzU9/vVGpN7bn/lNx3B1CNFklfZ0nSxEysU0G1NCMZiu3Kt8eBTDzL7UTqvFyeeqYip2K5UN33GlrT+iunoCxOBHHOYMyj7CfVKQvaA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7367

From: Hang Suan Wang <hang.suan.wang@altera.com>

This series exposes the Agilex 5 chip ID and JTAG IDCODE to userspace
through the SoCFPGA FCS driver.

The Secure Device Manager (SDM) can report both values over the SIP SMC
mailbox, but the stratix10-svc service layer has no commands to request
them, and the FCS driver provides no way for userspace to read them.

Patch 1 adds the service-layer support: the FCS client commands
COMMAND_FCS_GET_CHIP_ID and COMMAND_FCS_GET_IDCODE, the matching
asynchronous SIP SMC function IDs, and the code to return the results
(one register for the 32-bit JTAG IDCODE, two registers for the 64-bit
chip ID).

Patch 2 uses those commands in the FCS driver. Both values are queried
once at probe time and cached for the lifetime of the device. They are
exposed as the root-only, read-only sysfs attributes:

	/sys/devices/platform/stratix10-fcs.0/chip_id
	/sys/devices/platform/stratix10-fcs.0/jtag_idcode

chip_id is printed as "0x" followed by 16 hexadecimal digits, and
jtag_idcode as "0x" followed by 8 hexadecimal digits. A failed probe-time
query is non-fatal; reading the corresponding attribute returns -ENODATA.


Testing:
Built for arm64 (defconfig + CONFIG_ALTERA_SOCFPGA_FCS=m).
Tested on an Agilex 5 SoC FPGA board

root@testsocfpga# ./fcs_client --get_chipid
device chipID[low] =0x47ed7d2a,
       chipID[high]=0x5380a3ca
root@testsocfpga# ./fcs_client --get_jtag_id
JTAG ID: 0x4364f0dd

---
Hang Suan Wang (2):
  firmware: stratix10-svc: add FCS chip ID and JTAG IDCODE commands
  firmware: socfpga-fcs: add chip_id and jtag_idcode sysfs attributes

 .../sysfs-devices-platform-stratix10-fcs      |  23 ++++
 drivers/firmware/socfpga-fcs-core.c           | 102 ++++++++++++++++++
 drivers/firmware/socfpga-fcs.c                |  48 +++++++++
 drivers/firmware/stratix10-svc.c              |   8 ++
 include/linux/firmware/intel/socfpga-fcs.h    |  11 ++
 include/linux/firmware/intel/stratix10-smc.h  |  36 +++++++
 .../firmware/intel/stratix10-svc-client.h     |   9 ++
 7 files changed, 237 insertions(+)


base-commit: 749f026d9275448157e858a418a2662154346b99
-- 
2.47.3

