Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813955;
	b=P0Ue0bVwqe/qomIgFuRxD3adj3D5ORozhtmYyzbtEAUEtFdYszRTdWxtfaVomHFYNIdc
	 ZK27kIJzTte2a7cK4DhnYrRLAkMvAjr5jIKi5CxwkNTP2q6aOKsCUc044iktLrRXbCeHa
	 QdhdmZUIkTUX5g6XlYXIT5HEJzfdMqgV+cQ2wr3eZo5/lGFItpJ9piljSmT7Rmtb5eRvO
	 9Vyw9uNlVWR6hRyUtEZCGzjci40HtbzCVmvTbzFiT1H9O6gB+DNrUB7x+LBYrXnYmiEem
	 dZxJg/al02KIEXdr6LS0Bdw/gl+v1czF8hfxocDasJmtJZqxcXQEpjCCxAOsI7nPGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
	b=BsqIjx+iXfYD8gI/sHt2XEVpTRhuSDjoagWVlDYbDt2tUD9BpxTvr7nYkWjuBAt9opR5
	 XJ/1oogVUM+MHUCNkYG+TM6nyrvIiAbn3kOJ4EOwoq766oGA5UtiHxaX4O0EmsK7eLENs
	 mfHdxQDdEnawNbuAtGzuoMoFFOdY2qWj0v5Bar7cC49qQlXd699dlIgR4m+bJYI/z3Pzl
	 EhEPhhU1RqmWSKOzwgWwq3sGs/5ZJx1aqc+gW/VJYICYhAbjL5uWQQHSY9V7KDw2H/vle
	 keAu9EnUGzvVWoHzS/By2s3/ToBVe7AaU4NR5chhFmXPBBXbeOWYfDszZuH15tQG48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brXYrZMO;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BEE606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BEE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brXYrZMO
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2558052b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813953; x=1798418753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=brXYrZMOGjbgySiqvkiYRLYqKnc1ojeI8wxRi3fBtNPgO3EviC76DzQ/fgxw8CFZHq
         0IMV4MYIt7Z3qLqZgLAVtf/BBUTqZ65ow01DMVBvSssif+KQTt8RtvEl1C3nO3XKccn9
         JRmH+1rKle5uDwMO7Uu9p0xHYqNnWrJZNwC7k5riAlczH0QwZ6aJMm9dofGChOR9/s2K
         lDyDSl5QSRafG9UNMIIBXCMjGS5jLUni9yLEmSIP6wX7pRqUw025R2T2po1bUAgIQHte
         qBcBPw4SmOFqSKFQRFymQS9SYXCKeHX0qFCr+il45Xyqc3Xk3/Fxdp91VQv04lr0a1xg
         gvWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813953; x=1798418753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=kzrDqxDc0uz8CGTfqWqx9kzXYCEKSbgy0yrfqwQQpog5xzUOJiWvct+tdSB3/CCYRJ
         +gcZMpa3k1yn2Dvl/IUJ/KUNSKMkikKw70uIjYBJdzcIW5kI+C4YzCCjGspg7xE7ieXx
         ZmdPfv3pHf3KQ6E9kdgCnHw7CQ9yG91JvmZIBT8q/JPKblqsdUwziFP8Gl7nm1zTEsW6
         pZ3cu8dMn53WwKg+zfrg9xIW0ROduiUtwaV7ErnoHpJiRiB33Nths8P0mxaJ9XfFpi78
         lVhIIDCq6LdcXVdTpikRYscTn8tYkL0nSKKbygwsCK4gnYplnZq7yzXq/AT6VOTcFQY6
         phyw==
X-Forwarded-Encrypted: i=1; AL+hErFHv1gfSG6n0KROPhpXfMLk/oK9/lsw3ZOXRMQQdKmMdWJI7WIeSYjx4zl1V9LcHJp8rF0YVCs854q4I2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6YJIUzDJPg8/waz4qTo/t4P7olvEgNF1JG9CUZQHDWJTxgVmc
	g+cEmQMkUiPUoXTtEi1Ki5FnZuK9yjuZPhXdfD3hEKpr380X4I6E1EM5
