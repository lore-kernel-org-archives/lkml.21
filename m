Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124541;
	b=DMTxjn0YdngjT20bJMC5Ookh0MMFmEF6EKKvp45Q0tQkBjLNNsNOgVNkDAx8WtRndDjn
	 J9o0JV+nG7pzkolnr8PjD4IcSbILcnk0MD3Spb6a7f+XU0pLocnnizGNRdkT0akTht4z8
	 AGZZly9vHs9RiH04zKSS7r3PuUmwWeJ5LEQolP14WTxWf49OiWIUOmSCh0Zdp6n48Ekhv
	 7j8BJYN1EeVNZSjBntEqPZJnSiHPHRkYa7yt5Aq33JDCQxzD/gBYeJrmTwlCl1YiSfoJE
	 RjuKJyOq1z+cwYPUoRa/BTODY4rzvY3z65S+EldEr0mHySkS1cwHejyo1T/Z7szbWig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MtueMFOqCkY/NVVwFkn7tTI+N/pO2/AWSLtlSTrA0l4=;
	b=lF2OeehSOifD37dVgk6OR3Iba/wC8lV/8ZYBzwUPo6p2vFIWvUYH43tamrHzlcBirqsb
	 TJ+TxQhm6YwzccJSyJyARgRjuNHrLmuTuXLkDiboPLSuoNWmTm59DvSlahyj6WgTz6I4P
	 vnleTrc+NvGa2iGnjjYiLLfS/P/e6Kx8BU0rALsNeJ6+paQP9qvQhcl4YAu81lsSDm4n4
	 vPY9L1X2AMM78kzuUY+rnKncPPlHTy1hhObqbsh/8fheWkw3+ufCMObN0cN1FLFip2NA3
	 lAjP/S/RejGEZedYAOi9IbgGY6WnQ3I4nePYRv+1tp9dniKzcWtgOl6fSEBy2DbnCzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FKHDhrU/";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152C2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKHDhrU/
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f712c0186cso18079605ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124540; x=1798729340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtueMFOqCkY/NVVwFkn7tTI+N/pO2/AWSLtlSTrA0l4=;
        b=FKHDhrU/NOI+46c75cyzvBjiUlmxMzfiEL3VTjU9Dj3LFdQAxI+oEJ2nP6TQBoVzpD
         nyu+zu9725UeQEW9JJT5nbqAsTemSKokL6dS3+TtcFnthMHJbLzWKIU2jl6aed8M6HC7
         TEeijVe6ZZncLnCKglYoyZBUV/rKvvvUfO9mwQ+H74Oj87ScDUFUflRGCHEKki946Q7u
         xvdY28ZMN2rwu3zvDV7prEX8QW5DyShixdtMBMq1dzem9eiWs3pXjdzpC5080THUmETn
         RaUGd3xpG4kEMm1TTUv2oxgEJnZyZ9Fp0XgmWVvxHyN5zc9uSvoAOfMMxQwlIt1rs85J
         e27w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124540; x=1798729340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MtueMFOqCkY/NVVwFkn7tTI+N/pO2/AWSLtlSTrA0l4=;
        b=JPiLc7leqaXRFqVGGpLAS5XkC53CEgyJi6v3BKDnMBkj9D5JuyaGBOlPWIy+d8jSKk
         ZqzstK6sYpiYnyEebJIH1pVoyBfznkTbfQPuDV7s1uxSWx853ddaZOrQYAGCgFKDOhpa
         dgH+y/+Jg3a7EF1E2lc361fXfNxo8WO4fRQjErOCbhHMcRtGj0w4QA+qyZZVcl2mXmuc
         8pcykMcoaJlZS51lhLNuuCdCiSjZuENKdwvyxwAtqGFKdGzQedh+1u5ClYzzSr2BJw5m
         EPRicUhX/uZBHRHLYWWNM7F0+YfnAuxNqDm84V6Fiv9xjpAdOgRzJ87D58nvziLkRmgB
         eT8Q==
X-Forwarded-Encrypted: i=1; AL+hErFkElnpwCg6GL+cS6ZnPBYM8DDmwHNXDY0HF5B+WyN5cSf3gLsob/Oz2oSNXNsN1QbcO40N3E88ossPFbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJa6Q3ySu1NSEmuKFjZq+yWMPaZVewnj9YnKBDds2btzEDSBTO
	5Q+pSOdsy8tdgidAmXRSJHr5dimauXz+ux7TBEWGCvwy5ErELj71nV2T
X-Gm-Gg: AZFdTZfWy21pCFWItpY9xVODOZuEK0OlL6Bbwjmh2r9RQ5WcdbjKDDxuz32JG3Zsn/S
	pvtY4eUhxLOnq1cv+uepY12+8/gOIL5Gg+E6tgmBDxXZA3q6v9JOyS9EJ7DLDQUDsYfZjvJtPUS
	x8dLfdbwjyZ8x2tnp06kTXVnqL37d4JnGQYbin6R5cT7E+YP2ZUiQvuCQWUpfwAbY7QPZuxtFpu
	0clSpFtDRSQYl987yAhH2SBGbNGZtVBcPOTrAw7zCrhRKFLNw6+1MtyJTqL+i9aHXancapJlqG2
	b7jWlAwaQfjkLmXJf4z+Lxutey+Xc9CMgaw1qd1VxCy15N1KbnYj0/wZOljtjQht55uqirl+0Db
	ttFkTWA6ijsqUIE2pJ5hxXKfCmIlrYQp1DOOiqi5A1WKlp5ayrQa7GYVSTAZoJelOmkZZzyJPlN
	RigtZr2THSrkuBeaPKGEbThW1efpcjiYMMXMwNiIs4qgDJiGxVZecVIcznUnuDsb0rXDtHq4Q+F
	ykD4zQxjzqecqNlKYKa1OHvXNI0T867HxerX4MK+8OvS4cQFKRDATLIwj4cQ3T1TMrbfDngx6a4
	d6Gl4s96kR9CXqdPL+NMpFyxx/KCF8gxnr1RkebFKZWk8U0z1sOqb5r/jXJuGeU8Bu8ftm0Xugb
	tF9NAAclMq5qIe0+m7msakHlzt0WZEj0AfhKbQF8D7ksdiqFxT/aN4RoQP2iBJ0YR10giT+bWWO
	ljbGz4/SZuG8qR
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr82777675ad.41.1798124540228;
        Thu, 24 Dec 2026 07:02:20 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm117425055ad.59.2026.12.24.07.02.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:02:19 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 0/3] platform/raspberrypi: vc-sm-cma: Fix error pointer handling
Date: Thu, 24 Dec 2026 20:32:02 +0530
Message-ID: <cover.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

The first two patches fix error paths in the new vc-sm-cma driver that
use an error pointer as if it was valid. The last one removes an unused
import path. Found with coccinelle and by reading the code.

Aryan Sinha (3):
  platform/raspberrypi: vc-sm-cma: Fix cleanup of failed dmabuf imports
  platform/raspberrypi: vc-sm-cma: Fix kthread_create() error check
  platform/raspberrypi: vc-sm-cma: Drop unused fd import path

 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c      | 13 ++++---------
 .../platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c |  2 +-
 2 files changed, 5 insertions(+), 10 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.46.0

