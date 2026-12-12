Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093161;
	b=AodOqS4KkfnV57zEpfPnxe6JlRtDYxv3uC7BK6bNG+fIcAy3szqc+Gjv2CzdIO1SJR14
	 vWe1WKuPO6WseibQi/2/hNInvPYb3R8WUNe1zJWmYoMB8KjY5TDDXMyEAQzDrufrF74kP
	 ZCNPa12dF9C1xQUroG3IjvqxjfvJMsZtHzwP10mQOSmF/XcvNBDHHw014tMhUvKMGoReA
	 nlK+o6LGO7a/Lwz1BqiJa1RA8tPR0SgEcr8i6vk9oggal5ys2i91qK3dicasPkNRLyMfG
	 V4gipWf2hsbWVXwtK9yi17e/gx+YSF63+lSm9W9FeuMGjPlixSeH5+cSeDJnSv9djeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eckNpMbcLZMIfopwX6aCDsGLttJzhwFgv7AbPa+9D+0=;
	b=0XyOkfX5eQyn7P9WINgu6+1RN7rfFUmCInc3wHovlNBscuPo1OEOejesEWeYvjQ1Lk1Y
	 /2TBxNd0xomrih+hz+NeJKk1LxTKNSBcVgBvVhxCFZnerI5CWlXLQf3TM2nzCqcw1x4wF
	 6IOqm+2VzFwVTZ9Yr7lroQnEtiPeXLP2YkiAVwKjsR75Akam7f0Zl7EYJw/npoHCc6w11
	 rJrGI1uEDEdGVFAJ7JqDdpKe3Z5yxBRCoPXjCX7gUw75hoPtaqAAO13qq64Witiy9V1Tx
	 89Lny9ic6FFQQei7Cw3Uu07ZrUgKwSBkL6KVwvTgRLmWbHvJ69v2a7UHNYh939kcwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ExsW7Z;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916ED606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ExsW7Z
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bb5afa736so274138eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093160; x=1797697960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eckNpMbcLZMIfopwX6aCDsGLttJzhwFgv7AbPa+9D+0=;
        b=l5ExsW7ZbHhjdqfjQBSnZ/m42g/76pM4mMTORmOcM2fFeClquo0fGzIyxmNdUGJJ2C
         IqFn46f27Gurm1YdAYAB7d897JSln6Uu1OSeg59Jpq3S+NduFn3lKdgp7W72gg85zf9a
         z7BNdPt/sePCQkMHFsac4xd9URpTmgDgYp90XWMgDUL1an8cFH0Tfec2NNrDOGMNezfW
         K30AICmufdbKv4tTgUC95sDOH+uGYLvPvSCbzwi03g7OXdFAxpJUc3U5OOh4VugYGuuW
         3C7SU28siXNvXFig2dWo8FgVSIXDp03Ta7NhA0se6gcJN4eopJTRcxPjDu10l2mADhVv
         NK4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093160; x=1797697960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eckNpMbcLZMIfopwX6aCDsGLttJzhwFgv7AbPa+9D+0=;
        b=QcgefIrzoIvxTtOVBepGYqmBkrcOkMrsyAib+9p82/ZEJq/cec9XIgvL8by3lB2CP/
         uMKMOIZwDJw1vHR+hmUOaQdx5nWSHRejsYK8L08i24RDfucb4p1/XjaG8eFM0Vd8dnSq
         PeREB8VLMkbfHWHmuBRAwTwxjUZTmwQBzGxu6BPRcxN8kMQOoXXL9Yd2EGF5T+xU9Oxy
         qAfMsQVOCXUWruigUH+9bACBNgHj8RpIySjz2LtJYnVgeqDI1dwwikMW3P5SlZT+6s0T
         YBVYK7WUJ1mdGAGjIWW7IWtPfUwXrWM5K8SzfbXhCMmtEY+tPPrLIjbuXxJ0LYgHptLW
         787w==
X-Forwarded-Encrypted: i=1; AL+hErGBslKDXgmLJy2yH+MB3XiNP5JyVF4I5qw0HDjq/XfKe9IpNlzpgu6rotJmNtfYqEsnJziinUoCBlVaAtk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4AXr59VE18OxywGMGS0PlAi8aHTSSilHDhxhzgWeaenBQljtL
	yrjevrJjaH73n7ZMwNJqkSQ1gPsoCSVS1W/1N2WidmwL/xeM/SDDzl0K
