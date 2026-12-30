Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.112
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640217;
	b=4rB7dcj8b+sX9NpQMh23+3mdTOZwE5nPIC+R1izIxk10p2qVSj0Y5lfqILyx+3QuxOrp
	 KeMt8/P67qlX4S2WVmZ9UqHsl1wrRZ3sco6omaT3p1gmkknEUuRhNvMlfMeN2/XMpVFD8
	 ZEBnn2xWTSBAPM8BowGkIwcJ4e9LUC2gjS/zuRbEkASjG7xwKH8oTz4LfEmQ/Efr+PTzm
	 2c9XZ8CRuN/ymyMumEQSF6lzSl5kT1AwAG10rdHJ59ej0E280a/Oynb3Z2j0aw2UEV5P6
	 0KFo0pOvm6SnjVbEGqg7w8pSEKSGI3Y02th+l7rsfWaN6u6sdt9UKrbjnFDhnBo0djA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640217;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Subject:Date:Message-Id:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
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
	bh=lKP8oiizOC+yZSZGy9C4WBGr6GOpnJ/15iZzO4Pe2sI=;
	b=vR/XwJVPttElYWb3M8VrEH4frmWh3PghR3HAf7a6etPH32EqoOE7WHUcFtHT/SHWI+RR
	 ODghp8oUxGRyyL2vw41b8h2hhr6ZZJl9c/NCD8VaO9782FT4sq7KgmU0q7q6zvSCgT1qP
	 yWNY952qpmFV9A9GOJKqdDXuWo2bD7/sy2fwJ/96IiZl1BHIgu+E4NhacFwsBRYBWFNRt
	 Rm/hpe/EMZz4+yHYLXu/d5p1z9ZYUDHXHlrDmKCSikrVBxN5YaK95AKAEUroqt4vNezwG
	 vQdCkvaBf9N8Lc1ly5/NBcFzbvyYWWGASyDbm/jJyBeI3y5bN00vFkNRPwBD4QfXv5Q==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="V2rtI/Cl";
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="V2rtI/Cl";
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.112
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022112.outbound.protection.outlook.com [52.101.66.112])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B66606A690;
	Wed, 30 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B66606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=V2rtI/Cl;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=V2rtI/Cl
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=XDtny7qFtZ0vb9RK9ck0YCH097V6kJ1fWg58sCJCbyMYlojDFLFvLZZeJaZ0pTJoSpfB07Dkt1799iXYfKzFcG0BL7cXVb0rYQKz4Oj5t2nG3Hk/PWgaPfRrcBX21HXIgGfVXBUlX7BUdojLiNBk9G4pNKK8pTg2E24ZK01RLFj1Hu/sFAwI6JqSWxm4q6Pk4cocNHXG48Q4Oe6LEmCfSA54/p9WmCYxovt0sKIYKlgutHL/5Z1i4hcWmpy3DKEMgdr45eIiyGJ2cNn3cZX7FordGjkNatgdiJpCYgdzbt+Z/7uTpJh2WJP8B/zIEMDmTcdTcEqrHE/fME5wFlG27g==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lKP8oiizOC+yZSZGy9C4WBGr6GOpnJ/15iZzO4Pe2sI=;
 b=yZA+9b/j2D0Pd3dysA+8lLc5wbKDBlt/oU5WGSkewPc2a9XuQMCbUE+VdLzGVJ+gzwg3T/OWSpa7+qYhqd56wrpVYOLos1aTrZXkvW/yrcSIk/BvUebR2GB9YzNvLpXnH0rIitKW9kBV0s5VG+CsW64S0TUMGk0xyDe8wzWkkjWsb1257YZipSzMbkDt1mf9jnSS16SjouATb2X0MdhzaBgNN1uf8qnx4x+YxeXy+jfE4/TqIgHwHSG/2rxUPogLUSbusfaRrE0A9pSzOpxBQVUsfrfHTVh+0bPYj1Lcc+o1Iw7lzUL/hW+b660R72yrOBvTzUMjwmCTYkNzhHeJ7w==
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
 bh=lKP8oiizOC+yZSZGy9C4WBGr6GOpnJ/15iZzO4Pe2sI=;
 b=V2rtI/CldWt9ZXvSsbVIGfO1bKFEfxqE2tNqU9RePQvdj3iNcypoKlM4t0kP6pgnPpI9u2rga97bYpQXnx7IAYyF1cmvFo8W3AyUyc4LIRXXBazTeXcVed41WRmE1C0HUrG1S974HHVALrj1lyuxyv9QCQGk6bXSrTbf0OsUcocufIwcvETaQCHMARbYFXwOoBkWyykOPh++Ut7SMbuXWkSEZwpndHaby5uOLPC0FqWfnnMuIAd9G9bNuKPqXpHBESeB6ICZEvhFQt5jYDurezQQa2rZZKu2p41Wx39nrSFD95vQHm0W8Yo0eTh2lXhjnmvAXFcuPAfVyvvzgSmomg==
