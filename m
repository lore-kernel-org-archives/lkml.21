Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708278;
	b=M54SaYibncHq4nc4WjJxexrZXicKlMmrUsZ9sQXd4U7T+NOzsmyO0K1RYJnhYv8FfHiu
	 UItwCW5RCcO85ZmilRrheMm8SDOmWgIwf1Gd1KQ0gLV2jeXWxScKRWPbHAaQqWZtZkq3U
	 35n5LOFwuaCnHGZGbsET2xQOXS+Z90ouxbTQhXQQt24TpaCxyvIb6M9Nkr59ShmA70B4r
	 sZFepwrrrmU6DB3lyAbnuEp9eOgfIV1qLRcuHiXWZ1pWOLFKq1tsZQEF/lLnTAMvhDUwT
	 BMIaXiEHK1jY1IM7njXIt67Ir59NvST8v+bpOetorNXysTLUZgGag0FCA5TvrWeq0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
	b=B0sZvwu2uWDK3WGIhJkSvrzl7z+wlrMdFlHrKhtvELQJdLC3RjYOBfyXrCIG0Y+qukuf
	 Slkbist0kK8cA+N+yaT3AVhGWVyTfiEdcb795fSqQuEJ0vmlZu+rFjuTF3JHw99kj/9Ew
	 I08Y1pFaX0gx5hcn7gD4QFpEQSbZ22VZ3Da6BWEBJW4kdOWcOh8H2YkHbyMldzRFMcttP
	 PfmK7QWAUdmoaJ2Caf6AezD5KXKisH6gLUE+sy9RTnwcY94JiAnkcbeBeeOjwKtb0ZmJx
	 vxS0pggXNWUDfEmJwg5Li/0yXzSUyTQcUz8wy/pZrXB1ilM6izb0E+wg36iaMMr3pIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gQFlzLlH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588DC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gQFlzLlH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so23226705e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708277; x=1798313077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
        b=gQFlzLlHFni+HZ4ZuV8Aqx887eUgSSNlvb0QH6QB60KyV0I/s84n8xjrplFYGSvqfk
         06SRkexGIVW2bBPIFCgLfhzGrLWka+Ym110WatD1Ifh6A+AhAbC7EMuY8nkPKvavG8gk
         iqgIyopVz4uuF14Y24A1YR7CzR4Ox8+SgOkpJ5JE8xees2PiIbLgO8A3o15+f3eOGNpK
         ykhEFUy9KUxcg79i0vuNuyFTghihdKiUKSW4KB68u0pEc6bgSjSnGj2Y4+4a1E2nQn6C
         gOi9Ayjsh2wElCfSy3cTWjSEWyS//adQ+bGGG2WgvQf7bsfey2d0WgETZNvzDT2D3VXW
         2xlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708277; x=1798313077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
        b=Xla+1B3HjjcsTzBsho81tW/HIXEc4aqrLtq8T02WgLaufAPTWgS1BiWPghUkjy57s+
         92yuYwsNKIlN+wqUSf+8uK+l9Ok5u91Nl1knMl/DDus/OKAM7on7gExnhr1N/lDjbngk
         rcNFyyIXAr7aKpJLQ2OIKeHli7I7JlJg8zNtRpCNYQU+MbTVo2OPT6RTYHou+43d1VRW
         BlACjZN0AP7VVxytZnfd1TYPKzp52DYrbytoAdTTLPl4UdiblR2kfmff4bMUbfnKBxX5
         AV6+CbAjbQ0ZoWzbnl4fU8ggFqD1fjoEZLz8u4ssrvCb+QheRbnf8Vy2aVLvlMsFaC1I
         p0sg==
X-Forwarded-Encrypted: i=1; AL+hErE6cIYJA33nH5PWxmlB2owrik/0FFFE/CRbsOlesgl4NGd8j+L7O5WTn4Iwm3TI5JkuOthzHfqTtwbz4x4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHstlM9R2qeqe+I6RNHTNtDVipB4KyG7n5WmswWtUZlqc190A+1
	XDSVlyWtjlcY4J6fdPFP9lkuQIvyJ3lue92ZOZp+9NnVNayT4KdNPGT6u6hQLJKJMs0=
X-Gm-Gg: AZFdTZfJCsae4hANp2/FK8mYlkOhLwWgZyCqbAXMevZ/EJY7mkZyjZIucnGqxMbw8Mw
	SYjYwr+8zEU+1ZrmIodAC3mFYUYPWo0qCGBzyrJkEJA/FZL3YB/lz/zGAZscViP9M4Gx+877xEn
	d592c0E/R8FO3kDzeoftHJO8vjTrmQquM1V3GJYoI9QojAPp2BV8XjH0o9LXPJUdkm3MizSrxLr
	I/Yz5xiMI+lfTUZ+MMao+RhHf+WrNMywPmG/lUHBePyXoK9sa33znNhdWeWK9fSZ67nS3PYoiy1
	Fm0YvZxcegJe1Fyklj02jrvdNEickhzUvrLW99xmDIztrMxKxQoEDFg026mZmXWhPWGTngzxv0X
	sZfZXHWgNhj9ER6MrC5X+P22JxhBxo+Et7D/Y0+FeLAHjkoCgtfkELSQp7EuRdC1c31TvuhEyEt
	u+r8zTEosyKKah2jQr6BuzvfcDODR89JJ+0WTZnhHL/H56StprcboWiyZV06IUGONCf2N2O0+M6
	bZSO5sHm75FUqisZZPe/J6BoGY0WMxzEmnU8mK85LURKJHWSWNNhKPKScE2wv+eCtVVctssXV/k
	9TIqSc4Lfc8k2/2LuDVEuh2D+iySu+WGxeFDK8U7SOwe1xc6mISCjd3cIUNTu6G/tJizf6Hm2hE
	QghwLRxYIO7hUlPK4gTpEFjhhHSVlxIwT+cH7qLYNw8D2ttWb
X-Received: by 2002:a05:600c:46ce:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdb28b6f31mr43574495e9.14.1797708276529;
        Sat, 19 Dec 2026 11:24:36 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.24.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:24:36 -0800 (PST)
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
Subject: [RFC PATCH v3 0/2] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 20:24:31 +0100
Message-ID: <20261219192433.98708-1-varadi@v-m.hu>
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
Patch 2 adds the capability.

Patch 1 is new in v3. The Sashiko AI review of v2 pointed out that
serial8250_set_afe() enables auto flow control even when RTS/CTS are
GPIOs, which can stop the transmitter if the native CTS pin is unused.
This applies to every port with UART_CAP_AFE, not only XScale, so it is
a separate fix that comes first. It was found by reading the code and
was build-tested only.

Changes in v3:
- New patch 1: do not set UART_MCR_AFE when RTS or CTS is a GPIO
  (reported by the Sashiko AI review of v2).
- Patch 2: changelog notes that GPIO-based RTS/CTS ports are not
  affected; code unchanged. Rebased on current tty-next.

Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a()
  (reported by the Sashiko AI review of v1).

v2: https://lore.kernel.org/r/20261214133342.69714-1-varadi@v-m.hu
v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

The series was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed the result.

Imre Váradi (2):
  serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
  serial: 8250: enable auto flow control for XScale UARTs

 drivers/tty/serial/8250/8250_port.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)


base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.47.3

