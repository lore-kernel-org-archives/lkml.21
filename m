Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323624;
	b=z/DhHqhmfJKTwECNghNs7YtyPTGOS+Lo1Xhsh4t0nIg3KRqvgW+fX5soBSwUNwh1fe+H
	 Kp+Hnnw0qyKNMgBRncsUI+C7v4pDguWHnbrWpkehGuX4Bf7xmb6gq1DzkQidB+epuVrLE
	 M43JmO5Vke5ONhwcqqz5QDK2MnAI3JCNw6yRAReP/h2HDYeJ5pvnWTDKmnOMPRH5NLJ1B
	 gQm00LCwHful4kTEfW2bMS4Cegm6ISUpQZJkjufzFwHvRYRsdEgZnKlVobHJGnXtgkwRU
	 HZoSSyAojZY/TZpMmTQiScw5uJBqrRteXX8JyvmfkJ/txy0NIyfGwKM6c3fUO6QrmBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ujFDjkGrHAmNHSh6P6Hwbw21vJ9fGfIFL2G6BvAD3yw=;
	b=4V+PYBpcFrUjhCdctqKWEELmatzqTCqvdVH6JcM4j+ZPX+a8IRYD1GYUjdp1akqJInRc
	 bSFoAkpjiIWw4opAB45O+Ko/ifYFUJAAbIUG4sANmeu3nI2u3Pxsv1czWB3K1eU2fLfCQ
	 RguqXm8opxgANKRXje4Exz404H4fdzFg56/zRNmrWZ9VOLibZDrVyrQ9V2nwOh+LBMJnu
	 KsHWTaoWqOdHwx427E2EKHA0IUa1Sft4g9Z3Nw3GILkO7lcS4YoTn4xXRopQpkhkd07BS
	 8eXfCyWm9k9rDBpYK0wp24Xc9ZDyd9Rym1VoZHaSJ+hR/qCt04qnToAbT8z2rLvVSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxjR06oD;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E3D606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E3D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxjR06oD
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso689545e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323622; x=1796928422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujFDjkGrHAmNHSh6P6Hwbw21vJ9fGfIFL2G6BvAD3yw=;
        b=JxjR06oDkQJGUimfaZFVtMoUQ8hsPM4wTkVF9db1Rvj0okdQuyVmp9/eLOak8UxKN6
         cxo4D5QD7gEbvsPFtm9qs7Dpq3OK7jgfWcnx67dnREyQgT1kpYhKE/FYeRRNZqsCzgSH
         FP4t4yrPSTrgTNbNAiZA9RHOdaXjlPZ6ARSr2c9Q4dt1wv7NNPBhx1fDZnlkRKzFQaRX
         TRuIWwlxBtMjmh/wUxvxBAvumMArXSm1rOg2n4ySPgGkleKMeV9ZSm8vhYmxVfNCX+xx
         RJdPg4+I5QbPmB9XgonvZWozD6UFwIFa3y9NaqE0Zc14Oa1bu0qd9LVaHKTKgScfKvRj
         jLUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323622; x=1796928422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ujFDjkGrHAmNHSh6P6Hwbw21vJ9fGfIFL2G6BvAD3yw=;
        b=VI01gO4h7smQ9sTQzOxfu1T3tqTLuRSI8ntV6z9hVfCipDBTcPtrofQFEhA4y7qywp
         EVEVOF5C6C9DUcGXyrHcWZIaeB+CI+Fhaochab4JRIffTJtcArZVXuTDfIxZOmJ+oZs8
         lMoM8k7EoNvqdbWMtCtValth9hIN9ihpmFDJcUBnu6WQSa9GXlbtCCX6Qahl5XWWX7bx
         D16NPRyIPEDK3ei5+YMFSGLeZYKZuy4hoxkOxMdXA41OBecmQoqeQlnyQco6E6OIfwmc
         BLvEGEKFMCzkIUrEfTVPfGYJHJcV/jfk23ONZ3fgiIuCATwTKszviU/2arKATSLTdXQI
         E/HQ==
X-Forwarded-Encrypted: i=1; AL+hErEFkT5i7hn7vWtG6bqzETHpTbG7LundBgP5399lklml7XBzfrV7pKfHu2DpzFx7DL6lLO6HS/0GNOX9w1E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/91fveFmc1mSHCiJVE7CdMCie+7HpMsWYgYdBZlBQLptT+cZl3
	TaSsmlTwV5WWY45cvTaPDLlSmu9aC4oL/HZEGd3EZke6d6xx7VmPFch6
