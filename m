Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518745;
	b=Lbjz0SF45uldNdpYeH8pzj5HT8jpQWFbYKhuX6MR2NNd9A8EqTlzQmWsAWQnjwTaXo2v
	 8TAIS+dLm6sh+7wfAQuHefVoiPUF1Qh/ygialkpsqFpTJvtBD/0xAmKLV19j/ylQRhC0l
	 0deCc5DM8kRj+Vob8dOeGBKtf/rCQsENmeuhF5BedaAZGy5d7d6ZdgLaaW4hGDfc5SpBQ
	 R4P9PJsGckqAkcuyTVhQbYigf+gRnp50fiH1Brv0OF0y63KlLjL0SOXUXav+A0hM7JVA/
	 jCeh444SIlX/boNLSXxDCwZ2yR2nzqBut4IvEGn1z3Yc2HBUlO00U5FOQ5INDkPd9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ZVkQEfhQCMq1kmvVpUYgRrgssm61vJ6uKXQp+msWg4=;
	b=cJIt8EhmoGICotPX1MTyHpNnnct5tQS+OXj9fE2D37hrP5u/1iYcKwUZPmzUfcGqBFP+
	 0Ym/aQ1YdZ4NZOEn1qnBvIK3PUo2sYn77JWvq0zLXVRBmkOYLhw+ZSFrq5AgezSu5n3EE
	 gZnVRuPwC4btV66G8VweoIOhaA6cUYSCAqyYYIwpWU4BlTKpjwqJ4L6QRVTAbWhsGeXUy
	 QrGHYXYASUPy0FeCBez5dGydOVDNxhPyvEsgIcQ8gZR34uY8tTi1x9YowwKQpBW/logX6
	 a3uJ4HFuvdPcba2ggvPdLzZ8V3v7xmPt5l2rHRXwEOFGaTyR41KII0/8yflXQd57I8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7g0HA7g;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99943606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99943606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7g0HA7g
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso922232a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798518744; x=1799123544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZVkQEfhQCMq1kmvVpUYgRrgssm61vJ6uKXQp+msWg4=;
        b=v7g0HA7ga6L/PsBaUzof1zNu6St0ZjOpzE/cw/OjKfVlvmnzNFjz2EFTWsgX5SHEW/
         CBTIflYvH306jGPsGYpBDGZ2v+S//vpKetsybIlwNAGnhDpQ6PMRJr38ltY4f9JW7vHd
         lqdqfVdM8DAnmEX3SU1d18bWCIKui0v/erx1cuDFGdc0R99MaDUnq39O3mcpPdLLsTFH
         kV0Mcx+vhDWVbvbOww0dsD1roE5Y35QS+0zi5WrhZHYHuXglfJ5/vLn/pJfdBOIqwYbJ
         XnzZE1wHTqBIJCcWxnnhURXRF6y97QVIFdvNE31+x/iLGgyiPN7JTr62gJt2mVHCFN9T
         SpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518744; x=1799123544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZVkQEfhQCMq1kmvVpUYgRrgssm61vJ6uKXQp+msWg4=;
        b=0GFyc8IGsJfveY9QnRs50NH7U9E1k+OXqie5WmMIujqMSGMfRRPpyq8fTem7QHk/GY
         OdktbQpwue+2SXS7Y/mT0HFJ7Q08sjbHuN3qEkTk3hgwtzhc2Zm5IEbjjWQPdBZVwTBx
         ccYq9KlXT3L+BRDPJL1IFTrLZeod4PBv2cdl/zoDo5bZXzxdZXJvPqeDVueqxf5PcWeB
         KaNgmJmwbAeQwd5OGJuece1G53668GDiIFGMLhfX4zczXYkU4s8lDfbfBlhJeGKhVXai
         s16SPweP/aLw3707P2NCB2O43IJOI7aXKgMqoGU57hv8hO+MG0bT0g23WxTLxkNv567s
         LSIQ==
X-Forwarded-Encrypted: i=1; AL+hErF4xszyTaeu7niT9RpUPe1tGnHJ0YxfTZwGXMZW7PhSid9+2+eGiR6PMBmhNIpTTtPJBMdnt4sCqoB3VPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5LnPDGqIzXOTEK6yvipRy7HlATzmoUSvqatznViPjZ2Tf2WbM
	Dt2rsYOGK8MtulDr0pixvKB0SZ/rLW7eJMYRdPe+SkNEppkzD55hCq/U
