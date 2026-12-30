Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.78
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640215;
	b=Kpphhewh3DhVCoNDvp2Uv+vF7KQwz1tl7dadGoc3fNUpIhIfoXEbvYEbAuPBP3lRFNW0
	 7cUjAmtLPYwUgr4XbNSgXq5meejUZrZ+QZypLoIYN0oANLUW/vwIDojeO/3shoD0wWV/v
	 zVYkSOvlBZjBdjMVm+GV273XGMc8XE120pAjgahx1OK+Q/H8h1mHEOjcSRB22hZcS2yOT
	 6ejR4n35DUWtlgfcajnETKkKlDCJ3YJzbtVgK0I+jwg29RcqyrIcSan9A9Tuu+cZfbU+3
	 AfwD4WkwlpzIm2IH7JTFfhJ2xZP4SEQQN+OgSBQ9hBITJnVlMzd1vZt7+SdZzrIZkFA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640215;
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
	bh=XT6s9Gd1GOa3EOQPZj9V0s1anzBx8LyqeNk85Zy2XU8=;
	b=W3DlxQjPAXso9hNCck9hfSO75wTopl9d8tSWK0cJ1hhIRPFjKnessXJWqq9FgNwKwLrT
	 GraSmxLSkhSPDVgrWziflN40c1La9yoKg3ZdahhEW2mUeAIsjAILOogVFbDjQCBlsBO9i
	 BnCNi0UtxhjcF2bcKgmcuR4CNZJC9Kvd/MRbplKpMkpwTII7Ux0rFTiRAVK//6RQ/AIjy
	 T4Isd9vBPl4lItW2cMitei3XuY1oY5rLYZtc+Lnd8dX98LCo/ctzeMmcs2LrRYPdC2otw
	 AiNltHBaE8udXUN1akhbsV+9KA09h6wODo1IQwqTp9m23cdEjLT5rkGi/19H9jdw/2g==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=rmBXH8By;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=rmBXH8By;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.78
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020078.outbound.protection.outlook.com [52.101.84.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9618D606A682;
	Wed, 30 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9618D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=rmBXH8By;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=rmBXH8By
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=q3gnh7qrEkIHU1E5pLfrm+lpnom6qQsozfuovyIhJpxT4jeVgdTD/62JdjQ3o/CYx6tLrI7NsX4ov54ok85BNczN8fyxP7ZyzJrksIYXj59pmPKaT8R+ijOEaDvQ7yKFo3OntNns/9j3IfKMPUJxNq8RkaV2HcBCilYs/A1yvsAGEvOKgVpQnnULqliAbOf+bqxW96xuJeJt58qMYAq8inrAeEZ19coBSOabWwCGv0hm/ckycCT5NlwXNFLtclI2tHcugqB/qeKQO3YDLAo/rekwdyGzdVG0cH5wl8rFlRFzQt0XZL6/Oc9D9WrcrcuXpkWePupt65ngtZQYPGuwJw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XT6s9Gd1GOa3EOQPZj9V0s1anzBx8LyqeNk85Zy2XU8=;
 b=obE7q8hrXxX3sw/uwhfM2dqrfZ26E4+GbrfM6X1pVl6dX5PhmaJCBGN2A+7OzQCmF8Jj7k5xiVs6Qt/jg14xPXnzbdTP6aY5MGYmIrVR2huXTxXWpUVlSIyrP9/dwrq62pZpZMp5fEUg9evxiHcVFt6JUov+QyQV7qbi+FF3Klk9YQTpnCKsAnVDK7V9eaBPa76EdF7NddLK9qEkCt7Nd6+S68ieAHmnenrfVNIJR2KVV/33CMmeUC5GY4xWmXuhLLiNhkr02rMyFhdwCGQUTvyM33gew/pgDX4w0Qr5DuibpOtWxuX/oYsa+LiHAGafFx5xfpI5IlWp5S3AIOmHAw==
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
 bh=XT6s9Gd1GOa3EOQPZj9V0s1anzBx8LyqeNk85Zy2XU8=;
 b=rmBXH8Byb2GOBC5rtAanqKWBmC+0asfaZLqaVl0EkV0EiX6KvPZ5BZ4jhNiUwTu5ganqewv6VRoONb6fBM/iGNMoH+1pUtPznVJlc+KMwcZoOXMOQzbw3idHnfMc2R0uaa0Om4U1uDbIfnIMUXKBNS3y1vUGj7VCQO5LYgs5qmF7ftpu/ZvsqsXmsK0pIvZisItmufDPlOOFDc6sXzXcno770fvv5tf4HyiW9QiEjVzraAuaJ1HFglVgNHNBYWLxjo4zhoiYg9ij83LJhMElASY9T7bw+33j6d3VEEy6fKTJPlZDRLxsG3kznQIFXV/JCjTL8HmXrF9wKIo77jQGPg==
Received: from AM9P192CA0028.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::33)
 by VI0PR04MB424530.eurprd04.prod.outlook.com (2603:10a6:800:35e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:47 +0000
Received: from AM1PEPF000C1AD5.eurprd02.prod.outlook.com
 (2603:10a6:20b:21d:cafe::7) by AM9P192CA0028.outlook.office365.com
 (2603:10a6:20b:21d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM1PEPF000C1AD5.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:46 +0000
Received: from emails-1334165-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-594-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2F134804E6;
	Wed, 30 Dec 2026 14:16:46 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640206;
 b=K0HylESwp8I84gWDDRR4l9Vw65i67D2lzA9rLWXsUJ7KT7vLnwE1BnFcAwfSq5vRHF8pg
 sXRZOVmMlbz/hCVmXrnmViG5UiBJnS591CZQmcgTiRRA1daLt70tStrH8Pn/3Y9R5B5BHJo
 PiqLb/krxjkWv6ugb/RcynZ4E6Vq07A=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640206; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=XT6s9Gd1GOa3EOQPZj9V0s1anzBx8LyqeNk85Zy2XU8=;
 b=i+NCjntcYYdmc7PIQ2zLIq12SrgfPKyrgIS8GiABnzIr15rpaRTNHLysWu8pZx7q7tkRY
 leBaGeiNQxZDWA5wbeLqfwzvkrtLQ0u/Gd+vqMU5CLMmNPC41au1q/ZBY5hRxwTboLB371r
 x42lrOVi4RBLCRvfsDadBQSi0XNzjcg=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XT6s9Gd1GOa3EOQPZj9V0s1anzBx8LyqeNk85Zy2XU8=;
 b=rmBXH8Byb2GOBC5rtAanqKWBmC+0asfaZLqaVl0EkV0EiX6KvPZ5BZ4jhNiUwTu5ganqewv6VRoONb6fBM/iGNMoH+1pUtPznVJlc+KMwcZoOXMOQzbw3idHnfMc2R0uaa0Om4U1uDbIfnIMUXKBNS3y1vUGj7VCQO5LYgs5qmF7ftpu/ZvsqsXmsK0pIvZisItmufDPlOOFDc6sXzXcno770fvv5tf4HyiW9QiEjVzraAuaJ1HFglVgNHNBYWLxjo4zhoiYg9ij83LJhMElASY9T7bw+33j6d3VEEy6fKTJPlZDRLxsG3kznQIFXV/JCjTL8HmXrF9wKIo77jQGPg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GVXPR04MB10682.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:35 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:35 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:29 +0100
Subject: [PATCH net v3 05/11] dpaa2-switch: Stop the MAC before
 disconnecting it at runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-5-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|GVXPR04MB10682:EE_|AM1PEPF000C1AD5:EE_|VI0PR04MB424530:EE_
client-request-id: 3ffbe2d6-ed87-41e8-b97c-96bf00d364fd
request-id: f3075eaa-bc81-4cea-0e5f-08df667f82b1
X-MS-Office365-Filtering-Correlation-Id: fc07038c-78ac-40c9-6655-08df667f8992
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|52116014|10070799003|261223233116899003|7416014|376014|366016|23010399003|1800799024|56012099006|921020|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 l4hZONvDrasfNDGIixffLR7uz1+xZPhap1ADARzdEiB7KlWPx1aXyktz15Rk4QKO4b1rtpZnxL61yAXowqdIJ/DjgrTEgIF6CjMRzGheGsS86v/RPV3KXirkS5x9/qz9t0+G5x+3NKwSzxQ3F4tzaJUBugT/KHkBWrBA+E3nZgnKC78fC2ZA6J8AKppXMS1zmP/302Of3BjEEkN+2o9kJYO5MC5EKmUNZ1N8qa3/du4x+rtZC1TqVF9todotqqkyjCuiAqnUrtS5oA2miudB2CyEhkHvF7B0F6xTiib6Ffbdl1ObUH0k7rRntnfqSbvjT7tZcxt1D/zryvWv3tQa5SqUBT/l8mtG97T9EixmF6BOX8Nmaz6lWLP7VTbyiYG/FL+7oK6kNoCopMsOGF6yhU63Fql2o2t1dxTMUt1nWMi4nL/MZXQuXc7yWI85rkIM43yL78nnOwVKKGN89I9r6WGk1um0CfjaZsRA8ZShmtL4pTTe72O6ZFHAtOAlGOwkBcntywGZGscSy1Iuy2J6YhtxkBHHT7b5MOKQAL5J/bUy/DClOR8J+WYQya16JiUbFiUdrloZBxkOgGDvFs/jppK6R5WU7cPdswpt41EhlK5EMMVfJ4IXMOKum5sSG0E4YYvw7gadNzdw1IkgkFNZgnjYPgoboOC53DCiVSh01JLqtQPgLTpnDWLzTm6ab+kbJ+DlFVlptyNCRb/c2k+JBQ==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(10070799003)(261223233116899003)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 kECYAq0AiJnXDQwPjZgCmYq+M5zejbHUTVIx1U4YprvXVWHLtBMuMegpz6g2axNHna1z4HdMwybLI5Nn+iCq1YrOlltAsBchNY99S7TcOsbM6i4PxKE7B2mOycXV7Emd0sUx7uH9U+UMsDXPV6APe9H0htVilkZ2aBzTsrhKuVwIuXgM0UBGMzY1cDtyYKdPExk7oKSuOU66b/1V7G9UXVmgEbibG4aVbbBNn6keDCo1DxUJZDnGDj2KjqkOEIhUcr6GTXOsTAEfsGWWfMWwCNQXjzPLc0GgWc1X0NZGFxWCBaxJJMP3dj8JwId3I7XGigxOOnkc1Io1c/misN6SBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10682
X-CLOUD-SEC-AV-UUID: 2e534bfe1efd4ed4958441b255c9800c:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W7LP52wgNCfSAkUIOxTrw76sGp+h5JitHHxxhYag+M2LDP7LZRjIsFB4F0dFrH+5M0d0Rb7iIAlrQQAS41OlxJZa9oWuOWbAxIuM7yiiHs+zjQn8L5Ebxzn1mqrBe8dpI2AQRgW6sITYfx0Sa5+uLOT6Yb4qavieVc8/jYT6TJez7sLfJfLzzATVaGKmnqhYQiuhDQ2VlrczDmDzd7Z+VcPe2oy0ItsIfaTsKNgor3kE31pjm5Jk/yFlcnw37tYS564hR0MUCrvBCimPWCMkeL6yNHYN7KIL3gH/dlJnzAklTZHlwKsXCLBmzcTPYXGsVPGq42jEkzuCNMhdS/4GjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XT6s9Gd1GOa3EOQPZj9V0s1anzBx8LyqeNk85Zy2XU8=;
 b=zSPigm+4fW2rHikTEC1N7KTt/ZVu1PU2D7qnFbaVRivWQtIJ8dfnclZVe/pLOHyzZznO7D3z1vyqHW92k0VV+54BV3+OB1sYR3Tww3SazbcunSfTgt/WpN7pQak7mIl5ksRcblt9PkqHlaIZvxeHxTv7WX7xRUrB1+uZUKD6t056xbsf/baB3weJcbu1RkTix7SfMB2GDgGmwB26l2FUF6pfzn6e08t2FKbGoeZVtJ+i1aioVVL8YFO3fKPyV49iaILvVItn3qDFBKdJCu7Vt85OnhlrcQ0qgsm9Epvf24ult5hEh6fpeKk0ssicbhc95N5IVSUy7n6Cmgz5CVzazg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM1PEPF000C1AD5.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	f3075eaa-bc81-4cea-0e5f-08df667f82b1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|14060799003|261223233116899003|7416014|376014|82310400026|35042699022|18002099003|22082099003|921020|10067099003|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	RCHRGPwU+TL5ggN4CHccd5HUhtMOAOgD8bB67gG3JRqLN2xQhc/AjxNqD/adgK4oaVG0l6yCGQhSi4ic143KWPa8uKzOwJdFhKGeJgCpaXMnZB9o58YuXojPvvIQn4hksdJm+44/rE/YySF5f1nyJ5BMthzPJP4EWIJvt01JNrrb801J1i2gJySXqRrspB0pUdHmyq1pcCQxW5zzi3U4ol5bNcv1uO2q2O+G4spfx48JJp2YlDxF90Nen80SMpabn1+Tzh8YnoFmSH3GvKLWJqCOFRMNeCkac0zPyR6HvxzdqGzX3H3/AZEafufJw0HS5IYIsWYhCh5bNGLE3m3yPmkrquE6cC+1jB+8SUpwOwI+UekJ9dOw65e4n/QUwCn6poNwo8xn4cBNQ1l3jyJ3da+nfF6HJ3bKfru6fHEWUnJRVFbdc5DVuQN8vcPRlMLRoUQIMmi38oKe94PJh9L8+5piVZGJBjNv9XnchSVG3hht2w5S23zOy0IxxIsszDmxfE5Dp2MzMthsyGwE5mn1h2rxzU5WbdcOqJJ8yO3UtT3N4+bhc3fCqEMCVedKIEUw+5R+eYO0IRs0+1VGZomkjPb1agi8vCrfu8XlkI4y93FnKBKhY+ET8CMi+v7uRhybMGVxQ6+IvjO21Cx1zkOlud6KXZZQrEJRLGEuhTy3cNlsA4b3FN5p4bO0gAn9OXbcYw0hcY7JmY9unOrq65wv9EwP6G0okcGCKHAwt4ETGKmTS4OXxnaK29MAvrYl1Mo5
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(261223233116899003)(7416014)(376014)(82310400026)(35042699022)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VGg0bNppzgUYuTmPa6+YZTUH8Gb1teNP8mrVETi7PpO8RvVeDPp3tAWZv+D1QK/8qx524izxH/I5HxBUWD4MKB1TNTDs7PqiBMT4pCI/G7wB74HN9zkYsIcYop1v06tHamGKRX7rZ61fbEUKirgqbX+gXjuFn/BqyZ9OEmDue5Wjf7B0zHqAb+gp8EfPvyKuAtOdZWdcglbx2+cHcs7HTziaHbR0zJWHuHXkcbnxC90qOcBg2sHr8dHCiRlz7qnZRGVpB5Sgdhd/X+7b2F2jvBXmnVPI3MLVm3XsdFufXu3RSS67NDrfDw21qX/NQMIwI5rutjCUFzmKFLTSwuwZrcMKbU5iFvFM9w4L0bFqlwf0gqsTuLKSQTfW2dXJvj6mjSsNuTeHG+sRuicEY3/Lpd7Iri7jV9ZapSh35e0PBrBnUxlUIgiIuAxuRqtIAb0N
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:46.3966
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc07038c-78ac-40c9-6655-08df667f8992
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB424530

The "endpoint changed" IRQ handler connects and disconnects the MAC
without regard to the state of the port netdev. dpaa2_mac_start() and
dpaa2_mac_stop() are only called from the open and stop callbacks.

When the MAC is disconnected while the netdev is up, phylink_destroy()
frees a phylink that was never stopped, with its link poll timer still
armed, and the SerDes phy is never powered off. A MAC connected while
the netdev is up is never started.

Stop the MAC before disconnecting it, and start it after connecting it,
if the netdev is running.

Hold the RTNL lock while setting or clearing port_priv->mac and starting
or stopping the MAC. This serializes against ndo_open() and ndo_stop(),
which run under RTNL. dpaa2_mac_start() and dpaa2_mac_stop() must also
be called under RTNL.

phylink only manages the carrier, while the TX queues are started and
stopped along with the link state reported by firmware. Restart the TX
queues before starting the MAC, on connect and in the open callback, as
they may have been stopped while the link state was not managed by
phylink. Without this a port that was up without a MAC has carrier but
does not transmit once a MAC is connected.

dpaa2_mac_stop() turned the carrier off, stop TX queues and clear the
cached link state, so that the next link up reported by firmware is not
ignored. Then read the link state from firmware, so that the carrier
does not depend on a later link event.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    | 27 +++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index 5a16f90cdae7b..e9ea1dea6f89e 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -882,8 +882,10 @@ static int dpaa2_switch_port_open(struct net_device *netdev)
 
 	dpaa2_switch_enable_ctrl_if_napi(ethsw);
 
-	if (dpaa2_switch_port_is_type_phy(port_priv))
+	if (dpaa2_switch_port_is_type_phy(port_priv)) {
+		netif_tx_start_all_queues(netdev);
 		dpaa2_mac_start(port_priv->mac);
+	}
 
 	mutex_unlock(&port_priv->mac_lock);
 
@@ -1682,10 +1684,17 @@ static int dpaa2_switch_port_connect_mac(struct ethsw_port_priv *port_priv)
 		}
 	}
 
