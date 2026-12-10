Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906293;
	b=e4JvbDc3nIm6DonvbcXZs1e1bkPZSjstGNzChNuTCBVKbMVlxL6PMUJ1nmMVpAWWVupb
	 J1WHkh/80KMMFAvQd0a0jJoKWFdX2P2PnC0IL0MBy2+kj4STe4ZI63f+1TE+evBSOXAuf
	 0cl5L2uZSrnqrwiriZ5l/mbvxqO2zmFKshbfNoUyeR7MlhoTj/yvTfgD5GUAR77mrG43D
	 VaHHt81PYwRJACtfHcqy9fGrYJJ5bPjjPlEk2CBmQCf6IxcvmRRmU9owFYLA+/oYTZ4bg
	 SavspDz/My3/2wEwVmk+1WhquR16GujMUGVf3UQXmElT2kOk27joFBOHUYeRTiO3reQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Content-Language:To:
	 Cc:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=uKP5pUvv/1nKGWjyTipbbiVxdhrMZXA4vydWqCgfgOo=;
	b=gW1pDOPDIM0nNyo7soxFEIpG+LKC+4A15xKXI3RAYEKeCUaaMWZVv2kH50qj8z65JdrB
	 x+98OtnZqZd9q+6Im6gVSIy2GJe1alQa7O4D5YpvnK/oY3SVax1J3CHP8CEHDVRuM/oyv
	 fLmDhX12SeveDhW84d0oEvXRs+OtcQV5Wo5gOhIe56vHZhREwpqK7wrM4RKwgJOXLIQki
	 MknjdUZY930OgJuNBt8+BU6wRMFseQPxffega8gBJ+yxJWYAmocwWNzwEP4+k+d/p0buL
	 qYUnpadpu6gPMnEQjxKdV3CE5p1eMRaxOcG57G4L+O4vSkYFqPHnsv+TGc3a686Ve9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kse2hRkx;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203F1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kse2hRkx
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1395530a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906292; x=1797511092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKP5pUvv/1nKGWjyTipbbiVxdhrMZXA4vydWqCgfgOo=;
        b=kse2hRkx1pYj8QSHmM5mYpXBkHkWo8WuKEwiZLSbx0VVlbQp/N7C1nQkmixyoBcEGJ
         jmv2fZq7KjPGtN9151J/DAx2AIjanOnbd+JKwVVFVXqtg6fxfZTUdF9ecRTtrDsAnw8W
         l71IcKD1OYOYp8P4H0znwizXFfdlHmCz0oCDg951f6EyPvvU6vtWd17G2VqQE9hEC0zR
         WCvjX/fHmJ9WE0hdAuv6Q8ONho5/+rDDI0lb+y+nF5x/EB14Pjs63p5cG0AqpV+evz0r
         l9NwS7ePb59IYXYxMSW1rCDkUTSZ4F+QCyaUzMePbXa5iSyrTcVb0jeWZF0r7DxBy5zQ
         YjsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906292; x=1797511092;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uKP5pUvv/1nKGWjyTipbbiVxdhrMZXA4vydWqCgfgOo=;
        b=j0iaiZXtS0oJCEZKqEVJpY4yuj1KaIa3/hXbZNIZ6yQbKvEXkD0jRavrra5+80PMql
         25Xg8IzBfXiL6JhhUIzIKhlZg0MVC6j88CQKl9An1peNYLEIga3yBWgRja2b/LmopqGZ
         +UWSnrbRimJC+LbpbkwY5Qy67ldfsYN9kYuvPgI217FKfohVaFcGi3HqRiRWV1kZdioU
         ageDN2DZ1Mu8E1DS5315CdYU2xNIgNdq1zLgkqSgdfxmoyLFWb+SvX759nsEBfrMMsc2
         PqAexeZRMarHMz2yiyO3W9hFFmGKkfJOyex4F+QCBILv8YTO72Y/tbbmjieZVqUlADpy
         iFWA==
X-Forwarded-Encrypted: i=1; AL+hErE9xb7+w7+LMHEbNyxnd/jdvhFYy8Dyth34DgPiIgJSHrFyPsQm/bQ9P9TurZIuze6tQE4d15/FVUFTXL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWsromTQegEEkAkavf+zxNUNWwfDppqAJiyMLYtZ0jOrBjUsQ0
	BDyWuPOiNa2C5VA4HDm3LFL+roAbLmhbGITCTDBQGMR1OXuymgD1g87h
X-Gm-Gg: AZFdTZfB1hLTVaRvIA06zOXjzZsTZi6Elx3I5aMw5jdqj3pcVpozjmAo4pvOaLGkhj3
	pLgQgLXNswJcnvO4y+wAms4O/vig19OzFUqTa9POlMclmOA59M4e5whcqmCef1pOpzLcT2J6tBp
	VXOmiTRrO+vHfTpDaDzycy1m0tXLc7klI40g+f6nsWFqyzE50kofhmULU0b1+Yx4Yn5tRVpU5lf
	5Ow0HdSGK4+OMQ0KJvYajRjHxzmnNXlOO9VIdBKLhftl2pcFLhUiECK7COQ0tzCE+3zsQahQWgg
	C2Pfs0j1wWzPKlLnWQa992qaBm5F7XmWZA9UxhQlhyIbNIP8BE0/9HJD68kt87o2mZ/spLyTEM4
	80BA47Y95qEBf0D5/ZAMIM2U3OrQ4aEijCjqvNVnWMLvBOSnfmgsdmO4Icrsm8f7AU2x9vAeesx
	3mSk5D7rr5zA9Q+fFGCgT5PSeDW80+U79fNCHLt3/+WSOvk5Ry24UVcjE3Z8+X0FctkryVbUHDI
	+6bHdv25Ymjm+RzyHloRGINaXHlysHnb/qMQDQwH3WjqwaeffNQ01QEL7fouvCh6Ls9OSABGhid
	iiKPfW3RQSFpc0WK5uusglZtxa2s1FP0fKfgOBjbk/KXMJXDst3JPqlAXoIz6PJfRxAhdA7E5bS
	kq1+wAP3x161FJ4U=
