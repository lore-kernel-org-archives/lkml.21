Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797938824;
	b=IilyIc3df8+0x0FPQa7BcJ6N0Hc8nlVbLgTlhX5Fuwa2QxAZQ2o6G3sebfilhuZXHaBr
	 Gc23fTM+TwNQBWzT3eqtoy7YdPktX6Qt2gz6Npge2Wj1hkte9vFiUA4CGMccyT1XOXmi9
	 7noB8i67HaSet7182hNZ1XpsLN70nrXnylSMXwMtXmqkAJcq17/GDjvNlyaw+bk/UUaZW
	 ZHYfP8u/0JX1zdwNyACBV1mrYxIeyZuz73Hkn3KNIxQvVkmr0vxw7142NVFMPsGL8aXRS
	 CFYRJ+uHqtuXc5x4jCgs2CSc+LQJzmgOmiXYAa0jSGl0Qby5XwI3oofm5PDXS73o5kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938824;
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
	bh=M77BESvoS7RKiCLXdHxREA4IbsheO02rGp/ZfMYKW/w=;
	b=c2CTl8AhV7YT9O3B4y6nKNUKyCIRuZsJJz5HuRu5Dv4f85z7GBgsxBt671X54KIpJP6P
	 6e2mp6pR/iEpLQXPqWI+GGBi7mKMwwW1zfR8kXeXP0wOMUVQwKhnhkZ5om/78l+TG4dd+
	 ez12sEy7dZEOgVOBRzO6r4dgHGxa5HL+FgGCOoXrSgfCnp7GMuoGnwFkmEGCIiY4yt6+L
	 tc/j8DQRKbhnKLAIV6bO/OGlWTtjYUz5qBuyT+2tTgL9s3Dzm7WmSVVPs/AfB26zDaddH
	 mlSLTNLtGx6xqn9WvUkLTHqI6XOcc5/Luan5z7qQV7D03BYzw9g7wmsmsLFQImlBdcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HFW5wzH+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.66
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012066.outbound.protection.outlook.com [40.93.195.66])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3D1606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HFW5wzH+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NYZEwpWjPvMIpI09LMYAxX4Yk+uzk9ySlGgwRhoIcjJnfe+LMLK7WoOoNoAzBDfYJcqS25sJ1pbZGUT6My77ZV0CbC2/+j3xkB3aei+gARV8DIG6tdxITGsJ0BZWdcQPhKYBCsyzPlTsURvLQb6RJtfxPg0xwAT17UYexpbJnWMvx+37HocBOtaJKvy+BCOo2Vwr8WIYRYdR1DfSGVsWFaC6d/bIbh3WWLrN+Im9C/MsELKexWX0qIq/y1vM5EHEqxS5jweqQo3+zTg/TIMHhGj3N1XOQ3ELO32fOBTWj25qaN8qFoXeFmBi6aSlcvTG96m/AVXnNpRwovwAQ+Az2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M77BESvoS7RKiCLXdHxREA4IbsheO02rGp/ZfMYKW/w=;
 b=Ls0Qes/lrcLwBGLmZJggkvcz4e78GVJSYD5kBCu9PpT58GWApHLqVrlz3wXl/bNB3rDB80+6Q1yc2p2JmdSM20MKsESYsV0FQd2NgL2BhZgy7Fd+Dun2SHrUV/8CU6yqQQdaefP2kQ9Ak38Ii1YF4uQsbGuUxZ48TGOV6tlMxto5mCUjZmPyH5Twt70iuiafBqVkgkmbu4y8bXWmlrztI1WCraB9CDy2On6AWyYp6FUYNJCQPIZGbvBFMkc+GCGljyfD9m1e8a2FntRt9cmBrFf4BE4TaMrSGBMQmp2CYaICHKRS7ur3i4G3ZxldZjC7i9gXaKFGTYr35y7QG11h4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M77BESvoS7RKiCLXdHxREA4IbsheO02rGp/ZfMYKW/w=;
 b=HFW5wzH+g3CMpDSXB1U76OwdutSGiVbROQDQISeMDdlYBE6C5+YEvRUu6uu3IrzfSLgB/O3WowKedPMhHpXD6Jem+HtXERkYo+Ai3zDyy544ZGfEI1eTPuSSAOCxgcbChuwt0DgYCUZcGoF3YlGpMf1gXygQw014Rej8MxxiPTMl0URzN0n8cNDSZE/mgpG+1SDENbdkiCxbzHA+/Ag6hpq1+VtnYcxJZCEWi/0mXBLZzGVLZSJuDMMTN5BxZtr5RIChqcHux+hj+D6m1uVtUoiLKdPNbh+5UVTxS6IuxrGg3Af4ASmskJZe1HgiYVOSmgXxRa6N728oXydlI3L0Ow==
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
Subject: [PATCH v1 1/2] firmware: stratix10-svc: add FCS chip ID and JTAG IDCODE commands
Date: Tue, 22 Dec 2026 03:26:53 -0800
Message-Id: <20261222112654.3981696-2-hang.suan.wang@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 089d03d8-aa45-4913-4998-08df601e7d76
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|55112099003|261026121527099003|10067099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	dDGWY9PLRkvC122uiXFQc3ZPSr0Riuh5flmBrALNpYzdaMveCo9Bw1Uo7sgeSzHaMySq+XhnnJyQ4Lb7LemH//UmRMGeDaKz+nSLSDggEOUvs7feadtouzT0UN57Kih5xyLzP62HNiE8S+5w0TS7zXUCaZAJw4PROi/q4f0o4wqpx3jZ8nmnsRkAzVf69/EI2sYIUlTPl+yghHTLh+GmVv6Hdkf1tiOSW07w6qkU9AQB3GFAPNoYiOexcrX/8oTRYG1R0YL+xn1vOnhOmmvhOedgtrr1qYJ5GXJeIOLGGrhZWnRa1n7SKgGfui38GpBEJTHzY3EFi7I3cuN7HYcLH/5dpHqsYWg4wcGETUtHmAqIncEqS8xU598pkKJztA9QorXuwl5CZ+ph44KhHaXmnJK7Kf1KrkXG+4s2Tn5DeqFtRqEBv9iU1EtTiBmY4yqGFT4JOaSnC2UjbVvDyHd7+2Hx9kojccmUyXW6ok8iyyWLCVd1eok+p15jtVS66AxWWszUtJQ+dNKT3GI7DC+Safu8ZpmepneQvJIdntMeLXbC+Fv2UJ1Ju9/dbcU8eDBYt2Tv0zkGMY6uDHImSQrhstDEIVhEwByoWESSVkIdADA7cXYUlIuX0VKYKY37/BF6aoG3W1MjIkTlCyYqLlq3e2u3CmOR/GAF/fGE7KQ3TeU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(55112099003)(261026121527099003)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9JH7RoSE2cb/RXumwg1qLgQ+YUPsnqJ9I6al4HD+G/qSi01NsVYxr79LeVC+?=
 =?us-ascii?Q?IPMiceLK5IQ+KgBwe4/pky+C0YxV4mCXbOtKigrgp61z3Xjy1UTjFFYyidbB?=
 =?us-ascii?Q?gignUVpRkmB6yeF8p2kY1sNXRKw7G1VdSHEz100dHZYnmZ9r1QZYlYMuRN1e?=
 =?us-ascii?Q?2wUrJNnKZB3XmZ9Vv4fOh9CS4gm4/1HcYn14S7INQyq4Sbatvhujvok98VHz?=
 =?us-ascii?Q?MC0gnlM6YsYljsZmNC9MMX4CrBfQEMu6vNVLPqTh92HbCIPiDAfWPxkGGXWV?=
 =?us-ascii?Q?KGd4bPIhflxGfB/Ii9hCwcJDpCuP9JpI/3nVwt3WGxbQoA9HJgh9nqm8rABp?=
 =?us-ascii?Q?dp+f+BwB5W/es+zRndsxyMcTx/XVj2TkPi/dlJ3lbz5ZqhdmKsuKYLvd+xDO?=
 =?us-ascii?Q?X4dAPa83gpsidRKAnwGRi0jBC4dwac2sipIPXhhYi5kFxpkEF4mbFOR1TbQi?=
 =?us-ascii?Q?SJjRnydaqMQgOuiAd/tKyczarTpNWOEdgzCDrHg2HmZYHL2HTrQr1MzAm6sc?=
 =?us-ascii?Q?9Nx+daNjH8tbEpRBNa/nsMvaf9NjCOHBuzn1RkJe+b5iI4WVZ+TnPMwz3efA?=
 =?us-ascii?Q?gx2zH1U2V2jFIk3dnze/sSqB36MxbOqO0EqiJMoVADl8TdgOft/P6XYWT7Gx?=
 =?us-ascii?Q?vpZEWhJzaHeF9hpWW/rIlBW/P6ADgBMErZ8uchvn3RJ+Fyf3GEw0ziI+OAmO?=
 =?us-ascii?Q?KSEGuDsmGWoqu3jb1lY8kKeVvmoAL4KqH/a+RJz212tJn8/vqrBXu2JTmdeq?=
 =?us-ascii?Q?/iAge8EXhgrCyXlDMPNmAFUS2jlmt1luNX0d0TP5OdbqH9tNWmBSe4BAHbND?=
 =?us-ascii?Q?zcIhia0vrsuJRbHUhgzP3H/JF3ZwsuRCendtPTewH1cQ7HTNjsHw/SDl5ljF?=
 =?us-ascii?Q?u42ag74i7ATYN8tVNuDpXSw5BNhZod0h4ULc5iW61SKL2GYND2Tkprmjau2H?=
 =?us-ascii?Q?v0ETQPAOl6ZYX/XdFsGCJmSzubM06p+ROrpgPiAWRCbKOBle8SSvy59Ehv77?=
 =?us-ascii?Q?PM4XDLZsLRfgGkuxB5PdaxsbNYHZnwUBY0gd2uffNJ9/9qglZftEQlusUQqq?=
 =?us-ascii?Q?QRn1yUv3o/6wqVQlV9qlfJtltB0D0P22KzOVmp3UETpMXydHVbLO59HejuqG?=
 =?us-ascii?Q?o1RffqjzXeNCq45DYxcvkzI3DmpwoeY2htkBP20R7O84GP0IHgmA93jEexPZ?=
 =?us-ascii?Q?foml3EQygrpljyWk8gQ+/qd063KljbS98r6K+tzLZ3Q6X28cuKIKGBrjmgKd?=
 =?us-ascii?Q?eoxZNGGBQOKJlugsGzDUJe2KcsMTVRN9FSqpVl0/v0wSiwaX1XSuxYi+doQl?=
 =?us-ascii?Q?1b7HiJvxrzo/Hc+JZCd3Nzy/MEmnd0VfYwT3iwDC6yJ2XzuegXV9cCcK4mOT?=
 =?us-ascii?Q?ZogXHOY2uxJCzz9oa3bcrtCxz/hnCW0EA4bKI7TkTACsOk2GO1/Q3EhuNSTS?=
 =?us-ascii?Q?nqMafIVwoFnH9i/oLo6bSv+4SlN9EvZPm81Q5fSwx71vtKDImFJ3/S1ja75P?=
 =?us-ascii?Q?ZZ88WjkKCtwqKfn/MU/ipLTY/wkSVaWHpqHHue4BpaNK2LNt+MzHWlsPDNIN?=
 =?us-ascii?Q?YyijFzMEe25/jK715ClGTozGwr8jbHNKO6v9qzxNOloXaxJ+IEpaZ9lig/2G?=
 =?us-ascii?Q?d7D7jZQfstRFzeO6yXFwe55wvtyO7P9Imy0p+OoR5CmVxlMBpsgNG54gyxuv?=
 =?us-ascii?Q?IG35LGDs0o81iwr90CguAz1jbmr9o8Mk+8k+ivAlvjOg22OE5jnJjXA6tl4a?=
 =?us-ascii?Q?kLrV4p9HjA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 089d03d8-aa45-4913-4998-08df601e7d76
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:26:58.0958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6J+5Sj0oS90tZPDbiEwpScy+XdX1/vtC6q4g76cAjDJFPmVR4WpDaU9YKEcs9je9KVCeaHCSAbIpV9uQp1MjtuVUKktdXM/8rU3lBUS7Ut0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7367

