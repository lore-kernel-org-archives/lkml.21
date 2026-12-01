Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796109350;
	b=0WsYYI6NNOulAqyN++NXlf9+dfvDEiPDxn8mIt12Mrwg6SY5OyOElZ+SZPAbetg9dHQY
	 h2QGc0FkirBv/esmp5cz8+I0q4+CnhgrayymzHA1Bqgw8PDk5ad9jrdfKz0SQQ1H3WMm3
	 Vy/sHHOqC1aHqKIqamI6XHYLj34CHqUV4z2Ym8QQrThBUf9aUi7PeF4TzoaK1x9xzZe7W
	 RpTPFc+kGLCHkdFY2ZUmPcR7fKnQ6KCFi48lqYgvFA6/fvAsN0q6GumGs0t1jlgnDZQdZ
	 cfNWtWpjT6lOLNi5pcR73zS1q6N7kmZDm63DyEkYk1IhdpCzvwIdfrW50u0X+8pSb3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109350;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:Authentication-Results-Original:
	 x-ms-traffictypediagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CodeTwo-MessageID:
	 X-CodeTwoProcessed:X-EOPAttributedMessage:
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
	bh=E1WxeNZxJcket1/BTuDt/5Ahji2lSXNK2zXTnMPCwMc=;
	b=QeA6/BK3w9jJvjCyCFdhafpDWhHgahGWEM1uLlIsvXz7CNB3n89dFwGk025/yiZuf78I
	 dh1nZFjEUNyKMxEddltsZGM+a36wcSRm6tc9vplV8gIQqcN9RQUSrPJBW7S7ZPJvdKF3f
	 iYv6QSYAfYBjZxlFm9rIpgE5cUlHlSruRzEEcqtjJBnGl/X4kK1iJ/g8KSCRdL1BRoJPh
	 WVlK815fqYaEquJcGNdPPZdB4XCqFfHdJjSQqXScG3BP7zV9aagEeyOLgNehXKMqfTFyj
	 k1EVnXhIve5fBavGfUEDjE0HpXC4jb9XdBVLn3Bn2x1caf84LRQWA1t7kD5YB90yoQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ginzinger.com;
	spf=pass smtp.mailfrom=ginzinger.com;
	dkim=pass header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=RHOqxv1B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.113
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023113.outbound.protection.outlook.com [52.101.83.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862F9606A69B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862F9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=RHOqxv1B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m4K6Xx0hHJWd00t9ok6bOWk9DBmkyUtW4nlsvPqHGiXL7dSC0Nk2UHIyort277KFeGkhrZ1AzikXgeplDvCVmnswenhW/GwVLk5Nex2zn5or/rwVisUbfi1rd0aIV3kGlPzagFoMBcDTsvOzn4x48tKsXj5VMTscRW6y3rHYC0uAUZ6GA4wn6LB4JG1GFkL9TSnVqKqfyXJsMjW000QLi18l7si4droZQDYVxC9E5AB7G1vYQfYgmEMCAdSErzDAPUOu2Rfn0hPdlb24dizsLk2f10N4WyBSXiuB0atolGcnM1rNCzHCvTj0IE5qtqS+OQcU1zShivd8a0XU2kRsNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E1WxeNZxJcket1/BTuDt/5Ahji2lSXNK2zXTnMPCwMc=;
 b=VXgmLHYWA8sKaQ6yDglJmbYzgX3efpQFr9Wh1mzA7zlRR9V77Z343eq+MzPyLXV2IZuMh2+Y4hkRjVoi93FkkxoU40W5p4XDDxCikv21qdNN7NFmoHCXWNEPPSyR7YfpftcQoFk74Vslrlh77Xr0LvGUrEi1Ot4BS4+KaDDX4hIRFBtGcKfq7lXDnI1G2iSvN9AjkDXtEIES3ARfFl1eD0THoWMUh96q+rHrSjwStl9tNTKUVfiul1o0hCnxn+WXL+eSBLLsQvtBzbxfijJ8nr1WfGqQ+/LOpfsfNqmJ8aBSNImHC65NNJfYREAzEMHfVmm2F3mAvrt0j6z+aCKQLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.93.157.195) smtp.rcpttodomain=arm.com smtp.mailfrom=ginzinger.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=ginzinger.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ginzinger.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E1WxeNZxJcket1/BTuDt/5Ahji2lSXNK2zXTnMPCwMc=;
 b=RHOqxv1BqLV6RVy5MDp39BDeJ97/h0aGEt2ym+BQT8np3gv7ts0xW8KJfAdhOKG3JqOtJ9SiutJcIlukFX+6kmVbN7vGNclmamV0sUUmx++ixhD6QGou5Qf7WQUez7vBYsAL5cEOgP0VljFpy+PvlJxqEyx6LstU0JGrDKJfLTUZJDOvTBvbajx7L3pj6v5CMebrYqraw/VR0lfOvbtLu9vw8ZCRsp9xshU8gyZZkOSkLhCBihIwDMdbq4PNeSV28EdNMpVNQAAApt2WeKRs87rVrIrkfILENJdHPuV1+BiHgKKxBaG4+VQA7G8s0tkSNGE1TkcttY0P2CaCWSXB2w==
