Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641827;
	b=XK4+BWrCnfEwxq9nVZtdDXb2ar/RtxUl2S8po9m6JTOIClF9zuHTvKYZQg3ec5iEC6kx
	 gBhpAyxjXkJWnVnmnvWTjqvUu8D7F3CZFQi5cjOIpgo4GqjrvpmcbKiDP/EouE0P12ilx
	 rjN5JxHABDCkTvd+XeKtk+rnSTtclIKtoMRaoGBkENMCUvpGKgs+r4S2CLahiayNVrm9P
	 ZAXxiWFq8A2oxjjyp3QfBPJToT3DIeW6Fo2oNE0kMRozHX1gaxD1zk+ndRLYaUYOfk4Ht
	 SMvVkxVHOkScguuG4rrgFTZ28TLxmAnfp1PBFp21FFFBk/+6RR762Iz7JipxQ50kDxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ib+zTD0LIsHl32N34wYfHlLpue77HLo9RS8NI0LQu1s=;
	b=3fQYDh6pwjTWYlcQhAXElfm2Mm3nYjG1v78RCQU3ghO8SXSBI+PWCMuMYfU4G3YR0HMy
	 VVzUUFbQxzWNMPKbqzroI6cNgHF93PhCJ+1T6uzyKe+06kjNvW2FcpfcjCGJJHPHtu5Kf
	 YWdAOljHZTcow1+NCMqHK7gMwQ7ygLEisnpeX3UgoDbFcYWnMzDK8Ax0ICPdPTdokNs/l
	 cBx20nvaRuZayJ5bUBKXUsyjAa6Us97TUZ6w3bEME8G+iJ9BbZEY3ybVl74PcGCemYEyX
	 u/vAVlPwUlKfQgpgm9h6a5iqFSYSyNUmlunt8OTY++cVUcabHx0LGjeYILOI44HzlQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXIWiVEp;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F25606A69E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F25606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXIWiVEp
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1552002f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641825; x=1799246625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ib+zTD0LIsHl32N34wYfHlLpue77HLo9RS8NI0LQu1s=;
        b=dXIWiVEpYrnnmgaiyHPZDn4GS3XrhLpRsG/yxX17hVTCxNY69EMX5E5gVUNkJUCLq5
         lUvK18rIgXCw0PIHA8pK/dbvMEKpOl9spMs2i8DIp8fPrhzAufEGLUGGCS6KPupEVBLf
         255QGvqyCTNjjQ8bt5EdTTgVOWq26061xavTTNaFh5DH0Y5n2YlQuOIgGELZUgxFmGpl
         QwQI/gjDNP1CjN48WvYeJVIoahEHryJOzkkwdcLa7Jlg1EC2qtD56eUTYBqXd8cvAMEL
         raMqPSFbzQjodr384jh9DqlO6Tgymswgs4hmQR8f5xWROzp74pj2e0DOXud4wyBDqZi6
         ro7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641825; x=1799246625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ib+zTD0LIsHl32N34wYfHlLpue77HLo9RS8NI0LQu1s=;
        b=lBR9PaU4kF7X7HmKK9UkWrr7qrd0kl9hs4Nbwb2sC6S/6LJf1mLrhJxGPKkKr/bJ66
         CqqPE4KO5os0afPqwYaFi8kmGRhr3Babmp5fwZne9Rq3AVKbTd8X7RZSeuRUPRuALtHS
         VCB4xNLmDcJMYS1gsiW6FvtfpByCxi4oHkhfGBPE6ZwZxrk1XY9wj+HFhDbmzo/5gLSs
         t0tuUDkjgjfcNDI78LS8Nb7A2Ns9eZ16qbEUI7MjY6dNNpqORK87pntYGCin41ggts0U
         9okkVXrjy+DYdPgMzZBEYMBmJ5PRTb+7AzJmb50wxj8WZWJkhEQfsn5z885vPZMr1Cp/
         n19g==
