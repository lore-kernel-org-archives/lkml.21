Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323626;
	b=gXEtwTS2lyhqdoDE5HSRWHpvzu/+la2VXgY2Tge8IgGVidShu2arUeMkuEw+YFemXmRW
	 iiSZZlQNJFIGCvd0O9ScG9X3zQpCOH8UnIdvNiIZdFvKTvCAqejpCyjZTIFmfvuof9KIy
	 Ez3kbiARnbxENJl4T4+ffgjD17MNIWduYSxkZi6qIFFKrBpX8asw2ais5wDpARvZl7TOM
	 LHyJK1KaWpkyVSp3pNVLgO+127P681edG4KbNHoRrYMiBMOYHEaAs53K8S6FnRrayhFO+
	 AnwI1rSMcyYC7Mf7Q7WqVJmjXuTryrmQ2gq473A6lEkNe60t7qcTuF71w3j0q2lkygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ou3Ipimknqjro0vHp82Otdx+xeynGgni3JsuUNSTmOk=;
	b=o6EhsUw/Kc//bfc4AJBfbKqC8zUjC3l2uQYpkFmbr6L4l5B4rXdUmAcaGwb2CEc3sTI9
	 jpqsneCglBf7FdsRQMfsV0/cSlZn4RCuhJpS/xzOxXPagTTTnAh7aLQ9TGrT21sUXsCEH
	 /j9xhtIV2teOoshZ7QNy61dTSRNQETUndS3mbiTjQeo3hIPGh4CWWaYJ3wzLst50yqsx5
	 Zj2jpceyybPluFc68B5cLtxzJhf7vT2PKJnshD07/yUC75UN/OOlRNAYyWdYahGTf9XIQ
	 nnMPsOAbKfC/JjKke+vncr7FW9d/RifqHLTwawwqMa7dEvffNUOZIJQnxWr/7oBG8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjJ4Br6X;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1017606A6A7
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1017606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjJ4Br6X
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so419925e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323624; x=1796928424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ou3Ipimknqjro0vHp82Otdx+xeynGgni3JsuUNSTmOk=;
        b=JjJ4Br6Xs/t1n1BKLPtzb4qDzSpVIjAlILvMrjhFABWSGUKSBE44nyaAAdYqvX4dGf
         EmJQp9FJByp0SUXqTY3hM49LlrBce2fE16fSzmPgDKqCp0Km4MODpXtiPdZb+rPuQnQB
         3zLUkTwseg/1VmcS7DmHm2Dg7+c6wFYVRqvguqSvxkTob7yAadoUgREY1jvrNTpCIg10
         loHDc0qxcEIw0shpncKjAxefy+W6dO3tWMsv/9I2411xhSPE0PK5y6jfWU8kcVLsagoA
         IivvbJoGXRGSv67gwR0+3TWeVjRbhRqt94kfLJja2GpbW7ebs242oAKkYE2+1VG5ZcHS
         By1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323624; x=1796928424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ou3Ipimknqjro0vHp82Otdx+xeynGgni3JsuUNSTmOk=;
        b=RtF0zQOzdTP/IOsP9/DVMPipgts4V/6x918Yq7XPQe/3cxbDrMxukjQ+kjj/Jeq9w/
         XGG2FY2b/7Trh4zTo6cBxYnjNWGIKJtzlBoISZN6Red0aeAPEuhUzww3Y4lH+5t68G1P
         sCYAcsgBd7AiImGBirsQTQb4ivrk5zKKXEhkCRq6q5k/rznaRWIU0Ykk1p1A8boKi6H3
         XrWsZMdKCFt2f55gX7jXjEBdaOOO051zndGWSCs2Q1Ph6JCLe3CuAJGOZ0FDt0oce8ph
         yEMEJLWVvRqYgMqC3PdWL4CaPQbfWsWJTy9K7O9Bqt4x0uHQv8KpYbAWzYw0mdBDyAFP
         XfOA==
