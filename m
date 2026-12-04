Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385564;
	b=SsG3U22qhpR2kk1SBfX9FTh+a4sSN+6OUgh6D/NaBBr7zXEP1Z1ArhqDstWVW45BPWnx
	 9C3AMWZsPl2Gt69fqw3IbZdD3yZaSaD/Ne8f9Bq7tV9ofuPLFPe39r6orJ508W81YQWvg
	 x7K9o+NAqZIQqoa0/ivBZFLBixCl+DtQr6vQCWpU+sLJGc6mqDtXJw8KQkmVtHYRi0T/L
	 CaS9y6/+OteGgguoNH1qHTEqCYlkTEDyHviVI/uyf7i4NrhxG+mXqrE0sSD2+tndC0Eio
	 0XOGcK1uPPZs6trz9J7k0x0ocz/9ZVdv5Mkk4SE2NH3Dciylm0ldYM23gsAgeLiHu2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385564;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:CC:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=4IuvqV5S0e5Tei2w3j2Lf3LOE7VXGZb5+H19aZhAMZI=;
	b=kPGuwOzbhDLpwUgt8wrFZvrsVeKmi2D+iO3RrvM5BeiIhRTbu/bNBKtoMLi+/k7uKimC
	 YcSnrTUPgRt07ui2SZ1DggeOgIp3cWFN7JyFkKPgTPEHeRr8c0+lIKa7KmBkizGfooYgf
	 vgOAchPTe7YjtKBVWR51p3AHxjjH1aFpJYs71amRBhpvjSjEeyXdZjOg6LNL657eKe3Jo
	 SXNsqszPqaNUVYhY83kdsDLtp2Bep5TrTlEKsG9Ebsdi8BfRVVYoWnTJl1gwiz9uuh8qi
	 wgzmNCyPkSIs6ObwSpSktDrOAzOBM216NKxHNxjYzR0BqxHpZK6YtbRO+SirpQH9x4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=C+aNoRQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.63
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013063.outbound.protection.outlook.com [52.101.83.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299F1606A322;
	Fri,  4 Dec 2026 11:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=C+aNoRQW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jjE5ZJHeRuFtLjdyA15aIOrKN86/CeQJpKIS8pcm+AlpLOuX03aIn6JkArOlogrZR/vkgJwdVdd/1SoU8nlZcpaAZXfGTdk6fgf6ttE5DP0kqgUUnM5tdklisbA1GTaMiw03Qg2xlZ2EUe9GFKoCFVvy2J2YHMTD39cJ49xZNX4ZRevOi5SVAnztkbbKaETlVihsEeGZXVkTS1GF1rx0IOtpgIr7J/cDohY9opvXLg1fI0y9NRCqRsPukXyrzAwDNk3A2Y/lr7oOtCas0HMN8mojOE3AxZg39mQw+sq4SEly49IvTKwhcjAJYfjzoWvW1I3thWTgIM/QZwCBeRCzzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4IuvqV5S0e5Tei2w3j2Lf3LOE7VXGZb5+H19aZhAMZI=;
 b=xOc2zysNge8Wy+/+EOfOxE4NG/tgFyeW+4muh37HQ/5K02HdFs+fxeUmFkgnkoIJhni2DfDlZWq0nOCfVfCzorSMxZGMmcgrnPDOUqVjX+CwsPu8to8wdbFcBetxvP7skVCUAXTz71VhOTWFWqY/BkV6AVCHJSeKbkJMIzK+wd1rqqvpTYeIcA4J0d30auWDYAYrfhWsicFXu6YrObW9slNlkv6lrnY3ebwdenGdDA9inbpIvIUnZhcQLdfiO3Qysy+hyi9SUz2U3tzyozuYrnaAM7b1Ygv0eWGZWTwXoAeAYUFM8GSsglh/pz78OjbSF4BfWpRLuReIJpRKiZYEaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4IuvqV5S0e5Tei2w3j2Lf3LOE7VXGZb5+H19aZhAMZI=;
 b=C+aNoRQWdFSruBIPXTzG2X1vYjc2I7E5QIjkCACCn5apZlTQLXM/bbwhZnYJMCV1Yc5kh8rlw7PbMcqaaJ94BmGWrsPGBwWhnF7MuOy070YOyHyjl2zS9e6M1PvefyFZCp1gXhwet0SUpM8ld4aSF2ErpagsIlcL8pzEZKYMzCQ=
Received: from DU2PR04CA0181.eurprd04.prod.outlook.com (2603:10a6:10:28d::6)
 by VI0PR02MB10572.eurprd02.prod.outlook.com (2603:10a6:800:203::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 11:59:07 +0000
Received: from MAD0EPF000008AC.eurprd04.prod.outlook.com
 (2603:10a6:10:28d:cafe::53) by DU2PR04CA0181.outlook.office365.com
 (2603:10a6:10:28d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:59:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MAD0EPF000008AC.mail.protection.outlook.com (10.167.241.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Fri, 4 Dec 2026 11:59:04 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Fri, 4 Dec
 2026 12:59:04 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Fri, 4 Dec
 2026 12:59:03 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 4 Dec 2026 12:59:03 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id E99C2158C;
	Fri,  4 Dec 2026 12:59:03 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id D7C35305D587; Fri,  4 Dec 2026 12:59:03 +0100 (CET)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
From: Kanak Shilledar <kanak.shilledar@axis.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
CC: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei
	<wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>,
	<linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Icenowy Zheng <uwu@icenowy.me>, Han Gao
	<gaohan@iscas.ac.cn>
In-Reply-To: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
Date: Fri, 4 Dec 2026 12:59:01 +0100
Message-ID: <179638554165.2008714.5002067533963413739.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=770;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=KV4qgjppzjpamQe6ejy2fDogheGdny5L6HtV+FrrWMs=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsgWWs3+12j2zR1eXxnrH0y+UXk8IWIWn67NrOC7fLVtb
 AdNfW/87ihlYRDjYpAVU2Q5Z7Q9en/yP9050k6XYOawMoEMYeDiFICJTChiZLhzY9+rRS41J2a5
 +e420Zqzvm7CTzGZrITd+9s/vmLwZu5i+Ct0L61KWHr1SUsrV+Nqicu2iRZLDntc9wrO21SbcL7
 rCy8A
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AC:EE_|VI0PR02MB10572:EE_
X-MS-Office365-Filtering-Correlation-Id: c3dc08db-977a-4908-de8f-08df51fdfe6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|10067099003|56012099006|11063799006|261026140227099003|18002099003|22082099003|261022075727099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	dUa2iR6x3s0F1pFyBMleIBFcqg6o44yC3MA+C/9N/reTMrhoveQZBnOas+pbD5ZhOUDN3ultZ83crVFf/PShPEDQGe/QTBJ9Ux8XPZJwBCYU5uP/0DrsiKW9jHZ1CXk0UuEGFSWcqtZRUsg/Ce2DhwV0vkmPH76gIbcpOYukWPV6snl39c87ht6b3x2bakhXOZnpi129zlxaWQ4MqzcWUBr0TsCTnNccpKPg+lPKRRZFZZLMQrKEXRhtHiIkiZve1KW8J2n9kQL28pK4HQ0ATnDbYhf73JznYSflZMSa2d+x87xlvYu9ImXGWFVGsWF/ZxtczcDi0XAsU9iehbdOwsUnRwK+cF4XVy5Lr2GmZZzpt+QtbVcwgzzgOcdH+mHSDA9XdsiGQNKN+sv+OHBNdt68NtrpPP+Yn2ZJHCGFoXSS/bNOy8K2eTuQh6eIJvf1cMG/Nk8O6rhPBLnoHAkXpMmCTDK1gkNPHCWtD881xVNYRXMAddxUDCY/HeTziyYFmEBzOdv/v05F+B6fvYHY5FI+AC+xqHYoiPfwatqQpU0NYB+kKHLdz5uDh5dGqOWSF2sLE4htSF1GP+JoT3rd7bIPQYWf1CLbEVS0zRJJ9mMVTr2RBUd7dEJuBpVI47NYLyxAsBUjAXZkKg1alpqzvCfm//ug+ZH7nRMBYz6wH+fF4eEKkh4Ni77z6+yPXWaBktAFxfWmARsCXwg0xZXuYw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261026140227099003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gE0mqCL9bfSSMOQb+9cr8vPggfmtBfmD8qzJTcTwR5Zfdu2kdsNXeshcJElzS/qD0ViqXwe4ijUkTtcmrHtGwV5vPBzPh06mcbmvNz0ozTjYeJlPRXZampXCq/+hwvhsJ6n9GjrqCbBDo/gSbVbDPB5ktCU87/0SGQ7jJPqfOMvaFv2GzMQalK9loBnAIuLIigWl4IYAZ0yo6r7QAa71k/heU+3f/4DGW6A7FSgPWGMQCu3UQ9jA3td5l8Mdm54vNe908JE24n6JDJucyiu7KrU5S10C/emOVLjJwfZ5aZPK8lN2qUYgbOLg6iIa7qMXIREiGOzX55tlG50A5tiZzod7QXCK0MGCKGHUlxzo6FPSjE6r/axioKYYYaz0jQlpUoNf/5lCe/iTbrsb6EZYfIgCZ7VTQzo/iH3ZaRlAAbhM9mEzWyQh8j6VVbN4To6P
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:59:04.6013
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3dc08db-977a-4908-de8f-08df51fdfe6a
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008AC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB10572

Hi,
Thanks for the patch!

> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> interrupt control registers is in the Nth 4K page, and the other 4K
> pages are 3 individual channels, so mailboxes with different ID behave
> differently.
> 
> As the user manual assigned names for all individual mailboxes, add
> compatible strings for the previously unsupported mailbox with their
> name at the end of the compatible string. The currently supported first
> mailbox, called C910T, has its compatible string kept unchanged for
> compatibility.

I think it will be a good idea to provide a link to the user manual if
it is publicly accessible.

Thanks and Regards,
Kanak Shilledar

-- 
Kanak Shilledar <kanak.shilledar@axis.com>
