Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376232;
	b=eKCRgDXMJeIBcWYWqTF9sxCmujcdofioQMpF5BDvOoBn8dXXfSFLyP9rjVOROdyLemm9
	 EhLqKA9w7I7U5Sh3o0Tth/H7wrPyUw/LGlM4zOLTUmWYO45mAhxqO6VYWK9oDmlCI4F9o
	 6lOdALZlPHd4SWxURZr0Tu0RAHx7t/GVVkLUv0XtHgB4tB3LahB1RZhbqr2hWQ0k6c+91
	 tDGeJg8Nzs/A5kqG1yk6gkC+g7UTOzt51/mQEbjNez9pEQGOyvEfp+XlkaFASHd2sOxKU
	 yi8aUVlSYnNHHlfKfCJJAlYRdAJM+QqNiJXXcglaAZ632cSmSuscwW9HhmoJclQ2knw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MuAbMi1pmtmMP0/5EZ4vswbY4hVSnJ2yQv7+UU7tzR4=;
	b=kP1gRXFOwsmddi4q2LXybjb00XdM/er4Z1ewwwXQkqGxjYeUGhvqXefaC6EsOgbf6u2b
	 HgUjlBFIoHl9rxEvhB+1HP8vZrio+1ckkn8g0Eg5r0AJkWqc7HnrmEsYp/mt9eBLyrqH0
	 rQJOJkbPLUOjiHhu38k9Yz9BzMC7xov4bpuxAtOzygeBQD+iX9jBVy/N1PxKMFgByTwDE
	 bmlodGedi7Sj4ay3WVee/dlfcntfNkw3rZbbTQj++ExEUsVz3xIlb3ahnvI2/9D+8QRKU
	 nO4om7dcd5CqHGxf3ZJx/qtqr2iHLl3FSbTi3OGHeX2I/1qODQ0+1fWQELu9WOscUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yswp6UO0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19A8606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yswp6UO0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4385705e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376230; x=1796981030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MuAbMi1pmtmMP0/5EZ4vswbY4hVSnJ2yQv7+UU7tzR4=;
        b=yswp6UO06txidtvcAT/cnZcGENp6yzJ2c9kAAi0gN3S/I6CGqGPctY8sMWR7UnGHa7
         XM+soRyPiCVYHHo6a4QD2MHSrK/RYYcMdiIczktslEzr0HKXfg6HwaJgHdtpvZUmAPy2
         thNPRbHy3WCp9qQEz78jfr9qOUw4GP3ZR9mgUl7iEZCEusO1l04EFakqEb4tLuZcgDAL
         AE277+EpcsGrEBtdEb3v+pvzqL68o6owE8DjFjyvJAPESmpm6yylWq3KSPdgWaOYKNvM
         G1HBv9fYn3YWkbrXsH4RcD6YmVLHF2p5TuDMZ1ZoAj6/DuJFRWFSsQJsaipkPDZqQJuD
         ZjpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376230; x=1796981030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MuAbMi1pmtmMP0/5EZ4vswbY4hVSnJ2yQv7+UU7tzR4=;
        b=OFlrNYDQ73B+npGWbbU2gFi/TnQdjwbrzGHNWj5B4b5EEeItRi3eGpWIQsnSFaFmqs
         VxCN91b6wh8EMX2zJ7C9+fyHMWIEkhJOO7fLnT67+e6eF1Yu9eg5H/jpXn12TbO8mNh2
         FzTa3yCXGPu1GrwtUNHPD0kP8ULQSyvm8j6J97IYy4p+P7xCvItAG0GT7278dFNK+wrl
         YXmLDYaUtZDLZC4DGcSyzNAuD3IO3s4n0bK1/UMyMZ67qEN4IDsJ3YHzORf9aWD5H5oh
         irVg4eATTrDCzEsQ8mJAnxuUO1vyv/NQk0V9pk/yE1YcZJxK84d0h6fHSTelUkTPWycU
         Wcgw==
X-Forwarded-Encrypted: i=1; AL+hErFnFqJRz9O4UOvQ3URCrCwSDKSlpvZvkQJOAG3jtyOYzLz2kjKK9R/QeUjl9oJxsRm4bWkFxXAGWA1Y+Ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z907wzPoj0pprogWJWKfxoE/p3E7BVSaUQlXg5ThndKOIMm3E7y
	9TDd8c2GX/3E/GjAYUQdVKcxWE/N/+IcYtnEjtvupBfqSnRJ+PwGH05F
X-Gm-Gg: AZFdTZcMGlh4rrLtG4uthbmbS28YrlassaKuGSdBtRTy3sl4N5aG14Anyg/Tx9JM3UB
	LMAKCiSkb+51zRHnTmGpNtvjS5d7J1k5CwW2gmBwpV5CQoW/sil7LGR3QbpRpKsnz5DuHIM7dy1
	hTuDQ594qdjjNUVMuwysYk/VGQ0EWUgoE/fi9yEfjX2F5JjGqWvKoa08c2Ifumv3W2J/eqmUp6a
	xmsPpXhLY2FYk9o5JAB5cU5VgE0p1gH+Pa0JlHI1WTJZEm3mucwbMXxOdUW+nxdwo2b1B2gMosX
	d+SPyZOSzHgMLTfpA/UZwWnOmGCUGJyhfkASdTyiHThWdX99PuwtOHJTmHsLS150Tma8vJfv+jL
	Sd/0BmvDgt0471eNG58r6GiLJHfTLo48AqgtPCXaOZ6TtRt6+gXgvMPaefkG4OkduoCcd6Tcjhk
	w4nkbkEN/grJrWls9FpB8clAxxLkN/9KsxBuH1dRw/9CquBhA9AwMIzIYmzt/WaDupv4B6MzUfO
	0FrYq75taAOOzlpVGvAl+ICVgQ5zKUvstzvnXeQbFtloV/SmWY8OSoPLxhrn9T47bKw2A7sKvPM
	hPRIrgIokVJeMVaWPGHmN5wsVk6axTIFWC4=
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr20882255e9.20.1796376229984;
        Fri, 04 Dec 2026 01:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm143279705e9.10.2026.12.04.01.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:23:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v18 1/3] wifi: rtw88: download the beacon the reserved page was built with
Date: Fri,  4 Dec 2026 10:23:45 +0100
Message-ID: <20261204092347.2233531-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204092347.2233531-1-mehmet.fide@gmail.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com>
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

rtw_fw_download_rsvd_page() fetches a second beacon from mac80211 for
the separate beacon download. Each fetch advances the CSA countdown, so
a count of 2 steps past 1 and mac80211 warns "beacon TX faster than
countdown". Download the beacon of the page build instead.

Without a channel switch nothing on the air changes, hence no Fixes tag.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v18: shorter commit message
    v17: no change
    v16: no change
    v15: no change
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

