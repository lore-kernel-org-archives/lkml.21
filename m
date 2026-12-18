Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622307;
	b=B3K2EZLp9l/qzsI+7vFsV+UYQz/vI139Htt1uVcAp4rbW+/TyJgOK96VY2FA4QzevnDP
	 VoHqUf+Ll/stu99PVJViQQNFNnPouf7fyGaOhgNJZ66KwLU/a9FkWZQ0XTltKphC1Ig7a
	 ykbzlEdR2h+ganTsKIpXnd89pIuOPfcgHbuGJvnuFvIih0sQMmazefEkv6lweuhze8xjf
	 Wc5KoNX/vNWWsHC568Oai76JLagwr+mQf6NGdbyS92mIiqlG/9IxiCnvOzvXj5bAO5QTM
	 zmcu3K9JCYt+WXUAqGZTQz5p6ls2kOn3zf6iVJ1zZQgWekQljq+lEw3hH+AoiY8focg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4pyTu4OBQF9Rwh27aDZWUYavjoTJjImNaIXDkLUNFFU=;
	b=sFNdzPC9ILgtYfgvYGLyFnpEIcqSlH4OnIo1KuOLRjxAK4YTP2Y8FdWI8pk0N5douBdm
	 SYr1S5tpdZgyNmYcPP8C5ufEpdIjQPmSMl3+mbqbS0Niw0YGnVyl5PCotjSBQbGPYEIwN
	 +NwrgeZLh3BrVwqciu2APuHZbTSg5sVAJcxHZahaA97D2ljhQo0LIpLOEkDBORKWKvfCO
	 OmEIVELt1MMfvdwg69VTXnSatwx1YN6YSZ5lbd4FvSpNDFvoPXnMETdUyv9v/sOBLDeDM
	 suKeQJIM6tqmTRXgj6riHPrIUvAFN9LVWpAwuGlIYWvjChr9OdIV/FnnUCpumC5uFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+ZxUAHB;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86140606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86140606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+ZxUAHB
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-384d59d1ee1so232747eec.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622306; x=1798227106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pyTu4OBQF9Rwh27aDZWUYavjoTJjImNaIXDkLUNFFU=;
        b=L+ZxUAHBytEUeOwlXS8i8SGrGcjcT3y/WpJ58dghARfv0t46GAe8pzABvGnttHY88j
         r8d5cy1SC0C3Fj4wFSAADPVV3CH8dp1lh35ytJ2CeDlwuFLHAc4H2W+xzLzJ6OTIWO4G
         xNeUcL4Jem6kzIFiZpfc60jYB7gi9n6p3chtkkc90djpqkiYPtmt9Ks2cyMissydFRei
         1tpzugDaHBcWrDe6vodwxKEMzxyN5vLmkYIFJ25btfBqJnd3mvJgMGS+/5Q03zzlpG1S
         LjyDGijzzyjUoKrcDoZjCYXZ/riNp07nUnpkkmdu0hyC7e3hx+qG0yWl18+THAgNWfHU
         o0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622306; x=1798227106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pyTu4OBQF9Rwh27aDZWUYavjoTJjImNaIXDkLUNFFU=;
        b=eSX/cNc6lsLnp/Zp9jPzfGTyNiD07L4OK5t4Yojpd+TuW78arogYVbFZ0HTeoQC4ok
         YXBnWSQ3lzJwKH9fnuwLIRFHaAConjU3KxAutKJvGXMBO2ho+cKHvXrdAvmyEeUW2Otn
         JveSM9qCJ32HvR40ryFB9L9HdGrnQv3OZFwu5PFD7jVsqmJS6UNc4ZmzkkyemOf6sJmd
         US5MiTrfDsHhxZSqZGW9foFEbewxQGKNpfRDoOE6zJgcfhFyW2oOHiqhr+D30sc+TYCd
         KdIiFGVTTzmtZkb7Ebiy0L8T4BxapoCTB6qt2HjPfMs+r6YbszwGyyAqxjte7JQRKBq3
         yFoQ==
X-Forwarded-Encrypted: i=1; AL+hErGxzNp6J61AtW5vh/iiJrdz6itb3BJBfdlRK7fNdhFHDBrjl6Hv37NmJ7oEwPa/ih5et7RUK6A/lwRUTrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9qC7lyD4OApnTnlvU9VZXqkK5didiV7iefY932U+H1cqoGfkh
	gWSl21WdC7RsLpfUNk9Vi55Mm3KD2FW1xOTMjpkej7POD27XmoArlMffLOYIQMOqlBE=
