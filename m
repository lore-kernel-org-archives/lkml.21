Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133022;
	b=G6IDXwnHhc6x3mZbcjD/SvTztORLCyOZBNzDGTklKrS3PX323yc0IugwbyfY2IqYPGso
	 XOctU+xKtZls/YHlbeLoj2qMDZahkHWoUfH+PY4ZFI1CtItNVExig+1TuuDI3uqlax7Z5
	 29NuAod5fh311D9wfUWxbQGwzOrl1Th4B+xU1R41+6BV956NA0Su2YnAkmrGBFTlaaTdY
	 M89J/FQcuZXBBvR6+BohLrJ05yk5NT3zfUAOzTw15XXXnKhu657SJGp3vchMwN8NSdmZ0
	 W4Q4eZsyrclZJSmZ9Pscs261bptCsQuNcYPN2DYAZ74luwH18sUugfFBuPc9dsFSJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LA2AnQ9uxQLNe5CrfHApe7sqN4+wI6PqV+6GnMX0Ea8=;
	b=KLHDJo/u1JZG4PV6TZxo6NH3Gb786DatzsiGeTJj2HSkeXjGyVa2CvrlJTVejPG/lxgL
	 RhG1jsPHqG0P281WPDdkUmQFH45zqoqZMRIrsviMNqDDN8la9wmN7Bw6eAxJM0aSmLbg4
	 bdDFp0IAXwz+YKw64z7gqliZ6HMOzDjfHZeyxUjYgJip5rH3Loy6vhrPo2q6h67zpsBNl
	 Kq2yxwI1oCnJzSEwKzz/UWuw6WCOrUU+HjZWsmZDOv9qGRVeG1OVR9fTR7zA/UwJZohh0
	 CwHDVcrbNYck3NGj217mBZE4Iy424XwaAXQ61wtOf/8d3c444E7RdaFca5Rabue2sYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4cOYTXV;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC87A606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC87A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4cOYTXV
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389c0b3ede3so154948eec.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133021; x=1797737821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LA2AnQ9uxQLNe5CrfHApe7sqN4+wI6PqV+6GnMX0Ea8=;
        b=n4cOYTXVuy6HKJOVKrNOoyo1A3a13DCaXDhdx+xwwcHaQwvqlJpJriH3LijUpU8bCj
         OAcPilyqmuzHy7Lok8pOuZKdHoZChZ1gTOQZBXwoip89bY6IQx+xF0uFtz00sLclT3br
         yuLWtlYoF7Fu46PsOxP09u21I8dom0dPU2R+BGv/+0r4YR7gpDDQgZAgrj3ShCxT8SSm
         ZkFbkFjnBnTm7G9GO7erlMWinM0hMQ+DRrQPEq3IyoVAK63WanYx8gUN7dB3kDu1udW7
         +11hEpDQx5Xri7d11/FSqQADKqaoVfz/aki5GsamYeUMJSe8HJkstg9MvkJFOGHjkqDN
         s8UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133021; x=1797737821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LA2AnQ9uxQLNe5CrfHApe7sqN4+wI6PqV+6GnMX0Ea8=;
        b=fIUGe4ywbWGN+pnn9XCLySLl4BygwiEKngKkRMpEIG053XgJuB10yENOBWPVPfYvfQ
         3l7xpEBtxPNXSkxlcFdaDW6RuVJe8tkoz7ld5qpzqDGeIjQ/yNWgZC41L8S2CB3n7A2w
         vQNn6wRfH8Mp7y8EexTORlPEv8jVpYlGe5ZoxLmA+x8NmCUTnyGFfmdXkjVlL73/ubp7
         2i5BgHQjMsuFoI49hb5Id7XRTIsbh0jafU6mbpUP2ol3ENpiemlbyAM/l6lZY36dKi35
         xNjU9A+KItKGyiqW9bs/DD6u3TxctiYQD80LjCp7joD7z7WGN26tUOnIhM+E0QbFn4f1
         5Kog==
X-Forwarded-Encrypted: i=1; AL+hErH4nxARejRVo77rSV1JsY8JJK0gwS9GSqfTzTejyHpU02Za1Ayzk/zGupaj/9+Gzq7sdbcJQMLCY5g9KcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTwj6bi9txLlaHaW/G5+q1mKPsYQQIhwsAzu+F4iOdQsfG4WxA
	Q2OI6re7uLhSEHGpqy+omUyiq/fLF8i/ANGPIG2tySRgCvQMEBP52BXR