X-Received: by 2002:a17:90b:528f:b0:3b0:9e42:b67c with SMTP id 98e67ed59e1d1-3b86f5575abmr6087691a91.61.1796906292427;
        Thu, 10 Dec 2026 04:38:12 -0800 (PST)
Received: from [192.168.35.163] ([218.50.238.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm3407716a91.9.2026.12.10.04.38.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:38:11 -0800 (PST)
Message-ID: <a8c6da3b-3bf1-4510-a322-a79e53347138@gmail.com>
Date: Thu, 10 Dec 2026 21:38:10 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: chanwoo@kernel.org
Content-Language: ko
To: gregkh@linuxfoundation.org
Cc: Chanwoo Choi <cw00.choi@samsung.com>,
 open list <linux-kernel@vger.kernel.org>, chanwoo@kernel.org
From: Chanwoo Choi <cwchoi00@gmail.com>
Subject: [GIT PULL] extcon next for 7.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear Greg,

This is extcon-next pull request for v7.5. I add detailed description of
this pull request on below. Please pull extcon with following updates.

Best Regards,
Chanwoo Choi


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chanwoo/extcon.git tags/extcon-next-for-7.5

for you to fetch changes up to 42a695c36d357c437ecfdd2e6e82b14a056d4c7b:

  dt-bindings: extcon: ptn5150: Document CON_DET enable (2026-12-08 10:48:29 +0900)


----------------------------------------------------------------
Update extcon next for v7.5

Detailed description for this pull request:
- Update NXP PTN5150 extcon driver and dt-binding document
 : Fix fwnode reference leak of "connector" child node in probe
   by using __free(fwnode_handle)
 : Avoid IRQ vs probe race by requesting IRQ at the end of probe
   sequence and drop the mutex which is no longer needed
 : Make CON_DET configurable via "nxp,con-det-enable" property
   which selects whether the CON_DET signal is output on Pin 5

- Fix IRQ request and release on rtk-type-c driver
 : Request IRQ after initializing the data used by IRQ handler,
   check the result and release it with devm_free_irq() to prevent
   double free on unbind

- Convert max77843 driver to module_platform_driver()
 : Register the driver at module_init level instead of subsys_initcall
   because it isn't needed for early boot, and unregister it on exit

- Use named initializers for arrays of i2c_device_id/platform_device_id
 : fsa9480, lc824206xa, max14526, ptn5150, sm5502 and max14577 drivers
 : Drop unused driver data on rt8973 driver

- Add SGMICRO SGM7220 compatible to usbc-tusb320 dt-binding document
 : SGM7220 is register-compatible with TI TUSB320, so "sgmicro,sgm7220"
   uses "ti,tusb320" as the fallback compatible

----------------------------------------------------------------
Alexander Sverdlin (1):
      extcon: ptn5150: Avoid IRQ vs probe race and drop mutex

Brian Masney (1):
      extcon: max77843: convert to module_platform_driver()

Jun Yan (1):
      dt-bindings: extcon: tusb320: add SGM7220 fallback compatible

Marek Vasut (2):
      extcon: ptn5150: Make CON_DET configurable
      dt-bindings: extcon: ptn5150: Document CON_DET enable

Miles Krause (1):
      extcon: ptn5150: fix fwnode reference leak in ptn5150_i2c_probe()

Thomas Fourier (1):
      extcon: rtk-type-c: fix IRQ request and release

Uwe Kleine-König (The Capable Hub) (3):
      extcon: max14577: Use named initializers for the platform_device_id array
      extcon: rt8973: Drop unused driver data
      extcon: Use named initializers for arrays of i2c_device_data

 .../devicetree/bindings/extcon/extcon-ptn5150.yaml |  5 +++
 .../bindings/extcon/extcon-usbc-tusb320.yaml       | 10 +++--
 drivers/extcon/extcon-fsa9480.c                    |  4 +-
 drivers/extcon/extcon-lc824206xa.c                 |  2 +-
 drivers/extcon/extcon-max14526.c                   |  2 +-
 drivers/extcon/extcon-max14577.c                   |  4 +-
 drivers/extcon/extcon-max77843.c                   |  6 +--
 drivers/extcon/extcon-ptn5150.c                    | 52 +++++++++-------------
 drivers/extcon/extcon-rt8973a.c                    |  2 +-
 drivers/extcon/extcon-rt8973a.h                    |  4 --
 drivers/extcon/extcon-rtk-type-c.c                 | 12 +++--
 drivers/extcon/extcon-sm5502.c                     |  6 +--
 12 files changed, 53 insertions(+), 56 deletions(-)
