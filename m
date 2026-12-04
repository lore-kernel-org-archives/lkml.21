Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376233;
	b=v8L/utU3Kgq8bgFxaxsP/o/3RuUOB338jr3RJ+c1uwS/vkOOl6bVyjQoTqKlFnnh3EIL
	 8mPL4Q0VrNAODFb60oKFnP5pp6eDnzLN7mL3c9PbMnLyr4U2sIe/+btAgYG0EPyZEtnGP
	 8DzsTKeoFtz0w9l9Nb7ImtB8uO2JlXJudmyvOhz1cEVCaYEZN90GLCH/PGdgrLaiRCrKO
	 h8S1pIPo6Vh1OqnSjwMYgNqc46zFmZSojYOQni7GJXeC0pKSnQfmbEwdOBl6AetMfur+i
	 /t9kmKkyWp/aWbF/C0WaVRJlONOiNflfg7owL8rd1H+t+J78WeOFx3g0u3/FZe3eMdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z3y6VzMLXfDWt2HfL6S9UTNUV6Coeda1zXkrh7xgmGA=;
	b=gTsjAZOJ/MF/9aZFLQjRp0ucSesFIQkaOWZk6kUZadgV5XpjK/jTesb4N259nH094jNI
	 2lnmnAc8Eu8hHhywLbFuj4zdx/FR61PZEWBrefAZ1ItM6Il9zambTGOQOaGdQjLJ4F/Je
	 /zBZabi3Nh9LBiwI74CYqvnm2m+lM/+nIaRhN6XtP8+Jy7+qU+L0SIUIJS8/wHl+Lqk4P
	 6dSl1lr/S0tcvuPjHV/UoiAVQypsOGkdJONfwi+tWGME9zCK0pSPskurpRC8OUM6+T/KQ
	 kyYi80WUgz/vwJCw5xT/oAGoevexWcFCdKmEBFByuJ3hArzbq7tBoesO5oTQ+lTC26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sh4j41h0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3688A606A69A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3688A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sh4j41h0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so6633255e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376232; x=1796981032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3y6VzMLXfDWt2HfL6S9UTNUV6Coeda1zXkrh7xgmGA=;
        b=sh4j41h0PEJeWSJBRnkV7eAqMvN6mWWBKqgcgo2lAiCHkrZQLvq6xcjS0/fy+LQ3ER
         ZV4UyeOXyTPf7p7JapILK+ehx15anRgZQL34HT/KF0s9EYYpdEVUaeWY4T5U9zD2YF3S
         s/Iav8W5XOVEWVOBTJ7ZaWpqKwAPWe+uS5uWwk1EaDs5037iw6gh3yIAurzs2v7AOypu
         s5Np2sDVcJOAaRLUkvPhKzuLrjPWporrVp3qf75x0LqHgzGSd1eCAmRtqyX0xpWSJKjj
         PfiV6TbUbtLzrhemDMGKbU+3XifjteZwGOQvRCdIERxWW3/Fl8fO1cmbLhvWqA/U9sXE
         i8eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376232; x=1796981032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z3y6VzMLXfDWt2HfL6S9UTNUV6Coeda1zXkrh7xgmGA=;
        b=bqXPzEBURe8kePKcpjRN1yNrzJc7KVxMXkmXz/rjB/NRnZX3PFCP/dZNr3jo3uC9dV
         T9tEvAB7pjzGuK3O2AUmv5Y3hYuTgFR761juVOVGTybUnIsUZTiY92kJWlQIwd/xpRFg
         YdvZjE6HPu3JxODuI+z5aijVDsl6x7zGbbx7T5gkTQxAfyUEJg0rNmAfnEUQOnjY9oj4
         J+QuIYJo+wEAhsqQVUCHrxFaC30IRFfMQmcJnKhccHIFxFUOrGn3e7YjPxtkc/ty6f55
         f3iO7UDRP/B51PnFK43si1Pmo6HVrdWo5/yd2thEvUwG3FdsnnXck2qvoFI/ZwdxvemO
         Rsbg==
X-Forwarded-Encrypted: i=1; AL+hErEXGIv6qp4yWXMfkcCLULkTdif7RLzr/bVPoNUua377Ro+f0u0mK20Vf7QW3/Swlh0jxaUs8w5LdMnGZ7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zox2Ho8gOGtxUzwkmHaZyob2P+6HVdyWS3xODI5ZdCzVtJ8nm
	jfP6OaHeEX3m/7/yPBItqzayAfpHxxfcBOHtEOSHsPT0ZoCXqGKOurdE
