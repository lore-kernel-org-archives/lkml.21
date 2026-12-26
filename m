Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326390;
	b=U5T9pBtzPYoQQsDB1kACkBbePreDN/iQdBbgOMWd4ZyPpPmZb7XlPkCmfTKgxB3Ii0H9
	 NySciMKm7YY7n9GG5joNBXRtdJe76T20tfY/xNocDjpLWzPXdcroR+BctupFIVEF0uTue
	 iSFClnV8RSane/gm9xAZGs1PN0RvmEkK6AgrYaVXe8XRGSDf+hU33DvjTjCN1BWlEgorx
	 bGiNgP+tcVq3NRlu/YbWJeDK3aCDB0qkDazNkaCk1uj3s7rciGoofGRdDF8ZCD3qLWHUW
	 /iNXvst3ta/X2h9K9tbURQJOtZNOLwAwvaTEmkgZul8AteNFhq5C/B87PARwH3m6NjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
	b=VWsDlGgYhdeSl+/gyWuto2flUVWQi4IKzCjxmUUWqHkl8AKi2G9iqwOUr1vQcq2/bP9Z
	 kxCP7e20ADAHoR7KUaB2VOXjp94RxduAiQvAnluVjZTJSQx9koV8MyeMJz34xUn9y+UBM
	 px/Tor2dT4pJK4Cyg8+AZkLouGgyTJDLZiEc+mChvGvi/GnGPdaNEVXgOcUOXL8YohxZ2
	 PBD2ywC+GHcpb98nQ6kJkGP4lmBiRMVibPYUqSe/a9+Ajtk/5i0lwLi7Gn8klhG4enAsd
	 U+20I4kJBjKgwrpsVTHG2E6WQv/NkwwIGYOQxvDfscyOT71PC95TNnGf9tXW6Xy1j7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q6GDlP/h";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBD1606A687
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBD1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6GDlP/h
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2681108c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326390; x=1798931190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
        b=q6GDlP/hjDW32AYTa6zzqIj+wssN7R8NGRRZbOu2jDYgaioMyaXo2XaKIofDa6TSKM
         LsUCovUuEYtBTtRXp5k2GCA5WiH3SzAL8itT8r1R/hkzARV81oRT1uD2yvuBEEfbUr9v
         3xqXj6b2K0qHKNmRXfp7C8HTyU++PFrb2rEDENHKhaj4fv/EW36o/EaFhrUZWjztjwUn
         1oVOUPMy1XnRy2llqrR9njF0TLmI1tCQOAvh/vvMEHFgSxKFKoLsBT+eFdqgHbIggdXf
         y0PkUogHC0Jzry1NOFGb55Pax6sWEi0/h5zxANMC54+CnYBk6Gh39nR46Egz9Bi3gHmZ
         CMFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326390; x=1798931190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
        b=f2JIfjuYYnmNTJ3WZOXXclfSrkJJZJcdTkxlJYjXADACdyfUQ8YHWp7aISbG9VIe10
         jQWfJMtg660WSaSuR6SHWC7tWfVQTc3Ix/TvmatGXBU9Duo75tVlWcRGhRp432GigMep
         Ef7OKg/zrweZRJmNPUe2RDwrU5ZLwp/dqP/rAFLR/NXpIvueAVcfQPlQOHqxrQf+wdqN
         OKwUQ2bO4as8MXxzAYt4j9P+SPjVL1LskaO1XkPgGjJh7kmsxRp5q4X9aJJ1uQOa0M3a
         JjX8Oa6gX+Bfw1LD71CHfDin5+sf0QlaUIvnsIXDbKtCsTsKbFqTdukowMtl7dfHa16D
         soyQ==
X-Forwarded-Encrypted: i=1; AL+hErH0dmSzAMaq8Au5WE+BmuAYdngaX6HpXnMZztvj+Nvp9nSR2QGwgZ/Jk1l+RTg3gRDxXGzW9GiE7/8HxVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8NvxighwttZ6IsvSf2anM9xT3AoQaOkZHDAu1Xa0pis4SAxtA
	uAcUJ3N7jy3UGH3SAxDIf43iUziFJS56JIa6Ott4rVt9EYf6+h6N/q3H
