Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148062;
	b=wUAkkNCUAooeBJc5wvvhJ0e9xD8sMcHG45axlaZSbA+ZuBum++6cfY1HLUWPCiC7aeLs
	 MWHp3+3BEPxkps0BHEDPl/48VcMIazbU9wTrkUKM+kL/1nkhQ2PT0+vvY+RsSRRAhkLIx
	 tvq83OgLib3iP0q9YWB7XjnEvt7YeTHlYcqmsJhHmogcOKofRx5rhn7I9aPTJrHgLNKzT
	 B1gYJBLCGeXPYpo/jEch0IZlzYuk5TBRhsrtZvfuK9Q8Fpx57005HbT78xpFo70qo8Dk/
	 Z2EClx9alxFkBDLH+NJ51LRrLq3kZkjuXjf8iQRncqiqAimPV/8Vsahi/0NCecj2CHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
	b=BlAIqTJX/GVv4kktJGuthi3S8WkwgY7uWgfzvNmTGYH4YUEovJkk4A+5/k0lpl2eN3k5
	 +UDMg2u9G1qF5FhOU67X0sgMABvTVJZGmF0xd5ykXubGbWbPnqvRXoTtXwFUNj3MTMLsp
	 Wa+p2FCWbfD8blTl20pXjup46ykrrl4c2zsMrnQgerzpIuhuyl4jsxO8YdexZWulo1CdO
	 graMilkmeRiXV4qWJtPx3IvwDsMsuZXqnsED28AaXJUJcmxo9F4HqnRr1kwyHEx/TxlGf
	 axgkOiXLI3r8CjDfbrFbUup8JNM7IZKxQd4RyiIxCBHTXVq6Cpwyh5dOP36tOiFAvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3FUcVDy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1107A606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1107A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3FUcVDy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2605896f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148060; x=1798752860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
        b=z3FUcVDyqRWILv+TqrJmIo7tTfEwaiAbESSFJmGurVjyY07GC59WiHIy4B31T+8yGZ
         slh4omtLmgPpXu6f67JaSCwgAESIp2BDXY+j+pa8xg8Rme2EPX4vz0FvdEn3nE1F8KlT
         W7Jt8Z4XTi66sOJwI3TMedTICkQKooe0a+KtqSXbZ3YZ7QFcLQEVViNT4lvfo1YzU7ZM
         c9M6XW1noGm7q6MT1iNUQHFfcoLIc2Z9CsO1p367XXZbAGaFPy9yhPY3DigGpGmjPLLa
         D9j7b2oZ4ru1IHw2FUmTPIqIELbgBUvidvQ0EAvhOKmgg0h7RCQf0WDWFhEfRN0a5mCx
         6VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148060; x=1798752860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
        b=rAN4+PH44IBbuUtPfCNBJu+VHE6z6yXUyQ7hbdkmB6GQq7GRsQIaV8rlZaqKk0p2r1
         J3LmT6OzjJ0Dcjt4ZSmUsAZhBWvcWMXdo6LmYAAYmht7H3qLNqt05d0qKC2DQwQgkcpd
         yj5F9/phcuw5MQgkh4KCV68dMePpkz8sMkW6vJs7aCUCQS9j+IYPAVurvE3suyYzm09p
         wv2DdZWkXF3O01yLqAHiuzRGERLxn+LeWh4/tPVBATjAhTtXpsJI77ULXXR2jOoQYS/P
         pGMupu2PhKlNO+6I6TCdAdjwskyo3Aa7ZcV4jJHQo4y/1DH/mMXORX/E3ENtCH6Nqxvm
         rJKg==
X-Forwarded-Encrypted: i=1; AL+hErHoyRh055XMmS13sNR1qoPq0yIbbxK6xM6mKP3UKdSvAvtrEOw/1vbq3ty5w65LgqdmArG5XfI+bIhOpgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF3Gl84r0FeDvkyYxihB9SEJ7NqZ5HxwFWXpLA7kvB8aW57UCI
	Siqrg+9ET+jivhDPy1Nbtz3jTo8GKZ6c28E6E6iKtSuKoNodf9a6s5Ve