X-Gm-Gg: AZFdTZchqZjafIKEZGWrsk7l68GE+zNj9Wq6iDQPL+MZt5/Iwzwhy6pyjTgbvwZ6VtA
	825GGDiSf9N3tB3B3+yPnsxEomxF9Xpbi9/HbFEDrpTWjXjPMuXL4OS00od5ZGGV5y8HyHPkK8z
	+G/Cn6wY6+5oFx655IQAEcvOP1DTFguTsN6VVeSzuTWtaL2zc+MoMpphFQoegncU8S9yjXQmvuj
	X0FL63KFhuXsMjJ+qStNp9KP0zTAxxf3/baF0y/x+Z40FM6CwxhCpJqlvCkwVCFY7WeVrmrrZcw
	Z9H38R8DZCV/NSqdN5F49urrK1iPJ2WWakSEpwEDGOLbHKmD3hIph32mU0MBOPcFJVKcn93kRL/
	bsGZMkpmmmCQ2BEIwn1E6Ser0pk5s7NPxTGRwxO0JUbcCBQfWCypiLu7BYV6VfEs0OmbjWdK4KA
	G/CsB+xqDlbTGd6OVHrGWdA/SO6ignJJ9+i5olTX1jb08tBzn8OvJ+yymRCEa4/lGQr+OfxtDA2
	biJ34X0F+TZkUf+st3U7NBlHNQcb4DZ36uO+qj3Of+iEWhLk/qKouUM7vQoN2fjFGyK5tkfyJLx
	pP7cWGm9w+nbUerfSYwrwldWln/R5tYhr5cNq1i3xZKFbxlUvli5ey5W
X-Received: by 2002:a05:600c:5306:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bb887c9af4mr807045975e9.4.1796323622335;
        Thu, 03 Dec 2026 10:47:02 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm868004f8f.12.2026.12.03.10.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:47:01 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v17 1/3] wifi: rtw88: download the beacon the reserved page was built with
Date: Thu,  3 Dec 2026 19:46:58 +0100
Message-ID: <20261203184700.3636262-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203184700.3636262-1-mehmet.fide@gmail.com>
References: <20261203184700.3636262-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

rtw_fw_download_rsvd_page() downloads the beacon twice: as part of the
reserved page, and again on its own so that the firmware gets a TX
descriptor for the beacon instead of the whole page. The second
download fetches a new beacon from mac80211 instead of the one in the
page.

Each fetch advances the DTIM count and, during a channel switch, the
CSA countdown. Two fetches per update step a countdown of 2 past 1,
and mac80211 warns "beacon TX faster than countdown". Keep the beacon
from the page build and download that one. The hw scan, which downloads
the beacon without a page build, still fetches its own.

The hardware writes the DTIM count of an AP beacon itself
(BIT_TCR_UPDATE_TIMIE), so nothing on the air changes without a channel
switch, and this is not marked as a fix.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v17: no change
    Changes in v14:
    - dropped two comments that repeated the commit message, reworded
      the commit message; rebased on the rtw88 firmware recovery fixes v4
    
    Changes in v13:
    - none, rebased on rtw-next
    
    Changes in v12:
    - the commit message says why this is not marked as a fix and what
      mac80211 reports for the double fetch (Sashiko); no code change, the
      tags are kept
    - rebased on patches 1-4 of the rtw88 firmware recovery fixes v3
    
    Changes in v11:
    - none, rebased on rtw-next
    
    Changes in v10:
    - none, rebased on rtw-next
    
    Changes in v9:
    - none
    
    Changes in v8:
    - none
    
    Changes in v7:
    - none, rebased on rtw-next
    
    Changes in v6:
    - none
    
    Changes in v5:
    - none
    
    Changes in v4:
    - none, rebased on rtw-next
    
    Changes in v3:
    - the beacon out-pointer is initialised in the caller

 drivers/net/wireless/realtek/rtw88/fw.c | 32 +++++++++++++++----------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 09b5836540c4..4575073d0149 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1622,7 +1622,8 @@ static int  __rtw_build_rsvd_page_from_vifs(struct rtw_dev *rtwdev)
 	return 0;
 }
 
