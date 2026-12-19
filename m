Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720928;
	b=SZjPfhz680zKbfFaV/5w7eCUWGSlLTSWkloBf7Zo1E6IldHiTv3kfb3dtWNGd7B2Siez
	 c7DefQTgBXUu8tOofK28Wka3+vbBuf63NF9lmG7eCUdmY2jmvvwUaltoW75Az8PrMD6AL
	 76judoWDSKc52YhVPKTnGz5TNbt6fQWZiGzVHliq0MDmJvPDdQqT0HRYLWv79Jsfs1rTG
	 j6DuuWURIrncxumJBJMQ9FW/hXyeosv/76TGnYdJbU8YD2ZFTQ8ld5uydaqaJYMznxlrs
	 Sc/8irQV/qfpabuWHUpVYIERwTVm2AvRe882Q70JO38NuFH9imWSgBHtyiP1LtEOLDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
	b=Txp6r4dxvU3xXuQWtsyAWve8/sLitXSikB53LxjstiWeCXHDTY1cE0clmm9t1BXg/ufw
	 GYiZ0ctYS+7ssoVCMb5hHkB6DYdaGn9zYoBimNi0LfbvfmiN1Jt6myViTEjZKivSj8rmQ
	 TbVZL30gmSAl86AZThUBnkKDrFuZFgTeU+JgfJfvpUh6ePQOT/BWcAJ5WE9tfYOuKnOD3
	 aGzBAV135tMCAspmHMwUxNA0uIRMBzBZCsk4c+11sPChTHIQFGTZ96TcZ5vRkKN/4poUX
	 BjQB1NF2MwgBHar9tJND3fbik7AN0Tc2cTGp8B2dATRJHwOBmn0T/59T9Wx7SQ1dcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LF+i9Z6U;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2360606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2360606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LF+i9Z6U
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so28007335e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720926; x=1798325726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
        b=LF+i9Z6U54ZbROzqgTW4jcLpzuJv3rMJ2LaP/GOGjFyYa1aqBtaugUkEtvPB2uwTbr
         l/9NTGd4NLGjsgfTWok6DZKzk4vSORzjkzrcLZ8DCaxEJe40DP2MOlmxEIzc7tekwbZw
         cCCd0bM50/grTJZZCf3cJIycm89LkxePnFe9Gcr+lsZJ++FBARG0qgW21o2MqFMzIi5Q
         vr/Cnv/+mRag6EUzF4Ukn23WKJdeCxFtxL1qoznwgbkSsRqYLhv/pII4Lg8OKwxNsYW4
         av7sPKgrttNhpRWsgcsuv5CaQTf0B+2XQXfPBRDWNVyC4UiMasaCNKL7/onMWtTbdLL1
         1SYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720926; x=1798325726;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
        b=LEwvJkIwHCBXjqYw3mIV+N3kKd8kQQDZOMAVP19lY+jlVXqiRI15enWp+OXWvxwQGA
         BRzUyUcFPGY1SwupF82AZRTjdTWQ/iYftRyLHCfMvSwcZlJfrq8cCa/tJ4A1sYrACFyz
         DLcOat8AE1fFEXoiipAYx+dFREy+PvuRQE4g9bDJTuBgChOu3wYbqeHyauEdbYXpbbvd
         8e0F+VlsSN24v2oagM+cg5yJZe9XH15Wv+07tKUWYDDTzYpYr5+dNREyoaCwgYRDD+Wo
         Exv1tM229FvLiClHNVyFm49IR9il4ibypWC4gWSnfqHjaFveyg2zhuR1dpu5QfBsHQnX
         W4uw==
X-Forwarded-Encrypted: i=1; AL+hErG7icJEbJcBi6j6cioQww1uje3YhBkzgmlKVrVD0zEp0p42BMzRR1qHjbrPyV7bBR2kVqWWNwt0mSGfonE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPyaQhwBUyE9n6ce7uesT6xPpFtXnxCChFZ69O9TeRlmutU1VW
	jnyDEzEadoY7bvi7MVEBgtu1naneGyaJb2EZqNarwENK54rXqnfTEQ0YS8MTaF7h7wM=
