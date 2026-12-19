Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676000;
	b=r0xp8h0U9JwXeaz9RqOq/J3BHb8CPJ4h6r4+kZtALI1+9w+oTPSbyZesFz5o1VgiEgSz
	 LwPJ3X+NwHEHbYD2la08Npn6nJYnqzJ+l8+5e0Ebo/qrrfQDMFjG921wmJAWAQhiHJ0u8
	 Xo9kc1LOf9TYQw81aSFpzpOHgZtJUPWmRjwwZ7O10a8jXx2dJM+raAHVyvWpQl43WV9df
	 FLTO+n6SKG5xHRKiZ/vQ48rOWeM+raAiGucsZjHkX4VB36ezq7oD8y4fBo8AYVSaEXhfl
	 yCBGQQRZ7IG58/nA+VUT5Zbk/tHb4xRSuRItbJP+rtVy2Piz74QCB95z09d/qS6DwIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2aivbR3TuVnN/nVThCGQzBH+K0H3Obu5LNjS6DncvU=;
	b=Xb9yMG72Mq1YRtoEbXvJYj0V038eXElsdVpZtfGTnisqA4qKC3SkWCKGeLd+CYazIeg9
	 dpH+A5k5qDYACiRgDLtTGpI1cN7ASY3mYIJ/GfBsxvScLnol1qtznJIQEhwAzTQFyDWg+
	 iHbPTqlCvU58fGJS88ppXrJUO6u3BL2A0VFQYI5RXukYnDKIMCmfIob6YpIUb9F8TWsxn
	 PP+eLpBOYYriU2ArMhYHI/gRE9pF1i6ZU+pLfRYj7GF/Yu3fJulilAu1Ml9dV6+o2WLZE
	 TLo/SYo/LAVL8l2C/PMxZkPMCpvwZRvHp8/DSTVUkLeVCAOhNky0Dtm/KbOWwdjOj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZRevqPX;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1073C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1073C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZRevqPX
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1834893b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675999; x=1798280799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2aivbR3TuVnN/nVThCGQzBH+K0H3Obu5LNjS6DncvU=;
        b=ZZRevqPXVewZTxPMFU/fs860Kyw8dbaLgBqMUhpGZjQrcOJgKltinUrS5XBDFtX7Wb
         8viXP93CjKTXK3Hqtv0A5fvE7YIFN2OXn/HR8G4guejhyMxa2iyprE9MZcOuekkdHO80
         tAdOP+m++MzCJDHrpjuzYeP173HNJ7xUoQy/E0j94+jc5DJoyDrGG7nJPCHUDrW48rn3
         /z0P0aMzkZYTe+wsLyXtJT4UWarpNdgkCtjO1wmbR0xHXe0T8VPaE4QVPmO38MYt/38o
         ijEda30Ael8IOt7/Ih80mO01cGnRRang0yDgSsqsH471br5/jd3Ogi+GLvp7k44tdplb
         YWqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675999; x=1798280799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2aivbR3TuVnN/nVThCGQzBH+K0H3Obu5LNjS6DncvU=;
        b=Zotk0otvjpLCgdzV+ajzbkHlAlu77FuPu9XcpkJhepQjuzfqQpT5iatghGYtajkBDo
         Y0sFOoTMcTSp2EDf3N7zhbNowh7xsh+y0GPc6BnQuvrKfBJyVm3gdci7NbJAwMEmEwkK
         vWVQBQjrAIN3yHkEpf6dQA4sivvqafDkxuU66rXW9HmVtkcVxVS2ldULO3vsbgV9D2yk
         rMUceRb0Hk90OSbqEsP8aZDTnsBlzEJsJwvCpSvhJMC2PdaBFe/lp022yE4ng7OUWOSy
         MzYe/A2mSPvq2XVnLu/k0hMlICsU8L3r1Ua4w1RKck0p5qmlU0Mfca8xCAnV5JV7B3Kn
         +yJg==