X-Gm-Gg: AZFdTZf5t7rr/qfRnZ1kD7JerwDiGY7ttcrncVE97qVrFEr5oHVi0mKwxfdlxLBPI/O
	z4ljMV1ZNCLdEaqbWnTd5zHb+t4gYsWFLPUUteGXwMBPdUoqjsXke5LOuD4I1XTAttmWrm0JepB
	/XwI2cemgrP+F/IXTLJQeIBF2v11EsA5i6hQ0wbSyMco8KnADSh53Ccd+S63hXpc8svDxBr4iI+
	J3ZVTR8w11Ldp2Y8L72M2Z6BFEyDft7vk0HZ5r2Gzi5kKUdjj8ARsAS/xsEZAOZ2vpif2PHc19H
	r5mCiMCFkPZExh+NiQsAemuyx1i5VF9XDsIjOx1ISQJDnB0EMY/3fVBEJmSdr/LqHfwP+3RVr+k
	zbfcdYdZI3MqIzxPzRe9bo3wo10NG2UPDIdiI8K2uF71Frr4sQ0v/3d4NwLqKer/EgBQs9J71WA
	NPTgZBcrbjFuoUrEQJMmO5XVvBUixp9v3BqlHNji04HO3ZQC52L0zJ419Y6Pmm9H+zUCz/UNMol
	Wws+klgnSfeqe8ixkX5sSMusmGdrNrkAk9m848E4oRl83Y2M6/WqwI1rc71Zty5jHmQ2qvGmHhl
	baRlOHWpbP/P24QX+MPAWD8AmeZh6X8Gob78oaSi7dHjzzGmHL8hjNB5zX4TBrozDJJ8lJ8FgDv
	++YhyogxRY3HovUOb9Mi5eNRJkN9QGSbmEqpL+YOXq540QLj7O68AIDFiOuCQtP6XO7HoGDBCBs
	BC/o0NxCE=
X-Received: by 2002:a05:701a:cc0c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b61aa14067mr5489603c88.2.1797093159345;
        Sat, 12 Dec 2026 08:32:39 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm8271454c88.2.2026.12.12.08.32.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:32:39 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2] iio: light: tsl2583: load the defaults before registering
Date: Sat, 12 Dec 2026 22:01:44 +0530
Message-ID: <20261212163144.98636-1-ayushkumar2.0ds@gmail.com>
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

tsl2583_probe() enables runtime PM and registers the IIO device before
it loads the default settings. Registering the device resumes its
parent, the I2C client, so the chip is first powered on with the
zeroed settings: tsl2583_chip_init_and_power_on() writes an ALS timing
of 0xff (a 2.7 ms integration) where the default of 100 ms is 0xdb.
Userspace can also read and write the settings in that window.

Load the defaults before enabling runtime PM and registering the
device.

Fixes: 371894f5d1a0 ("iio: tsl2583: add runtime power management support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    Found by comparing the driver's bus traffic at probe with the settings
    it reports, in a test harness that runs the driver's own source against
    simulated chips.
    
    Tested on Linux 6.8 with the driver bound to a simulated chip, with and
    without the fix: the first power-on writes ATIME 0xff without it and
    0xdb with it. Not tested on hardware.
    
    The patch, and the harness that found the bug, were written with the
    help of an AI coding assistant (Claude).
    
    Changes in v2:
    - Moved the notes on how the bug was found and tested below the ---
      line (Andy, Jonathan).
    
    v1: https://lore.kernel.org/all/20261211202731.72090-1-ayushkumar2.0ds@gmail.com/

 drivers/iio/light/tsl2583.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/light/tsl2583.c b/drivers/iio/light/tsl2583.c
index 2d041b753..564d75ff2 100644
--- a/drivers/iio/light/tsl2583.c
+++ b/drivers/iio/light/tsl2583.c
@@ -841,6 +841,9 @@ static int tsl2583_probe(struct i2c_client *clientp)
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->name = chip->client->name;
 
+	/* Load up the V2 defaults (these are hard coded defaults for now) */
+	tsl2583_defaults(chip);
+
 	pm_runtime_enable(&clientp->dev);
 	pm_runtime_set_autosuspend_delay(&clientp->dev,
 					 TSL2583_POWER_OFF_DELAY_MS);
@@ -853,9 +856,6 @@ static int tsl2583_probe(struct i2c_client *clientp)
 		return ret;
 	}
 
-	/* Load up the V2 defaults (these are hard coded defaults for now) */
-	tsl2583_defaults(chip);
-
 	dev_info(&clientp->dev, "Light sensor found.\n");
 
 	return 0;
-- 
2.55.0