-static u8 *rtw_build_rsvd_page(struct rtw_dev *rtwdev, u32 *size)
+static u8 *rtw_build_rsvd_page(struct rtw_dev *rtwdev, u32 *size,
+			       struct sk_buff **beacon)
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct ieee80211_hw *hw = rtwdev->hw;
@@ -1702,13 +1703,14 @@ static u8 *rtw_build_rsvd_page(struct rtw_dev *rtwdev, u32 *size)
 	list_for_each_entry(rsvd_pkt, &rtwdev->rsvd_page_list, build_list) {
 		rtw_rsvd_page_list_to_buf(rtwdev, page_size, page_margin,
 					  page, buf, rsvd_pkt);
-		if (page == 0)
+		if (page == 0) {
 			page += rtw_len_to_page(rsvd_pkt->skb->len +
 						tx_desc_sz, page_size);
-		else
+			*beacon = rsvd_pkt->skb;
+		} else {
 			page += rtw_len_to_page(rsvd_pkt->skb->len, page_size);
-
-		kfree_skb(rsvd_pkt->skb);
+			kfree_skb(rsvd_pkt->skb);
+		}
 		rsvd_pkt->skb = NULL;
 	}
 
@@ -1723,11 +1725,11 @@ static u8 *rtw_build_rsvd_page(struct rtw_dev *rtwdev, u32 *size)
 	return NULL;
 }
 
-static int rtw_download_beacon(struct rtw_dev *rtwdev)
+static int rtw_download_beacon(struct rtw_dev *rtwdev, struct sk_buff *beacon)
 {
 	struct ieee80211_hw *hw = rtwdev->hw;
 	struct rtw_rsvd_page *rsvd_pkt;
-	struct sk_buff *skb;
+	struct sk_buff *skb = beacon;
 	int ret = 0;
 
 	rsvd_pkt = list_first_entry_or_null(&rtwdev->rsvd_page_list,
@@ -1744,7 +1746,8 @@ static int rtw_download_beacon(struct rtw_dev *rtwdev)
 		return -EINVAL;
 	}
 
-	skb = rtw_get_rsvd_page_skb(hw, rsvd_pkt);
+	if (!skb)
+		skb = rtw_get_rsvd_page_skb(hw, rsvd_pkt);
 	if (!skb) {
 		rtw_err(rtwdev, "failed to get beacon skb\n");
 		return -ENOMEM;
@@ -1754,18 +1757,20 @@ static int rtw_download_beacon(struct rtw_dev *rtwdev)
 	if (ret)
 		rtw_err(rtwdev, "failed to download drv rsvd page\n");
 
-	dev_kfree_skb(skb);
+	if (!beacon)
+		dev_kfree_skb(skb);
 
 	return ret;
 }
 
 int rtw_fw_download_rsvd_page(struct rtw_dev *rtwdev)
 {
-	u8 *buf;
+	struct sk_buff *beacon = NULL;
 	u32 size;
+	u8 *buf;
 	int ret;
 
-	buf = rtw_build_rsvd_page(rtwdev, &size);
+	buf = rtw_build_rsvd_page(rtwdev, &size, &beacon);
 	if (!buf) {
 		rtw_err(rtwdev, "failed to build rsvd page pkt\n");
 		return -ENOMEM;
@@ -1782,13 +1787,14 @@ int rtw_fw_download_rsvd_page(struct rtw_dev *rtwdev)
 	 * the beacon again to replace the TX desc header, and we will get
 	 * a correct tx_desc for the beacon in the rsvd page.
 	 */
-	ret = rtw_download_beacon(rtwdev);
+	ret = rtw_download_beacon(rtwdev, beacon);
 	if (ret) {
 		rtw_err(rtwdev, "failed to download beacon\n");
 		goto free;
 	}
 
 free:
+	dev_kfree_skb(beacon);
 	kfree(buf);
 
 	return ret;
@@ -2346,7 +2352,7 @@ int rtw_hw_scan_offload(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	rtw_fw_set_scan_offload(rtwdev, &cs_option, rtwvif, &chan_list);
 out:
 	if (rtwdev->ap_active) {
-		ret = rtw_download_beacon(rtwdev);
+		ret = rtw_download_beacon(rtwdev, NULL);
 		if (ret)
 			rtw_err(rtwdev, "HW scan download beacon failed\n");
 	}
-- 
2.56.0