Received: from ZR1PEPF000077FB.CHEP278.PROD.OUTLOOK.COM (2603:10a6:918::44a)
 by BESPR06MB994889.eurprd06.prod.outlook.com (2603:10a6:b10:144::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 07:15:38 +0000
Received: from ZR1PEPF0000E6B3.eurprd05.prod.outlook.com (2603:10a6:918::15a)
 by ZR1PEPF000077FB.outlook.office365.com (2603:10a6:918::44a) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10
 via Frontend Transport; Tue, 1 Dec 2026 07:15:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.93.157.195) smtp.mailfrom=ginzinger.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ginzinger.com;
Received-SPF: Pass (protection.outlook.com: domain of ginzinger.com designates
 20.93.157.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.93.157.195; helo=westeu11-emailsignatures-cloud.codetwo.com;
 pr=C
Received: from westeu11-emailsignatures-cloud.codetwo.com (20.93.157.195) by
 ZR1PEPF0000E6B3.mail.protection.outlook.com (10.167.241.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:15:38 +0000
Received: from DB6PR07CU003.outbound.protection.outlook.com (40.93.64.90) by westeu11-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Tue, 01 Dec 2026 07:15:37 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com (2603:10a6:803:d6::26)
 by PA1PR06MB9995.eurprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 07:15:35 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25]) by VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:15:35 +0000
From: Kepplinger-Novakovic Martin <Martin.Kepplinger-Novakovic@ginzinger.com>
To: Leo Yan <leo.yan@arm.com>
CC: "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, "mike.leach@arm.com"
	<mike.leach@arm.com>, "james.clark@linaro.org" <james.clark@linaro.org>,
	"alexander.shishkin@linux.intel.com" <alexander.shishkin@linux.intel.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "coresight@lists.linaro.org"
	<coresight@lists.linaro.org>, Roosen Henri <Henri.Roosen@ginzinger.com>
Subject: Re: [BUG] coresight: during reboot-loop-test, boot hangs during 1st
 us
Thread-Index: AQHdfMPh/D/xgidje0aBMTs1l4TbBbdHzfsA
Date: Tue, 1 Dec 2026 07:15:35 +0000
Message-ID: <dfb4856f1ad8b81c4a500a8013947b06c1ed23ae.camel@ginzinger.com>
References: <f3e3c30ef76310fb6fb7d00019a8ef11e91ee1e1.camel@ginzinger.com>
	 <20261119144959.GY9176@e132581.arm.com>
	 <d1ca1f8533228923a400a22ce91a870f8a92369f.camel@ginzinger.com>
	 <20261125100048.GB7209@e132581.arm.com>
In-Reply-To: <20261125100048.GB7209@e132581.arm.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=ginzinger.com;
x-ms-traffictypediagnostic:
	VI1PR06MB5549:EE_|PA1PR06MB9995:EE_|ZR1PEPF0000E6B3:EE_|BESPR06MB994889:EE_