X-Gm-Gg: AZFdTZe4+6Y5+UptIeneinn8OCpZE8uuHv+KvSZ6nvD7apGNqDt6nDfUoOkgR0V0/na
	aDI8S0GYQR2osZPMrrAPmZKuQ1asRwbmnPbHt+ffin+cjOthOZgDA5BdR0tdnClfo4EglxhfzCC
	A1GczPXyBFwVHPXyCuC3pWdSylqfdlJo0fN87+b5gZMy9EulM6aE4GVZBspuyw+h0tq6gM5PT/i
	63uf1jOQiBQ+qE4MF/H1XRvxn7mdS041hjZD70Zfd7GQusxUoW12M4Csbqiz94tNZCYwVZaI/qF
	0wSJGTH7vLdW25pJFWWi+o10Tn7NmqeqDmK7Wr1NqfMD4dvfvOCbhB4bco29z/XCse0XG1ilDbH
	dW//G+bYMtCts0ALZH/AwbGUX3MVsuMvo9GlPE4leXMC8lL/NZDc1AkyKUfG+7V+0hZAwsHahOe
	ttm8L8RLGSBTWyN8lUzwjkPj5NgW0FQomcp3fElbqyxu0/XPdikgeqmkholzH6QAKzxMbiFsovN
	/zrD07L5oHS/66ZWE61teajTQazUz9r74qBwsqb4jPyvJfiZy8y1xpF3eTkVMTRp3lsGkThvidO
	rYGvHpdu05kwALxWJrsF65F3KQ0EwbhyfeOWS1VEg22V3FnqYDqKehTyjdz5HBU=
X-Received: by 2002:a05:6a00:4286:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f2460db97dmr4018010b3a.47.1797813953492;
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: allwinner: add WalnutPi 2B (T527) support
Date: Mon, 21 Dec 2026 08:45:30 +0800
Message-ID: <cover.1797812116.git.iuncuim@gmail.com>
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

This series adds initial support for the WalnutPi 2B, a single-board
computer based on the Allwinner T527 (sun55i) SoC.

The first two patches add the WalnutPi vendor prefix and the board
compatible; the third adds the board DTS and its Makefile entry.

This initial submission enables only what mainline supports today:
UART0 console, four-wire UART1, IR receiver, microSD, eMMC, 8 MiB SPI
NOR flash, GMAC1 with RTL8211F PHY, the USB 2.0 ports behind the onboard
WCH CH334 hub, USB-C peripheral mode, SDIO WiFi, Mali GPU, RTC and the
AXP717/AXP323 regulators.

The board has an onboard WCH CH334 USB 2.0 hub on EHCI1/OHCI1 with three
downstream ports wired; its fourth port is unconnected. EHCI0/OHCI0 are
the host side of the USB-C OTG port and remain unused in peripheral
mode.

SDIO WiFi requires an out-of-tree AIC8800 driver.

Display (DE/TCON/DSI), MIPI CSI/VIN/ISP, PCIe 2.1, USB 3.0, the PWM fan,
the A523 audio codec and other blocks not supported in mainline yet are
deliberately left out for now and will be sent separately.

U-Boot support will be prepared and sent later.

Ready-to-use images can be found on the Manjaro forum.

Based on 7.4-rc7.

Mikhail Kalashnikov (3):
  dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
  dt-bindings: arm: sunxi: Add WalnutPi 2B board
  arm64: dts: allwinner: add WalnutPi 2B board

 .../devicetree/bindings/arm/sunxi.yaml        |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 ++
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun55i-t527-walnutpi-2b.dts | 422 +++++++++++++++++++++
 4 files changed, 430 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts

-- 
2.56.1
