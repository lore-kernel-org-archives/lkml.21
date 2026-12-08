Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765641;
	b=UfdTXvuo+HQNEbA1IVw8aorH47pfESOHKj5pZ36ruDRn+LzxCAmZii55lVPDgsx2BtIk
	 gpprhAYbNMduCLhlkh+OMR58ZMSF+g/Vg9Q3YnAnzf74sRmujZZbgqDIep53+VmaoXiVA
	 QCvXgElAcslLqrM1Sa3YMn+m7Q2T5WXloi6xd+//UuItDPxQ+6VW83rBBivM1rnhsAamN
	 Ao5kVNq0rzdrGh+5iZ1egSyWb7sa05UPzwRE8AqiuKztwfXZSfB8StyqPTrWEDFMqwJwj
	 RkFCQTUeukv2tUjACA48KAnHVmKhwYl5GPZbVUxfmyMnQZ90xWUVHrVrKZh8zqNiPNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765641;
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
	bh=7Jy5EgONWjzLtDL1MWb20jxjA/TxVlkf5njiR7QIHn8=;
	b=4BA6/9lv5/PhAGraUiL4X7mlDLnnIbHrn2R84S2RDNFA3+apnKIKgGENYWZnTuH+8OvA
	 VG1M8sKFk2qBai30cjxAJ0HZiKcQqNYoWK7Kuu6czeG5DbOercEB82e8uNeuEEKCN3E0O
	 CRtiApD3lxmQ3WNE/DAIMnkw5LLUiYWPs68tLEBa6P+izETXC7yHOY57HXA7UZxDJsy6B
	 fQBvVw6YD1BZYGZCxsv8yLkkv/FeP0COTvSDnQpbVEKzZPHtIyo155qGZtF2Vv1vgUWYY
	 xzsfbbjXB3lV0sfq7G+anSkOx08YJFZCp0iuK2uDS2tCD4By71kfgoikxYqXZLtzy9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=HnNst8CH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.59
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010059.outbound.protection.outlook.com [52.101.84.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E1B606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E1B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=HnNst8CH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mVUAOpCQbSmpRxjTIujY42VITshlXt/KZZXWY0fU+VnSkoBgyil6k6YxLzwnFp0Potl+y5PEqZGmhv4wHTH7rfWcr83bE9IS1bIruAuJTnyR+N0r+G/aZ5vkX3lirKTDibHAXh/X2BP/rIPm/8MVdTYj2fOZTtL21uQhjyhtSc7+JiD2MEZBcSnJ0TaEvexEcTUIJTBxYCw4NgwMNnUghp66V3ISQpjf9kC+6s1EjL6zKXZaiIqfmVs7dVw1mJdngcQzRXeSEeSCr7Dqt+GORlRXqEyLpAZ4d42M4u1fiHnCdtT8NiKmS0eb3vd13l6IUtjNAvqph96On7H0oToJ8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Jy5EgONWjzLtDL1MWb20jxjA/TxVlkf5njiR7QIHn8=;
 b=BCbW/vLoIle8atgwnfGBoM9+kqS3+J+FbD3xm4J/mIoM/azihSMIp0uHgnGsCOgcNZcf0iYOzLT0mIbq4iTKhYXsIycODkFAuZRaSl68DbETRIhVfiHtFhEuKQ5h5gcTB5mOubyQ95QThlhFT1/FyJHI953y9o7JQrFcyFlE1mSPE55M9IEHRHKNMTvr9vppu+WUwnbNhnOiefob9oRKriqGe++XzrX9TNSSjNbQ5IYrMjXfSuyGcyLR2seWRTBh9Bm8hIm7blpchpJ/yceoPtU6OsmiCoIxGC/eD5UjPaoIhrkX5EF5IMHBbrZ6A9D99iONYgPdH5utuu4fRrSG+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Jy5EgONWjzLtDL1MWb20jxjA/TxVlkf5njiR7QIHn8=;
 b=HnNst8CHPn19nOZrjiA/nON8Zshg+TfhCBO3BfrPaewq8zHgFIsoOsSkhjahhs6D9xUSGAlc3dxJfnazwT1la34S+H3AeNeHRyZYNQnsFlcFWaKlLy1geEzWU8X9PXXVi1Nw3RpfV6aeaXUMuLyB4jo7yZxSgnsXSMsBnYSv0yo=
Received: from CPCP307CA0004.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::17) by
 VI1PR10MB3599.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:140::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:33:55 +0000
