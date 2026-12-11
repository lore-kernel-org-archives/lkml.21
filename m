Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020851;
	b=fisLL8lXBmK1lTuZUDJtvwN3CZ4oiPfDwr1vevA+owrbxg2OycqCShnH6XuxmVBtDAiV
	 qMp7q3UOxxZE5ataEUIcpJojMbaL9SzO1DSJFFc4q4QZ2+T7cdnyyKlUncrnSL/D9Us5U
	 oNM1Y1MFZs+C/aYGpwR9DtAfIKU+NbwoPfFYyac49HDQO7tAvPC1M0DP/9A7clwrlMEq6
	 ZWCo05GzkvT00FuskdCupTt6x3m0Z6tqaaFAla2rrADS6ERc46OiXsH60uI0izOTvIFxp
	 5LZcLx5jS/vwy4d42A/aczgltfdsLJ/OeoP+6AtdhaggBt7/aAL+HnZ2+R1u0NO3Y9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JVzy2N2sBe/wEXngvcG/kIddmKUpSmLgWuEX37kcB7k=;
	b=mEtl059nhld8lNYIxvDxBTTc6yoeGBns4q63+xaHj+a4WhD7cyJWKTzbeQ2jMyNd+ylb
	 3j0px6bUDOJ74aUREr3geXGJdwNmBJYpGDn6z2zYca5uuo666zStlRdZV2X+lC4jL36TN
	 heMfe0/bXnbL0ghyWy1JHQ82tfWl289cNXhLnIAchzZQ1srH6Uq9TdPd6jw8XR9ox9ksa
	 L7N6Uvs3EYUaHMZC/2SLE0taQGtKXiDyX6vrix1SIrTyXFT7AGKvMhxhhFSFIQIayfUrh
	 hp7E9P/5O9ZSTPcMgJVcDFOQPxlgqsl2/TJMVCJ5IR0cBuCxLMHwB3jjajkZrgvHkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1NkZlZK;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C121606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C121606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1NkZlZK
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b6202bd035so8111c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020851; x=1797625651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVzy2N2sBe/wEXngvcG/kIddmKUpSmLgWuEX37kcB7k=;
        b=X1NkZlZKTm85e33tGBI4jKEeJSkYsMQSB000wlOgXTf7C3oYvY7ee34YkUA+p7Czkk
         a0o+5n8u3koAD7tyWBG0mI6l8LvQN55qrqJWBIkvsKK4Wvd0U81IcfRQY3up+6glQYBU
         Tm9AJhZWrXUx2fEcVdDsH2HQK5cQXPK5z+yPs/nyF4/O9L14/XWENINl5vOMO/8unDJV
         UpFrky4uGpgjYzRFt8eY+n5ywmmJeboKYC7JMjwhuMRaJPT3OTc+p+lpwl4qMi4SN0Rl
         u2yzYO3Uumy4hvuUQ8B9LoquzfhtZ1XAMrzGAo4qFKZb85aldZbnjhpJCYrkhRc4un8n
         YO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020851; x=1797625651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVzy2N2sBe/wEXngvcG/kIddmKUpSmLgWuEX37kcB7k=;
        b=Mq+A5KEUGg8qQFuY6yeWlpDKVJ5e//HnRVpVLTu3g5z0vxuXSLxLjaiElFvA3SNs8Z
         CXaCeIqwiV7kAG7koPHw62cBnbnZedZwg+KBdtnuXT1XpguYkuZSFEK4/UUJ7Pow07kx
         CzjM0UwT8aD/LXQNHYC7NnaCK+mJsUKp/lmQd4xqYImj22WK2nc+2kIVwQpuN6ZvcQGs
         UgThks5PZFT2k7GROQxWuAzUzxdZbwPgQLUMsV2orpz0VmBKDnPCbvIhqGSWZSsAlu5k
         J5+bKSJqNU2KYA0iZQRS3LpabIgseJAsE6G3MJtp2nX4vyIStKCOXimFCMmZRxOfBKmP
         v/2w==
X-Forwarded-Encrypted: i=1; AL+hErGOAdonXqTJcKWUzC0Rhzp6EACjRGYuC7vdHm/ttFExUUMAa1vYKOTtKwelCWh5fzByr67eE87CgsRh7c8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTO//78vXFBTJpG9pZwzYXSM6vnWrfM+8wsddMjsqDEoend0n9
	ff+QU8u32NtB6YVkB5megNVMh3GwzAAdS8ZTbc/FkaJrKLTyQOyhglmx