X-Gm-Gg: AZFdTZcxd4+lvZ8pJ9N8HIjrhROrdMp0/7kFCbT2HpbFRTvHlPUwKc/Igav8LkbHjXY
	StMd8MRatJ1xtDoIBnmYDV4NDulwBDe8W8NniAn0WPnib89tLNoyn5/g41D4aHSuLEBnD+lsgnS
	z9AP2c6XEpP64kvFTfZigfogMbM+V7QmspsRyiblzVJb/yx+KTHDZIVxY/xmIbDBQDcvsGs7+UU
	gXvS1wSL1iZyz30ChsZSP4PFZ9FuezARwhxTY+M5WVZ2Cek0dCfXOwxTcKFV+tRQj+6Pztgu2PL
	sTMxTftpdGEVLgZqFIEoGgwmOFtUWax7ReMwujOaQZS7dp6+Bvz+f4vqn2VNDJvYHcOrbkDZX35
	XoI5HuozeFwa4zHCJWu7Fd/jH2mfXcno9BNy4un2MJdSn5HsX+DFGp7lWcwfrKtsMXbqf8lrt2N
	NIXMZsyWMy/N9Yhzx/mhY2EHZWXKc2x+ZNzEGKNYBzykjYGpC9+fxCGDVTQdq7iq7Gh/jmKZOHa
	5T5DeIAWk5EtbcePGR4UqRH/yoBdTmaHdB51L0cOQOyJSWuYmu9dXp9VDOIpJVgfnPVtEQ9DP0W
	X0TMz+nsovEzldabKn4jQ3TWpWiLMJVUabQXkFDnyDnNcmF6ZfnZDwNZATbVfDzQaEWMmI7U8E0
	whs2yVwv9HSiQI7C4w7zsJ9ZInQLT/gT8/m3nxQ==
X-Received: by 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr13807894c88.25.1798326389527;
        Sat, 26 Dec 2026 15:06:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:28 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
Date: Sat, 26 Dec 2026 15:06:19 -0800
Message-ID: <20261226230621.1562985-3-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_suspend() modifies ctrl0 in place to set the sleep mode and
clear NOSLEEP, relying on old_nosleep to restore it on resume. On
SMBus and HID transports, resume triggers a reset that runs
rmi_f01_config() before rmi_f01_resume(), writing sleep mode back to
the freshly reset sensor while functions are reconfigured.
Back-to-back suspends, such as runtime suspend followed by system
suspend, also overwrite old_nosleep and permanently drop NOSLEEP.

Compute the suspend register value locally instead of mutating ctrl0
in place, write the cached ctrl0 directly on resume, and drop
old_nosleep.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 8871f85437c4..7d8d3a91b6ae 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -129,7 +129,6 @@ struct f01_data {
 	u16 doze_holdoff_addr;
 
 	bool suspended;
-	bool old_nosleep;
 
 	unsigned int num_of_irq_regs;
 };
@@ -632,26 +631,18 @@ static int rmi_f01_config(struct rmi_function *fn)
 static int rmi_f01_suspend(struct rmi_function *fn)
 {
 	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
+	u8 ctrl0 = f01->device_control.ctrl0;
 	int error;
 
-	f01->old_nosleep =
-		f01->device_control.ctrl0 & RMI_F01_CTRL0_NOSLEEP_BIT;
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_NOSLEEP_BIT;
-
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
+	ctrl0 &= ~(RMI_F01_CTRL0_NOSLEEP_BIT | RMI_F01_CTRL0_SLEEP_MODE_MASK);
 	if (device_may_wakeup(fn->rmi_dev->xport->dev))
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_RESERVED1;
+		ctrl0 |= RMI_SLEEP_MODE_RESERVED1;
 	else
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_SENSOR_SLEEP;
+		ctrl0 |= RMI_SLEEP_MODE_SENSOR_SLEEP;
 
-	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0);
 	if (error) {
 		dev_err(&fn->dev, "Failed to write sleep mode: %d.\n", error);
-		if (f01->old_nosleep)
-			f01->device_control.ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
-		f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_NORMAL;
 		return error;
 	}
 
@@ -663,12 +654,6 @@ static int rmi_f01_resume(struct rmi_function *fn)
 	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
 	int error;
 
-	if (f01->old_nosleep)
-		f01->device_control.ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
-
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
-	f01->device_control.ctrl0 |= RMI_SLEEP_MODE_NORMAL;
-
 	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
 			  f01->device_control.ctrl0);
 	if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