X-Forwarded-Encrypted: i=1; AL+hErHJM7mVpjbZom81AmppXm65lWd/rO8QQbos+aB3Ke4X/F74ggHxhxYr+8c8OZ5wPQIgsRb58I4Q35OP740=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ0D5c3UnfzuNq5CQlLkONj8XT3633vaO/EM/9bQ4Sh89BIcmr
	lhm+qvgBIA7dN4SPoDx9EqeC/v4U3JrA2xMRefO3K5bUvv5mO2HnZ/ZxBgaP9w==
X-Gm-Gg: AZFdTZfho4IpGxYwLdEzl9Oj6MYhTRz+14a5I3yBvGAnZdvxNh98Xs+7q5QQ5ez9MwG
	2g3S8JuzFjorNIZBH4mV2gbbPkHE4tHYSGR48KxECGUx64useaePS180Z4zNGYoJ7365uKYKH1/
	MRrvhF/dCYy2YXe91cH9n5by3zOx3ui9HdHeiK6MsWUts9Fc9XXcHkI/eWH3Odahr8zemU0KtFo
	tfq9I6/S3fp2yQ1A8bUyTsd97etj7/3yex+odiAvEMfoEjTjuBQ893MZqVWy+jrAx53fl2Ew16q
	J0mmFHCICoJGqnagrIwFT02Gp2kF8BwsXZTwBYxCHiULY+jr6svJkMTxIxWNWydpeeO5rEj3y55
	4XltHPgdapzB7VlWEN607Hmmbx70v20MBV7Nz7bWga3tDP9FbSxK62gieOoYw7vLiKLrqejxTW3
	SF60foWK/cDLAmAgPcjrNA8PQ34bjCtDrrxkJz8hOWAcw+U34v7WbwLKYjDwzJRspfTkgjNy6Qy
	mZEIdCeY9F7n6SMpP/lPkXVewTYFoaU5ijTZySoiT9TYekSVt4a2Oppeo7XQ3xHy77V4k4r9LC/
	HSqFCrY77NK9OkMRCM6hdf86G+5G3ohZMgn+47f9QnLn3mZuQfJ9HVuZ
X-Received: by 2002:a5d:5d88:0:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4effb7b538dmr44385371f8f.6.1798641824975;
        Wed, 30 Dec 2026 06:43:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm65321046f8f.27.2026.12.30.06.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:43:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v3 2/2] wifi: rtw88: keep the TIM download clear of the TBTT
Date: Wed, 30 Dec 2026 15:43:41 +0100
Message-ID: <20261230144342.3746453-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230144342.3746453-1-mehmet.fide@gmail.com>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com>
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

A reserved page download stops the beacon function while it writes, so
a beacon that is due then is not sent: with a station in power save an
RTL8822BU AP lost 50 of the 300 beacons whose TBTT a TIM download
covered. Hold the TIM download back as the CSA downloads are.

Suggested-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v3: new, from Luka's review of v2
    
    Station in power save, pinged every 0.25 s and pinging every 0.35 s,
    neighbour as in 1/2, 2 x 300 s. TBTTs with a TIM download in the
    8.5 ms after them and the beacons lost there, 1/2 alone -> with 2/2:
    
      8822BU  300, 50 lost -> 29, 11 lost
      8821CU  287, 52 lost -> 29, 10 lost
    
    rtw-next without the series: 280, 53 lost and 264, 48 lost. The
    downloads that still reach a TBTT started ahead of the 10 ms margin
    and took longer than it (median 8.5 ms).

 drivers/net/wireless/realtek/rtw88/fw.c       | 29 ++++++++++++++-----
 drivers/net/wireless/realtek/rtw88/mac80211.c |  2 +-
 drivers/net/wireless/realtek/rtw88/main.c     |  5 ++--
 drivers/net/wireless/realtek/rtw88/main.h     |  2 +-
 4 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 48a905d5968a..7634b969298a 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1862,7 +1862,7 @@ static u32 rtw_fw_csa_after(struct rtw_dev *rtwdev, u32 interval)
 		     rtw_fw_csa_guard(rtwdev, interval));
 }
 
