Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065492;
	b=X3VezX1Jhg7zHc8hSALeDkrP/j9dP+V0SED2lfBJQhrWXBQ4kBUpUawWLGYFAMvCdZlr
	 Xrl+5HUbxKMUf5FbfV/DdiK8ZNHm+Gxkp7eVmJ/8yIQEc9KzRXkolhZceFdJ2ebu5jV4k
	 BNQk3hVCKblVwNYUvz2GOHlHlSrOY1YEfb68c3vsFA9WDCWqFcdURWKZWh0d0VU195Y9b
	 dY3KOfgQggO7oeEJLjw/QRGa9UDY3d5NXUBItwFkyxf98IwBrsCmGe2k7fdlEieiy+/b8
	 vQQFn2J7RyXcd6uaeJGB/zmUOD85uKRAMFymiuNiEi/QmhEqFIj+/JRSVXKh2zCJW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
	b=o7rAGyrLVpuJoMq1ezf+luZisLyU5+XE39zAbG4PrspqXkXJc7dPpteM8SmYgBllYlDk
	 tDikKS2LT/Lu4B6aW38+WrABTnQMf2TVaJgwKUnnmIOz3yS//LTel+j5iRp3jYuVSBfHH
	 J8hcsfv6GxGkulqRh5L1SMlGj4de2zN61akTx04kVXmbepXVw3bO7OhRISjiLbS1BuNjT
	 5CooLCwBSxJFK9NzH7wapgcSHljfoGHEGJW8Lsq1/r2mivYCZYboD2jEVxK/lAfqgChdE
	 0rvKmyNWjq4dwtu0AnZJlaS1EsZWuXDkFStg2k6szzXFYRmIaNWeWvCozaDd+WETSFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn5AhZxN;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0037A606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0037A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn5AhZxN
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so583382a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065490; x=1797670290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
        b=Hn5AhZxNOhp5JShHOsKo40oWeum8JOGBTcbHQSl48wTR3ZTGcf56OP5iYxrqUbUQBk
         O/oiaxGzyZFBaHAHNVfxNO30UCt5ycsjhMcfl3FDPKNhrVC3nmW+XTF2otlHOvSKsxVp
         PPUWjbjApT6986TRsJD7OsGMm3xh0zPlcHfeT3uWfG3p/EKg93bCubMqCvN/SQ8TrDf4
         VtFXlkLNlaT/UB5994FTbD2z3pv1/oEUW0cjdxVR00dm0tUK5yzHtEmE8+/PGMsqd6Bw
         N2rreWhjB/X+33A7wMKrPOF/FdVLAahq+U11rnXpIgGVoqkdKetFqHs6TFzeEmgXEBmZ
         lCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065490; x=1797670290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
        b=a+kiiuOFD2JA5Qpk2z9uP3oGCuZwRoATra5VPRaF2xjv4J0hgZ70kWnalw8XkfCXqM
         3ckzRdWvYVMrnDvWH8zIANzHLTw8UCzcl8YjMPJ5N66dtYvb2uJx8xDXWMPHjh3pHfv6
         T2p3WhR/75eRNV4NxDSl3CxfrP67cBgzJD2lQWaWKJBnUfVtiXyaoiQ/+94/mIJ0aVwJ
         +uvsgRz0FK6EE7ojpuWTmt70uvlrtumbeY0R1bAD5CHyH33EiIKny+RS2zxjYuGoSNjt
         x0ntf+iLGdWgtlMZNCd/uK/e7NHEef7RgH4DPdvLaXW0LuBj2S9YavBKZzyKNRPznFmJ
         5qqQ==
X-Forwarded-Encrypted: i=1; AL+hErG/c/NAIvG0FWqwkZ9RiUGFGaQI3jK41kD7UbJ/s8Qi+c2hbqgkQ9yEKbC+6bkjCvf7735Dfp4ZkNyDn5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLGavjhHs6+fXX7iV4wG8fkmMi6Kyc8IyctqtsIi7IzAhlCwVq
	GnAYh8AbpVYmXkYysOyLh/9IVDwxbKsfzxWyY8Dt2NFy/2Sx9opE53TR
X-Gm-Gg: AZFdTZdCHIP3exnS4Trj/PEZcjR6pp9OtvrmSRnEbmzGK51kJKGdQ3YVIT36bzPLM6d
	0zgc8XvEXy+8VboT1TsXhR+79H1J+w7SZaPxfT0wXaRI1w5ZfTVPwD3u5ZZTf0PnjA4hyeJtz7F
	4W5oB63MFXNzqgiRtXOm/aayslwllxvq6gGn2fynm+3+1dKscTyCeMg9CsB2e8BYKDtIQKPg9pV
	9S4jlUtcyw58djnGYMprS/pXpFGIxwy0XbHVGvcvG/UroD8LfpleAZs0owRT4UYzTw44KOwWMnU
	4aIHrRXGmNVlIXk15aVRNS9+kYGGk6GvPOTMMW1wTKZJ4eGbZxCPoVhGv37MnU5gjXSiAwl8KrO
	PZ/m0tHc7pf/n1VTDN378iQVOo3vRlWpRyd7dYirrtydsjik3t3MtKyu08nM7FZrrxa/2F3pR6x
	WwH2rGO/SCERWSsMQky7TB07cBEF53mPZhkNEGWxctGEkURt3dXYpStduNMqur6vVZkNF9r8VNk
	P90aYHU0ZdKAn8asPzFEYrdczjss5E8FF9/EprDP2sLLzk8qLqwc2MRIDcdxUQo5AxL0qpKgzY2
	Ohvgf3FoYcy/t1JfFKFewm5/oCIqSgGrqP+AGfxqhiZwTK4kuOQmhJ7U5I11iQ==
X-Received: by 2002:a17:90b:3f8f:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b8ea02d948mr223665a91.43.1797065490313;
        Sat, 12 Dec 2026 00:51:30 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 0/3] Hi6421v600: Make IRQ chip access RT safe
Date: Sat, 12 Dec 2026 16:51:15 +0800
Message-ID: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The Hi6421v600 PMIC IRQ chip callbacks run with the genirq interrupt
descriptor raw spinlock held.  A static-analysis report identified the
driver's private spinlock in that context, but source inspection shows
that the private lock is only the outermost problem: the parent regmap
and the Hisilicon SPMI controller also use sleeping spinlock_t locks on
PREEMPT_RT.

Convert the SPMI controller transfer lock to a raw spinlock, select a
raw lock for the PMIC's fast-io regmap, and replace the redundant
private driver lock in the IRQ chip with regmap_update_bits().  The
patches are ordered so the bus becomes atomic-safe before the regmap,
and the regmap becomes atomic-safe before the child IRQ chip relies on
it.

Base commit: c283b6cbdd9c ("Merge tag 'char-misc-7.4-rc7' of
git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc")

ShanShanZhang (3):
  spmi: hisi-spmi-controller: Use raw spinlock
  mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
  misc: hi6421v600-irq: Use regmap update bits

 drivers/mfd/hi6421-spmi-pmic.c      |  3 ++-
 drivers/misc/hi6421v600-irq.c       | 32 ++++-------------------------
 drivers/spmi/hisi-spmi-controller.c | 12 +++++------
 3 files changed, 12 insertions(+), 35 deletions(-)

-- 
2.43.0