X-Gm-Gg: AZFdTZf64zR0opEp2mHuw4CydYWzUiwGMrrf2Fra6R2EUaXZzviKHcGPzfHoxezjh/b
	VMQw503fkM4nBhNb3/ln9hpMsEEK6yekyTKIlEoFTWBHV36pKsmjlffgCQPHaakKScWX60CWzOn
	hSlMjbimebJ6cQivnC36Fh9Qkh+EMLpfOxvOY8ad98uh0S8Sq8RT+QTrCRIwuKCy6vq0m1p9c+M
	YExrN3LSHrQI7O3C85HgBUnQsPh9eWSWzQqWsMJS7RZuk2Pn9lasCXrJgBpuhJp7zrsOFRk0p5V
	IPM3D9n+oL9UItzWg8+gXsTR+Q2w7sHmmaOAJt05ik7eTDzglLoLFDhoXhkA78LaSgprQ9TaCPP
	wPtgP+3CBuoSUlqfYm6DOoXPB+G+x/TC3F0k7eyGhJUdN3fSTo5VaTSkQOP+iC3nzrsdH+5IH8i
	Smh1/ePp5ESQfG9eVpAoD5/DBlN3Xw4BuY2QzrdGqUdzTVwor8vcLMUZe6lp3rW6V/AnKY+QJpp
	i4aO4sfeWsAV22dg5/A5hocKy6Eu/QBHDspl+9jQCFpTH87EYIVG17hHwtHNMrBSB5oMWPo03FL
	IUMDHfBkYxt5DumXrcbMpu8FIOpRXVhvthiB01Z9jFouIVafjhHHFIoAsgbSbML1iAaPA2I2/Xn
	LWtpRTGVvquat0/3WgWirz8H6reWCXG6bdFb8n6Wh++b57ED9OtwSuy5sSDxYpfukgUmxCmax9p
	fVp+RzbPh5RFQ=
X-Received: by 2002:a05:693c:87d6:10b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389f480adc5mr135836eec.2.1797020850433;
        Fri, 11 Dec 2026 12:27:30 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3991233sm740696eec.26.2026.12.11.12.27.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:30 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
Date: Sat, 12 Dec 2026 01:57:24 +0530
Message-ID: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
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

Runtime suspend disables vdd. When the device is unbound after it has
autosuspended, the action of devm_pm_runtime_enable() only disables
runtime PM, so the actions registered before it run with the chip
powered down: ads1100_disable_continuous() writes its configuration
register, and ads1100_reg_disable() disables vdd a second time:

  unbalanced disables for regulator-dummy
  WARNING: CPU: 0 PID: 254544 at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8

Resume the device before disabling runtime PM at unbind, so that the
chip is powered for the actions that follow and vdd is disabled once.

Found by binding the driver to a simulated chip, letting it autosuspend
and unbinding it.

Tested on Linux 6.8 with the driver bound to a simulated chip, with and
without the fix; not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/adc/ti-ads1100.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
index 9957c4d81..535b3dc51 100644
--- a/drivers/iio/adc/ti-ads1100.c
+++ b/drivers/iio/adc/ti-ads1100.c
@@ -435,6 +435,18 @@ static void ads1100_disable_continuous(void *data)
 	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 }
 
+static void ads1100_pm_disable(void *dev)
+{
+	/*
+	 * Resume the device first: the actions that run after this one write
+	 * to it and disable vdd, which runtime suspend may have done already.
+	 */
+	pm_runtime_get_sync(dev);
+	pm_runtime_disable(dev);
+	pm_runtime_dont_use_autosuspend(dev);
+	pm_runtime_put_noidle(dev);
+}
+
 static int ads1100_probe(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev;
@@ -490,7 +502,8 @@ static int ads1100_probe(struct i2c_client *client)
 	pm_runtime_set_autosuspend_delay(dev, ADS1100_SLEEP_DELAY_MS);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_set_active(dev);
-	ret = devm_pm_runtime_enable(dev);
+	pm_runtime_enable(dev);
+	ret = devm_add_action_or_reset(dev, ads1100_pm_disable, dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable pm_runtime\n");
 
-- 
2.55.0

