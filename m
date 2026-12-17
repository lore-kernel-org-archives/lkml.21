Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536561;
	b=shxgihzc+Rq2jFsKNVY/O0Dt0J9g58CfuZRWokZSS9C1TwHuBdV2D0uTbjyKkZXHa5rg
	 1qZNnmU7eBLFFO+5FH7Cj/ClI0EQWfgkvF4fJknt55AtXGjhVhs88rdIWobftkdJIBrIA
	 FqZU1qNpcThZivRxA3gVkaxg1nhe6P5a6bMXGVM79LmI557DtbZElhsGJ7bFYfBv0679F
	 cxuqsH4SVwzoktEACAY9Xd+thSdyfDnnyUEU2JPI8W4BLdAI5ROiRawVAlM729dtMpysJ
	 K8kL0Cq3RWR6Cjxv6RY+HxCEQvqGdUWAR8A8jsFB3ScvjesT2wwRBKTRQ6HXnDeduVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rAU5hD0jpD7WipUAjlC8el0dsaZi3okbUa8Cf1omx0c=;
	b=Gp4K5dtwIJbS7V3HDyt07faiQfZffeQnrvr81GStJ9KwadzxIpB0KVcy5XkaWZ0Eoo1H
	 CliBF9k82RVMUnH1mIHMk8kM78wHEN+9UBvFU35s08I/IazTTugde+5VeLBdgH+QHp6K/
	 EzvU1gGA1fq83UjW6Ibz8IEpc9o6M7WGAX+pDRryO8F3vpyaGGrwxRxQXZ+GABySYK4bm
	 VVeBUK4W9lQkiKPNFSiPf4hR9bYlzl7kGNeku7AaYbB57INsNkUSd75vxwC5V6IdLoaan
	 2Oi6Fpz01BEQ+FBNSxZi2qyWKi1AHcVLFpvC6Gc6pJyVx6itItewcVd4eINHGgAxWLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAFHsIq+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5343606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5343606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAFHsIq+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso11127405e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536559; x=1798141359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAU5hD0jpD7WipUAjlC8el0dsaZi3okbUa8Cf1omx0c=;
        b=nAFHsIq+quegwv3GK8F2mL+OmUZGR6ytJt+fXi11X8U60kkwT56Q8F0c2EM0mZ+bJ8
         Z6k3BFtTr+ZeumLmqIuzk9qvZkWdVhbPXoM+0y+fnkGSiUCNLdzOQUMia79w5jtrVWNA
         EEI3De0V97pnpjSl0KEIsoaF8ihP876VdML4Zw9KX5+TqivPgqmPZ7TssFGpYD+AL0py
         YlzknebXyI9LClVc4+Rq/r51STKT7KnGKU25lJ5pVxIwxG+OmOosHoGq7tXHfkoPTJEu
         7ZngUmOZETnP3+CmHCFB6SmtFlgZI5l5hiHrmHJ0murN5HKlvZXRrBlkkchVi0P2rJh7
         5geQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536559; x=1798141359;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAU5hD0jpD7WipUAjlC8el0dsaZi3okbUa8Cf1omx0c=;
        b=LAzb6pmoThfz7xM0VqenTEaLNBcrdqL5ve57YrB+ShFOz1Wd1YPMBUneizE9pL0wNE
         2YoIca0wnY9KsSME17wbXR62LFq0BXuaUZYyPgndx5asRcWAXNowJ99kiYf00mQd6z1D
         2P7GexYxgxLFHJ7LmbkO0Mw3lP3tdf62z49Fyt1g8EV4YFPTqXxkIcf4i7eejUKEd9yq
         rnb1c4mfgcK4Uzl/lCbFIoS+Bh56MwD1p9hM3ADZ4EEVWVur5ePj4m0N4aSM9RwucjEI
         749rjQkg0y3PZb41BCoetSJLXWnd+Q4o2TMdOQSS8+Kdt+jQ8EIvHayWWZdzvXB/srST
         gguA==
X-Forwarded-Encrypted: i=1; AL+hErFvTsozp4xf3F1BJ0By3JpCIOaHZ8WGBbigal0mxFCpOPuD+G/NuDNQOmAl2HakeUj7rsXTc/uuMF7mQao=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7ZV//Zobs+TbnqlJtmanIz/kijeFFVPBMIcyzUtOvgw6uqtM0
	DUItt06w1ZO46Iiz5pDHvtpX1FiRfkX+M65K5ORCWTTNaN9oDgFce4Jk