X-Gm-Gg: AZFdTZe74bvaKveUKiN23H3B7bK6A9DMzS+6ZwBPRBjKK7RFCAcGEvXhBxVGTT3p8W7
	Gc+OIdmYWKFx7/3Q5//VOYN4DiyGuoZS6ZgIe4diUGwf5zs0TEfaOVBnctaGtMZHhyhpbaBr1oo
	S3OTA8NVFByQr8LSdwTuc4XeXTFLvOkWfuwgDLt7+StW9IR+L2ohX55+cPoKT01Er8G9QerLo7C
	krL2EriA8ySKAle6JTMYneZrNDPxT6WbtsdrpgbE0UMu2JGHOA1/DDlyeWlMk6jLcpWNjcxOHpc
	QGFpRTaGGogiVSah9jTB1r5xljyxzw0dzKaaqTz2bMbgD093TcxLEOAms4SojDSSQdGUcXT43vN
	gefv4+iUc/z4OZCwucnqlG/4bu208K5dW8VgfgS+9YCGTIRbzDExLQPf3UP3rND83iMM6wb4QVW
	xd2LjHRRGZN18PIehpg5Ucsh+gmOPkK6zDVsPvWXQVln86V6Bw4KtXNL4EELBBDMITzRbol7D4m
	/GBiPEJoLd+jdmr/DdxMdHJ4ZWMWU/Lq1i49Eiw+jldqo6+U6S5j6ET7+I8YXGphvO6L7wvpd1h
	QoKhNZcMFfBPAf7HXVwR5Ky/5GGctCfCq1lnr+GFuoWj6fM/z4R/fAI+l6YkjQ==
X-Received: by 2002:a17:90b:4487:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3bbbb7dc856mr28755406a91.4.1798518743883;
        Mon, 28 Dec 2026 20:32:23 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30640128a91.2.2026.12.28.20.32.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 20:32:23 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Yan-Hsuan Chuang <yhchuang@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Chin-Yen Lee <timlee@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] wifi: rtw88: Fix deadlock between WoWLAN suspend and watchdog work
Date: Tue, 29 Dec 2026 12:31:56 +0800
Message-Id: <20261229043156.30866-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

rtw_ops_suspend() holds rtwdev->mutex across rtw_wow_suspend() ->
rtw_wow_leave_ps() -> rtw_wow_leave_linked_ps(), which calls
cancel_delayed_work_sync(&rtwdev->watch_dog_work). Because
rtw_watch_dog_work() acquires rtwdev->mutex, an AB-BA deadlock occurs if
the watchdog timer fires concurrently with suspend:

  rtw_ops_suspend()                    rtw_watch_dog_work()
  -----------------                    --------------------
  mutex_lock(&rtwdev->mutex)
  rtw_wow_leave_linked_ps()
    cancel_delayed_work_sync(wd)       mutex_lock(&rtwdev->mutex)

Cancel rtwdev->watch_dog_work before acquiring rtwdev->mutex in
rtw_ops_suspend() and remove the cancellation from
rtw_wow_leave_linked_ps(). Outside of self-rearming (which
cancel_delayed_work_sync() stops), watch_dog_work is only queued from
rtw_core_start() and rtw_wow_resume_trx(), both serialized with suspend by
mac80211. If WoWLAN suspend fails, mac80211 falls back to drv_stop() and
later restarts the device on resume.

Fixes: 44bc17f7f5b3 ("rtw88: support wowlan feature for 8822c")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 2 ++
 drivers/net/wireless/realtek/rtw88/wow.c      | 3 ---
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..83198aad908d 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -908,6 +908,8 @@ static int rtw_ops_suspend(struct ieee80211_hw *hw,
 	struct rtw_dev *rtwdev = hw->priv;
 	int ret;
 
+	cancel_delayed_work_sync(&rtwdev->watch_dog_work);
+
 	mutex_lock(&rtwdev->mutex);
 	rtw_fw_csa_stop(rtwdev, rtwdev->csa.vif);
 	ret = rtw_wow_suspend(rtwdev, wowlan);
diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
index 9de9144e7e04..1d43a8f404c6 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -575,9 +575,6 @@ static void rtw_wow_check_pno(struct rtw_dev *rtwdev,
 
 static int rtw_wow_leave_linked_ps(struct rtw_dev *rtwdev)
 {
-	if (!test_bit(RTW_FLAG_WOWLAN, rtwdev->flags))
-		cancel_delayed_work_sync(&rtwdev->watch_dog_work);
-
 	rtw_leave_lps(rtwdev);
 
 	return 0;
-- 
2.34.1

