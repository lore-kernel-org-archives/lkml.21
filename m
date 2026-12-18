Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624494;
	b=wz2TrVf/RoU7SHPBgoxqAD4BIQcKD47wkUS446AVertozR4tjNsRhMj8XvNj6WAHp6Gy
	 2JPntsgcJhVIZ8LpOggL5a0UK5ohxB4UqtvxLZX/J+gHFBVPn76xNIiW6Jiexd0uoyHJF
	 zHxYRZT3kqMLrQZlmNiLd6n0h8k3nsyk+ZjrIUwC18O77a5CwitETgzF1dndh+hpgMfZv
	 IL1zstJ75fbnLg7/kYI5dDaFMWNCiAK6o8go12AqUc/UUh1ox09nBQyQH1cVDc49R6Lam
	 PbTYgQJHpyTppCl6fijO+suzVXFpeNhOhqCMY/2uJ3hnhcqKA7ADqYIP2T9aufep/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
	b=JwZWCCwXPFNYkUWR309Ht8ZC1YMi5uUIFcEe3rTJoDYXCGq2eIhRNYeLarxzTB7x3pDs
	 BYmEBPjaNqLnHeQL0ln7DK6itYxtZIa52+G+FNGBYq5tJxazWnPA4fe3z/t2pA3vYmo+a
	 1nvQYxjh37VgQrRhmxso5yYMTYrBG8dFd2iEMRZ3YJo4ibFz+79ixJrvg7GH6ceZwObcd
	 RneCdCiKut4Qpfv2Jn75Ke/Zf3eNt+EotTNLgD8jhkL2ZY+AWzsHXlhIZKggD+n8AHbCm
	 A0J5+AnVYfH+roDdG0uFWetdK7U45azDQJVXsyL9v+CBfoEwQgKa2KbgrqnHZoXXpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02AF606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02AF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1230352f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624492; x=1798229292; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=IKVobB8v0wxPb9fLknktdZ4/C8DQxztPdBQVYPGiHh2rHEG/kgFxRgYzGuRbySZlFF
         m9Fsj4Ircx4pjet8UogI5g4tENbAu32L7dNx+DqQFxNWI6fwR4421ppFyV4lbrGnXyKH
         PC96XzHKJw6TXLhTH4NgrA7N+V/xyT7mYsCHaIGDYjv/Trgb2boT4A7TsEdw62aScBjY
         Hh15X1+Ml+Zr/DBCSq1Nh1uJE6H9m1v8TJ2K8VSH/YCLgcCk/WEHsekoO/Et54zD7xOa
         bF2f5smWjVG+x8brILmUd39zMxdQTOy4mhSSWfLOyz4+2vmbGd+whybkam2A5Wm5EKVM
         BKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624492; x=1798229292;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=zHNPOsf/DzItSW0Scwb1rjWLK/KsBIf7ZQYmCKMaD+RFZ1xJjSkvx+WrN5Trtnj80M
         EDD7h8/G0TeF/pFR98Kcnjkxll6ShQ4z8XSNSL9yzuWUgOArOxt3fJ/R3ZKbELsoLpVM
         /EO4msrGAroftG2p6LdkDCk9O4GccEkW8vZhLSdZ+BqsrDjSb+Smkow0LBAo1dt61WXb
         J0UEd+FlrQ8/HlRIyhaRUFAB4rgGwEdx7SBt0chMO5OoK/2TE+5xSIC1/jgKOBNAS8+c
         f5ZGi3L/7Wvnk0QdZOOYyom0q/Mc8S/fV/B6YmNYXFQvTlaaatymmHTNposrUJsh1jD3
         kjvQ==
X-Forwarded-Encrypted: i=1; AL+hErE3mW9Nl6TvO5vNwYPwALa8uPbtvFVvrmOOzfMLuM3F7spNLHSRAtS+FD4HMNh/K1T5DS11/WlAjyYVnEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSVy42VRuSKVC8kfS0sUZ96yl4x3iTkoLHfTL5wNUjrO6RUzmL
	s3XKAsHJSEvw/Ii3crIiM23d63efScX0nWNvaPRcJTYXiz6+L5PeUR5Q