client-request-id: c89b6ea7-067a-41bf-bcf5-4be916b63666
request-id: f9538096-38d7-4b7f-97f5-08df4f7ae4b1
X-MS-Office365-Filtering-Correlation-Id: 9619478a-3eb3-4754-9b94-08df4f7ae6bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|3023799007|56012099006|10067099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|38070700021|22082099003;
X-Microsoft-Antispam-Message-Info-Original:
 FsN/qd1TKGCLjW6CG0KiW4DAomRWscu6BCh55hesMoiu5nfTpBy+J5DdD9+xbMtGoJS22iA21ATMO5ANI5MONefmS2p6k1zQq7PW6RPbFX+SM9xETi0Q5YWRCLT/JtelK1MTFBnsLGsPXEINpT3ODufha37h9jwsW8ftfRID3meYFqisvJ+oOcqhs5qbu2OBs2KSao4tk9xfIyJ/AEoL0DkoFIGgVF3/9t37Twau+ODJS6ym2pLNiVK2E8KQyzI5N7cz58HzrN0NF1ZPJtDHYeqHiUzATAdNCCcV9M6hz+VjsBZXSMlbO/VPkC1BUhWzraB+kYRynNMTpOt9OjZEX69K2sbilXx1nTr/IFS2yKW1s68A9EhM5veILY9odPBZIAtVXZShm9OoJMs8qCahnviDwM1JRpYZbjAYLVSl9/pMiYGoiQBYRXVBuiBMVpcxRaiff9KxXfeyv+M6+AO1VHDuHuR2wFtFIgRZ3xlAcGtx2vk6nN74nDBslrqob7ieuOH4vspIfINbJBMI02fMMYEuXL4kCVaFJnrRNEQF4q2dtj7oO3VQHc6x/4YfakDHrVvBYt06TPpWjIaiJH+eXbpru795RwBqT1fKy3pgkS47aqmU6zjpT1Syoi8Xbub2HwZ2Be2ZCsBpTDOcnfA0kdXeE67SiXLnK/ln3zvGEZMO+0teC6FPJ8bV2qvLdC2ASbPtxYkpUq8Ch8lIxi/wZUtG4fO3pgPUw7fQZkWftoU=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(38070700021)(22082099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <A608CB9F4C5C194B838A021186EC1DEC@eurprd06.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UbYHJIKMxXeNpQIZP5Zr65jl6Ard4llEJFv4dAp+06tSjFNQTZ60uJ1+prBYTiPZyS7FiOcIR0u3Hn2aH4Bqu5HlFZdRbHOA6gfbRvEdSsAEzfvJS4anjFzlh6HwJlxiWS58uSZKflLoFbqyq3dD6oCB4Gu1N+WMYDTi+OkF8Wayd8PvFnE4iRpqYGZzZXjsIm3A6flud4EV7DJvbR1ybN1mlMqZZAh/AciX7m7tXLxT4UIjECmgT3rD+RAGJbzozrEhR9lnpkEEoYdDrVsalyLVVWX9R+0CWS6FR0WjvBGiCGxmgvuqxZYWhw4NmeCKgZNMZ6QkthmovxKt1AKWBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR06MB9995
X-CodeTwo-MessageID: 5a396a3f-004f-4110-b6a9-6b6621e3f0fe.20261201071537@westeu11-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6B3.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	f9538096-38d7-4b7f-97f5-08df4f7ae4b1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|14060799003|23010399003|1800799024|36860700016|35042699022|376014|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	Vz2q8KsFPChkMN8WIUbjrZtPfikwlQ6pafmUTblkVZj7RI3qcIMwfTVI1mKu43iyg3zupRTMppbpT/CckDZ7pcSNEzsKVJJSIyLoUIshco2WTt/UmoUNNvBqC7Gd0Wma+sg/Zdp7bf2Rt4KodyspZmOEIqt7x/5p/8G86d8bacGKnUEgR002NkI26hnj2uwVfpCQNAW4R0tW+Y18YDlnugB1S9NM/JV0gULNrGz+6A/NdoPbyLJYzBSn7BV+d+z3jrdX2vKgEFgedm1d1ThsI9zmBNqXHA5oEM8acBCEQAUxIWqWSJw1DbC8Zvq6MJvTBtmIAgPuFnLnc4o3O7wsdBZhgyMEl7liDkQA6VRbBflgqCFqTpzD5xzCxNKgs1v6mea4SPRgua3El4qbKOm+HUeCXQNCTljgiFEn2TmsgO4FzhegZn9oMAWTxz1WuYa7we42KwB2FnJV7zZmCghcK5D1i9vETsVDryYOuP/XnHTPXbS9b2JmQGDpGMhiBUhiTScmI742sLc1cx35GZRCzMuMH3ws+4yACdd4wuSpnl4w8O1y0fltsQT1+hfNQyN47b8ONTzVKNpyz+PQdpoySy6AWww3cMXaaKapRzc0TlsP/oV4fDnJaur0pgaZPyITf7awCFK8fkp5thDkvuJve6bPUrSW2yWxp2yWbNqUpKADfy8Obk++pHBeQGgyswnN3sIwSSXh4URKPHT3HoAt6g==
X-Forefront-Antispam-Report:
	CIP:20.93.157.195;CTRY:NL;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:westeu11-emailsignatures-cloud.codetwo.com;PTR:westeu11-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(82310400026)(14060799003)(23010399003)(1800799024)(36860700016)(35042699022)(376014)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+xAahVAfAllMTFlKMMWlVtQlCTs6wL5bABI8xzhOTCEX7XNFVATVTksMQ3yA4cal3BdsKM9pt10cBCexKujN5+aeXXRYKKMIOasd1KKlY9cwVx7u7gkzFCQ57WAwddTOayScdGnNGHIMTwN/OpqblRNuO2dnFGFV3wNL8+FrulrlEdwsq42j1pjGVdshiofvXQVO/g4hnTsP9dPmGu17OGFnSfmB+cl1iiIJrg4Lr7cqQf8VONFzg/8IduClcW37ILtUOrpFeCbfXRxq7W/5DPRARYqnu2sL9uLqownM+AGMLgWC5ZVJsjifKRFkfahOTPnr/BA4vP/vT4zu3ytcQmaWT4SM90Agod7LFse98YB2UOHze1ELceYWTxIBtw8UgYDBwhuJFwpsbj9uhLz60cY804hx7XR0AIZMdnXVcoenNQ1QcCmabnQLyVAHnv7B
X-OriginatorOrg: ginzinger.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:15:38.3769
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9619478a-3eb3-4754-9b94-08df4f7ae6bb
X-MS-Exchange-CrossTenant-Id: 198354b3-f56d-4ad5-b1e4-7eb8b115ed44
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=198354b3-f56d-4ad5-b1e4-7eb8b115ed44;Ip=[20.93.157.195];Helo=[westeu11-emailsignatures-cloud.codetwo.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B3.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR06MB994889

QW0gTWl0dHdvY2gsIGRlbSAyNS4xMS4yMDI2IHVtIDEwOjAwICswMDAwIHNjaHJpZWIgTGVvIFlh
bjoKPiBPbiBXZWQsIE5vdiAyNSwgMjAyNiBhdCAwNjo1NjowNkFNICswMDAwLCBLZXBwbGluZ2Vy
LU5vdmFrb3ZpYyBNYXJ0aW4gd3JvdGU6Cj4gCj4gLi4uCj4gCj4gPiBUaGUgMiBoYW5ncyBkaWZm
ZXIgb25seSBpbiAxIGxpbmUhIFRoZSBsYXN0IGxpbmUgaGVyZSAiZGNzcyIKPiA+IHdhcyBvbmx5
IHByaW50ZWQgaW4gMSBvZiB0aGUgMi4gT3RoZXIgdGhhbiB0aGF0LCB0aGV5IGFyZSBpZGVudGlj
YWwgdXAgdG8gdGhlCj4gPiByZXR1cm4gb2YgZHJtX2Rpc3BsYXlfaGVscGVyX21vZHVsZV9pbml0
Ogo+ID4gCj4gPiBbwqDCoMKgIDcuMzI4NTQ3XSBjYWxsaW5nwqAgYXJtX3NtbXVfaW5pdCsweDAv
MHg2YyBAIDEKPiA+IFvCoMKgwqAgNy4zMjg5MzVdIGluaXRjYWxsIGFybV9zbW11X2luaXQrMHgw
LzB4NmMgcmV0dXJuZWQgMCBhZnRlciAzNzcgdXNlY3MKPiA+IFvCoMKgwqAgNy4zMjg5NDhdIGNh
bGxpbmfCoCBhcm1fc21tdV9kcml2ZXJfaW5pdCsweDAvMHgyYyBAIDEKPiA+IFvCoMKgwqAgNy4z
MjkwNjVdIGluaXRjYWxsIGFybV9zbW11X2RyaXZlcl9pbml0KzB4MC8weDJjIHJldHVybmVkIDAg
YWZ0ZXIgMTA4IHVzZWNzCj4gPiBbwqDCoMKgIDcuMzI5MDc3XSBjYWxsaW5nwqAgZHJtX2NvcmVf
aW5pdCsweDAvMHhiYyBAIDEKPiA+IFvCoMKgwqAgNy4zMjkxMzFdIGluaXRjYWxsIGRybV9jb3Jl
X2luaXQrMHgwLzB4YmMgcmV0dXJuZWQgMCBhZnRlciA0MiB1c2Vjcwo+ID4gW8KgwqDCoCA3LjMy
OTE0M10gY2FsbGluZ8KgIGRybV9kaXNwbGF5X2hlbHBlcl9tb2R1bGVfaW5pdCsweDAvMHg4IEAg
MQo+ID4gW8KgwqDCoCA3LjMyOTE1NV0gaW5pdGNhbGwgZHJtX2Rpc3BsYXlfaGVscGVyX21vZHVs
ZV9pbml0KzB4MC8weDggcmV0dXJuZWQgMCBhZnRlciAwIHVzZWNzCj4gPiBbwqDCoMKgIDcuMzI5
MTY3XSBjYWxsaW5nwqAgZGNzc19wbGF0Zm9ybV9kcml2ZXJfaW5pdCsweDAvMHgzOCBAIDEKPiAK
PiBDb3JlU2lnaHQgaW5pdGlhbGl6YXRpb24gYXBwZWFycyB0byBoYXZlIGNvbXBsZXRlZC4gT25l
IHBvc3NpYmlsaXR5IGlzCj4gdGhhdCBydW50aW1lIFBNIHRoZW4gZGlzYWJsZWQgYSBjbG9jayBv
ciBwb3dlciBkb21haW4gdGhhdCBhIGxhdGVyCj4gZHJpdmVyIG5lZWRzLgo+IAo+IFNlZW1zIHRv
IG1lLCBkY3NzX3BsYXRmb3JtX2RyaXZlcl9pbml0KCkgaXMgc3VzcGljaW91cy4gSWYgaXQgaXMK
PiBkZXBlbmRlbnQgb24gY2xvY2tzIHVzZWQgYnkgQ29yZVNpZ2h0LCB0aGlzIGNhbiBiZSB0aGUg
Y2F1c2UuCj4gCj4gPiA+IENvdWxkIHlvdSBjb25maXJtIHdoYXQgZXhhY3RseSBDb3JlU2lnaHQg
bW9kdWxlcyBoYXZlIGJlZW4gZW5hYmxlZD8KPiA+IAo+ID4gb2YgY291cnNlOgo+ID4gCj4gPiBD
T05GSUdfQ09SRVNJR0hUPXkKPiA+IENPTkZJR19DT1JFU0lHSFRfTElOS1NfQU5EX1NJTktTPXkK
PiA+IENPTkZJR19DT1JFU0lHSFRfTElOS19BTkRfU0lOS19UTUM9eQo+ID4gQ09ORklHX0NPUkVT
SUdIVF9TT1VSQ0VfRVRNNFg9eQo+IAo+IFRoYW5rcywgdGhhdCBtYXRjaGVzIHRoZSBsb2dzLgo+
IAo+ID4gPiBBcyBzZXBhcmF0ZSBkaWFnbm9zdGljIHRlc3RzLCBjb3VsZCB5b3UgdHJ5IGNsa19p
Z25vcmVfdW51c2VkIGFuZAo+ID4gPiBub2hsdCwgb25lIGF0IGEgdGltZSwgdG8gc2VlIHdoZXRo
ZXIgdW51c2VkLWNsb2NrIGRpc2FibGluZyBvcgo+ID4gPiBDUFUgaWRsZSBhZmZlY3RzIHJlcHJv
ZHVjdGlvbj8KPiA+IAo+ID4gSSdsbCBkbyB0aGF0IGFzIGEgZm9sbG93IHVwIGxhdGVyLgo+IAo+
IEFJIHJlbWluZHMgb24gY2xrX2lnbm9yZV91bnVzZWQ6ICJpZiBkY3NzX3BsYXRmb3JtX2RyaXZl
cl9pbml0KCkgaXRzZWxmCj4gaGFuZ3MsIHRoZSBrZXJuZWwgbmV2ZXIgcmVhY2hlcyB0aGUgY2xv
Y2sgY2xlYW51cC4gUnVudGltZSBQTSBjYW4KPiBkaXNhYmxlIGEgY2xvY2sgYmVmb3JlIHRoYXQg
cG9pbnQuIEnigJlkIGZpcnN0IGNoZWNrIHdoZXRoZXIgdGhlIERDU1MKPiBwcm9iZSByZWFjaGVz
IGl0cyBmaXJzdCB3cml0ZSB0byBEQ1NTX0JMS0NUTF9DT05UUk9MMCBhbmQgd2hldGhlciB0aGUK
PiByZXF1aXJlZCBjbG9ja3MgYXJlIGVuYWJsZWQgYXQgdGhhdCBwb2ludC4iIEl0IG1ha2VzIHNl
bnNlIHRvIG1lLgo+IAo+IFRoYW5rcywKPiBMZW8KCkhpIExlbywKClRoZSBtb3N0IGludGVyZXN0
aW5nIHBhcnQgZmlyc3Q6IHdpdGggbm9obHQgaXQgcmVib290cyBpbmRlZmluaXRlbHkgYWdhaW4h
ICgzMDAwMCsgb3ZlciB0aGUKbGFzdCBmZXcgZGF5cykKCkFib3V0IERDU1M6IEknbSBvbiBpbXg4
bXAgd2hlcmUgdGhlcmUgaXMgbm8gZGNzcyBhbmQgdGhlIGNhbGxzIG9ubHkgY29tZSBmcm9tIHRo
ZSBkcml2ZXJjb3JlCmJlY2F1c2UgRENTUyBpcyBjb25maWd1cmVkLWluICh3aGljaCBpcyB3cm9u
ZyBidXQgc2hvdWxkIG5vdCBtYXR0ZXIpLiBJIHZlcmlmaWVkIHRoYXQgaXQgZG9lc24ndApyZWFj
aCBkY3NzX2Nsa19lbmFibGUgYW5kIHdyaXRlIGFuZCBzbyBvbi4KClNpbmNlIHRoZSBwcmV2aW91
cyBlbWFpbCB3aXRoIGF0dGFjaG1lbnRzIGRpZG4ndCByZWFjaCB0aGUgbGlzdCwgaGVyZSdzIHRo
ZSBsYXN0IGZldyBsaW5lcyBmcm9tIGEgcHJldmlvdXMKaGFuZy4gVGhhdCBwcmludGVkIDIgbGlu
ZXMgbW9yZSB0aGFuIHRoZSBtZXRpb25lZCBoYW5nIGJlbG93OgoKWyAgICA3LjMyODU0N10gY2Fs
bGluZyAgYXJtX3NtbXVfaW5pdCsweDAvMHg2YyBAIDEKWyAgICA3LjMyODkzNV0gaW5pdGNhbGwg
YXJtX3NtbXVfaW5pdCsweDAvMHg2YyByZXR1cm5lZCAwIGFmdGVyIDM3NyB1c2VjcwpbICAgIDcu
MzI4OTQ4XSBjYWxsaW5nICBhcm1fc21tdV9kcml2ZXJfaW5pdCsweDAvMHgyYyBAIDEKWyAgICA3
LjMyOTA2NV0gaW5pdGNhbGwgYXJtX3NtbXVfZHJpdmVyX2luaXQrMHgwLzB4MmMgcmV0dXJuZWQg
MCBhZnRlciAxMDggdXNlY3MKWyAgICA3LjMyOTA3N10gY2FsbGluZyAgZHJtX2NvcmVfaW5pdCsw
eDAvMHhiYyBAIDEKWyAgICA3LjMyOTEzMV0gaW5pdGNhbGwgZHJtX2NvcmVfaW5pdCsweDAvMHhi
YyByZXR1cm5lZCAwIGFmdGVyIDQyIHVzZWNzClsgICAgNy4zMjkxNDNdIGNhbGxpbmcgIGRybV9k
aXNwbGF5X2hlbHBlcl9tb2R1bGVfaW5pdCsweDAvMHg4IEAgMQpbICAgIDcuMzI5MTU1XSBpbml0
Y2FsbCBkcm1fZGlzcGxheV9oZWxwZXJfbW9kdWxlX2luaXQrMHgwLzB4OCByZXR1cm5lZCAwIGFm
dGVyIDAgdXNlY3MKWyAgICA3LjMyOTE2N10gY2FsbGluZyAgZGNzc19wbGF0Zm9ybV9kcml2ZXJf
aW5pdCsweDAvMHgzOCBAIDEKCkkgc2F3IHRoZSBzYW1lIGhhbmcgd2hlbiBhZGRpbmcgY2xrX2ln
bm9yZV91bnVzZWQgdG8gdGhlIHBhcmFtZXRlcnM6CgpbICAgIDcuMzI4NTg3XSBjYWxsaW5nICBh
cm1fc21tdV9pbml0KzB4MC8weDZjIEAgMQpbICAgIDcuMzI4OTUzXSBpbml0Y2FsbCBhcm1fc21t
dV9pbml0KzB4MC8weDZjIHJldHVybmVkIDAgYWZ0ZXIgMzU0IHVzZWNzClsgICAgNy4zMjg5NjNd
IGNhbGxpbmcgIGFybV9zbW11X2RyaXZlcl9pbml0KzB4MC8weDJjIEAgMQpbICAgIDcuMzI5MDc3
XSBpbml0Y2FsbCBhcm1fc21tdV9kcml2ZXJfaW5pdCsweDAvMHgyYyByZXR1cm5lZCAwIGFmdGVy
IDEwMiB1c2VjcwpbICAgIDcuMzI5MDg3XSBjYWxsaW5nICBkcm1fY29yZV9pbml0KzB4MC8weGJj
IEAgMQpbICAgIDcuMzI5MTU2XSBpbml0Y2FsbCBkcm1fY29yZV9pbml0KzB4MC8weGJjIHJldHVy
bmVkIDAgYWZ0ZXIgNTcgdXNlY3MKWyAgICA3LjMyOTE2N10gY2FsbGluZyAgZHJtX2Rpc3BsYXlf
aGVscGVyX21vZHVsZV9pbml0KzB4MC8weDggQCAxCgpUaGUgd2hvbGUgZG1lc2cgcHJpbnQgaXMg
YmFzaWNhbGx5IGV4YWN0bHkgdGhlIHNhbWUsIGl0IG9ubHkgc3RvcHMgYXQgZWl0aGVyIGNhbGxp
bmcKb3IgcmV0dXJuaW5nIG9mIGRybV9kaXNwbGF5X2hlbHBlcl9tb2R1bGVfaW5pdCwgb3IgY2Fs
bGluZyBkY3NzX3BsYXRmb3JtX2RyaXZlcl9pbml0LgoKTXkgZmVlbGluZyBpcyB0aGF0IGl0IG1p
Z2h0IGJlIG1pc2xlYWRpbmcgdG8gZm9jdXMgb24gdGhlIGV4YWN0IGxpbmUgaXQncyBoYW5naW5n
IGhlcmUKYnV0IEkgaGF2ZSBubyBpZGVhLgoKR2l2ZW4gdGhhdCAibm9obHQiIGZpeGVzIHRoZSBp
c3N1ZSwgZG8geW91IGhhdmUgYW55IGNoYW5nZXMgdG8gdGVzdCB0aGF0IHdvdWxkCm1ha2Ugc2Vu
c2UgdG8geW91PyBDYW4gYW55Ym9keSByZXByb2R1Y2UgdGhpcz8KCnRoYW5rIHlvdSB2ZXJ5IG11
Y2ggZm9yIHRhbGtpbmcgdGhlIHRpbWUsCgogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBtYXJ0aW4K
