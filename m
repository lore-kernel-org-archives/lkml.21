Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778897;
	b=JhqoJwK3DHr5CatOMC+CkUmPwZMnHkCmQHynRDEOQFQrBU1yehEPOjguosViBeNVAf35
	 OP8PXUOTEepWgakSbS8pClABz+8+7L5GyLtg+haqUm0YJ3Y/Za4x5LNZ42NjM7ZBlxAps
	 ImVmsB0pLgZSygtvS0WxCfhkzUAYFqVAMFVF8oFMkN/yniVf3KAo3qhTEIWOGZY5t7Kt0
	 bL+J9USj8jvpWAEvSOQQ/BDG29toWMfZxIuQI3vsyWjkb5AQ4aRj4LyQJ4AdZ2oXfZ3ax
	 01yrDzTDj/aqe27FpNz5Uz7Tg88GXFLSnyx8gehI0kepXKQGast5/4kBAMoqsisjXWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
	b=5GpeiF6s8gmwpSmjfM2MLII4QpuQvKWhbMxjTV3nRCLBZt+/n46Rjty9ieM4UPUY9vRl
	 U2wI2RkSCjgLL2DqEs+KBZf4wZ34K20n/rR3725tvaRhq3gWQEoH55mW3/E+xDiPFHc96
	 hX8SnmzFmVWkU1BRqBuTAvv0PqtqppijOre0o3AdHEFHKfv705E47+cHXioMLC1DKeLij
	 2Ash7/aECiXv7G+Xg5TSYWiGL/p52ysBSOUucbAzlRqGYyoBvqnQKKiP6AxtCJMYjA83d
	 OW3br1GHeUWXpxV+Ci5l7uaMT3569QU+peZpFTe6AIFYXQvpkpzf647/+sWwF33yZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWrJYiHQ;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC6C606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC6C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWrJYiHQ
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1d313e901so673325e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778895; x=1798383695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
        b=lWrJYiHQzsOtvv5BTPc60BhGA8DsBJz4NJfMdZ2ZnZSGdBDdIxOM3bfJNJWvYxlBX5
         Dns/JLqvrbnsGSkr+Ay5YQg6C7x2Ckw1GYQweEuSNiKyz9N8LZGQwkQ4kP8DyiG3rIjU
         yz7EwMeZq2nKNJfceWjtWzwNHvqfvfV6p4kDP9YhRm76CcSEcy1YGubpi8s++d0I9vlU
         rrZaGTo/5ABbuYJEaXkAE3eUbjr6O6OyqjWXIo/fSJeA6DorPiDhBZdLYZJnp7beAJjS
         m45E3Yj6grph89lpef8XCOBw+S8I6vA5WBevDoccQubEHlvY3kCV4XkOoiXaE1flg3Ba
         Ma8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778895; x=1798383695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
        b=ZR27e/omN/zy6t1Mpq398Gb+uVzRfZin/TLcIvw7xYTdSunxzhkp2lDc6P5ncD4DSL
         X5SG9aMhozlpR19AbZ/7RMfsRGLQEI+kySv4uspF1VBvNXuD3YaBrr0AwlCoF+3S4wu6
         5PEvoKRJd5hZDUCV2HxuLEhE3zTpM0Hshg7lEnzLG3gJiGQMZawLZfC6rskbS4gKZeBl
         dfVA0cfZ8qJyFyufNdWVJaHe74QYcGU+bkqqxL8ovQkVzHdFBRk1ZzURdvCu2SfibFRm
         3UtwIe8+yqYJcwzedY1cq0DbWzW+d6fb4FX8ib+SxzIjHSLnkIz9FIfN/WK9J5N5ELdy
         ZK8Q==
X-Forwarded-Encrypted: i=1; AL+hErEzDb01hTU7elGhWLE9SmE1M016dHgTA8YroHW1g+Sm+X1mlpmLS3rjBznMTrUJiP3xK/+BHtc+CN2I+/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIJpBjXW+wRinXE7IGLPUiExFGeIavEinEZftlIu3r0ANWKF6X
	DSRFqd0ufFKIE96fip2rMLRk/0FCaDoSI/AO1LYFcdmkNWf5Bda+UFJz