X-Gm-Gg: AZFdTZeoPPh0HkBEAOlNJeRCeCA6UzOdH7zE4Z+VjHHsFGLuid3NqpEmLrW1DCHDSi4
	TQrK4y9gcS0cG8vzpRuv10GWViOWNLQ6TuWBNvKv2YziFIa0DmJics972ILDh7XoFHMcCifD/z6
	dd0Hh51hOR7ZAKgM93hTvuKjCZRnHeblLosj9m/vhjQZhAtg5MZzdLaGQx+UukzK6hw4ew+e4h4
	y1jZzd9Bv1YdPItnzYrAqtEeKPAhlztMPV3nnlITxzFOzDaBBAP0CTJAcZh91hsHJAVcZ+FzgNX
	MXR8SVMlSaZebt2l0Se8jVWS3Do2og8T83akCj8Eb4GZfJlv6og6NafIuzgzWU2mUp8xKssJSV9
	ZnuFDgzYXgR68+yq5OWwqevcZiQSTFxEKoLgIRNmg3f/YDmV5yDjLPmu6CzvHt7Tv3YcdpyLk2d
	nrCkp9zh9aziX8zwGuIgR4gw1jfH2SY1DIbK2IkApuA9ngkEKQv1B/VuQDP3JuYkOwaRvFsElUd
	5QulBjVDeFXO1d9Da4HZx5drikG4OmEMR8BDU8nxfiEEsgJ9pZMSzOnowNkxoWvGfBtcqxQG8nD
	akPUIKulsvhtLuSxAot8iGWLDOPTPb+GVwRZ7C++EhcLnT7bsAHOiz1mpAf82gVAsabc3hUjCsU
	UGe+1Skbv0zlAfVQSOFNAZd/R9D2kq4rbOAecl16KXj+/hnKrgKZtbaHS/7Hb/Te4Id67kpXrp5
	uRQ934c/d1O2m0tp147F/oWDQpry1X77CEEgA=
X-Received: by 2002:a05:7300:d810:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38a71e57aa6mr7080288eec.0.1797622306200;
        Fri, 18 Dec 2026 11:31:46 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:13a:3bda:9c3d:179c:a33d:e8da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm25717827eec.18.2026.12.18.11.31.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 11:31:45 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
Date: Sat, 19 Dec 2026 01:01:33 +0530
Message-ID: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

At unbind, the action of devm_pm_runtime_enable() calls
pm_runtime_dont_use_autosuspend(), which runtime suspends the device if
it is still active, and then disables runtime PM. When runtime PM is in
use, vdd is therefore already off by the time ads1100_reg_disable()
runs, and it is disabled a second time:

  unbalanced disables for regulator-dummy
  WARNING: ... at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8

Without CONFIG_PM the callbacks never run, vdd is still on at that
point, and ads1100_reg_disable() has to turn it off.

Keep track of vdd in the runtime PM callbacks, and only disable it in
ads1100_reg_disable() if it is still on.

Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    Changes in v3:
    - Call ads1100_set_config_bits() unconditionally in
      ads1100_disable_continuous() again: it returns early when single-shot
      mode is already selected (Jonathan).
    - Commit message: vdd is only off at that point when runtime PM is in
      use (Jonathan). Dropped the claim that ads1100_disable_continuous()
      writes to a powered-down chip; it was wrong, for the same reason as
      above (sashiko-bot).
    
    Changes in v2:
    - Keep track of vdd in the runtime PM callbacks and skip what runtime
      suspend has already done, instead of resuming the device before
      runtime PM is disabled at unbind (Jonathan).
    - Moved the notes on how the bug was found and tested below the ---
      line (Andy, Jonathan).
    
    v2 was tested on Linux 6.8 with the same change to the driver's v6.8
    source, bound to a simulated chip: unbound after autosuspend, unbound
    right after a read (device active), and bound where no chip answers
    (probe fails in ads1100_setup()). None of them warned "unbalanced
    disables", and the regulator's user count came back to where it was;
    without the change both unbinds warn. I have not rerun this for v3,
    which only removes the check in ads1100_disable_continuous(). Not
    tested on hardware.
    
    Found by a test harness that runs the driver's own source against
    simulated chips. The patch, and the harness, were written with the
    help of an AI coding assistant (Claude).
    
    v2: https://lore.kernel.org/all/20261213033613.14295-1-ayushkumar2.0ds@gmail.com/
    v1: https://lore.kernel.org/all/20261211202724.72070-1-ayushkumar2.0ds@gmail.com/

 drivers/iio/adc/ti-ads1100.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
index 9957c4d..61e5b11 100644
--- a/drivers/iio/adc/ti-ads1100.c
+++ b/drivers/iio/adc/ti-ads1100.c
@@ -79,6 +79,7 @@ struct ads1100_data {
 	const struct ads1100_config *chip_info;
 	u8 config;
 	bool supports_data_rate;
+	bool vdd_enabled;
 };
 
 static const struct iio_chan_spec ads1100_channel = {
@@ -425,9 +426,13 @@ static int ads1100_setup(struct ads1100_data *data)
 	return 0;
 }
 
-static void ads1100_reg_disable(void *reg)
+static void ads1100_reg_disable(void *arg)
 {
-	regulator_disable(reg);
+	struct ads1100_data *data = arg;
+
+	/* Runtime suspend may have disabled vdd already */
+	if (data->vdd_enabled)
+		regulator_disable(data->reg_vdd);
 }
 
 static void ads1100_disable_continuous(void *data)
@@ -471,8 +476,9 @@ static int ads1100_probe(struct i2c_client *client)
 	if (ret < 0)
 		return dev_err_probe(dev, ret,
 				     "Failed to enable vdd regulator\n");
+	data->vdd_enabled = true;
 
-	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data->reg_vdd);
+	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data);
 	if (ret)
 		return ret;
 
@@ -508,6 +514,7 @@ static int ads1100_runtime_suspend(struct device *dev)
 
 	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 	regulator_disable(data->reg_vdd);
+	data->vdd_enabled = false;
 
 	return 0;
 }
@@ -522,6 +529,7 @@ static int ads1100_runtime_resume(struct device *dev)
 		dev_err(&data->client->dev, "Failed to enable Vdd\n");
 		return ret;
 	}
+	data->vdd_enabled = true;
 
 	/*
 	 * We'll always change the mode bit in the config register, so there is
-- 
2.55.0

