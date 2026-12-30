Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.76
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640217;
	b=Vf18Rq/iHz3M/M92twWwAlZzgZO+kTyJT+Z7D0lIWcjgzUCBZ+r4UOEXC5GJVmpmyJiP
	 Hp8atwbwt6zePLPf24qgSOGYpQggWBZP+g0FGAENzPK6GSRCbbZ6g+Y4Fhrza9afdGJXp
	 4gBJJmEjSNFoiSsEshUvcLPjXMaDdVYfcvalosWV4r8qZHmIpCBmrEKIpgrbcY9+7SJE8
	 A79jIMwlBgwQq3IMjJ7h2r0k+9U1DQzeDliTjxuPfy3k/pbEh/yG98Se6H2rw5FCyB/6Z
	 HQ/egHN5g8TPdu7AylYPlBgVGytNctwD0opv1vnrRwt/44a31+b196rY+0zzmPeUXNQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640217;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Date:Subject:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-CLOUD-SEC-AV-Info:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7LthQxmhoMQzanJUkeKG5H5tftCgb/3UVMxudfj/jQ0=;
	b=U5ZJ4zwCUkMLfy2k4kAG+NMt0FtLeSvz1VTnJcYHy7RApfOJ4j892Hfx/tcdSEqKEU02
	 yaeHvK0r6Ohq8JA6Or6JtwEEpOmOKnBpoVMBtU9Guo1KyAGb5bAUiLMNIdp/AFIR91GrH
	 utL9g+fNcl8JgFRBsNufzjfmRBi0CCXU0V9djNLdE4nw0jjv6XCL3MtMeWH+MhwsRicLY
	 oymTVcWgMFFk3yM/yYkLSeQdziGmKm18YKA5YwOka6ZK3e7uEnH7aEUybn8HDoK46l9Jd
	 Vpj2vXGrjn3VhvzqM8+vNCu0/BpCdYVmvnSoqUdC01Z8usor0M9wwDh8G7uOo1K25xA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=N1hpFE07;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=N1hpFE07;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.76
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021076.outbound.protection.outlook.com [52.101.65.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEED0606A6BE;
	Wed, 30 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEED0606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=N1hpFE07;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=N1hpFE07
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=WW2Wf66lLPMCbHkQq7R70LZ/FtC8Inq4yjTIyxaBMYFqja8DTf2jiHEl0k6lJ5daUgWdh9UwcWWqgU75MXHMJhX91vUosrnGczw3WXSAElLNC+CFdau/qs6nwv5TLHP4c3uXFjlOn4rzSZALQNrqaLwr4oiTN0a2uHuXrJUtHsh74qiuanG2q7g5TkT8dSSURhKmyP4S+jYOw1RNeb9zVkKNQbM2259D6UE7UDFGfxqtTfDKr/lANe/QwZDGS84X+Lj8Y+Y2iwVIQh97R9NYCrALWdxCHouaLyYqZ+j6fWz/98SYpoKCgV83L06d3FBsRWo9wxlcLL/6JsYwflc4yg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LthQxmhoMQzanJUkeKG5H5tftCgb/3UVMxudfj/jQ0=;
 b=gb23YKRiRgqysvMnaKyhs6NtnI4P4pMGkglWz8kBK8YPMKty0xRKDOxKGBKQH6Yo8eXEyp8oDpe2jsa7eD1Ic5DG1EITf1BYI7MN9xahlc0V0qQpRhwVh8yHh0NYm+ab7UAorNDbORbjB+eGgEm7Jnhac/jyXK2+1MtApBVabB1WGXICUDml12BiAIekAM27Y9AhRG8FMWT+ThJn+w9ZGGEqKTVuEg2y9rPvTUJ51mPyjWzQ5T5ZA1+8RMZMD3NAgPn01Vb9ICg/5yisxSGaysfehXTtun0bwKEWQEM6mEcaGF8X/m6BFQgMgBehvMzTsPS+9fhxszJzEZ/aQiMvbg==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7LthQxmhoMQzanJUkeKG5H5tftCgb/3UVMxudfj/jQ0=;
 b=N1hpFE07GjOSTtXitcm/u0+cFIENfp4bPLG6QTy3cXwZ6D+JjTMQ5455CTIcS2ISJx4mWjGcv1RUQuXqqaOxqK4ctEMEacDj+QyCRzqb2plD6gZnT3TDVSAgm2oJ0x1vxNS4d3XNMoCh5xWGwHGEtLsJL0yIUhFq4zJ/ejB79xDCntwPW//PQQ+t0xjUZNZpQ3qnOaAre3rSHhcPQBZhSySZLLG/4UR3nkdtW5jMdT/T2cfp3/eJh6qUyN+UU4E1Wwvkkt8vEjgWy/l592yTLvWx8zy2wqr5xdn/Vk5OsQDZkNOoGFuKscVZyC+DKucvklWVb3bOhA8i8zfODHRsZg==
Received: from PAZP264CA0153.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::8)
 by PAXPR04MB8374.eurprd04.prod.outlook.com (2603:10a6:102:1bd::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:51 +0000
Received: from MI3PEPF00008554.eurprd05.prod.outlook.com
 (2603:10a6:102:1f9:cafe::ab) by PAZP264CA0153.outlook.office365.com
 (2603:10a6:102:1f9::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008554.mail.protection.outlook.com (10.167.240.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:49 +0000
Received: from emails-8711567-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-239.eu-west-1.compute.internal [10.20.6.239])
	by mta-outgoing-dlp-662-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 326B0804D4;
	Wed, 30 Dec 2026 14:16:49 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640209;
 b=ogk5eDgzi3Icp95YjuKlGqYy3hPOKi1M9l9JwkXyYcX7qIZZWbhSsvvVckHEWWD9qVdPr
 TFaFfno1ICoHwnTXZ/oOoc9pldITx+/D8/CsDfZnapoiFEY274VyFDTEMdAirYE3SJ1jtiR
 r71Lbl8k7ef2QWGbEZkEYtGzgJaZXmE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640209; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=7LthQxmhoMQzanJUkeKG5H5tftCgb/3UVMxudfj/jQ0=;
 b=E0awsoHtoDHXyUDSuPVXCUJZ0kwjPW2ozJhG1e0S9ptzL/SbQbBbAVfxlk3w+sNhwaDoh
 We8d8H9bbwsji9mgYeVaJnA6RVTI2nSYVLV236zOYC4xwX42K+5HJHvUrzBZCy/T9oU8NkU
 JprXzAzqGIvzT2zYB1fQOakoDLlXdaU=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7LthQxmhoMQzanJUkeKG5H5tftCgb/3UVMxudfj/jQ0=;
 b=N1hpFE07GjOSTtXitcm/u0+cFIENfp4bPLG6QTy3cXwZ6D+JjTMQ5455CTIcS2ISJx4mWjGcv1RUQuXqqaOxqK4ctEMEacDj+QyCRzqb2plD6gZnT3TDVSAgm2oJ0x1vxNS4d3XNMoCh5xWGwHGEtLsJL0yIUhFq4zJ/ejB79xDCntwPW//PQQ+t0xjUZNZpQ3qnOaAre3rSHhcPQBZhSySZLLG/4UR3nkdtW5jMdT/T2cfp3/eJh6qUyN+UU4E1Wwvkkt8vEjgWy/l592yTLvWx8zy2wqr5xdn/Vk5OsQDZkNOoGFuKscVZyC+DKucvklWVb3bOhA8i8zfODHRsZg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AS8PR04MB8037.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:36 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:36 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:32 +0100
Subject: [PATCH net v3 08/11] dpaa2-switch: Connect to the current endpoint
 on an endpoint change
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-8-fca80faac3cb@solid-run.com>
References: <20261230-dpaa2-crashes-v3-0-fca80faac3cb@solid-run.com>
In-Reply-To: <20261230-dpaa2-crashes-v3-0-fca80faac3cb@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>, 
 Robert-Ionut Alexa <robert-ionut.alexa@nxp.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Razvan Stefanescu <razvan.stefanescu@nxp.com>, 
 Bogdan Hamciuc <bogdan.hamciuc@nxp.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, linux-kernel@vger.kernel.org, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR2P281CA0026.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::13) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MMZPR04MB400504:EE_|AS8PR04MB8037:EE_|MI3PEPF00008554:EE_|PAXPR04MB8374:EE_
client-request-id: 4e8df23e-bb8c-48ee-a81a-2e28a95b7555
request-id: 1eb3ec22-fc05-44ae-06c3-08df667f8380
X-MS-Office365-Filtering-Correlation-Id: b4813bba-a629-4b71-58b8-08df667f8b7f
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|52116014|10070799003|7416014|261223233116899003|1800799024|366016|23010399003|5023799004|56012099006|18002099003|22082099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|921020|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 SYPF4AcKLccXWfrE1PciM78EfLi9UITpMLP4b6SNPSKzOyrBuTnctcWSlrBbXQPf35DaFTAxPjy5FQzuarLpBZddR1RAPfIIomoJojun4NX8mL0yU8d8iW6f18ZIBiUM31EBDxmSMuO2LJVHjKwAIux282+IQ1JzQNMosognRovQmYrVpWkkozzIo0CR2jC5QsEh2avZLUx70hlHckYDmu5Y4LiuUX8sY9Sy1MFaVYiKQ2Lb6hmus1sBYYmKNYGa0H3uOYNzzWpp6G3RUG2CcOqm0QeCz44rcVSNVR++i3R7NOLalX/TfWLb52EUoojeELMsgsA0UpZCWcZ2ZFvwf/updeonJRhrfb6Z4trO0G0Q9BDk4RgZ8hKAwmPAELTSAsQ1n6FIC7NPnRWAXqoTtc87IwMsV7stkuUVa0MgsaJOXtIrfKp69IDOggGJtvnZ7Rat1b4j1r7GLi0iSyBLM+b/Ba03ZeCgNC5038TH7LrIji196UvFezBk6aSDlKkbq0UqCZN5DJ0FtojryaQJxtSIZKGJCt3eTmfBSe81y4wJt8OdJdqXgvuAxFlaNbKekC92CuJr8twZUcw96YDAPPYPCjzwpoVwE2crs75/QaEozSBq3MxrowpyIf1zL2mxfZoM5oyrJAcEY6Jm8qWzFrIReXsnW4vaqqTUq9gYfLIeAFbd+WRt2uDnj5TuPoKxWk6nQ/HSe2kFx5gV0RQX/g==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(10070799003)(7416014)(261223233116899003)(1800799024)(366016)(23010399003)(5023799004)(56012099006)(18002099003)(22082099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 CZhE3P020gj09wmTgCxmnz48noVOP+49MUUOLy1Yo4Bj+EurRiLMYZw5QTGUNIhzhOs4uoaDJS9aXTetASVvP+Vvook/u/PidTRdz7tEzc1XBMcMGAmyrjJoXJIm9+Fskzv85I6LIsMdOvXVqu2Z+8DNdVhB6eft72vFzc0B6XLMqjj2Os39TMd0FxKCn37T5FM9ns4zOivyjRuV3c0ikWfUFnhrqF/E2sSxIJTnX3Q3/Z6ZxbtLyTFDNEIMbWjJKpApdPnpfaDIEPiUNAdLq+rzbJr8RgudwvgdfoaU5oVCss/lCTSzvIFLleNtVC+PmMDI9p6U0JZqIA+2u8GA8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8037
X-CLOUD-SEC-AV-UUID: 0ccf30a66eb944e7bd7e3e553dcbc76d:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h5W/XVGmmyh7/So+fC9WYxs8jWXpMRWkBSkXQy/T8384m4CNJ7VVd9ybRT1rz/CqEHb0hWb549nK1nZgGhptWm3rTkghI+SpBB5SrveAnXzEXC3ERc243uOS/ouAyif1mEp2IMJiDPALdUk2mZlxPNTmwwiw6RVIkrAlUreRCiVVCOnQcOeTwtaC9/t9JbePjkPNYCei5qklAJCENQSbDSLQ7H5KxDDNzdEHzer32d7yA1iHb3+ncxoExD2OpUAe/NASHqEv/qwM30yZT5Amo/EoB7sHKHW2Stsf9QAOu99iHFLsDQkTdS3b1rFuwUeqQYFc4jDQ6Q1jS3sgSFQtOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LthQxmhoMQzanJUkeKG5H5tftCgb/3UVMxudfj/jQ0=;
 b=uSpLuImlWlHdFs8y0xEmMO05jQFXxU9Up9IkMDuuxj+ii2lswwf4+lbiQk+SQmdp36EhYujnZG/v67WR2C3oiD0IO3ekOImFLSsuC/B0OxkgL25joxd7wy6Fy5meDn3yaoDoA9W2BgtLCmJtADaj4JR9eM0c+Iqt08DYYwNQPtqZSE0c+ZbRFCh8QMfZHsEXQ4wFK0vYOc378h308Oaww8TjSxnr3bnpT5l/o3+4hbw2b/u7wv2h8s8A4ytOe/aKswY4TboMCV7TfbHb9/er8doJFsJs0UIalWoQ4e6ekdY34T3BLbVk5qM3GOHjDLYCz5A9xlfaNpnEfGLdwIuXYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008554.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	1eb3ec22-fc05-44ae-06c3-08df667f8380
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|35042699022|7416014|376014|36860700016|14060799003|23010399003|1800799024|5023799004|56012099006|921020|18002099003|22082099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	LxD++IKqEyzf8HoWbd1DgRWC7EvpV8XASUXCL5/UmcqKl/UTHRc1Mi7+2M35wQbSTfxkMFcwnxtOVjNwkPepYGhH/mKB+RemRZCxttNpWophuRojGfIvjIIBLKcb6YnMdqvGeYqGEzwsbinA+ZYVbOY5KKv8ABSo7Vd8SiZt6v0KTSl+phCRam28bm4sUaXYyeH1K3YIl99Zk/GuBAW9prBekExKEFZ+cbwOI3j0Ukkg2TIf8q3aybhWlrTt0g3xSHzakLuJx2fMnkOCyOPBKDnfUd76Pb0xjNC42u492Cf52g0tE0QXg/ADJGei4vJE78QbkEGGFD9rrZANXViqBG9kZKa0Z/nEu80OzRqETTamdtflfQwh5Qmpn9RZfjAuipfOH0xsY/sThKqhxzHIcwmHoTtDsD/pKbWAsMpK3r3QgzpqUcviNmC5ly3lw3d0tXIh6dsMIiuPdMqEZJJrVmygveLbtMvGd0uTkLQ058r172+vYTNoCRrlIvxEpSOdElUdmu2Yn+SMSaxUbL9YcYN+8h4VArPSpoqge6q+DI/Ck7ZT5FI/iBIWvpJkrO+hRtO6s4QiD71r2s72ISGOIAIM5VOwPAKSCEclFrjoxfEtZWgFYozYnUl4ktjXJaHjJtg3mogc/6UVgexm5Sq/H7vK5pj8iidAoXBjQBuTp0UMjNbi3eKOroAsKuLv+xdcpgHbX+eiT3okX0CigQxrUEDipeE3YH22ndqd3wPWI9I8Lfku0HogBxhB4p9t1fhC
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(35042699022)(7416014)(376014)(36860700016)(14060799003)(23010399003)(1800799024)(5023799004)(56012099006)(921020)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jFyAx2Y4zs6U/eYxJX8UonB4SETMq16V9VXjrgTrtnpKchYYF3dn+5OO1N9GA9heNbvoxhVdgd/F52NeF7WJTw4m508oanSgy3VPc+4HOwavHjZcEKOB7l9hsdxT5+B22KAS4uR+yYMaSIbY7YPcBfv0FPXiMqrqtLqcIZrGZOqd8ggf5Pk5HG9lQj2QFAQb+qqnyslaE0JHxHSopIsVtaZP6Uj15eUC1QiMrewP0tjfZvxL4UR3jEnhC9jfp0JiPf3hKyhUy3PVvkTTYf/0xBs3aTWfrxZTB9XzFbqxoj1OoQtmmd/8lsCkblkFHBUU425EoZ/FNYwYidX6o7Jof9YXzlfHxYL8SDYYud9S/wwsVYNkyj3uK6ECQaPsge+mMkcVHeRyiNAcYcOjwEGyb6gywhRCOHZ15j/8FdadK1TH33yhFKgYnw17x46658Fa
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:49.5852
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4813bba-a629-4b71-58b8-08df667f8b7f
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008554.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8374

The "endpoint changed" IRQ handler toggles between connecting and
disconnecting the MAC: with a MAC it disconnects, without one it
connects. This assumes that the handler runs once per change and sees
the endpoint as it was after that change.

When two changes follow each other closely, such as disconnecting a
DPNI peer and connecting a DPMAC, both can be done before the handler
runs for the first one. dpaa2_switch_port_connect_mac() then already
finds the DPMAC and connects to it. The handler for the second change
finds a MAC and disconnects it: the port is left without a MAC while
firmware has it connected to the DPMAC.

Disconnect the MAC if there is one, then connect to the current
endpoint. dpaa2_switch_port_connect_mac() does nothing when the endpoint
is not a DPMAC.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index f43422ab4f7e0..ee9f4638b0605 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1744,7 +1744,6 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 	struct ethsw_port_priv *port_priv;
 	u32 status = 0;
 	int err, if_id;
-	bool had_mac;
 
 	err = dpsw_get_irq_status(ethsw->mc_io, 0, ethsw->dpsw_handle,
 				  DPSW_IRQ_INDEX_IF, &status);
@@ -1768,14 +1767,14 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 		/* We can avoid locking because the "endpoint changed" IRQ
 		 * handler is the only one who changes priv->mac at runtime,
 		 * so we are not racing with anyone.
+		 *
+		 * Disconnect previous MAC, then connect to current endpoint.
 		 */
-		had_mac = !!port_priv->mac;
-		if (had_mac) {
+		if (port_priv->mac) {
 			dpaa2_switch_port_disconnect_mac(port_priv);
 			dpaa2_switch_port_link_state_update(port_priv->netdev);
-		} else {
-			dpaa2_switch_port_connect_mac(port_priv);
 		}
+		dpaa2_switch_port_connect_mac(port_priv);
 	}
 
 out_clear:

-- 
2.53.1