X-Gm-Gg: AZFdTZeArQPFNnPzE1/hECD/K0XNLclNBoKY3IbLVzg/NY954z31qrx/UgEV2EozcDm
	+EGh44vxDLt0W46x486XLYMns0xq70ptqp8Eex0+IH39vzAi9hmqZEJKrJ6POXbUGpreZBGBOn+
	NHsqvYAz+EZdgM60s7gFIchxoMuV3Pu4r4nVDOAknzUjJfGi5FKzFWYNu/4UmnUHvAA7fUQRFTf
	0la7hGJ2Jdvkd+1UaE8H7lZU80IkKTcjZIG+j+5Puo8UkriI6R5ySd3tW/fM0DWcsNmf9j/4D03
	F4wfYjXFgj3kWbtzYUO02KPvESzTEP19f7t/9FllyB457l/7zkCRDEEX98mEhRqFSjE8+BYzptA
	/leO6GXBdc3pAJN5BkiI2u95EsN/fI2SQzcxDcU8+L5wX/EoKzpfzh8boIPUZ8wzUObYLDmMg45
	4o08VeyIbdTCO/xh6WFzuwheUs+feluH9sUok7UdsdEcPKE5TgWpyBI9gpmWxE4I4Pr4NFWkQc1
	kP6nHZmxkkOlO5aW5vXiEKy+spyqudzpcMKD94lk3HPA9PgGRlIu/f8EzZlaKgrluavXj/h1qjM
	Ga6OMB1mI+MCERC76iKOIvOAzk7RzLNt/iSBFFtj61JqzW+KmE7bkn7ksZHw869wVVFUP0xmm4T
	/NUT8zOTg32oftAVhGahLvGma7f52W4Cbt0+aulNk8MjxLkFnjs5GU9l26Hqii50+E8Fad3hkXT
	pazpOUCTloRIOqzNtZXyZG9g==
X-Received: by 2002:a05:6122:208b:b0:5f0:41a0:6063 with SMTP id 71dfb90a1353d-5f1d9f041cbmr1020451e0c.14.1797778895026;
        Sun, 20 Dec 2026 07:01:35 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:01:34 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 0/6] ARM: imx: check ioremap/of_iomap return values before dereference
Date: Sun, 20 Dec 2026 15:01:04 +0000
Message-ID: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

This series fixes missing error handling after ioremap(), of_iomap(),
and __arm_ioremap_exec() calls across arch/arm/mach-imx/ where a NULL
mapping either falls through WARN_ON() or is dereferenced directly.

Changes in v2:
- Add Fixes: trailers to all six patches (per Sashiko AI review).
- Patch 5/6 (src.c): return -ENODEV in imx_src_probe() when src_base
  is NULL so the reset controller is not registered unmapped.
- Patch 6/6 (tzic.c): return -ENODEV in tzic_enable_wake() when
  tzic_base is NULL so idle entry does not dereference NULL if
  tzic_init_dt() failed.

David Maximiliano Hermitte (6):
  ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
  ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
  ARM: imx: anatop: bail out if of_iomap() fails
  ARM: imx: cpu-imx5: return early if of_iomap() fails
  ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
  ARM: imx: tzic: return -ENOMEM if of_iomap() fails

 arch/arm/mach-imx/anatop.c   | 22 +++++++++++++---------
 arch/arm/mach-imx/cpu-imx5.c |  3 ++-
 arch/arm/mach-imx/pm-imx5.c  | 20 ++++++++++++++++----
 arch/arm/mach-imx/pm-imx6.c  |  6 ++++++
 arch/arm/mach-imx/src.c      |  6 +++++-
 arch/arm/mach-imx/tzic.c     |  6 +++++-
 6 files changed, 47 insertions(+), 16 deletions(-)

-- 
2.43.0