X-Gm-Gg: AZFdTZfmLI9axgzCBuBMbyt8ZTLFW3k+N+cZ6J4R+4UPrbTbSkROUGtLDf3V+RyXqQ9
	Pl3XqE8pzpueFjs+ac7CVsZ6ojjCE452AhFvYgKYDrOalb3pY4sN97NF+IPEMLrphDV/7ItXGeb
	iQfP/ZY8WthJk8jrTvzqsYd/rRFISK9x5LcR+3GPRbdBDa1J8IRYIg0dEJq8jYpsXH1JM2gqmAu
	GIUj1KxV/cDC3h90ym6wok0/knInLuniZuTTRDdkpxw4GEVCR66Pt5XL1Q7Atu5RsFseSIJJlJg
	T1ESTE0yiaRufY9oxzWmhWRK0OQ1FkpFkIUzNo/V+Zyx7NJ8HFfHotz43Egte1/RleztmjGy4Cf
	mSHhhynNMatI7C1YhtvR6/jRyxUSW2qIGrlNCzOwROA3qHxaSxse0YGWDbOEkPeXcZnfXWyczRI
	AwD/MyKfgn/qO8IC/V0Hsxr57avqHoLTVx+6B0TCtHhLTsCHE8ioMiM5GmuFDSt6khMWmQzGVfC
	hJ3tl4HRnv6ngPoJT89ILHdsy4KVSDRxK8eUYKqtBMjMItMYLO7CNjMvumSD718IEZ+A0fcQPwR
	yYZAmLzK0cxtexFBk+Oc/wJs1vWt1XKW66UDKDztIlqCf3xDxuR8BEnyspijaYF7nkXMT9+GyHF
	0paSjSUx1ymX8GWNT7QvdQTO9VUVKfOuuGt0=
X-Received: by 2002:a05:6000:2999:10b0:4eb:a977:cb96 with SMTP id ffacd0b85a97d-4effb7abfe9mr12765693f8f.7.1798148060418;
        Thu, 24 Dec 2026 13:34:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:19 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] platform/x86: Yoga Book headset detection and haptics
Date: Thu, 24 Dec 2026 22:34:10 +0100
Message-ID: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
and properties for two firmware-enumerated DRV2604 actuators.

This series supersedes platform v5 and the standalone Input patch.
https://lore.kernel.org/r/20261224015911.1697193-1-mauriziocasciano7@gmail.com/
https://lore.kernel.org/r/20261224022339.1755098-1-mauriziocasciano7@gmail.com/

Changes since v5

- Keep patch 1 unchanged. Failure to add the optional headset client
  leaves the fuel gauge available. The sound card still needs the
  detector and the tablet probe does not retry missing clients.
- Request pinctrl-cherryview before looking up the jack interrupt
  GPIO. Leave trigger selection to the switch driver.
- As requested by Dmitry Torokhov, supply the actuator properties in
  Lenovo platform code. The built-in helper requires built-in I2C.
  It runs before client probe and holds each GPIO provider reference
  through removal. The unmodified drv260x driver can be modular.
- Set the rated voltage on the two DRV2604L devices. With the
  previous defaults both reported failed auto-calibration even
  though I could feel vibration on both Shift keys.

On a YB1-X91L with a local Linux 7.4 build, both devices bound
to the unmodified drv260x driver using the dummy vbat regulator.
The first status read after GO cleared returned 0xc0 on each
controller. Both retained their calibration through s2idle.
I used automated force-feedback tests and traced each actuator
returning to zero before and after suspend. On a further desktop
boot, I felt vibration on both Shift keys. Regmap traces showed
left Shift drove i2c-DRV2604:01 and right Shift drove :00.

On a separate boot with the companion ASoC changes, the JBL
microphone was detected and play/pause worked before and after
suspend. I tested I2C client removal and provider reference counts
with simulated devices in QEMU. I did not test the X91F.

Sashiko identified issues in previous revisions. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