X-Gm-Gg: AZFdTZdyQriF6j8gbIdxAJ00lGuJFvkx67jREAAJZp9jK2V/Z/ovRoxuuQDsB0bXSoj
	UrGvZWE29TlWDXqRvdPmFvzEqQTXevpX6d1ngx06UYcqbtO+y3OEc5YCy02usHFTT8H+lIMqNAx
	TMij45PhLwQvmK+osnziOV3+4xJKC1ZDSgYG9rOHZZToO5I5U/Th0Miy8WPLNE2t3TL6ra8Mio5
	XsMR3bXIdqfZ2dvuzBfTXJXIIv7E8dK7JWRcoxJVafcGTN70ue1xe859dfHtqn44Q7kaZDD54rr
	k3bwUSOMAwuDsxW6+uWP/uCC0/RuTWgL4qYTaRB6qicglrqxWZRLfM2oYyTQL0kI+bVLnnAIWCC
	raKbe6w8qqrNa4LwWMG503e3tXtcCSP9ajJFLWB5kyFhVQt8tfkEIRGLmsQ2zxDW3tHprvqZmEP
	aJq/mgzMAAcyrSqwOvDT+tYIc9oBiuQh44RWmaBiiPsOBo7PpDYDeFBrFAqkeLVQY2jh6DdClXg
	/FOWZSWls5pfM2JH3dLYfouSsfk4MGwcDt7VqGU3Bl5wbmTs+Y1YXTRK9jEHbnP9+dpJX6lOq8V
	suRH8zcxjqTQFqu0m1KHIpEIz24RRxQm/CdA2xtKjBNTKx7XOR4oiLMJ7w==
X-Received: by 2002:a05:600c:c4a2:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bbeb894516mr25177405e9.13.1796376231581;
        Fri, 04 Dec 2026 01:23:51 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm143279705e9.10.2026.12.04.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:23:51 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v18 3/3] wifi: rtw88: time the countdown downloads from the TBTT
Date: Fri,  4 Dec 2026 10:23:47 +0100
Message-ID: <20261204092347.2233531-4-mehmet.fide@gmail.com>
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

The countdown steps run one beacon interval apart regardless of the
TBTT, and a download close to a TBTT keeps the beacon off the air. Read
the TSF, as the USB chips have no TBTT interrupt, and run each step a
quarter of the interval after a TBTT, at most 10 ms and at least 5 ms.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v18: shorter commit message; Reviewed-by from Luka
    v17: no change
    v16: no change
    v15: the CSA fields renamed for struct rtw_csa, no other change;
    Acked-by from Ping-Ke on v14

 drivers/net/wireless/realtek/rtw88/fw.c       | 75 ++++++++++++++++---
 drivers/net/wireless/realtek/rtw88/mac80211.c |  8 +-
 drivers/net/wireless/realtek/rtw88/main.h     |  1 -
 drivers/net/wireless/realtek/rtw88/reg.h      |  1 +
 4 files changed, 71 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index d85364cdedaa..f13c68e622e7 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -3,6 +3,7 @@
  */
 
 #include <linux/iopoll.h>
+#include <linux/math64.h>
 
 #include "main.h"
 #include "coex.h"
@@ -1815,15 +1816,60 @@ bool rtw_fw_csa_active(struct rtw_dev *rtwdev)
 	return !!rtwdev->csa.vif;
 }
 