-static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
+static u32 rtw_fw_bcn_dl_hold(struct rtw_dev *rtwdev, u32 interval)
 {
 	u32 rem;
 
@@ -1919,15 +1919,28 @@ void rtw_fw_csa_stop(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
 void rtw_fw_update_beacon_work(struct work_struct *work)
 {
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
-					      update_beacon_work);
+					      update_beacon_work.work);
+	u32 interval, hold;
 
 	mutex_lock(&rtwdev->mutex);
 
-	if (!rtw_fw_csa_active(rtwdev)) {
-		rtw_fw_download_rsvd_page(rtwdev);
-		rtw_send_rsvd_page_h2c(rtwdev);
+	if (rtw_fw_csa_active(rtwdev))
+		goto out;
+
+	interval = rtw_read16(rtwdev, REG_MBSSID_BCN_SPACE);
+	interval = ieee80211_tu_to_usec(interval);
+	hold = interval ? rtw_fw_bcn_dl_hold(rtwdev, interval) : 0;
+	if (hold) {
+		ieee80211_queue_delayed_work(rtwdev->hw,
+					     &rtwdev->update_beacon_work,
+					     usecs_to_jiffies(hold));
+		goto out;
 	}
 
+	rtw_fw_download_rsvd_page(rtwdev);
+	rtw_send_rsvd_page_h2c(rtwdev);
+
+out:
 	mutex_unlock(&rtwdev->mutex);
 }
 
@@ -1936,7 +1949,7 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
 					      csa.beacon_work.work);
 	struct ieee80211_vif *vif;
-	u32 hold;
+	u32 interval, hold;
 	u8 count;
 
 	mutex_lock(&rtwdev->mutex);
@@ -1945,8 +1958,8 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	if (!vif || !vif->bss_conf.csa_active)
 		goto out;
 
-	hold = rtw_fw_csa_hold(rtwdev,
-			       ieee80211_tu_to_usec(vif->bss_conf.beacon_int));
+	interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
+	hold = rtw_fw_bcn_dl_hold(rtwdev, interval);
 	if (hold) {
 		ieee80211_queue_delayed_work(rtwdev->hw,
 					     &rtwdev->csa.beacon_work,
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 8e0b4383c198..96f33d0136f5 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -614,7 +614,7 @@ static int rtw_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 {
 	struct rtw_dev *rtwdev = hw->priv;
 
-	ieee80211_queue_work(hw, &rtwdev->update_beacon_work);
+	ieee80211_queue_delayed_work(hw, &rtwdev->update_beacon_work, 0);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 6c142b4f2672..5f786c9d515b 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1564,7 +1564,7 @@ void rtw_core_stop(struct rtw_dev *rtwdev)
 	mutex_unlock(&rtwdev->mutex);
 
 	cancel_work_sync(&rtwdev->c2h_work);
-	cancel_work_sync(&rtwdev->update_beacon_work);
+	cancel_delayed_work_sync(&rtwdev->update_beacon_work);
 	cancel_delayed_work_sync(&rtwdev->csa.beacon_work);
 	cancel_delayed_work_sync(&rtwdev->watch_dog_work);
 	cancel_delayed_work_sync(&coex->bt_relink_work);
@@ -2187,7 +2187,8 @@ int rtw_core_init(struct rtw_dev *rtwdev)
 	INIT_WORK(&rtwdev->c2h_work, rtw_c2h_work);
 	INIT_WORK(&rtwdev->ips_work, rtw_ips_work);
 	INIT_WORK(&rtwdev->fw_recovery_work, rtw_fw_recovery_work);
-	INIT_WORK(&rtwdev->update_beacon_work, rtw_fw_update_beacon_work);
+	INIT_DELAYED_WORK(&rtwdev->update_beacon_work,
+			  rtw_fw_update_beacon_work);
 	INIT_DELAYED_WORK(&rtwdev->csa.beacon_work, rtw_fw_csa_beacon_work);
 	INIT_WORK(&rtwdev->ba_work, rtw_txq_ba_work);
 	skb_queue_head_init(&rtwdev->c2h_queue);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index a2afe45a83fb..e6b9f4d717da 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2102,7 +2102,7 @@ struct rtw_dev {
 	struct work_struct c2h_work;
 	struct work_struct ips_work;
 	struct work_struct fw_recovery_work;
-	struct work_struct update_beacon_work;
+	struct delayed_work update_beacon_work;
 	struct rtw_csa csa;
 	u32 bcn_airtime;
 
-- 
2.56.0

