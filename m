Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354253;
	b=5J/p0AWG6I+S1iF9QN3c346oxdBcLbvFV7ZZKjIw1h/E7MzpR0WrlEIKDv5bGHcFzIGt
	 USBIJtA4fV7zMHDJDx+fwimk3ktnefUN1+jeNY9OvZU32Gca9zJfEuWFj1QFCu1uxqrHM
	 2BBCxz/FYcDQsA8McjH2ySpz8jCbUHLUPTWsL9A3ke4Z1TauShZ5zeCoWZlVxb2+dizMs
	 X7HddTql+kx8kgmTCmhZtn5fRE7l6Bz8cZg58CM0B/jmQTEpQZo9in+N4evVgtA8NUJFs
	 95/Hxs+9WnhOQkizJLAMJs0+MW9K4T6puBIv2iZ+XvP43PoMoYGlPSRHM9EVre8UdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
	b=dTQI7ZBgPc0Vre/tjMTfAqUCFBA+MuRxeq5I0P2T2j++CLxPOpr/EJd6Pv3wpWrieA+w
	 HiskhHdj6oUOh9qIaaNOCwXSYicw218WMuDZfN2n/Li7voL/D9dyB7pDKpaURpLWSt3MJ
	 3v15QfgqRWa2lxjKQRZ7pB0JbcvStg87XB0qN0IHsG82iIXeSqldemvh6xViC4Xcn8wAk
	 a8Jqk8dEdVCkUAS+nRKTuNj8XpWyTOwxu6WByB3ptxCou1pOd1eeFm6Y2V2QR7SEcpe7j
	 Zu5ADH/tHcI35lg8PZ2cE7HkpShwxO9VwYTE9r2WwZcW5J2qOTOkwMsdnYYfioObUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azvSQy7E;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2EC606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azvSQy7E
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so133497b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354253; x=1796959053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
        b=azvSQy7EHtr2GQOLZ/1BKnc4N626jJCG8drAPfUKDr+eOP26FEYhU4i5ehEiGWOEsi
         YeFGFOLraiKLSNMutBks9miL2c6TgrEqOUbwc06jha1Cd0pJ2EMQQenph8MshftDfJ15
         i+Kvus9TnV8plbhEedBdfT9uyvaMW4x/i8jCn2dMzlcJgvxXeNnL8pPGkJl3buYB/Jhk
         yNWtjydMLJuvSyFOJK52XR0e+6aWKSTZzS5Lt2Ceer3AcULYOeTLim2CuZB6aueM8cd6
         koY+uFoUbNDOz5RjokIVX/JWQsQHXB2TC20fNGs7OA70tBpwQS2691qWfEwrl+SftfVJ
         dZJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354253; x=1796959053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
        b=VJtht9aMV0dAXs7R/4vr9jhXryZDaKDJcsdm9SWPyv4H24kwApptFOqCcaIZ5Sx2em
         rrBjXhnMOnq3XUN93uKc9xJr4fPcXKmQtIuHYH7qnWcj/sFwRkXWJv6FEhjdPqC9ShVa
         ymGb5rAO2kf5sG1EtOQObEAXEpvIkXV2TZJKIHda0CaZ3URVsUzLBkFY166F1a9bhhR8
         EQsCXQ2Ff6cbZoaMCWE6ZeZQuPwaNB7mA/Sevr097Rk7ytkyAh6hND9U3GiyonuyvAMD
         4CclDpm38WFs8Q3X7jbsB9t3EhVQc9XWXVcDnNiw4Cx309/ayybla8XGHXPEoXfIEBYW
         WltA==
X-Forwarded-Encrypted: i=1; AL+hErHPMJdM9s0YWEoLriGEh0cbI+rU1+LM9xYzt+hnQWGmYyTz5qDLuf6p9f8Js077s+TGNnyfaTExOiipO5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PCtrg2mpPAHPL/b1ttF6WHIkwxGRyo+2Eqdndg+WMWWIau5ej
	131XxPNxgERhvE1cFghQjcXSJPJ91qzRXgBhZrab0Np6PWzuKji3TGZF
X-Gm-Gg: AZFdTZdIlIn6W0S93xCP/I+kI+Irq7EOZKU9SC8m+EIqGLNvsPa2RcrOwhJ7LGbEVwB
	8hURw7i9lNhh2lgn3mG7pGwsoUGpRTgh3+oakFujTvscvNlaFKPxaYfpvfiG3Pf49zx1PgXpqR4
	whysoZKfe20xVf8O3DuhuOPeI9T/xGmRs0AphyVRGlupr/NDbWAIWZzTUbzeuCoOKeByBCFcD4D
	60bnx/Ga8yfsfvEdM+Ij+EbIY1p5lmSAmHllK6GVNKXVisYXW4j6sYTk98gtbmYYPi9tjGp/9L3
	kR8+SEpv9HO8dP8y51RrcigK3MU/17xgA6S3oYh10Klh9RX9nu4Pz2Au1xNV5EFo6+1LJeNGovb
	+aoUs6fyv81JzkjppJsyb72cKCEapKTz7Ta2MOUPLSmtKem4hoDKWy10WIdf6V4ov1rw/3q07Qv
	gVqEI3/cp9kij4jo92Tpc3YgsF9bLsF6kK25f/JeW1IVv2JseiqEvGfrsXefKfbLe2S4JFNrq7w
	9r90pnJ1K4w7Mw8jciWwvHgXC3wJqP9tSjrnGA4hgoBhyvJuwTgDICUorHXmK+Jtsg2kpl+uXCD
	QT6SdDp83ncDcP6FKm7guQDQIZ4Vi+r6caOX58PNEhLDZNbph2t4qTIAts3UdhLunp+JkbeC1UQ
	OFvIZ5QYL66Gwa7p5sk/zhoM+EeHWx5X+LtECpKLaVQhbRA==
X-Received: by 2002:a17:90b:57ce:b0:3b5:35eb:5e94 with SMTP id 98e67ed59e1d1-3b5e0684b69mr620863a91.41.1796354252786;
        Thu, 03 Dec 2026 19:17:32 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:32 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: bcm2835-i2s: Fix clock handling
Date: Fri,  4 Dec 2026 10:17:14 +0700
Message-ID: <20261204031716.9685-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series removes redundant clock operations from the trigger path 
and fixes error handling when enabling the clock.

Link v1:
https://lore.kernel.org/all/20261203063435.13517-1-phucduc.bui@gmail.com/

Changes in v2: 
 - Change bcm2835_i2s_clear_fifos() to return int and propagate 
   the error to its callers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
  ASoC: bcm2835-i2s: Check clock enable return value

 sound/soc/bcm/bcm2835-i2s.c | 58 +++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 25 deletions(-)

-- 
2.43.0

