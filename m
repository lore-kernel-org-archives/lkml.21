Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.100
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640217;
	b=BuLyBQ+dNLVtTUZEl0dFmfEpAt+mDlZr5n85dfoUJVOxXqFl6kBmLdcrsCHTQsWHrAv/
	 DK/uV+a5ZJYSsbUR9hHN6SwFIeruBn8q1eZY4qmEGRMiJPpna3cfBaFX2emTFeFjR+LO8
	 4lZTg0/jm03jtSvMrmbH69TEs0+hqV8ke/qh80yu/Eox9URj3mz2FE1r7kS03P0YHAJhS
	 qP/jMFZauohQTRd6htjp7uZr/eVhZclegC4fbiVxWjGmANrcu9QcrTRrLfyukXxtwQhsT
	 c+KRyqgPkt1ZgrzGpW4MWz1lXC1IGcnKD9pv8T+ciP3yOby3LfloDYlJpiNbm5qhkRQ==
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
	bh=LX82ISv/EzuLw2V6vWEhjBXM3RxPZAFqhRwct8BlMy4=;
	b=QSZnecW2Kr2LSIgIMXPdXIa3JVNuJYNYBEy+86d7MmUtCriKWN0j5AekzLf4xk6QIJ1+
	 XINaUKtCPJ8i0EUeSDgZdYos7D26dCGlJ/6q++bhmoB3kfxJ3UWwAwejS61XYBFKryTOK
	 tEY3qgBpWKxy/TtNyllv+M9v/gZ8qjUppvk+xb1GDweQm5WX//r6kS2f+3/bxpgIno0PJ
	 mn0raT6aEHT6GXtxtLQeQLa2fvVh4Cu/ea0DJoHcPVjUd2l6w1yk0A3zMk5xqNwdD9dbm
	 0Ht/pQJ0P3PkGSgXGrtTVhzIVxKqsVUv6759K03iFhtb3H7uZjKcyrKJ1b1iHjrXkaA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=aLEEZPqq;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=aLEEZPqq;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.100
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023100.outbound.protection.outlook.com [52.101.72.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65274606A6B2;
	Wed, 30 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65274606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=aLEEZPqq;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=aLEEZPqq
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=RRX0xtVt8ZmZk/eJxKWvRwiluhDLHaPLj7AnAG8njhNnPpBgOHQOqRSTisX3cYBMVshmjSPzuIHknaaajbrW0lHkPzlbMLTKNIDCvOcPgive40K378OYLtSIAm3fZcI2lAIdQpbk64Fd+tlfuR5oysJcUWv+ytxwHp0xnZc7ySnZ+hSfetwKyBeof2GvP7g3gfyyxoqAMJKW7oRfYRdXhTrIhENjz6DZ5lABnWytcaAe4zHDmQDTKMmQbOowAbRZef8bEOHiadRCiCjJ6DNyxUvq0aDBh20RRqo+wD8QfefnS6qp3mPAB/zeBgqaoPXjV4LtEywKSykybJXh22XYlw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LX82ISv/EzuLw2V6vWEhjBXM3RxPZAFqhRwct8BlMy4=;
 b=HmXQHQ9c7Hqzym9tppirj6hfOaDBVjoUpWzBPbb37YJ48Ji8e6h+MHNb43zCjhhvKV11ncxHJpQLUowy1SwPFcuDC2NirNWMHSPaT8gLTMIW/IBufjZ6t2CO/h5+Ixl8iygXloE7sBELu3n54SAr/cKiAYR31CnUulBe1ypB0o5vul8/2pCWy2s8GYaUvcTaqV05QCl1D3E4hpCvcRClhu1l79Qy5g3kDNF0745UEZMmHAUmKpnT1VLPNDT3o4prBbJlcEkVc425PPSyq6rdwlN9y0G5s7D+TLNw5uhEJPUfqvHKCOqjVOghQcPUUwpGLNokr/NXbn8NzTEjPnoE/g==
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
 bh=LX82ISv/EzuLw2V6vWEhjBXM3RxPZAFqhRwct8BlMy4=;
 b=aLEEZPqqJfUYCTl4uxARPXoQlYjxcKbnaEmSqQxLtUqH1iqlDEOE8lLAaYC5Q3qjDLSpKC8nUG59NszRFUlt8AtjVrLnc14gtY3mjkxipNiPSjqbtELBXy3olU8Q8Blsfy6h6Eg9HSmhJV2GKqm6goZHtTJJ9/qUchaWSyMce82Uvi0Woc8C6FTG4UD8WxP0s/G0buP8glfDKAXMkYr5mRAMeNs7t5MzZFW+CQAVdCZesjOCqScCj3R+/MmLoiq+eyMTVLEybCDkbPhGQWCTxo8Duu8AC9/CX4ZAUTL/pibB8J8FryT2edZINvC6W/ha3bWWetKvYEUQdWayeHCHHQ==
Received: from DU2PR04CA0232.eurprd04.prod.outlook.com (2603:10a6:10:2b1::27)
 by PAXPR04MB8442.eurprd04.prod.outlook.com (2603:10a6:102:20b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:52 +0000
Received: from DB1PEPF000509EB.eurprd03.prod.outlook.com
 (2603:10a6:10:2b1:cafe::2c) by DU2PR04CA0232.outlook.office365.com
 (2603:10a6:10:2b1::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DB1PEPF000509EB.mail.protection.outlook.com (10.167.242.69) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7
 via Frontend Transport; Wed, 30 Dec 2026 14:16:51 +0000
Received: from emails-5853289-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-239.eu-west-1.compute.internal [10.20.6.239])
	by mta-outgoing-dlp-594-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id E3509804EA;
	Wed, 30 Dec 2026 14:16:50 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640210;
 b=eo2s5hO72j66s3S+m0vXSNsXV5qpmzQmlcczIykW+LHd7Sn0vr5oPnbwI9f7M2mGgSuey
 LH0jAF2bnhGAhGFchwz9Hu6V2eW4xWEd3a4mTVLXEz88+zU9cY4oiPL2A6Da8FjKuSiqP+B
 QqpPxe2MsH9LpGmEkwa+SC3qPlMiRFw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640210; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=LX82ISv/EzuLw2V6vWEhjBXM3RxPZAFqhRwct8BlMy4=;
 b=dv/Dn8Gr6wfsb5knePxVQ/I/6sDHmU7PxIY+13OBEIIONF9w/GeqP22ea4VtuTCVSY/LK
 GFY6S9WsvLuXcYE8wtQIGXI55HJfa74nCsgZw3rqCGCiABJtusxY/34Z4mJxV71Cs7va8Ez
 N4+q01xW6I75GG7to9ruSt5O42eTnCI=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LX82ISv/EzuLw2V6vWEhjBXM3RxPZAFqhRwct8BlMy4=;
 b=aLEEZPqqJfUYCTl4uxARPXoQlYjxcKbnaEmSqQxLtUqH1iqlDEOE8lLAaYC5Q3qjDLSpKC8nUG59NszRFUlt8AtjVrLnc14gtY3mjkxipNiPSjqbtELBXy3olU8Q8Blsfy6h6Eg9HSmhJV2GKqm6goZHtTJJ9/qUchaWSyMce82Uvi0Woc8C6FTG4UD8WxP0s/G0buP8glfDKAXMkYr5mRAMeNs7t5MzZFW+CQAVdCZesjOCqScCj3R+/MmLoiq+eyMTVLEybCDkbPhGQWCTxo8Duu8AC9/CX4ZAUTL/pibB8J8FryT2edZINvC6W/ha3bWWetKvYEUQdWayeHCHHQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GVXPR04MB10517.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:33 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:33 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:26 +0100
Subject: [PATCH net v3 02/11] dpaa2-eth: Free the IRQ before releasing the
 MC IRQ resources
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-2-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|GVXPR04MB10517:EE_|DB1PEPF000509EB:EE_|PAXPR04MB8442:EE_
client-request-id: 5ebf6569-df59-4e59-95cb-7f2f5f070f0f
request-id: ffca40e3-0534-4a77-bd45-08df667f81e2
X-MS-Office365-Filtering-Correlation-Id: 89281f8c-966e-4619-c576-08df667f8c53
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|10070799003|376014|7416014|52116014|261223233116899003|18002099003|22082099003|921020|10067099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 ZBgmqd2nayEgApTtWsBqAEQuwUVppcYtXXgXnwqX2Sg7uqktRFGgoPLwXbfVqyuJn9t6H4cdY94Cvv76NMkF+4MqDpv0WqsPHwfQm3v9iIDWcy2FffCLiljvhRvrgfI8ixRbf78bn2VIN6aLRwheydh/tYV1ZNhfhrgiFXHE41LRTbMUwJP5vJg7FfK0D6COVrs1iZyRIa491GcSv2JOKDuLseiZCRE+wjSEG8lNe7oKCtughhtfjUZmS+XiwtGDC9eg17CFtx/KC7IxbKY540MWPo1np9y8g5CipiWn6/s4zuK2SUs+g+jlSJ1erGH3RxmTen7PgdMMErV09FYZX3ZGe21ikTLNhEwTHQRsY1YBWz0qUXGtWz2oL14egnknwIbPnnCJYiUqBBX2eHcAA6TQxXOB8PmQLzmgl/pEOm6/lGeJdvp/KLgN4nU2jVJeOHqFKomt7rDH0vMNJOjHmlsKUY2adTwqekMm97IHGZe6FD104CRIxvBFZ9npe4O8mv6sGVElLyVzYmwQSypwIHE5FcSVVG892UQxgspdCZtXJVxo3HGmNIR96ODjRra3F74UuxktzBR+/7OsD5nHSdf5JNCaXD+cZbh3+72px+QuhiHVugMS1GWQ0fyHepqg1IVhVRmgzDzb5DEolhbB+jmVVa8LG7TuvuIQnrH+GbTjLRkPIA6j/GaZE6P3JY+X8F0b9iuTjEA50D0XU0RI1g==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(376014)(7416014)(52116014)(261223233116899003)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 b74tlXi3jKnUi+2dn4qhVSxU8HXhImCRa+D3+mGPk5n2Gdw1HPr6Dr9bDqT7FHcHYTSJBrzgzs7dCkhPY6/CTWmFFBABOhP56ga1wzMUoUJeZYuSL7XPa3xUy9lbeaOvQCDzcLeNK9xrcQbelN1WfWPE8ejRacml5oYwohyer5vagm2aRqsXCR8D8IJMVALeJ/f1gO983hWMipxbaYMDrDsU21sFq+O5Qbs4yOFsmLdLotXVfMKRkGDp5Yl+SZ3tze2MLJ/PybMdepbzb5wypYlFeQZSegd0lsZWajystlJQ8UObWDgQdXgN/sygb/BrvQbm38srcF24M4G45dGTKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10517
X-CLOUD-SEC-AV-UUID: 0416798250544596a8e70d703b3ba125:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E6P9BNDfQJA+S/rxIlwsTrQraZZDbKlXNgCRoe1vmUfTU6h6Xw3DPcJZP6No7ChHadp6n9davVpy7+b5Np9+M1YE7aJe2tsqDlycVIEWc2Cl/kqqt5RyI5sInmfhKnquv5lhvRoZc+gvHiE1BBUvjmP82tHJLMTQs7kPXDEkuIpoNh/dl/+yKja/jlvcP+zqNf64710TN8OagOGYcMCCTPHgc4lexRYupnXkv/gAxamD2HpRLLnj8Z31hpfareD+zuqmG/9Vk6feacK4/PglA/yhoIJsYn+PEcX8FjrbbiG26BTtVv2ZrlNFW4tPKgwMOe2VPwdmp5oimVRLg9cX3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LX82ISv/EzuLw2V6vWEhjBXM3RxPZAFqhRwct8BlMy4=;
 b=MYLtDlokeXtqYPGN6sSSRlVMCaeoYClOklEVn94Pe+LMuVjoaFHv/g95J5Cesgg4RA6lcfhyNIXyrGc1Rlt3V1WRwMVuWKVC0XdLgc0mrjW1pFczg1uIO+QRF3uyOmc4p+hYy6+xHyDzhggvJ7lVs98z0M/PdjRc9z2uBo+MevxG/24Uq3bVfP6Oen7Fs/r0JjeImFVixd2Bfn7SV5y+cZntt+tegRlihhoFolF9pD+AY42Uqz+YfVhx7lfuQmyBfqMb5PujVJH/enDCU3+Hk2YpP/gv+nbi9iHRe+w2q8hEuBQsb3eKr20iRERpoDBhMzPp8zGSJWuf6SvwYnWKGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509EB.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	ffca40e3-0534-4a77-bd45-08df667f81e2
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|14060799003|261223233116899003|7416014|376014|82310400026|35042699022|18002099003|22082099003|921020|10067099003|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	bfy7udNNm2zavaKcq8XlWw4PXLSjbHiTBlNT1JkyIzAT0TfuYyH7aip3sXmq2EDYcr02QYluCisYnl8ancTNgjGQv1Q7XkmThixNudQ9FQAKeK1JLjnFP3yZqZ4D71B2mFf7P0zcag7EKQeZGl6d5UZ8NKPAu72/Jes98TMwRlNVSQaPYW0EyoCN8YKzPBFpnJ9r3VMsHeczQk3ad8LLWHM4wOlazzokdc6OV6RcQcwU+MFh7Cn2l5bKRxzx3244i2iGSRLtVs3C7uR5sRShlrj14xllE2nLzSAbURji1n3MgyXuQ8juzF/iVDdQUALLfRKVJuu+oMVRJLiOM3xFVF+qRx1jhSCYBECFPqETg1JjPSYYqb7oW5X8ifSdE+2HR/dJkI2Hv+4QKHcDvIB1gaj8ggdt29FZFk0KW+vfoo2iV8gQJdH842JfIhSDC6JeneaMQTWk6detZF8SHh4HN5RysGX5ND9YMsSMgOkbhDSS+9P/XVphlUyKZeWcvLm0J5kwarI4H3K+hFFhilvfvx60J64Lh66ts4hZHtp2dOtzGUL+5edQ/l5fJJU/uuL0WzQC5FP6t6tOix4KhDpGg64sivydo0U3QAhAlXNcsCaqGxX1UWVMp0MU+PZS83UNXNFTewDv6fHmG+FIcb6bmBgc0AfvGK+OrlQegHnRi4SNRzgT/x6xVn0rA5pCC2398B/GT8o0G9qvRlILR0NHZk0T2VFQLhd+dJFhSAk2Y9PK9O9hOWRs1s+CiegGrcax
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(261223233116899003)(7416014)(376014)(82310400026)(35042699022)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZRHNb50yKZ6k3/N7PeFHQDaHMNgpJGFRLHFnSoC0ThkpcfK/tMwjGHVmPcyY1Ky3+jktg+hCYrfg4i05fx6ZiTzrLre7Q3yB1jgcWmbq0uWlRAomPnXO0sedu6jcCnInLHzRe2tNB8DFAL7GS/0jqJWxbB1spdr6BaE6B+8pDo9SJJatjB1D+kjsLRDZW/xOvtn8NYmz6YVuK9m3B6Vl4lzJ/sC4JyFuNkgnRO5qVTXVZDNaVbRwjwEfO/B6wm6Gdqe4CzpbtCzstvJDG8yCVw7xsp9XKNhp/Tw2+eQ0ckHNrrxetz2YMiKYHOycUNhtHthuRT2b84+k/Uvy4fq0z9UMtArmFE/XaWMfkIuW6T+wUBjBmh8bFff8edjwSK/PLvssqRQKilDDz7ZkJ0RanrDlt0qn3/JZGdaCO/9ZW/bj3NaMmy8tBcka3BXwvZ40
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:51.0644
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 89281f8c-966e-4619-c576-08df667f8c53
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509EB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8442

The IRQ was requested with devm_request_threaded_irq().
fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
freeing the handler. An interrupt can therefore access the freed netdev
before devres releases the IRQ. The IRQ is also left enabled at the
DPNI.

Add dpaa2_eth_teardown_irqs() as the counterpart of
dpaa2_eth_setup_irqs(), and call it on remove and on probe failure. It
disables the IRQ at the DPNI, and frees the managed IRQ before returning
its resource to the pool. This also waits for a running handler to
finish.

Fixes: 6e2387e8f19e ("staging: fsl-dpaa2/eth: Add Freescale DPAA2 Ethernet driver")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 7c18de041e904..bd8ebcd901633 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -4826,6 +4826,20 @@ static int dpaa2_eth_setup_irqs(struct fsl_mc_device *ls_dev)
 	return err;
 }
 
+static void dpaa2_eth_teardown_irqs(struct fsl_mc_device *ls_dev)
+{
+	struct fsl_mc_device_irq *irq = ls_dev->irqs[0];
+	int err;
+
+	err = dpni_set_irq_enable(ls_dev->mc_io, 0, ls_dev->mc_handle,
+				  DPNI_IRQ_INDEX, 0);
+	if (err < 0)
+		dev_err(&ls_dev->dev, "dpni_set_irq_enable(): %d\n", err);
+
+	devm_free_irq(&ls_dev->dev, irq->virq, &ls_dev->dev);
+	fsl_mc_free_irqs(ls_dev);
+}
+
 static void dpaa2_eth_add_ch_napi(struct dpaa2_eth_priv *priv)
 {
 	int i;
@@ -5046,7 +5060,7 @@ static int dpaa2_eth_probe(struct fsl_mc_device *dpni_dev)
 	if (priv->do_link_poll)
 		kthread_stop(priv->poll_thread);
 	else
-		fsl_mc_free_irqs(dpni_dev);
+		dpaa2_eth_teardown_irqs(dpni_dev);
 err_poll_thread:
 	dpaa2_eth_disconnect_mac(priv);
 err_connect_mac:
@@ -5106,7 +5120,7 @@ static void dpaa2_eth_remove(struct fsl_mc_device *ls_dev)
 	if (priv->do_link_poll)
 		kthread_stop(priv->poll_thread);
 	else
-		fsl_mc_free_irqs(ls_dev);
+		dpaa2_eth_teardown_irqs(ls_dev);
 
 	dpaa2_eth_disconnect_mac(priv);
 	dpaa2_eth_free_rings(priv);

-- 
2.53.1