From: Hang Suan Wang <hang.suan.wang@altera.com>

The Agilex 5 Secure Device Manager (SDM) can report the device chip
ID and JTAG IDCODE over the SIP SMC mailbox, but the service layer
has no command to request them yet.

Add support for an in-kernel FCS client to use them:

  - add the client command codes COMMAND_FCS_GET_CHIP_ID and
    COMMAND_FCS_GET_IDCODE (both asynchronous);

  - add the matching asynchronous SIP SMC function IDs
    INTEL_SIP_SMC_ASYNC_FCS_CHIP_ID and
    INTEL_SIP_SMC_ASYNC_GET_IDCODE, with their register-usage
    documentation;

  - return the results from the async response: one register for
    the JTAG IDCODE and two registers for the 64-bit chip ID.

This is a prerequisite for the SoCFPGA FCS driver to query the
chip ID and JTAG IDCODE from the SDM.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 drivers/firmware/stratix10-svc.c              |  8 +++++
 include/linux/firmware/intel/stratix10-smc.h  | 36 +++++++++++++++++++
 .../firmware/intel/stratix10-svc-client.h     |  9 +++++
 3 files changed, 53 insertions(+)

diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
index 74127cd9384b..b029a6a227a0 100644
--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -1661,6 +1661,12 @@ int stratix10_svc_async_send(struct stratix10_svc_chan *chan, void *msg,
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CLOSE_CS_SESSION;
 		args.a2 = p_msg->arg[0];
 		break;
+	case COMMAND_FCS_GET_CHIP_ID:
+		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CHIP_ID;
+		break;
+	case COMMAND_FCS_GET_IDCODE:
+		args.a0 = INTEL_SIP_SMC_ASYNC_GET_IDCODE;
+		break;
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT;
 		args.a2 = p_msg->arg[0];
@@ -1776,8 +1782,10 @@ static int stratix10_svc_async_prepare_response(struct stratix10_svc_chan *chan,
 		break;
 	case COMMAND_FCS_CRYPTO_OPEN_SESSION:
 	case COMMAND_FCS_SDOS_DATA_EXT:
+	case COMMAND_FCS_GET_IDCODE:
 		data->kaddr1 = (void *)&handle->res.a2;
 		break;
+	case COMMAND_FCS_GET_CHIP_ID:
 	case COMMAND_RSU_GET_SPT_TABLE:
 		data->kaddr1 = (void *)&handle->res.a2;
 		data->kaddr2 = (void *)&handle->res.a3;
diff --git a/include/linux/firmware/intel/stratix10-smc.h b/include/linux/firmware/intel/stratix10-smc.h
index fb01116c1cb9..b0b316a8152c 100644
--- a/include/linux/firmware/intel/stratix10-smc.h
+++ b/include/linux/firmware/intel/stratix10-smc.h
@@ -696,6 +696,24 @@ INTEL_SIP_SMC_FAST_CALL_VAL(INTEL_SIP_SMC_FUNCID_FPGA_CONFIG_COMPLETED_WRITE)
 #define INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT \
 	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_CRYPTION_EXT)
 
+/**
+ * Request INTEL_SIP_SMC_ASYNC_FCS_CHIP_ID
+ * Async call to retrieve the chip ID
+ *
+ * Call register usage:
+ * a0 INTEL_SIP_SMC_ASYNC_FCS_CHIP_ID
+ * a1 transaction job id
+ * a2-a17 not used
+ *
+ * Return status:
+ * a0 INTEL_SIP_SMC_STATUS_OK, INTEL_SIP_SMC_STATUS_REJECTED
+ * or INTEL_SIP_SMC_STATUS_BUSY
+ * a1-a17 not used
+ */
+#define INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_CHIP_ID (0x135)
+#define INTEL_SIP_SMC_ASYNC_FCS_CHIP_ID \
+	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_CHIP_ID)
+
 /**
  * Request INTEL_SIP_SMC_ASYNC_FCS_OPEN_CS_SESSION
  * Async call to open and establish a crypto service session with firmware
@@ -809,6 +827,24 @@ INTEL_SIP_SMC_FAST_CALL_VAL(INTEL_SIP_SMC_FUNCID_FPGA_CONFIG_COMPLETED_WRITE)
 #define INTEL_SIP_SMC_ASYNC_POLL_ON_IRQ \
 	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_IRQ_POLL)
 
+/**
+ * Request INTEL_SIP_SMC_ASYNC_GET_IDCODE
+ * Async call to retrieve the JTAG IDCODE
+ *
+ * Call register usage:
+ * a0 INTEL_SIP_SMC_ASYNC_GET_IDCODE
+ * a1 transaction job id
+ * a2-a17 not used
+ *
+ * Return status:
+ * a0 INTEL_SIP_SMC_STATUS_OK, INTEL_SIP_SMC_STATUS_REJECTED
+ * or INTEL_SIP_SMC_STATUS_BUSY
+ * a1-a17 not used
+ */
+#define INTEL_SIP_SMC_ASYNC_FUNC_ID_GET_IDCODE (0xD3)
+#define INTEL_SIP_SMC_ASYNC_GET_IDCODE \
+	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_GET_IDCODE)
+
 /**
  * Request INTEL_SIP_SMC_ASYNC_HWMON_READTEMP
  * Async call to request temperature
diff --git a/include/linux/firmware/intel/stratix10-svc-client.h b/include/linux/firmware/intel/stratix10-svc-client.h
index edd7953d5d08..bc53ed128e80 100644
--- a/include/linux/firmware/intel/stratix10-svc-client.h
+++ b/include/linux/firmware/intel/stratix10-svc-client.h
@@ -168,6 +168,12 @@ struct stratix10_svc_chan;
  * @COMMAND_HWMON_READVOLT: query the voltage from the hardware monitor,
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
+ * @COMMAND_FCS_GET_CHIP_ID: get the device's chip ID, return status is
+ * SVC_STATUS_OK or SVC_STATUS_ERROR
+ *
+ * @COMMAND_FCS_GET_IDCODE: get the device's JTAG IDCODE, return status is
+ * SVC_STATUS_OK or SVC_STATUS_ERROR
+ *
  * @COMMAND_SMC_ATF_BUILD_VER: Non-mailbox SMC ATF Build Version,
  * return status is SVC_STATUS_OK
  *
@@ -211,6 +217,9 @@ enum stratix10_svc_command_code {
 	/* for HWMON */
 	COMMAND_HWMON_READTEMP,
 	COMMAND_HWMON_READVOLT,
+	/* for device identification */
+	COMMAND_FCS_GET_CHIP_ID,
+	COMMAND_FCS_GET_IDCODE,
 	COMMAND_SMC_ATF_BUILD_VER
 };
 
-- 
2.47.3

