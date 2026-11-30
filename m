Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037769;
	b=y/F/3K0gF2/vRWsMpAke4auffcVVvFdT2o8cxg1b/J/ZoKO3IdZ3SV6waF1CW9kkjPK2
	 i+vEcha9e/dJPhHqh4FFILPH02sPpJ0tcoUScTHY3JIBG1r86GzGUr8tBg3D46x7wqvhk
	 hJA3S0uiuAo8gT8REV55yoe+/n92gWpLU+gHxzGJcJH0ogYSFx4j48qOyTRNyq3kwopKc
	 v2345s8LjadBDlb0qqpCaNXPq0EvR/27+HGDIzYWXSVL25G9pXzDMKzYD7YQguqTwMMHR
	 CeBa6R6GIxbVXCbpSh8jeMLAy50xEWMSZOtuIdN9br3kimibX58yrVYHIcTvwz3QjEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037769;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=hkxG3mhi12OH3p+sa/MQH8zFoV8dXJvCo/dYLrXDEBE=;
	b=cFDI7biRfdLA3PmxZ/uxWL+tcDBir4qAROBjAaf3uAl9uqqRDabrYEdBkfNj75/w3df+
	 qej6Dxj7uFpvhpvmHYx3nYvet01S4PXWmUlLmkJ6FiuHEsE8q0IYsZn6gLVlhe25K764J
	 PcGcDWie4VD2qDX9twu0RQ9tL9yDVOtuDboqFi9dSEzKi4fANnLOxI98XrygZEgRt8RWt
	 9Lw9fv4nSnRtbXQtfH41DuUttaNcRXvSGSkNBPanP+UCKqyovNCiAa03ZO+ga/B+MI3Dz
	 2x5FF5DBw6Rr4RpbqZG58P8IEZZA8bZI81m3TnSvS7xSXpswJPqZB5lb9jouV85dojw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oeIk2EaK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EDA606A331;
	Mon, 30 Nov 2026 11:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EDA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oeIk2EaK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UsHxVp+cVQW3Dg8v/ctdSbTb3o6kk2RrB24Yw8+BATaANgIJvkmVlFROkRdU10c19maC1TYwpsFl7G1dRzKUj6alEmE39kt6FqZhlyYUt/yd+qbfgP+tJYaMcaOKj2JJvkXygNJOXIijDtzpChCnab1lEufN27KdHG1GU4PpMqwAff0vKcd2aqZvw8imtuFQpas7ZFxdyqo690QFW1/AoW56BcVIOu3x/oUefq96jDGRuNC7McFIVdO46wRTOcOA1TyVjAUxClwAnTFnN5XpFv+FakipPKzGlNfF+VirMyMoXYNFVbER8xLfXYy44BGoDWPp0h35GhHV0IQ5uBRsgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hkxG3mhi12OH3p+sa/MQH8zFoV8dXJvCo/dYLrXDEBE=;
 b=dZ1bHMoGYqyXkHbHRRmL2Aj41f31BvSaDw6ps79RiPw4SUa3OjEWzE4272yixl/l0aNOeg5sczNWafYiCpYBgNYZt/yXj/2AFDmEJsm/Ju1tCp39l4zycYTqA3sOqaTgxyyMXFGoc73D1VPIhH6Nyi3CAbv4Wy6uADWLpMoYAVGx6a1p1GKaGsbBw345+ASJSj91oeuZhipB/G5ilybQluzPDzcjyU7oL5D0OlWGMp/NAGVEAgZk+QDqVJ2O1BtqGGomRFPWgKj0OjYGSzMn8NReiBZiBqnmfv7kYTWI0kFHjOeKEtl3n/gdZrJaUWJju4ojnATn62fS3eZO5b0K5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hkxG3mhi12OH3p+sa/MQH8zFoV8dXJvCo/dYLrXDEBE=;
 b=oeIk2EaKqasVQPhiZXiDYubR1V3byWyeuiUbNAPqnGt+XegTLuaUmFQBdtqhcy5gUwdB1E7YYCNm5haZ+RjdHPYRwD+Ygu+PZYMl5pMNBlp6Ug9aiw4zelYjkeQtdHMI2b89I+MR00J5SSMY+nPfGO3ByTV2T71K9/MSg0XlsrNPHKzWFuRNF4arRtHPRHSNBa91m/vgyoQGtfe9pOrM9ruhk9maPKksYjUk2vTyv/4mymysbqnAE5zeOXdRox+kGBTbzzsyatArqUjrjYRCL293Y6CeqzfcXJG1dkADCOMONtABCXDQLAI5KMKFrc7cIozuOiyqFRzwtC0TOOrXmQ==