X-Forwarded-Encrypted: i=1; AL+hErHmXVBEQxsibV8+sTpy2ZpWin76k004rzmLpHR+gPFz+hQ0iROreI515cVkKClAuSidBETKNHdP0WZzEck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFafRlURVemFBzqwh+v1vvpLvJ7Lkq3HRahRGmgAj5zi41Edwl
	iKv1DqYnYnA7YUDIUChkTUTyg9PEkD8OdOZ8a3Mw5N307OBhiopG6aae
X-Gm-Gg: AZFdTZfWbJPXsdI4w2w65K7asDqLwQgCqsEb1ZQmArmjMYNWGbWzSImAkzohANwDD7z
	cqIg8O+DvJKrE0nTTi5X3fHGvGEpBs/U3ZQsTdHVl4SZorz41zznFGolA23of+Fm2bvA0y26NFl
	/+dJQ0o2CTYPz0wYArOosdTanixIAL5C3NxMiQD9Aano8pzJJ9x/uqLaCZDYPprteH+4jjKyOYm
	1O8jFWkWwvdiadu/FD7RWTGGvvOXb/Y/mmAz73LByDroaYyyuEBqCT876CjSFwKfO9H+IBXfdaJ
	3la2SxKJKRRFpp5rWy5ZvPFp3aotV3B/LY5CZH2HmQ+FS9GJIHddCm7ojirhgR4i/C42YkUG50n
	7AvG0T0UgkgsUYvv7ln51H0zM17HOzPSpm6WGi2fRT6735N64fPao5nTLUK4Mq7mU/xfqttjfti
	Gb5ki9pSU/R2hqcE8kCx/YuTZUsFe+bVbBGQnH1ys0aeu6MaYRo1eaQGxlTXHh2oSV6VR84CkF5
	7Iw+mv11pJdTJ3o7obPGULpILmBNIOrxgCeB0Q4MuqtgQ8nw1sA/cbTk9daAItrTIcxPWaZi4LM
	A7ebVAA0lzuk9oYT1H6+yMA1frT2qAeuQEiUy8EPmvvfZqQivyeTuQJfOvQP2sZhR4VLTYlK4iC
	rqsZu7Y8LjDnwbGR0cXW4JkY+8zSHQChABXGNUZE/Hz1L0C9yUqeRFlTovyMLNnxgmgqqVRfABI
	M=
X-Received: by 2002:a17:90a:e184:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b9b65411fdmr906818a91.5.1797675999293;
        Sat, 19 Dec 2026 02:26:39 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:38 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/4] leds: is31fl32xx: Fix chip definitions and initialization ordering
Date: Sat, 19 Dec 2026 18:26:28 +0800
Message-ID: <20261219102632.120327-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series fixes two chip definition issues and two initialization
ordering issues in the IS31FL32xx driver:

- Fix missing brightness_steps in is31fl3236_cdef.
- Fix output_frequency_setting_reg initialization in is31fl3293_cdef.
- Move PWM frequency setting into init_regs() to avoid it being
  overwritten by the hardware reset.
- Register LED devices after hardware initialization.

Changes in v2:
- Add patches fixing PWM frequency and LED registration ordering.
- Link to v1: https://lore.kernel.org/linux-leds/CADOC9A8CYzusAAOkWO0PihNjsDRChDq_8G7D8QuBs6jk2_QU7g@mail.gmail.com/

This series is a reorganization of the earlier series [1], split out to
include only the driver changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

Jun Yan (4):
  leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
  leds: is31fl32xx: Fix undefined register write on is31fl3293 with
    22khz-pwm
  leds: is31fl32xx: Move pwm frequency setting to init_regs()
  leds: is31fl32xx: Register LED devices after hardware initialization

 drivers/leds/leds-is31fl32xx.c | 54 +++++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 17 deletions(-)

-- 
2.56.1