X-Gm-Gg: AZFdTZd3yFzXJgksqpbMblwMpXyuhZElRfJN1N3JOpvcqDXrjjTdiYdY/++Tps+xrzS
	gR/awL+824asMDuHAfzNL/CTBq9do9jtbNTItwpYErlUbuQS5/ZBgH0UIkt0JuEZ3MiaV8JqM2R
	T72oJjHicovs03P0bGEjHe84OU2oTHYBL12RYUZXiz3/BC2mdbHzWALSSY1zx34IG9/cG7f7U/r
	YxHlTHFTvDxQowHz4IMj/qvqMR0jdJxCN/pPqkFcC70QhSyFXTQRuQ6L7rVdVV+PsUd0+2uHsp2
	cpOK4WHh/NZ28NJtXDeKTZ9Xr/70A2dlogkeC0ZRCYkyzTDHXoCbrO37nl88/5BAin5lEXNiXdP
	mYwk7n9NCYEpPa5YJQ598FU/Ni0R89t+PzL+/bztrUcyY2iB3ppq5D0Apa66ooD9ffB1+E4qhiP
	Lc6DCsiWCs7EPMHoipnYra+TSdF9WckrEeaQgQw5SzFfFdFEZw1aAPgO2MA/f5jYe0OUmaz+FsI
	LGuycb1cWZjYaeYPIBuqUh9snikLaRi42ibvHcEN81W33UTJCdqmzvN7jBtOFxLDqECNtqwsKcK
	uXM8hLrxblgfWYv9VIM5gUiOceWXer0Krg2uXklDWHx4DPHrswmQS2kl8fnJsp5DOPqRRyb/m/C
	dY2S2lQyJs6Z04xUcmOqYNmTuL0U1lpAY3piyfOou7YTvpMd2UwSmhIIcCb/ksOUAuuTMLA==
X-Received: by 2002:a05:600c:1992:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdb256baa0mr50124675e9.29.1797720926159;
        Sat, 19 Dec 2026 14:55:26 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:25 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v4 0/3] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 23:55:19 +0100
Message-ID: <20261219225522.14866-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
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

The 8250 core never enables MCR-based auto flow control on XScale-type
UARTs (PXA, MMP, SpacemiT K1), because uart_config[PORT_XSCALE] lacks
UART_CAP_AFE. On an Orange Pi RV2 (SpacemiT K1) this causes RX overruns
on the Bluetooth UART and a failed Bluetooth setup (10 of 36 boots).
Patch 3 adds the capability.

Patches 1 and 2 are fixes that patch 3 depends on, found by the Sashiko
AI review of v2 and v3:

- Patch 2 (new in v3) leaves UART_MCR_AFE clear when RTS or CTS is a
  GPIO, because hardware auto-CTS on an unused native CTS pin can stop
  the transmitter.
- Patch 1 (new in v4) makes the DesignWare driver set UPSTAT_AUTOCTS
  only when UART_MCR_AFE is set. Before, it set the flag for every
  CRTSCTS request, so with AFE off the serial core skipped software CTS
  flow control too. That already affects DesignWare ports without
  UART_CAP_AFE, and patch 2 would extend it to DesignWare ports with GPIO
  modem lines.

Both were found by reading the code and were build-tested only.

Other users of UPSTAT_AUTOCTS/UPSTAT_AUTORTS and UART_MCR_AFE in
drivers/tty/serial/8250/ were checked. 8250_omap, 8250_mxpcie and
8250_bcm2835aux manage the flags together with their own flow control
setup. 8250_lpss and the sunxi variant of 8250_dw go through
dw8250_do_set_termios() and are covered by patch 1. 8250_bcm7271 sets
UPSTAT_AUTOCTS when UART_MCR_AFE is set but never clears it; this series
does not change that.

Question for reviewers: patch 2 also turns AFE off when only RTS is a
GPIO and CTS is the native pin (e.g. uart2 of rk3399-puma-haikou has
rts-gpios only). CTS is then handled in software through the modem
status interrupt instead of by hardware auto-CTS. Keeping AFE in that
case would only need the CTS check, as auto-RTS would then drive only
the unused native RTS pin. I followed omap_8250_set_termios(), which
checks both lines, but can switch to a CTS-only check if that is
preferred.

Changes in v4:
- New patch 1: set UPSTAT_AUTOCTS in dw8250_do_set_termios() only when
  UART_MCR_AFE is set (reported by the Sashiko AI review of v3).
- Patch 2: changelog notes the dependency on patch 1 and the RTS-only
  case; code unchanged.
- Patch 3: unchanged.

Changes in v3:
- New patch (now 2): do not set UART_MCR_AFE when RTS or CTS is a GPIO
  (reported by the Sashiko AI review of v2).
- XScale patch: changelog notes that GPIO-based RTS/CTS ports are not
  affected; code unchanged. Rebased on current tty-next.

Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a()
  (reported by the Sashiko AI review of v1).

v3: https://lore.kernel.org/r/20261219192433.98708-1-varadi@v-m.hu
v2: https://lore.kernel.org/r/20261214133342.69714-1-varadi@v-m.hu
v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

The series was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed the result.

Imre Váradi (3):
  serial: 8250_dw: set UPSTAT_AUTOCTS only when auto flow control is on
  serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
  serial: 8250: enable auto flow control for XScale UARTs

 drivers/tty/serial/8250/8250_dwlib.c | 17 ++++++++++++++---
 drivers/tty/serial/8250/8250_port.c  | 16 +++++++++++++---
 2 files changed, 27 insertions(+), 6 deletions(-)


base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.47.3

