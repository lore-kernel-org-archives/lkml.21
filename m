Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765652;
	b=sHzS2JrxqBkTG7VFbN9rhQyf1onavz4el2zEoRaLGDEXqzxA3GBRPKiOXBDpLXIiVa3k
	 sj9PiH3Mv1OgE1s6Xkeabay49dloox1pIzxYVVYeJTQjS9O9GE/Qhih4EgWo/MR9wwApb
	 5pbCvYYk2UegspO98yc5AnjWnN5jb+cEAe5Ya+hxgST1zlEQ/CkN64Fg/rK8I1AKmKZAl
	 vOqPvwVq2xxevgelo0pF+pVRiVQ5XaJo3rvjLPoYtf0JnnrvnEqjGUmGpd+Gt4Hs2yatI
	 g6SCCt/kIXNpQ0WVSlrU+2Xsl4Ixlt7fSVmjFMUE+/L9Sc40aI8276lVit/KAxnkT7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765652;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-CLAM-Verdict:X-CLAM-Score:X-CLAM-Description:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4keQXP1NBMvPvGmEfHNi4G7akOa2sl24N2fE+QXNT50=;
	b=LUc16QYSWdwdsIFC8qtrxiY/HE7/aWb04yZLagnrtD8MwChs61YUJQRDSn4SEUp4N2VT
	 hDDXDdV6sjajYYLmaL3LqXNXG+1Cbex0FHYKIi203pMRflYChMHA2qqTxDYD8fys8Whpr
	 t6eotOv/1EU1zGQjpEF0rmuY1dNidNKcdczLnyRoCcyJ0Il/n9EbZtvcmVCSuVJEMPnb5
	 j2m67qK+yMJBUy5DhOdkCZYrkyzMD1S+QlDn7msDnZ/lDQs9krCtCi+m+U4QOyHeg1gSd
	 wi/djAGxaJ8a51VOE8SY2aJ3q1vP0bp+c3eXAgKZYQiryNQTSg6iBTa3hOosZyIum6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=PGaIMkbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.17
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011017.outbound.protection.outlook.com [52.101.70.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A57606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=PGaIMkbz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PY1N2HM5cCK2QInTFUmsttcGVcU8w6EoXFfnKjhkZw+icK98WR6t9iAWmKZ6SsaJawvxP0vqlwXfC9xia0QHV7mFO3nLbVY3qtbupKMiU/A5ZtdbjnlNH2xt6Ngw6PuWgkNcjmI74xvwtKOrRjEm/2Gn4cZTcD1eCrKgIDygyE/MY+irIdR5r/DZWE2OPC+wuRei2OPW66+bpkYwkW/VZ/goh2z3yDZQsV76LkdnsTAF/ORH4G9leediDbuFzLdyhgWp+82B+Vckh3zgRKNd19IXux+yW8H3RPVjPbDB6u766j5yuVkPfokaW0K9Zw3DT0/ZAt3vgqfkvFCG2VvXUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4keQXP1NBMvPvGmEfHNi4G7akOa2sl24N2fE+QXNT50=;
 b=B55YSWM7x+2bJ+4ELkZPaMMhjpA3XvgDA0Ef85U1X9QID1+DX7zMXoUwUnKUp6HiP1ZUKoWXprUrq1zQBEjcPWiv2FMP9REZGfS9hHyspg7MLVlqJ/+HY7G+iHCwxykpj/kUvguGvjhLuDZcPPQ/pT2QxVkC6+HJYDoTlPUKX4s4jqU6V54jGrK/i8+wNEHGebzLaWQJWOab4C2W3KA/GCA/jHvo2A2iE8WMCSP8x7PngHmXPhKKWEOF3BybwQOWPCxj/pcfR2LidZVU6QdaqIyDXh8DyOk33NnZeqyzBDSGIuodG9ZGJSsCi3sGMR7CjMjdgvglxR8RsB9tX4SDLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4keQXP1NBMvPvGmEfHNi4G7akOa2sl24N2fE+QXNT50=;
 b=PGaIMkbzngx7GgcAnq81Hr+0MD/+rS3v4tBOZ5Aiun9wzw5aRfNrxIAQ5hvvnCSi0RGHWUScSWNXSUvOfgilfrEF4x1mmVMUblVN+aXOIofQBUqLtZdxOitylhMX36HVpCvFGtiadq61rp442sNnV8PYts3ooFwn2kA0Okq3EiQ=
Received: from CPBP307CA0021.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::14) by
 AS2PR10MB7501.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:593::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:34:07 +0000