X-Gm-Gg: AZFdTZcbLF/h5DMU+IHFXI+OyQ2RebkAeNyGgBdRM8PSnE0h+/Ipgfhjk1PH4KCirxj
	74+dCJ7BnRrX/1oEirMIYFDajxmS6/btXkzPZU9nK3qX+yfc4dDmJlJ3xv/V5cxNPPs2hg5hGe/
	CLVsyjAqr290YnxFi8FmhOOZoIMU+meQnxpNM90NaN1uROu9g6ECZ/Mny7u9y73YfFljJ2dDoxo
	vjUP0P2Zl+shS0qZ+ePLg7GLTTMQkGZhrnDLciEVLS66F4d53vW3YPwuDA60VoIDrLNQQ44YD68
	KMui9dEDMvKTag0cRT6EL9oqOBOk/F8SjkqrfI8gdVI7f3CkjnGI06y3B2WDtpmltOaW4N66GVL
	La9ixDz1Tgc+Cpw9L9ZuCm5uLpWF5BRE7jL3JVH0gDZHI3gG15ksVTNAImG/UuWqp4IXV5A6uZ6
	k//wy52wnGc412SjyTEvB4Lrb6mFAgOz2aQWhiMH50LesfP7dCEaLodG3+DqAS6jbGXnoOLlk39
	0Vd6YJNrS/yBae3wKoyVEJEAOFFZ1fAhjN0Q9iwEU4sjQP0ZyED8YD8KgnLMsltwvnBb6OjYkX7
	yIzxBlcq+LxGtiFe9gakiUsJJ3YKG9phmNQwS4XOz+CD7q6x9R9tB/++jIe75v/w1sG+lV0WD/l
	6i5WwSOhlDjI=
X-Received: by 2002:a05:6000:290c:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4ec1a883bb9mr11848571f8f.3.1797624492097;
        Fri, 18 Dec 2026 12:08:12 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:11 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/9] Add RZ/T2N minimal boot support
Date: Fri, 18 Dec 2026 20:08:09 +0000
Message-Id: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKmSJWsC/1XMQQ6CMBCF4auQWVvSThGCK+5hiGlhhFlYmhaJh
 vTuVhIXLv+XvG+HSIEpwqXYIdDGkReXA08FDLNxEwkecwNKrBVKLVZ0NxvYTU8v2jO21NRDVUk
 N+eED3fl1aNc+98xxXcL7wDf1XX9O8+dsSkih6lEqa4zW0nTWl4EcRRPLYXlAn1L6AOl+V1OrA
 AAA
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=3169;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=XKqQAWxyhdDzUK0ltBAA83zqKSXLzUeAEW0wzos22Tk=;
 b=4wlD1zduDeTBXESBLBymleGHuIxokzxBO0jVkQD5PS0iBEtoZT6tISfbWpizA6tfxipEVHtW3
 Ye3k1WlGF2wBQ91LfICkfj1qQmfc9OqEjTn8R5Y60Fo4HpGmiLmXd5o
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Dependencies:
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]

[1] https://lore.kernel.org/all/20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v2:
- Dropped SoC binding patch as it is accepted
- Added ARCH_RZV2H and ARCH_RZT2H helper config symbols
  ARCH_R9A07G076 now selects ARCH_RZT2H
- Added patch to handle RZ/T2H reset registers in the second bank
- Dropped the CLK_REG_LAYOUT_RZ_T2N layout and mstpcr_for_rzt2n[]; reuse
  the RZ/T2H layout and mstpcr_for_rzt2h[]
- Added the tck clock to the clock-ID header, CPG driver and DTSI
- Renamed CR52 clock macros to R9A07G076_CLK_CR52C{0,1}
- Added *_clk suffix for external clock labels in the DTSI and DTS
- Serial node now uses the fallback compatible
- Updated commit descriptions and collected tags
- Link to v1: https://lore.kernel.org/r/20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com

---
Biju Das (9):
      soc: renesas: Introduce ARCH_RZV2H helper config symbol
      soc: renesas: Introduce ARCH_RZT2H helper config symbol
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  36 ++++-
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 124 +++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 153 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  65 ++++++---
 drivers/clk/renesas/renesas-cpg-mssr.h             |   1 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |  29 +++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 14 files changed, 609 insertions(+), 132 deletions(-)
---
base-commit: 4c91ce6673f337919bd8270f69a806216b4b46b4
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