Received: from CPH1EPF00000520.eurprd04.prod.outlook.com
 (2603:10a6:380:0:cafe::10) by CPCP307CA0004.outlook.office365.com
 (2603:10a6:380::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 21:33:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 CPH1EPF00000520.mail.protection.outlook.com (10.167.241.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 21:33:54 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id aoGKx8rk0f0UDb2osx6W9W; Tue, 08 Dec 2026 22:33:54 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id b2osxpDuCbtn9b2osxioeK; Tue, 08 Dec 2026 22:33:54 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id 5473B1800B5;
	Tue,  8 Dec 2026 22:33:54 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id 4D5A2FE0207; Tue,  8 Dec 2026 22:33:54 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: linux-wireless@vger.kernel.org,
	jeff.chen_1@nxp.com
Cc: francesco@dolcini.it,
	johannes@sipsolutions.net,
	kees+treewide@kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Gupta <vishal.gupta_1@philips.com>
Subject: [PATCH 1/1] wifi: nxpwifi: fix use-after-free when saving current beacon fails
Date: Tue,  8 Dec 2026 22:33:51 +0100
Message-ID: <20261208213351.3620596-1-vishal.gupta_1@philips.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF00000520:EE_|VI1PR10MB3599:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 0831a0ab-5343-493e-f4f7-08df5572f5d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|10067099003|261026140227099003|261026130827099003|261026135527099003|261102123227099003|261028144727099003|261022115727099003|261022075727099003|261021130227099003|261022105027099003|261009223027099003|261021135927099003|261021121427099003|261021123027099003|261021133027099003|261022113327099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	aZYHvVgINZFBp63vDywPfg21wU+maf4WQv+6pOBVDpAhC+PXZRk12wCZO5JcDcpYNGMO9sqOW/dB5/KxTcCS+OGJNUEZFxNRrMEF9//E5Ie6roQvgV/dXkhF1G41eM+AVwr33v3ouo83+8Lx4BY1pM3FZdxHdzWfVnoOlyuobGg61YhFytm2tkaiW9MyACURZRwcg/544XtBt3lA6qlXgyT3fIoDAYQTZ+9oRN+wa6DPvnRFZ3HwFWQjAUIgGkV9+CoVSIQM9tXZfKJT0JUW3H6c0uFwt1aPAi3rwdsMTvcYSqXTfui9hSzWvri64S8kN0Lst6JDPVo7et3ElKm8kcffJN2sPFi1/esKwRs4aLa5fF3KEUKkrFC2ndKcJyYbVrNt67mzF99siY3XeU6TUYek5Ki1K6G4V79LBbWj9UTf1idE7PG3oHRhtQHFamt82NnE5d3C1HFAPVX4KjDYAtrufkp8o8FYy2vFLJSqaL3lzHFSQw7zaSnATItsMXbHzPXAvThQ+1Y1CJG08v2wRcWAvWQceUTqGWvRTPOY2G9m8HmZYn6s2wFQ8YvNzN6kxCPNXKqj9oIzw74B+6UGBDgJKlbSPROkIxuL43j4g1EJLJ3xeiAyzZMtH2eQ1vEcTeWqIfd+3qlXYe4seoxvlqxwf/MtNCWxWAWQo16nDgPWWnsQ2LM4B1eI4rWevwQGXoFIez5GJH3iPes6u40GPw==
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(10067099003)(261026140227099003)(261026130827099003)(261026135527099003)(261102123227099003)(261028144727099003)(261022115727099003)(261022075727099003)(261021130227099003)(261022105027099003)(261009223027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261021133027099003)(261022113327099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GWsfG4mq4MG7NtahxBBUyQZQ97zpDJWLksya4cRdMoJLZRzX1eyhYm1vvtnygcM6r9GcBuXD2yotc2SXi5SnVJ3u4MGLEp7n+61jJRCqN37N6DTfqvNRt5/u+7J6WI8vXWeySQspIpd7D+/e+P8CGpTW4PQakU8oBCneWfihXFwtmoIRwPGlUIDNlQGfll++0H5GdrWYS9mBOFmR6QdJzT6MKOHL63yoy64uYsdeVzn8N6MitCyWXrCkHRb3CNtN+I5UEouM8S+iSWiBBkzN7r4BhlElsFbgGGNkjFy8tITFUji+M/JwQFQ1aaT3KIXqe8LRrstA/A4lUXegMu3iSGGa3RV5zY5RoVx2GU6LG0TuSzdsEC86OxESuqCsubHk9Ue3i/XzH+7lKo8zYVQxtB97Dd3wuXzI1AYNoP0z0wE04+E4bf137nPPe4IOoL5e
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:33:54.7660
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0831a0ab-5343-493e-f4f7-08df5572f5d0
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000520.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3599

nxpwifi_update_curr_bss_params() copies the freshly built BSS descriptor
into priv->curr_bss_params.bss_descriptor and then calls
nxpwifi_save_curr_bcn() to move the beacon IEs into priv->curr_bcn_buf.
The descriptor's beacon_buf and its bcn_*_ie/oper_mode pointers still
reference the temporary buffer allocated by nxpwifi_fill_new_bss_desc(),
which the caller frees right after.

If the kmalloc() in nxpwifi_save_curr_bcn() fails, the function returns
before repointing beacon_buf and the IE pointers, so the current BSS
descriptor is left pointing at memory that is then freed. Later users of
those pointers read freed memory. The same happens for the call from
nxpwifi_ret_802_11_associate(), whose attempted_bss_desc beacon buffer is
freed by the caller once the synchronous association command returns.

On allocation failure, clear beacon_buf, beacon_buf_size and every IE
pointer in the current BSS descriptor, reset curr_bcn_size, and return
-ENOMEM. Make nxpwifi_save_curr_bcn() return int and propagate the error
from nxpwifi_update_curr_bss_params().

Signed-off-by: Vishal Gupta <vishal.gupta_1@philips.com>
---
 drivers/net/wireless/nxp/nxpwifi/main.h |  2 +-
 drivers/net/wireless/nxp/nxpwifi/scan.c | 32 +++++++++++++++++++++----
 2 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index b25a6a4f29365..fb9636be1f36a 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -1084,7 +1084,7 @@ u32 nxpwifi_get_supported_rates(struct nxpwifi_private *priv, u8 *rates);
 u32 nxpwifi_get_rates_from_cfg80211(struct nxpwifi_private *priv,
 				    u8 *rates, u8 radio_type);
 u8 nxpwifi_is_rate_auto(struct nxpwifi_private *priv);
-void nxpwifi_save_curr_bcn(struct nxpwifi_private *priv);
+int nxpwifi_save_curr_bcn(struct nxpwifi_private *priv);
 void nxpwifi_free_curr_bcn(struct nxpwifi_private *priv);
 int nxpwifi_is_command_pending(struct nxpwifi_adapter *adapter);
 void nxpwifi_init_priv_params(struct nxpwifi_private *priv,
diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index 4eeba6700aa72..e1f7438fceb1a 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -1547,7 +1547,7 @@ static int nxpwifi_update_curr_bss_params(struct nxpwifi_private *priv,
 	       sizeof(priv->curr_bss_params.bss_descriptor));
 
 	/* beacon_ie will be copied to its own buffer in nxpwifi_save_curr_bcn(). */
-	nxpwifi_save_curr_bcn(priv);
+	ret = nxpwifi_save_curr_bcn(priv);
 	spin_unlock_bh(&priv->curr_bcn_buf_lock);
 
 done:
@@ -2642,14 +2642,14 @@ nxpwifi_cmd_append_vsie_tlv(struct nxpwifi_private *priv,
  *  - the SSID was not found in the latest scan, or
  *  - the SSID was the last entry in the scan table and was overwritten.
  */
-void
+int
 nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 {
 	struct nxpwifi_bssdescriptor *curr_bss =
 		&priv->curr_bss_params.bss_descriptor;
 
 	if (!curr_bss->beacon_buf_size)
-		return;
+		return 0;
 
 	/* allocate beacon buffer at 1st time; or if it's size has changed */
 	if (!priv->curr_bcn_buf ||
@@ -2659,8 +2659,28 @@ nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 		kfree(priv->curr_bcn_buf);
 		priv->curr_bcn_buf = kmalloc(curr_bss->beacon_buf_size,
 					     GFP_ATOMIC);
-		if (!priv->curr_bcn_buf)
-			return;
+		if (!priv->curr_bcn_buf) {
+			/*
+			 * The caller may free the buffer these pointers
+			 * reference, so don't leave them dangling.
+			 */
+			priv->curr_bcn_size = 0;
+			curr_bss->beacon_buf = NULL;
+			curr_bss->beacon_buf_size = 0;
+			curr_bss->bcn_wpa_ie = NULL;
+			curr_bss->bcn_rsn_ie = NULL;
+			curr_bss->bcn_rsnx_ie = NULL;
+			curr_bss->bcn_ht_cap = NULL;
+			curr_bss->bcn_ht_oper = NULL;
+			curr_bss->bcn_vht_cap = NULL;
+			curr_bss->bcn_vht_oper = NULL;
+			curr_bss->bcn_he_cap = NULL;
+			curr_bss->bcn_he_oper = NULL;
+			curr_bss->bcn_bss_co_2040 = NULL;
+			curr_bss->bcn_ext_cap = NULL;
+			curr_bss->oper_mode = NULL;
+			return -ENOMEM;
+		}
 	}
 
 	memcpy(priv->curr_bcn_buf, curr_bss->beacon_buf,
@@ -2720,6 +2740,8 @@ nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 	if (curr_bss->oper_mode)
 		curr_bss->oper_mode = (void *)(curr_bss->beacon_buf +
 					       curr_bss->oper_mode_offset);
+
+	return 0;
 }
 
 /* Free the beacon buffer in the current BSS descriptor. */
-- 
2.43.0