X-Gm-Gg: AZFdTZeBsnZehQZ4xab4tePbMMw36vwvVRpw2m4MvEqBPUqUVAGqpmCl1cWSdHpl44s
	6cHBHICSeHk9T3j+mEareSSLErCXO8tCvGiOffeLbjohWqYhgWntQM6NYk2AFzoet+byJuCBtgk
	Gv0guvIwpi5zXhfHAa4KpjFhW5/tDuo5aEVwmYGG31QjLJ4yx8BT7qkPLObh2BbyTb5BWR0CjfN
	Ne/nokSMAMNC7JDyi4w2QHbDQrlkwR4mNzPaXmOFkxct7cqksH4DgQAqsdQME7RNSS/2wZs/4V1
	DHG5owk1YpMZcKc5+fU/M4BXF73dFi9pCyi/WyP7xc6BiVCo1K9ODFw+Rq/U3jJp7ApD/YCXUjm
	IpJD3Mey1VOE8b6haEZNXbJmfb+okwsDzEIyayn1HtY8mSp29D2f/FNjuuKaCSU9z2eMUJyh6mI
	6Qx+HEbwioVlxnxFnFgvpFJCwFOhaExpLOU3PuJc27+71YRy9DhPYDjyoiX8omwYDg5SpPmkZ4r
	gREGcwRa9Vhe//FxGdMrxBz+WcYiyeHnr4uitE5hNuHVacnAXE0UFIug7AcMKC7kNbdATbOvrnX
	UCu0XgEBM5C1LsGau9bpJit/jNP31gIsK83vnhjzxnV1IK1bvv/Vt05OGRYo98XDVi6soSKSYVX
	xGgIVYIQKF3EvVosc6oZYgLBChlj4XpsQ8LziQVqQww2NzbSjgb77rnZusO//aC6arljj7n+7bM
	RJGEfivF7hf16f1ZK/ibkT+qyoxUAAC9eAll1GAEQnqZYf7w==
X-Received: by 2002:a05:600c:621b:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bd9e0db140mr50652465e9.30.1797536559175;
        Thu, 17 Dec 2026 11:42:39 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:38 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 0/6] platform/x86: huawei-wmi: Keyboard backlight of the MateBook 16s
Date: Thu, 17 Dec 2026 20:42:30 +0100
Message-ID: <20261217194236.15777-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series enables the keyboard backlight of the Huawei MateBook 16s
(CREF-XX) and reports the changes that the EC makes when Fn+F3 is pressed.
The last patch silences unknown EC events of this model.

It is based on for-next and builds on commit 9568b9489f9d ("platform/x86:
huawei-wmi: Add keyboard backlight support").  It also applies to
review-ilpo/next.

Patch 5 isn't specific to the MateBook 16s: it also changes what happens
on the MateBook X Pro 2020 when the driver is unbound.  It can be dropped
without affecting the others.

Tested with 7.4.0-rc5 on a MateBook 16s with an i7-12700H and BIOS 1.25:
setting and reading the level (sysfs and UPower), Fn+F3 (one notification
per key press with the right level, none for the other hotkeys of the EC),
the other keys with an e0 prefix, suspend (s2idle), and unbinding and
binding the driver in a loop while keys were pressed, also with lockdep
enabled.

Changes in v2:
- Rebase on for-next
- Keyboard backlight (2/5): reduce to what differs on this model, and
  split into three patches
- Drop "Fix stale charge thresholds" (1/5).  This code was changed by
  commit bc1e05a16227 ("platform/x86: huawei-wmi: Set battery charge
  thresholds through \SBCM"), and Eren Özen has posted the fix that
  this model needs on top of it
- Drop the fan speeds (3/5): they are the same EC interface as in
  honor-fmi, so this model will be added there
- Drop the platform profile (4/5): Fuwei Xie's series for this works on
  the MateBook 16s as it is
- New patches 1 and 2, and the other changes that Andy asked for; see the
  notes in the patches

v1: https://lore.kernel.org/r/20261215232341.2420890-1-christophm30@gmail.com/

Christoph Müllner (6):
  platform/x86: huawei-wmi: List the features one per line in Kconfig
  platform/x86: huawei-wmi: Use bitfields for the quirk flags
  platform/x86: huawei-wmi: Add keyboard backlight support for MateBook
    16s
  platform/x86: huawei-wmi: Report keyboard backlight changes on
    MateBook 16s
  platform/x86: huawei-wmi: Keep the keyboard backlight level on removal
  platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s

 drivers/platform/x86/Kconfig      |  10 +-
 drivers/platform/x86/huawei-wmi.c | 151 ++++++++++++++++++++++++++++--
 2 files changed, 150 insertions(+), 11 deletions(-)


base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
-- 
2.56.1