+#define RTW_CSA_TBTT_MARGIN_US	10000
+#define RTW_CSA_TBTT_AFTER_US	5000
+
+static u64 rtw_fw_read_tsf(struct rtw_dev *rtwdev)
+{
+	u32 hi, lo, tmp;
+
+	hi = rtw_read32(rtwdev, REG_TSFTR + 4);
+	lo = rtw_read32(rtwdev, REG_TSFTR);
+	tmp = rtw_read32(rtwdev, REG_TSFTR + 4);
+	if (tmp != hi) {
+		hi = tmp;
+		lo = rtw_read32(rtwdev, REG_TSFTR);
+	}
+
+	return ((u64)hi << 32) | lo;
+}
+
+static u32 rtw_fw_csa_margin(u32 interval)
+{
+	return min_t(u32, RTW_CSA_TBTT_MARGIN_US, interval / 4);
+}
+
+static u32 rtw_fw_csa_after(u32 interval)
+{
+	return max_t(u32, rtw_fw_csa_margin(interval), RTW_CSA_TBTT_AFTER_US);
+}
+
+static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
+{
+	u32 rem;
+
+	div_u64_rem(rtw_fw_read_tsf(rtwdev), interval, &rem);
+	if (rem < RTW_CSA_TBTT_AFTER_US)
+		return rtw_fw_csa_after(interval) - rem;
+	if (interval - rem < rtw_fw_csa_margin(interval))
+		return interval - rem + rtw_fw_csa_after(interval);
+
+	return 0;
+}
+
 static void rtw_fw_csa_queue(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
 {
 	u32 interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
-	s64 delay;
+	u32 delay, rem;
+
+	div_u64_rem(rtw_fw_read_tsf(rtwdev), interval, &rem);
+	delay = interval - rem;
+	if (delay < rtw_fw_csa_margin(interval))
+		delay += interval;
+	delay += rtw_fw_csa_after(interval);
 
-	rtwdev->csa.due = ktime_add_us(rtwdev->csa.due, interval);
-	delay = ktime_us_delta(rtwdev->csa.due, ktime_get());
 	ieee80211_queue_delayed_work(rtwdev->hw, &rtwdev->csa.beacon_work,
-				     usecs_to_jiffies(max(delay, 0)));
+				     usecs_to_jiffies(delay));
 }
 
 void rtw_fw_csa_start(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
@@ -1838,7 +1884,6 @@ void rtw_fw_csa_start(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	rtwdev->csa.vif = vif;
 	rtwdev->csa.retry = retry;
 	rtwdev->csa.count = ieee80211_beacon_cntdwn_is_complete(vif, 0) ? 1 : 0;
-	rtwdev->csa.due = ktime_get();
 	rtw_fw_csa_queue(rtwdev, vif);
 }
 
@@ -1873,6 +1918,7 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
 					      csa.beacon_work.work);
 	struct ieee80211_vif *vif;
+	u32 hold;
 	u8 count;
 
 	mutex_lock(&rtwdev->mutex);
@@ -1881,12 +1927,21 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	if (!vif || !vif->bss_conf.csa_active)
 		goto out;
 
-	if (!rtwdev->csa.retry) {
-		if (rtwdev->csa.count == 1) {
-			ieee80211_csa_finish(vif, 0);
-			goto out;
-		}
+	hold = rtw_fw_csa_hold(rtwdev,
+			       ieee80211_tu_to_usec(vif->bss_conf.beacon_int));
+	if (hold) {
+		ieee80211_queue_delayed_work(rtwdev->hw,
+					     &rtwdev->csa.beacon_work,
+					     usecs_to_jiffies(hold));
+		goto out;
+	}
 
+	if (!rtwdev->csa.retry && rtwdev->csa.count == 1) {
+		ieee80211_csa_finish(vif, 0);
+		goto out;
+	}
+
+	if (!rtwdev->csa.retry) {
 		count = ieee80211_beacon_update_cntdwn(vif, 0);
 		if (!count)
 			goto out;
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 8ec4198c9dff..1690997bf5b4 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -402,7 +402,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 	struct rtw_coex *coex = &rtwdev->coex;
 	struct rtw_coex_stat *coex_stat = &coex->stat;
 	u32 config = 0;
-	int ret;
+	int ret = 0;
 
 	mutex_lock(&rtwdev->mutex);
 
@@ -461,8 +461,10 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 
 	if (changed & BSS_CHANGED_BEACON) {
 		rtw_set_dtim_period(rtwdev, conf->dtim_period);
-		ret = rtw_fw_download_rsvd_page(rtwdev);
-		rtw_send_rsvd_page_h2c(rtwdev);
+		if (!conf->csa_active || changed & BSS_CHANGED_BEACON_ENABLED) {
+			ret = rtw_fw_download_rsvd_page(rtwdev);
+			rtw_send_rsvd_page_h2c(rtwdev);
+		}
 		if (conf->csa_active)
 			rtw_fw_csa_start(rtwdev, vif, !!ret);
 		else
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 73184e55c614..f10733ddfd76 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2064,7 +2064,6 @@ struct rtw_hw_scan_info {
 struct rtw_csa {
 	struct delayed_work beacon_work;
 	struct ieee80211_vif *vif;
-	ktime_t due;
 	u8 count;
 	bool retry;
 };
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index 877b82640e91..3a2255422d78 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -507,6 +507,7 @@
 #define REG_USTIME_TSF		0x055C
 #define REG_BCN_MAX_ERR		0x055D
 #define REG_RXTSF_OFFSET_CCK	0x055E
+#define REG_TSFTR		0x0560
 #define REG_MISC_CTRL		0x0577
 #define BIT_EN_FREE_CNT		BIT(3)
 #define BIT_DIS_SECOND_CCA	(BIT(0) | BIT(1))
-- 
2.56.0