Received: from CY5PR22CA0049.namprd22.prod.outlook.com (2603:10b6:930:1d::14)
 by IA0PR12MB8647.namprd12.prod.outlook.com (2603:10b6:208:480::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 11:22:44 +0000
Received: from MWH0EPF000D8953.namprd05.prod.outlook.com
 (2603:10b6:930:1d:cafe::aa) by CY5PR22CA0049.outlook.office365.com
 (2603:10b6:930:1d::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 11:22:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000D8953.mail.protection.outlook.com (10.167.249.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 11:22:44 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 03:22:26 -0800
Received: from tuxedo (10.126.230.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 03:22:22 -0800
From: Petr Machata <petrm@nvidia.com>
To: Ziheng Wei <zihengw03@163.com>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
	"Eric Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	"Paolo Abeni" <pabeni@redhat.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] mlxsw: spectrum_switchdev: fix wrong list member in
 flood rollback
In-Reply-To: <20261130103229.1383713-1-zihengw03@163.com> (Ziheng Wei's
	message of "Mon, 30 Nov 2026 18:32:29 +0800")
References: <20261130103229.1383713-1-zihengw03@163.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Mon, 30 Nov 2026 12:22:12 +0100
Message-ID: <87fqwiva1n.fsf@pmachata.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8953:EE_|IA0PR12MB8647:EE_
X-MS-Office365-Filtering-Correlation-Id: 26ca53c2-213f-43e0-9af3-08df4ed44136
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	0gS0YAdzDBGNyPkhOaXOTHb7otONFY0t92hB+JQiKHfOJtxJfxp8qKiKKvsZaQge/wa2rx0aPu0QqH06ucq123JUYhybVBsc+W7Np6z3E6noleH77fZk3SCWBe8U/1kPxpNQn0ioTfBsKdlDd/N/scV4AuX9jbjfKMObUQ4MsKuA0kC0td2+LSAHwsAvVgvLvrm+B5NgBEnlOsJz2dXOb1OPF8pgtMxM3qmraPhspt3W7vRRkwM95lhHal+cP2Iycgq95TepaZS7c2+g5AImy7t8PmzggxwntfhKrRuryHVha41KHKC/IeD1/o/Xb/kAznNmP1/0pFcvH3l8bwuBOYZIVHDxZqzQLIhO1MK+codSwQ5MPL3EcmNiFOxKEupgUaXiqQJ5KxRPNen32TLjKiOILsa+1iNqKDSecwjK08OLjWjlN1PCrIIIwH/Ss2BcQfpk494tX+ev1ER74td91LPFs6YVdS6tCJ3R0gdlvJcoZ94v98Ahnp9RxCY35cyMf2A3XiTVKr96HqSLlYXOWh3hX3sfVtzH2L5m5/ETAbIdSp4uYhvM4nEj2KmMv3eKEPUAm0smZj4+W0c4dy0Am378ije55YvX3EdH9sHIdFJyfN8JCvWIv4ebjEJbLxhZE8C6Hi7sgyddOQ4SDTn28zlQqLmm/GizvrcEZ0fuPmwrTzkaucpLa/KN4DYx33BTLVrrmUYYjie6drcoV7JHhA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KGlyMs+cS8NXA85Q5/pV3hI6Yjhv9rz6UpxuGW4T1X+D4OU+zxIzdVQHPYgmzgtUoKFXOlY26YSn8dk9F5rdsucP8ygzd7RB6JWGTp+/QJSvAGKYvvomYodkH6ZtdQjZe8FPXegdy+JOioqmer0h+rtSUl11XBlmMiHko6VIYMwiPsZiYZ67brbcTFITtC+l/6Fugon+pbASab1GQOgfmvt7EASsTBPJZ+yKMSSa38hw5zxzmgKKrseygNU/7HTCd3Z+AIZatZny/sH5qTcjnzMibte1dFyug+v9eJinTCTbd2qbSM2HaIJeiZIs0KQBBgTJLOoQcd6LgqgSWcVoSEUajHn66I2Bs2yBvgvuHRaA/PAt35Qc9RYD5pDxceKCnDC0uuE2NQsQt6SL5v8uYkYhYyhgAmp4q7ZvQjPRdpQEZGZWr0gqiPxa2Q7TJj7S
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:22:44.3075
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26ca53c2-213f-43e0-9af3-08df4ed44136
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8953.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8647

Ziheng Wei <zihengw03@163.com> writes:

> mlxsw_sp_bridge_vlans_flood_set() inserts and walks entries on
> bridge_vlan->port_vlan_list via mlxsw_sp_port_vlan->bridge_vlan_node,
> but its err_fid_flood_set rollback path instead uses the list member in
> list_for_each_entry_continue_reverse().
>
> Use bridge_vlan_node so rollback computes the proper container address
> and walks the same list as the forward loop.
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64 with
> CONFIG_MLXSW_SPECTRUM=m; no hardware test.
>
> Fixes: a6f43b1dad80 ("mlxsw: spectrum_switchdev: Simplify mlxsw_sp_port_mc_disabled_set()")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Thanks for the patch! The issue is no regression though. The commit this
is patching (itself a fix of a previously-erroneous behavior) introduced
no regression. Previously, not even the forward loop was done, much less
the rollback. Therefore please resend for net-next.

Reviewed-by: Petr Machata <petrm@nvidia.com>

pw-bot: rejected