X-Gm-Gg: AZFdTZcYYBN6+QMKvep5ncX2UY2x2wGEMb1WIXPL6JaSM76MyZEdjMFmQXAcUxP1MRV
	YCorW2XSbelyQYu99QeXmxaEVN39EWVmkbyHRAkn3w3CM1VILeH6KOUz6nQ9fGFyJoXu9w7+hPS
	+GXSn4sRwCgAn9sdV7CMVgqNt1oY0YHJIOihCmq62mAt4ykJfnO75CtRnT1/yBeJqibWeJs8Qh6
	B3pjJ0wPIHwVVnCs7ABAP31mouCtv20kbmCdK7ugYkdcPYPQPfOza9GzgWXT3fKARTk/dhPtq4c
	ymv8hEHEOBzMqhINCJ8fXWTkp5LGtF65vbDtjKWTHZiYfjf9RW+yfuTqwPYmGF0fU66STbGiQ2I
	/eYtksPKB1XMKDyvoaCuHyzGwXBIu3yTDAloqHnn9FAAMJw5S/G7udFI358Juf9ey/iJIht+Q+h
	EIrcf2JmLKguCeYJ6vbFxDaOeMNk1IXvFsICX73vxh4TUmcxQkfW1TNuGJy7uHYcSFIlFKVHrt0
	qeOdpn/2W5Rav2b2HnhyIG16lxreO/puQMj0p6nEYaLMKzebof2VLoDCnd/hLuSP5bZZ7K+9nfa
	4jNoN3wbpsMHTQcmsHaPTo5iE3wsGot8Bl+cOShFpLBCH6K2IunZZpGhVza6fWwC/+mzweJHf8g
	CBW9VKRQYEICiS+XAzFCA6f4sBbWiC6aegAmpbMQkuKNpNgY1QyuUv8tz/8l1M9o15VTVOHA8J6
	TuXz9YPg==
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr1931804eec.1.1797133020711;
        Sat, 12 Dec 2026 19:37:00 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:3a:cf81:60ff:d60b:6532:7db2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm14943823eec.28.2026.12.12.19.36.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 19:37:00 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
Date: Sun, 13 Dec 2026 09:06:13 +0530
Message-ID: <20261213033613.14295-1-ayushkumar2.0ds@gmail.com>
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
it is still active, and then disables runtime PM. Either way vdd is off
by the time the actions registered before it run, so
ads1100_disable_continuous() writes to a powered-down chip and
ads1100_reg_disable() disables vdd a second time:

  unbalanced disables for regulator-dummy
  WARNING: ... at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8

Keep track of vdd in the runtime PM callbacks, and skip both actions
when runtime suspend has already done their work.

Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    Changes in v2:
    - Keep track of vdd in the runtime PM callbacks and skip what runtime
      suspend has already done, instead of resuming the device before
      runtime PM is disabled at unbind (Jonathan).
    - Moved the notes on how the bug was found and tested below the ---
      line (Andy, Jonathan).
    
    Tested on Linux 6.8 with the same change to the driver's v6.8 source,
    bound to a simulated chip: unbound after autosuspend, unbound right
    after a read (device active), and bound where no chip answers (probe
    fails in ads1100_setup()). None of them warns "unbalanced disables",
    and the regulator's user count comes back to where it was; without the
    change both unbinds warn. Not tested on hardware.
    
    Found by a test harness that runs the driver's own source against
    simulated chips. The patch, and the harness, were written with the
    help of an AI coding assistant (Claude).
    
    v1: https://lore.kernel.org/all/20261211202724.72070-1-ayushkumar2.0ds@gmail.com/

 drivers/iio/adc/ti-ads1100.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
index 9957c4d81..1cddfbd0b 100644
--- a/drivers/iio/adc/ti-ads1100.c
+++ b/drivers/iio/adc/ti-ads1100.c
@@ -79,6 +79,7 @@ struct ads1100_data {
 	const struct ads1100_config *chip_info;
 	u8 config;
 	bool supports_data_rate;
+	bool vdd_enabled;
 };
 
 static const struct iio_chan_spec ads1100_channel = {
@@ -425,14 +426,22 @@ static int ads1100_setup(struct ads1100_data *data)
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
 
-static void ads1100_disable_continuous(void *data)
+static void ads1100_disable_continuous(void *arg)
 {
-	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
+	struct ads1100_data *data = arg;
+
+	/* Runtime suspend has already selected single-shot mode */
+	if (data->vdd_enabled)
+		ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 }
 
 static int ads1100_probe(struct i2c_client *client)
@@ -471,8 +480,9 @@ static int ads1100_probe(struct i2c_client *client)
 	if (ret < 0)
 		return dev_err_probe(dev, ret,
 				     "Failed to enable vdd regulator\n");
+	data->vdd_enabled = true;
 
-	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data->reg_vdd);
+	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data);
 	if (ret)
 		return ret;
 
@@ -508,6 +518,7 @@ static int ads1100_runtime_suspend(struct device *dev)
 
 	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 	regulator_disable(data->reg_vdd);
+	data->vdd_enabled = false;
 
 	return 0;
 }
@@ -522,6 +533,7 @@ static int ads1100_runtime_resume(struct device *dev)
 		dev_err(&data->client->dev, "Failed to enable Vdd\n");
 		return ret;
 	}
+	data->vdd_enabled = true;
 
 	/*
 	 * We'll always change the mode bit in the config register, so there is
-- 
2.55.0