X-Forwarded-Encrypted: i=1; AL+hErGEU1oOl/QhbE8vCfkR4sPaYuL07VFrKhjD0YPMIlHo4zzR7Nzqz2GWrB+6orQTwnye3KxmcmUc3ZpKhJE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+YvMvLK8uNWIy4XdqJKWWb7Vwnk1J+TkbseT9vjUfjGyhaXK/
	RbejlHmMoEdX4nRaFKrXPq1JreTW0gjz1a84OzUHvP1rpyeAcc0D4lyy
X-Gm-Gg: AZFdTZeyKf33ctU7x1KuDX4FM0m8H9hjkG9lvonD9vp/DlZLIFdfoe2GeFqKZVfHwyv
	9M1TD1E0TA3ndWt9kGwR3QQWxNHmY9mCjq/mrssOYHgLUx+EFwL7o969nIxwdg4rS6wtzjTSxm/
	ur5CUcdKGrrYTmKl1TqYnBKQTKguXlqdAt3FZ+MWD5oTeXV35baeI2JAnap1TIVWI+6IjTwBza8
	HC/efm9QIBCupyAjbEA8+JknKoUMZdxQNHe3NUJ2ZLuF3H/U4eJP+SuGHDWq7pLmk108iKUPswe
	wjnKh6bl/5kK7qeWVhOQznt7Uup9o/euKxM2Y5dPXZ0z3/ouLnyJgt49J7/tOdWYMvMz2J2x8UJ
	ta2MfBcThetrrjfyRvAGmQcTA2V5baZJBEHhDBrOvwkFPCw9HyojOKZgRux3KPR7rexW3YsWBEV
	xzcPXBGGYBSpPGn+Br9hXK6v1ECSI4Ck7FgDMv6wnMOd5a7WN+dcL/17+3lsGTisNnRF+TuKptx
	S5u48AbLxHwDDj+pvusZ9Eq81E3lyXPtuZxgkY1WQr4yC4Wi0mP9exh0wSuDHUjwkHSADBGEutf
	p1c6UNX1P35KIzupXzvNgh9hh7Tlk8/dYu0=
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbc483edcfmr268036305e9.4.1796323624011;
        Thu, 03 Dec 2026 10:47:04 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm868004f8f.12.2026.12.03.10.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:47:03 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v17 3/3] wifi: rtw88: time the countdown downloads from the TBTT
Date: Thu,  3 Dec 2026 19:47:00 +0100
Message-ID: <20261203184700.3636262-4-mehmet.fide@gmail.com>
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

The countdown steps run one beacon interval apart with no relation to
the TBTT, and a download close to a TBTT keeps beacons off the air. On
an RTL8821CU and an RTL8822CU a TBTT during the download sent no beacon
or the old one. On an RTL8822CE a TBTT up to about 100 us before the
download also kept the next beacon out, so with a count of 2 no CSA
beacon went out.

Read the TSF and queue each step min(10 ms, interval / 4), but at least
5 ms, after the first TBTT that is at least min(10 ms, interval / 4)
away. A step that runs less than 5 ms after a TBTT, or less than that
margin before one, waits until after the TBTT. The first count is now
downloaded by the work too, not when mac80211 changes the beacon, so
the first CSA beacon carries the count after the first step, as with
drivers that fetch every beacon with ieee80211_beacon_get(). The replay
after a hardware restart still downloads at once.

A late download delays the switch by a beacon interval instead of
taking a count off the air; stations that took the switch time from an
earlier count then switch up to that interval before the AP. At short
intervals a USB download, 6 to 17 ms, can run past the next TBTT, and
the USB chips then send a count more than once.

The USB chips raise no TBTT interrupt, hence the TSF read. The beaconing
interface is always on port 0: rtw_core_port_switch() moves an AP
there, and an IBSS runs alone.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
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
index c50300d31cf7..7dc7e6102dbd 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -400,7 +400,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 	struct rtw_coex *coex = &rtwdev->coex;
 	struct rtw_coex_stat *coex_stat = &coex->stat;
 	u32 config = 0;
-	int ret;
+	int ret = 0;
 
 	mutex_lock(&rtwdev->mutex);
 
@@ -459,8 +459,10 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 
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