Received: from CPH1EPF0000051A.eurprd04.prod.outlook.com
 (2603:10a6:380:2:cafe::30) by CPBP307CA0021.outlook.office365.com
 (2603:10a6:380:2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 21:34:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 CPH1EPF0000051A.mail.protection.outlook.com (10.167.241.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 21:34:07 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id aoGKx8rjwf0UDb2p5x6WAf; Tue, 08 Dec 2026 22:34:07 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id b2p4xpDuObtn9b2p4xioeq; Tue, 08 Dec 2026 22:34:07 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id D13551800B5;
	Tue,  8 Dec 2026 22:34:06 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id CEFEFFE0207; Tue,  8 Dec 2026 22:34:06 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: linux-wireless@vger.kernel.org,
	jeff.chen_1@nxp.com
Cc: francesco@dolcini.it,
	johannes@sipsolutions.net,
	kees+treewide@kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Gupta <vishal.gupta_1@philips.com>
Subject: [PATCH 1/1] wifi: nxpwifi: fix dangling RSNX IE pointer in saved beacon
Date: Tue,  8 Dec 2026 22:34:05 +0100
Message-ID: <20261208213405.3621116-1-vishal.gupta_1@philips.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051A:EE_|AS2PR10MB7501:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ff0ab6fb-7d37-4401-5471-08df5572fd40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|11063799006|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	8RPoMneif5L1furX+F5+E4eAWBCSS3yim3GMSrjJYNOHpwpN3Sl5D43QbNtNEq6OW9mylUX/gR3h5osUzmbGbKRn5LQUCKBsuz6qyZJU6wpG+Wup9EP2WYgXOC35Kkl3T4FZ8taKtzHMsMkvNKOo4vNEPiPzU0rhNsOnSXAG+gjia+M6r4peOQVZDnuDXPRJljbYHEVXgrzHmdRhUCu+KvULOwDS71hOWyhWxwnWMZpPeOXs22vCIMih4IJXjIvsuF2tsVRAE37zI57hnTNLdpv/3VTbvew2D3cz34nnB3pfhGeJwK5o4PQ2x2k+tB+4ode1HvlUSmikYRVyYMHo+xYiAU+n47UvFvsVnX8KZF8FOMWZo6eVeEsQhre8i7pItcvxH37+u26w3Kowz3MJ2UJDH/CgS+LSxVDMp6kS/nd4xnCbMTrNP8d6xxMXyUUICm13lpSDCaZ/JtdpUBc+FWkLbvglkOkmWLdHnkspKPfnfDLT0ZCMvOP866uBCLGIi4/pM0IUD0B56m0Z/qgzsCwePIebSSDNiLvUHXbcYhnXxPTs3eJyUYBuwuonGCxKjpcMYuUvDVscM5+z9yt/o0GCAX/+aS4DUAFLx62+fhPvG17XgYyuTriiF3YVREkBIuyRllAWRL9EiG9KtDx72pnPMPxpgkLlUVhHuPMPfgA138Kz0hkwfZx2ZTLWp4p8tfi5TMiheFuBu663adluXw==
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YlyfOJSQnPqhqURKmYu3H7DiLKqf/zzbjLhjxHzvg05wyzwfIYLB5T9j/fYJMGew3J0l36rXuykIaV7bAYs0ULdN+vN2UvSSm5kalxVu9LS1XG0TXWhNb/GUS0Ta/OrBMWl/emzwBVAEPCPcvEJ6CYATQOIUdhd5GqQk5Nwq8rgCiOiApeZGK5M04niK8COQgCwen9lNPE73USDvGDNchJssfRZILLjoiY9PQM+tblH0XBkAqh/aDnirovdcg83ZQXa31tgytz+G8i+CWKE+kNasByUOafrvalAO1enTetQbEkEQ4WGAqumCp7PjKQqU2HbdoLG3RHPpWCqTVpqeKndYjMIsI51Jr7HEq8wVr5WqUdOTruTAv4Xl/c9TB6Y4Y5aBkm4IlTUodK9tb6+SscMLjt0QXgm7dndpZsDQuH8BMTKAzw0/PM5WTvcvpR62
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:34:07.2396
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ff0ab6fb-7d37-4401-5471-08df5572fd40
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051A.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7501

nxpwifi_save_curr_bcn() copies the beacon IEs into priv->curr_bcn_buf and
then rebases each bcn_*_ie pointer of the current BSS descriptor onto the
new buffer using the saved offsets. bcn_rsnx_ie is never rebased, so it
keeps pointing into the temporary beacon buffer allocated by
nxpwifi_fill_new_bss_desc(), which the caller frees afterwards.

When the RSNX element is present, later users such as the SAE handling in
nxpwifi_cmd_802_11_associate() dereference bss_desc->bcn_rsnx_ie and read
freed memory.

Rebase bcn_rsnx_ie using rsnx_offset like the other IE pointers.

Signed-off-by: Vishal Gupta <vishal.gupta_1@philips.com>
---
 drivers/net/wireless/nxp/nxpwifi/scan.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index e1f7438fceb1a..dca2dba49a00e 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -2703,6 +2703,11 @@ nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 			(struct element *)(curr_bss->beacon_buf +
 					   curr_bss->rsn_offset);
 
+	if (curr_bss->bcn_rsnx_ie)
+		curr_bss->bcn_rsnx_ie =
+			(struct element *)(curr_bss->beacon_buf +
+					   curr_bss->rsnx_offset);
+
 	if (curr_bss->bcn_ht_cap)
 		curr_bss->bcn_ht_cap = (struct ieee80211_ht_cap *)
 			(curr_bss->beacon_buf +
-- 
2.43.0