Received: from PA7P264CA0081.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:349::6)
 by PAXPR04MB8126.eurprd04.prod.outlook.com (2603:10a6:102:1bc::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:49 +0000
Received: from AM7PEPF00000052.EURPRD83.prod.outlook.com
 (2603:10a6:102:349:cafe::4d) by PA7P264CA0081.outlook.office365.com
 (2603:10a6:102:349::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM7PEPF00000052.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.1
 via Frontend Transport; Wed, 30 Dec 2026 14:16:49 +0000
Received: from emails-8711567-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2D5308049E;
	Wed, 30 Dec 2026 14:16:49 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640209;
 b=WXUYXhYksQ7fmfQesR0PePfgQsk3pzEMvkJtqs5gYpYrUjQ6BhdumwIso5Gmc5RW3MI4E
 NbApmvEzmER/xOBecJDYhNoEemDCe6QTAdkxHJQ50k7Jj1e8umxacuDmZCnpopDbzbGRrVK
 Xf/sz8U8EJzcWXkpla6W7qIBKClSmDk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640209; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=lKP8oiizOC+yZSZGy9C4WBGr6GOpnJ/15iZzO4Pe2sI=;
 b=KVjByds0dtR75IRYiD0CAvsiV/FtLdnaWkbavV1F6VNcSta8yrOA401EENkO8QWi9f61W
 Rbypv9vBI4NVHN3AKExylbEZR/sZsFyy3QoBHDguS/y/n9eiNvM9yW6Qm/Tjxpm1Aux9daL
 DRAhCBFTS+AtfQcKnVN7GSh+MuCr62k=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lKP8oiizOC+yZSZGy9C4WBGr6GOpnJ/15iZzO4Pe2sI=;
 b=V2rtI/CldWt9ZXvSsbVIGfO1bKFEfxqE2tNqU9RePQvdj3iNcypoKlM4t0kP6pgnPpI9u2rga97bYpQXnx7IAYyF1cmvFo8W3AyUyc4LIRXXBazTeXcVed41WRmE1C0HUrG1S974HHVALrj1lyuxyv9QCQGk6bXSrTbf0OsUcocufIwcvETaQCHMARbYFXwOoBkWyykOPh++Ut7SMbuXWkSEZwpndHaby5uOLPC0FqWfnnMuIAd9G9bNuKPqXpHBESeB6ICZEvhFQt5jYDurezQQa2rZZKu2p41Wx39nrSFD95vQHm0W8Yo0eTh2lXhjnmvAXFcuPAfVyvvzgSmomg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GVXPR04MB9994.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:33 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:32 +0000
From: Josua Mayer <josua@solid-run.com>
Subject: [PATCH net v3 00/11] dpaa2: fix IRQ teardown and MAC handling on
 endpoint change
Date: Wed, 30 Dec 2026 15:16:24 +0100
Message-Id: <20261230-dpaa2-crashes-v3-0-fca80faac3cb@solid-run.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADgSNWsC/3XNQQrCMBAF0KvIrI0001iiK+8hLpLM1AY0LUkNS
 undDVlJweWfz7y/QOLoOcF5t0Dk7JMfQwntfgduMOHOwlPJgA12EqUSNBmDwkWTBk5CkuqpQ3t
 yWkP5mSL3/l29KwSe4VaOg0/zGD91I8ta/eGyFI3oWGnWFltr1SWND08ivsLBjc+qZfwRsN0KW
 ARHkqwma9yRt8K6rl8Fhbzo9QAAAA==
X-Change-ID: 20261214-dpaa2-crashes-1d4fd62b9c88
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
 Josua Mayer <josua@solid-run.com>, Sashiko <sashiko-bot@kernel.org>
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
	MMZPR04MB400504:EE_|GVXPR04MB9994:EE_|AM7PEPF00000052:EE_|PAXPR04MB8126:EE_
client-request-id: 0fe4ec9d-ea47-487e-9ba4-a06898ed17d1
request-id: e8b900b9-fcd2-4049-ff85-08df667f8153
X-MS-Office365-Filtering-Correlation-Id: c6bbe033-7cf0-4503-e904-08df667f8b6c
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|261223233116899003|7416014|52116014|376014|366016|23010399003|1800799024|56012099006|6133799003|921020|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 KQkf8W8hBWRDhn9axxysePKZcY8zuSI7HXBfH7/mmXgQPdZccQEdXoSxrdrHwdIaXasVvLkSqEv1mJEWVI8oiekAcfqp8x4DZpbJeMXNuJGhiSqmZd7ZS1iafdUsNFxvjOLsNdnNtz01so+3NigulwRzHxLZ54inUeM9LauTb+e74dqzX2vhndWLDI/ZQfczSUukOasbrh2NuGyy7UONRC4xuDePbZOwjU6tOlpWssZgPpQ8vp9/YpPcagWBJbk8P0LhQUJ4XHXMPMRrqpi7uBgvy2zwErpf8PA8mogMsyWPy1RffRj3El78VLahvbq8chpVfFAAADvBQ50ndHYDV7Nba69VsxsnpOIrlkHL+zA7/XCj4g0otFrpYLh8WbQ9i9BpNoY4EfZ6H78PsxLx7tqY+i2+OVMvxtFOJqIoy1wuCzsDLPZY+8Q1qsWWFjbu/hbKYZ0BzKOvbUaggU/fPUQMdK6bc7O2mbyEgCwAFoqYTJg0fbg2bexdUltUAuydgIYkbIN74z36XB8l0fPj61Tqfo19RqoA6iQDzXr0Ui6t5riMaVgv/hv4oab62b3LeZf9GxVc3gzQOiTcX9XNqryhj9GU/TCr5zjRUTbbU1nutDJnH2nWyM2kA9ey9PiBacqrloUBq0S16wCR2NX+NXCB/czgEmj7zV7bLBagsCg=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(261223233116899003)(7416014)(52116014)(376014)(366016)(23010399003)(1800799024)(56012099006)(6133799003)(921020)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 bIqy+CQTYH9aprSBjCGSbhAvIVXhve/+rG5f/OMZvqjK6mfilH4dVkIzKsIdDoD9UGC8qsV+8Ny7QJJk1hPjuxeEfVujqqtSDVWUeETKqlsxFPv8+EbIA4t+ZRZYoxjJddSFSxMk4lVaoHNujbDrzM5N4Sad3OC1ZKaTzZP1rEDKL8ix7bCE0i4whWbscljYJBwTetxTjUP7K7C2KqaIt3oQYD3S3wFC9qrHANlpo+ahdAbXqgjoJUq7AAGrUv8f6oT2jJ+IFQc+3tgy3GBcE9eQAjB3773Zaa6h6MqbpP/EhgEPUfKJf7SJOQJqgewGRVBvbhLUF826uDCTIYE1sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB9994
X-CLOUD-SEC-AV-UUID: eefcb12a86db4b13bf26d4dd90a49b60:solidrun,office365_emails,sent,inline:e1a4e6eec62e0dc35d96d125465ae071
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWPYEwXWe5Z4mg9ECYSPmQOS5eZJPV8KDVtEC2vUD7p54d+CoTiUSn+XWVqoiRB/PUSDe5XQQpBTbDUq34E5+bQ9nySSkCtSHVki3AwkYOHMqzGIlSC/IZs+ds5Jo7hdriIlNPjDpJuyv6FcuEHWvZJbCTrIwG48jm2K400U7gPPtikauhUAOdjqnf4ZuQJzlPajXzO0V80Sa/VyAs1UR70qn6vrLOoiMYbs7Fc5MRP+Ui5BZepjIgyWJKz4rG3lTPIAOIRDjgCQNtxL1QWnSYtUd16DF3ePZPZDGU0rKJCpLxGFDuhVROuMOrMogWHCtmHforQs1F7Fo8sa7N/o2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lKP8oiizOC+yZSZGy9C4WBGr6GOpnJ/15iZzO4Pe2sI=;
 b=K/gMARSu0oeT6XR5WYJjiU6La4h9ctY+grcvNKmroICY63EOMaaNj4U8vtBmUEWRuw6SOJqo3EB6m0r8gaEtqjVJKgdDuqjVR7Y0N1B//flyMeiy9LlCM8I8G0K/WsERBDNzCTX3r1ZJV/pjDPNz60ps+hji8sTQ2qRsNh8bP7EGbZ2q1Bcp+BS25jpqx3fU+xoUi3CQZmJ0FUEJ114koHG+rtyaO9W08lJHop3wVwOgD7rmOc1xY4EkK9t9kFPLGuTrFJI4S0TYCFPrS5JjBiGovkzTp8QGeqv+n05CmA8WvR0R22QGxSZ9M3zrEAV2QtiyBIIzC6vchlq8RsqUgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM7PEPF00000052.EURPRD83.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e8b900b9-fcd2-4049-ff85-08df667f8153
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|35042699022|14060799003|376014|7416014|261223233116899003|82310400026|18002099003|921020|261026140227099003|10067099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261028144727099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	P7QTXjxm/jyAdzo2P/ljcjcDJpW4r3ZPz49B9wVXNjlIoQETRclW532EV4OUuNTLdp7NeUE5nRkRrJPuJ1prBRCz4oIKBH7ibTVSUexOSA39wyouRycWxQr8vFgP/yN+K97p7oI+Qfxw/HjjWgYST5DkHONPa4d2gfShdkmgUYreIa8TlkGkKOm5fqfgCGh/DZ3SpBWOBTFIsRsKQR3ZNDr99d24GMlMySUxYJd4GqSEPO2VGtqYMHkOL5MCxQHJn0zXLBFhFlHiuwNKckL2k2broc+PWm0vJCU3LIuV4kHC6WPCXNfeXBgky5rM7rQJ9CrZi1sNsgRF01BiWWMIGQpsMcUpo+QQ5a0co7aXdHeAkkC6DNMbMAkCESGh87kLLmqdeezyDSmnyGcw3J8TuWk3Gob2c33LqNGq+INj4IMLbS5Q4q0fDQtG3T/FmotLuw2YdlUNHkADTOFpIeciFaTbi8Gmv5C+UJtyE/7fM7OvCDEgOto0/sd5GkHnAgBKhYnUzlquZKqxEBpVGjSc/VLw8WN/e/AMCrqZsPPUtDakKov4PdqS2PyqEndTwV4OPc4hwl4UEslqTMOOIw/ePGPhOjoN1K7N+Ymsi0o4x1aqFRedzhR4ZN0qIbt5ga4ATUVdWhSEMiXti4avLF35LlVYSKxj1nRF1ilSHxHHI8hXXVLW45cVONo8sVc2axqwWwpu46giJ0YqIbhUyP/FSg==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(35042699022)(14060799003)(376014)(7416014)(261223233116899003)(82310400026)(18002099003)(921020)(261026140227099003)(10067099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IjBfYx28fJMuEQN46FdAPMwRq+c3QQGBAI8VJooR2fIOFj6ZuL09t7r5vSYoDLs9US7UcBji+3dYIXjoIh9iPSdGSfzdbzJHsj3O8Jhre87DqzXFSkeQ+bR14DLC8F8Y9EbwMENVu8UEObIm543dCkhOcdijKZgi9yp8KfjGXqGT/ZNzzHmArCKF+0sIY/u3mUJcgOa0fZ/jml+SYl6gGxEqCcFp6VxPGap/8rvqOfkcHDs2vIFX1W7Q/TxocrqHaANe4RFrQr463tUp67lKumNtvD08aM34wmsVU8hyZRFahGgiEIH+wObuPOc6pg+sCsYBSTkMIePCwo7dCc4wmRM6tocLycWBHfDSbBozUFV8dPVOcg/344hfWk+cQxvszbFm5LgCiOMy3W3MovwVxFix+XAKf4IttQmexa7vH9sSR+BFiMttw0KhqsWzTLFX
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:49.5065
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6bbe033-7cf0-4503-e904-08df667f8b6c
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000052.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8126

This series fixes use-after-free, resource leak and link state issues
in dpaa2-eth, dpaa2-switch and dpaa2-mac. They were found on LX2160A
while repeatedly connecting and disconnecting DPNI and DPSW objects to
and from DPMACs with restool, and while unbinding the drivers, with the
netdevs up.

Patch 1 releases the SerDes phy when dpaa2_mac_connect() fails, and
calls the missing phy_exit() on disconnect.

Patches 2 and 3 free the devm-managed IRQ before its resources are
returned to the MC resource pool. The handler could otherwise still run
on remove and on probe failure, after the netdev was freed.

Patches 4 and 5 stop the MAC before it is disconnected by an "endpoint
changed" event while the netdev is up, and start a MAC connected in that
state. Previously a phylink instance was destroyed without being
stopped, and a newly connected MAC was never started. They also start
the TX queues when a MAC managed by phylink is started, and stop them
and clear the cached link state when it is disconnected.

Patch 6 clears the cached link state of a switch port when it is
stopped. A port connected to a DPNI otherwise has no carrier after it
was set down and up.

Patches 7 and 8 connect to the current endpoint instead of toggling
between connect and disconnect. Two quick endpoint changes could leave
a netdev without a MAC while firmware had it connected to a DPMAC.

Patch 9 fixes a NULL pointer dereference on unloading the dpaa2-eth
module.

Patches 10 and 11 disconnect the MAC before the netdev is unregistered
on remove. A PHY attached by the "endpoint changed" IRQ handler has
sysfs links to the netdev, and detaching it after the netdev was
unregistered triggers a kernfs warning. Patch 11 also fixes the same
order in the dpaa2-switch probe error path. They rely on patches 4 and 5
to stop phylink before it is destroyed, which was previously done by the
stop callback during unregistration.

Tested on LX2160A Clearfog CX on top of net at a522a9955927.

An LLM coding assistant helped review the code and draft the commit
messages.

Signed-off-by: Josua Mayer <josua@solid-run.com>
---
Changes in v3:
- rebase on net, resolve merge conflicts
- drop patch: fix switch port cleanup on probe failure, fixed by
  0822d2fe38262 ("dpaa2-switch: fix port cleanup on probe errors")
- Link to v2: https://lore.kernel.org/r/20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com

Changes in v2:
- Fixes tags -> original staging driver commits (Sashiko)
- disable IRQ at DPNI before freeing it (Sashiko)
- add helper dpaa2_eth_teardown_irqs() (Ioana)
- note in commit message that phy_init() failure fails connect (Sashiko)
- update TX queue and link state handling for corner cases (Sashiko)
- explain RTNL locking in commit messages
- simpler, more precise commit messages
- add patch: clear cached link state of stopped switch port (Sashiko)
- add patch: fix switch port cleanup on probe failure (Sashiko)
- add patches: connect to current endpoint on endpoint change
- add patch: fix NULL dereference on dpaa2-eth module unload
- add patches: disconnect MAC before unregistering netdev, on remove and
  on dpaa2-switch probe failure
- Link to v1: https://lore.kernel.org/r/20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com

---
Josua Mayer (11):
      net: dpaa2-mac: fix serdes phy leak on connect failure and disconnect
      dpaa2-eth: Free the IRQ before releasing the MC IRQ resources
      dpaa2-switch: Free the IRQ before releasing the MC IRQ resources
      dpaa2-eth: Stop the MAC before disconnecting it at runtime
      dpaa2-switch: Stop the MAC before disconnecting it at runtime
      dpaa2-switch: Clear the cached link state when a port is stopped
      dpaa2-eth: Connect to the current endpoint on an endpoint change
      dpaa2-switch: Connect to the current endpoint on an endpoint change
      dpaa2-eth: Remove the debugfs root after unregistering the driver
      dpaa2-eth: Disconnect the MAC before unregistering the netdev
      dpaa2-switch: Disconnect the MACs before unregistering the netdevs

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   | 62 +++++++++++++++++-----
 drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c   | 18 +++++--
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    | 44 ++++++++++++---
 3 files changed, 98 insertions(+), 26 deletions(-)
---
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
change-id: 20261214-dpaa2-crashes-1d4fd62b9c88

Best regards,
-- 
Josua Mayer <josua@solid-run.com>