+	rtnl_lock();
 	mutex_lock(&port_priv->mac_lock);
 	port_priv->mac = mac;
 	mutex_unlock(&port_priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev)) {
+		netif_tx_start_all_queues(port_priv->netdev);
+		dpaa2_mac_start(mac);
+	}
+	rtnl_unlock();
+
 	return 0;
 
 err_close_mac:
@@ -1701,11 +1710,21 @@ static void dpaa2_switch_port_disconnect_mac(struct ethsw_port_priv *port_priv)
 {
 	struct dpaa2_mac *mac;
 
+	rtnl_lock();
 	mutex_lock(&port_priv->mac_lock);
 	mac = port_priv->mac;
 	port_priv->mac = NULL;
 	mutex_unlock(&port_priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev)) {
+		dpaa2_mac_stop(mac);
+
+		/* dpaa2_mac_stop() turned the carrier off, stop TX queues */
+		netif_tx_stop_all_queues(port_priv->netdev);
+		port_priv->link_state = 0;
+	}
+	rtnl_unlock();
+
 	if (!mac)
 		return;
 
@@ -1750,10 +1769,12 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 		 * so we are not racing with anyone.
 		 */
 		had_mac = !!port_priv->mac;
-		if (had_mac)
+		if (had_mac) {
 			dpaa2_switch_port_disconnect_mac(port_priv);
-		else
+			dpaa2_switch_port_link_state_update(port_priv->netdev);
+		} else {
 			dpaa2_switch_port_connect_mac(port_priv);
+		}
 	}
 
 out_clear:

-- 
2.53.1

