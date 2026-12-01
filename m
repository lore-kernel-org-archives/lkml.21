Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112526;
	b=C0aNVChblr0++FOfAvfn2yRU15XB8MCwYa1/DBmR58/dxcE8w6bnGz6WeewYVyVnzfi0
	 niBAf6WooOIg/mBv5ceew8PzItw+6TdmPNDG/sXnpxNx44nZsgJlxXtW2/6hBHlLxUP0b
	 NaTibiDWvCWRwyjFaJCX4ZzbmA/Mz5W8WyNnteXXyfYK/IfbfpQ8sv/EJtpwVyJanqbAq
	 RcAUJuEXCgXYd7/pBsqMw1G2/afs/kckptp7RM9gAMJ2rtvfZXSFUEgHEVC0TsvTDnqey
	 AV+76Dfvs6vqK8fkWVl0SoGlCgyGY9lvFPaqouUBuWlx5zyrSw8i+CCklZ1lTYkZeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fO2eIe95VRSOU1KijFAbx5NDCPAQZnU3pyzGbtCTNiU=;
	b=tKCB6VX98JNjscrH4fuYBbL3E7UETXrHFpZpzzwPXTZIeC1v3D8oyI+4F1jYicm4D3y4
	 nXc8I03ReAoVhzMBx7Vw+PmKt+XO2bpihtKXI+QvtaGdyIzhM1iQ4T+OdNcjHmUKyS2s9
	 FJ0xodOkjJzz2IIdqzArH9FvaB6r/9wzZ/rH66A2Ye6D7N8sJXWW9d+GuddE3p3SAIlcB
	 jG52WKbYyUuuqdU+QVp0ySMVpB3xJGk7qLLRYsbrctBvdHpQbgk5w0LTqsz1CaVcI/iwy
	 ytJV8yBnquuIutWp33yaN2VU3rNnGVrH25g0ZkeGxaGy9sf+4AOE/eqDSARxHHfyWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5dI1zZS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754BE606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754BE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5dI1zZS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1545221f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112525; x=1796717325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fO2eIe95VRSOU1KijFAbx5NDCPAQZnU3pyzGbtCTNiU=;
        b=A5dI1zZSD0KtZRHDT4gSsBI1jzclmUVTEz1XsptRsV8ciMFP+NNitKuBQNLKAinskW
         ixos3jImDFdPb/lPVmRGZLk+GCwz2BNhgXTwH3BUMouZlkQyFvQUD1apXGTFsUXv99OB
         Wvg6KvMY6+CbXIHch4jatIZRtxpz+Eyd6jJDt1pvqeFpFn5X9pT6BQoc+W6tVV830St4
         mKG9PzhBGxDfvbOi3q0DhlWlzaNqK98mJTOvx491gI6Ei9ozhYKXWZ8vK0TAR5/5MJo6
         x0b2OTcanqGAB2RM9uvjWXfZM658FwmM1/dhPC7o9BvTImaOS2P/0mD8I0wNLsKoTuc0
         ydcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112525; x=1796717325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fO2eIe95VRSOU1KijFAbx5NDCPAQZnU3pyzGbtCTNiU=;
        b=EedxzHXG/LSN9c+hQpqrmdC0/u4wHRTM1buezKxbaGhWSgT5TBcN24zgYf+EVcL3Q3
         I6d+4pWvYCH4TBc8vJjKRJMqg30lZJMjkWgj0pUu1qRdOIz40sfxrCD88vUYoJF5BWNt
         q+2oiPK8+vvk4oIITbhKBDcYjDt81lQ3SRkNBOVYDubLaJiIGvGJmP/Ej783cLAXV6QZ
         uDw3hUoqgr1NxS4AnGW4YZ/bw3MbFbsgn9VT42nW7oqCJv+JR2ouk584HkV1eeOH1Uqd
         3l7tmOglPsxRFB+3pVvgVyogOQ0RkQDo+eu6jzSrUVXUe+rg7xDhrD+3CYCHBdQ+xCFs
         mNRw==
X-Forwarded-Encrypted: i=1; AL+hErENSYwdlUF5Z4dl01ngLvOF5AAaFdx5YoHtn/6c/7bmu6/t0urDT+n8XciDL8ZeN3AZIzjhCB1ms1HL0q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/mQQgZvuv4+qwTMRfgX9Crbi3QOL55iGmNAElxPFyZriUbBQM
	Dir/AOpzQp9Nm/OktD2aBBi1vTRht+1uH3NjEf6ybwccsFuhZP/vKhUq
X-Gm-Gg: AZFdTZejOIxB+bIbIhd/R31I6TvZePKpXvtXW+IR2VlMJTxQ7lOSRMgmIPYPOFKJFg5
	j7AMW2hXqiKNi+qK5A864ek1akjCbCFZsSGZfyHNY+yKghjoC5GMpmRDdgZ9nhjLGgDhbDPeRRN
	uTYRfcPT2G6c3TdbYaWy7SN89fDEL2fpffM5GJ5yPGfwyvSOtonxmzFl7+T9xw6jSgD4I1Ladf+
	WWPOWLal+uBwSu65wrwJNhcyTHoZiLMeYFut2paVAv+tZ4/qF2R6BUJs3txbwVHo/VGd1GyC63U
	ESFGUKgS38uD/beqNOAhfeW3YN+aFr9Bsf9j8heNBr6DEJVoE5uzDDJuTpEbLVi+Ussg1riSSkF
	dqNyPjEMXD30mGycU3Ys+7qU1OKILOqJfG1gm/zYHuJkIYNNtW+7oGjfu+gIqaYxgNlswFJNddc
	QX09r7BhJYHqwYb1YXaS7abgjdm4M45ifZVysG9NmLIhcKDokgSQzAeFLPL88C37rdJ8Sq7AlON
	APTMgIjCrjQwNS9knn5Xqh2rImvFgW/wdYGik2XSmRGEpnfVozf5NQdd96mK6EQwPXb7j0sS/MQ
	lJltlOjPEs1sB1FKBTm3Rv58ZeYnwJbEghQ=
X-Received: by 2002:a05:6000:2681:b0:4a7:dcc2:a36f with SMTP id ffacd0b85a97d-4aa5a2dc7bfmr94801049f8f.26.1796112524588;
        Tue, 01 Dec 2026 00:08:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm76148685f8f.59.2026.12.01.00.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:08:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v16 1/3] wifi: rtw88: download the beacon the reserved page was built with
Date: Tue,  1 Dec 2026 09:08:39 +0100
Message-ID: <20261201080842.1733777-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201080842.1733777-1-mehmet.fide@gmail.com>
References: <20261201080842.1733777-1-mehmet.fide@gmail.com>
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

