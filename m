Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496830;
	b=i183K/Kh/qdroT6G2Y0nkSWYjVr4yrKe6QclsiBflpDjzlkT/6bWfwyNyxHQmK6dQrcq
	 2vp3LbV2mF/Jn+bwZhxz8ltvYffkE/FP+Ay7gkWV4e5D1dhlrjn33h9TDnhR6jtRvWdra
	 VPlVMg1BA0dor5/UJEgkZI3qr2yfT+wfwG9qNOLB6/cILmybBCaQI30tBezp3u1l1eh25
	 99dBExouoi7goC0BFS13nJWAGtFcyZmCIZO9wyOJSFIrFvL46VavsZOVbY8M4c2mLJ3CI
	 2egiglUixwmVMvY75p2WU1ZzfTF/0pHDfY3fdVING9LeCIFMHAAaTM2mkLh0BrFvVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
	b=fDIqG3zlovDtIih1rGpIPIpGUJL+qZJ9kHGy7raQ33l2jH78WgGtep1cPUy+bh1CfvLk
	 wfeYZTFJshut+mkpfowdk6oIWwpFwLynvSoM4D0grbatyIRK3IssfRZ4FSJO7P7QpwTo0
	 qJH2gONlHWwOm0+qVC/28HTNw5jgeuKKTKQy3Pb35vsF4ITpDvFY7Vx1qVSLB+7zf+2LC
	 TyjjccBpwQUfrrHqpUzFLn6zKk9RwPAheHe2wFeDe3PF5yWX3vFoF23E5kBeHk8KZkvIU
	 ZdwXr/cwvxNl8QBTk/PK6XVBwkxFllXcNFH7SavpSwgxUhChJ3mlriciMxeysHwOiSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4F786FE;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA7C606A69F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA7C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4F786FE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3429925e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496826; x=1798101626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=r4F786FExPDY58kyo/DHDKkFuzgXaxXyZ7EGUipLUPPIbKD6/acNu4wkHdTLC0eeP/
         +hwn4IlumQZz6oxnVOkW+VOsJxgeueyN213f5bCZx47SApnOJAg/kmCrHu/XPdYAVKHR
         Q2JABFOWQD7pVCpz2l32txZbPbD6C8WB8vIljVZMkhzDk8h/t3/3CnTgyooHOzptZVAL
         RcLPhUDMmDQzgSGOFY0QK5gkfNRWxY13eMvvgXWX0i94ZarC7Cp1osZXJKoGqPfK8jua
         iSbTyIuIOof0SA3d7qGL12Erqq5vkl9ndk6AoClwU00ILKvMksTi82h900zQxZru61RP
         n/BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496826; x=1798101626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=SfkFZm2uWPVYatiySwXqsV5cihWnAsnzeQLcU3xJU+Qp4Rn39edLAkhB253d/x7MfV
         8sNvN/UFRmWQsBYAw2yfUCBfWcV6DFFPs7N077fm+oZzs3ef55NrYiuWE9Jlyuw88NFw
         JS8fpAFx3V44/iT08QO+poADLv0mBHFawvSkbZVH0qAF2CXfWQYHPpLlSbpI66qvdXqT
         PWSPTZ8hLiacWqnE6xWeU847WucUudF7JL0tWhTJlcnIqcpaK5kuO3s68qtG4/6+TtOS
         TiPPV3zqNMHSVVQ8kf5fTGd9NtCnyQqcgvFiiCXqUfswdDLx3WA5zoxlv01b05K6ah+j
         dI9g==
X-Forwarded-Encrypted: i=1; AL+hErEJKdhopRul4ztg4h+wMfrlfqWUtFhtxZwImLMSqtznWE9BMHIQQEDljPf6OkDcnoUTKpfAWHjtDbN6QJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWw+XHjG0N4YXUaLxXvzwLluItqOq01dZVNqC0YO0bJwRn64h/
	QOYumetPTqsUPRwKWNDyayT5yQE8DCClBY41/SG2TL34luav+QGfQPC9
X-Gm-Gg: AZFdTZeJdBpjSfWR6NL/98UGqehw7eLJ1DDpGNaeolRUM7PsDdH9oOurIuyQ9WdtK0d
	ql4/MEQZI0rcIN2i9OnKpsXhXYYgfDSM5OlxiOo5f4Sc47sgMfJDV65in0PvPf5EMxy5we4Cdf9
	z5Ww04pMG7w/l39AVD06yivDUJEalZByfDgaQ2lDkh6LTimdwtEVg3WqK9A4h29uEmfbilG8DES
	d3MyK4ZeeodnqF4ZFwqws887u3PGBWZUY1E0hF5uXohI5vXlGAne+IHLuEk8fKi1BfB5G116ogj
	o/wA6EDnDGGeqKAEeqwqeAs6FoFlHrQMlepEDmSUFP08AoVDBk7au4uFt7tUl1pnY3P536SukWV
	zyf0uIw4CcCGukBJWvdthKKTg9AbJ0lWv4RaMzV765fY1I4i0NbGBzJhLM3MsVkbR12x5eeJuxp
	/y7XHI4EuYP7x6/svXCTnvj+t93km6ymQwRbd/zd7W4mLw+bU2LTy/66FEGyBgl2IqRE7MiAjS0
	fmDkp1UTwUZSB9/anVaczIFzclafKjzYOwOqJ5Le/9K9daGS54rQpE/tPxmTX00ylkqftt09qXB
	IbA6LW5W63dO6wqk1ffw58kyrq7euV3eRtgK5gteEMlBWWEN0ShMWT9BR0khIPevSaH1iqKS
X-Received: by 2002:a05:600c:3f16:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bd9e0b4054mr17848495e9.7.1797496826057;
        Thu, 17 Dec 2026 00:40:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/3] serial: 8250_dw: add the Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:20 +0100
Message-ID: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. 8250_dw then can't fix
the port type, so autoconfig() runs and finds a 16550A with a 16 byte
FIFO.

This series adds a compatible for these UARTs and a fixed CPR value in
8250_dw. On the T113-S3, UART0 has a 64 byte FIFO and UART1 to UART5
have 256 bytes: the manual says so, and TFL agrees. The value uses 64,
which fits all of them.

With a fixed type, autoconfig() no longer runs at boot, so these ports
also keep UART_CAP_NOTEMT. This fixes RS485 with a GPIO DE line on
these SoCs. The generic fix is in:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

With the FIFO size known at probe, 8250_dw also sets up DMA for these
UARTs, as their nodes have the dmas property.

Measured and tested on a T113-S3 board only.

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add Allwinner D1 CPR value
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../bindings/serial/snps-dw-apb-uart.yaml       |  1 +
 .../boot/dts/allwinner/sunxi-d1s-t113.dtsi      | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c               | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
-- 
2.53.0

