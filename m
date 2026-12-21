Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811505;
	b=Enlq8hSfln6S0K6LxxdzEHO+DVsl5k3V/3YvXKlWeyTdYPOXOOFEUU2Iwt9FFUTT6ouu
	 XzjCQcFjzVGUX6P9tAm1MthJYLKhnoNgx61cjk1K53SFM9/v/WGtcuvjmE79QKuEjyFH2
	 H5yvcFDbZAtHd44SnbUTap9fheXeZiVZ/w/OcE1GXxrBbyyAOtGW3ErERw9mim4GfQr8R
	 xwr6Kudu5HX7LCTcqlSvLvU5YlDFBinVde8GXtWMfExvSz+HeVVdLGJUIKHdPNiXQrI1e
	 NRNCD7LoXrtg8gz+/bJU3KwxSpvFHrbVRY6V33V6Da9LWh5S0hDAwTWfyPKZdZyc/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
	b=X5LDS6vgevITYJKdjXyo54LfixiFlhYwmKXQlI9nlNJiGYW6N/ar7RaDKGn+43tci2du
	 mK9QXL9CfHA3Jm6Dfl7NrNyA8ChuIRSvghI6X1b/0nSNNVio8J5VHVLLfRmS5dm9YZfah
	 lUHfg8ui7MoIjbA+XdyvjOq0kSVR/tXG+joTISEQOlGbON3z6HAKzaiCtbfCTESei4Ll4
	 9ja8fDmn+V87YBISDq0v1cEm6zQ8vLRKGWb7Cuz26l1P+nPdUR5/b78xzpYYORfgfTKTV
	 0w2bKYMqx2PV2/trq+92kbHovjK1yN0+5Q8+MafbvpfpvREu3+RQfRIV5emhirz0VKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grs80+wM;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C127606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C127606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grs80+wM
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso31540235e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811503; x=1798416303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
        b=grs80+wMH8m6+NQRZbuga+TO/E0Tgnh0UH3EPIBMI44mharNpGliP7UwAuK1gTWwT7
         9l1g7GKVN+cJsQXml+q8SrK6/Kf1NMdtn8CC1xu7g7Q5YKAiqiXJXcm5pU8sxQ6MUmVU
         9oyv4gSHPvwrQ9ggsikPPyXP8UmqeertjfS49e4elKa4woJhMLFGitCmjPnui4xZ5/SA
         JTKVQHPEgCehGKe3i9zSdhIW9J5XJFPwjPaUeICfQcNXzuxm6xc8wI230WJQxH3i/cMw
         KQ0b63Gh4QB8ENflo+wJA4xpqdHYYL3DldjTIS1H1ikd4q3S6FiXG9hBTh/ogyYddmBs
         pgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811503; x=1798416303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
        b=mW693IYscUWWjTbbTTSc/agFoUZ0ZtXYj32/ruEizDQzG3eoV0QnSo4dfrjVAP2sOx
         sRG2VhuASsqUxyzGzautwdwHQ2vG94TEA4ec9zbaidFik/BlD6rblu6yOX3OkV3l3TXP
         3BQ+VIbqfRsUykcavuWoMxVHQc0ESgTjdu9ZLNY+jMg/j62Y7oT9WnHbObEbparBlQ2q
         M7MtDCGMSWPcA5Q2S0usBhbTZ+8gOZFCOWUuXgxLIy+l9LmV9WQVJdnbrEF+MUaLdCcV
         6R8KnKVJ0dkrWUGUAm4cxHes9kSk1QK1VS2RvkmHJlapml0D1Ew3XcoJjmcsJ5sDo/w8
         BYow==
X-Forwarded-Encrypted: i=1; AL+hErFnYalLiE7M43wOyIbGKwNUNEb8el3z2QxC8MCELEiZ/ArVhhttHCJA5WefE5PSoPT7eEeUl9WuJ/MIJRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPB0OEYx1d47JmzaIzKfQFrD8Gykk7E80uknVvUVOQSlY3S2tX
	P0FYz21S4t7BtVqLqYOToae3B0HeTnlLfQLvG0NGIVMYPhYYfaajn0uCsUchig==
X-Gm-Gg: AZFdTZdYemZdXntv8xcip6Uku8umhQ1GXyP9azJUsWeNOMHY4VpuAv2rX3ZGjixR0Co
	HKPobYeZZH59E6+UzT3E/USgJpI6dgSTF0/aoHoEwcigyizNY6X2/g7mhW49/JISuKEU+HG0v75
	H56AUj4FCl1Gt3r/pbI4EOnHQTPSt7Klo/oI6km3uJidxNelf8V/Bq9H+thI6NI4FBr1j3DwADP
	4lQwu/9+rBbsP4/Cr5VJFHHMu50pa/gurohumJgZSg5N+rXup4uPujoqCeTDYs/1C4NLUcUXzIQ
	F/Oc6Nf23s60783ZE4kio1GbAyxg59IpuIb+oj5YPyiExNq9c1VXPsfpReaVchBLzJBrRFRf7DI
	VaPEmkqeZ7i72WNz1DViK9WvSqMui+xTdnbYoC1XrW1szVxb1il+MZ1+LLrBiPmbLuBVQPCD1us
	wYdoygV/XgdySzEhMQRj7NqzIHecHJEGlbV2OotAMjT5zix4SscW2Pjr4SJUfjct8o3z742VwqZ
	xy5ggQ/mZfk2k+aGEcs18AiiNaRkwzVjpysD3uBqFXLPa/j4AYVJg7+maHTaxTrLUZh6fVbhyvf
	kC/NPGiiiCRemhvzk4fkKtZg6WlyEwcBwlq14RoQDXogXdz807W0Y55RMjQ23Pv7CbEj+GSi+yi
	ZR2hVd3CD6Q==
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr35660925e9.31.1797811503407;
        Sun, 20 Dec 2026 16:05:03 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm152628025e9.0.2026.12.20.16.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:02 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] rtc: rs5c372: add ROHM BU9873 support
Date: Mon, 21 Dec 2026 02:04:56 +0200
Message-ID: <20261221000500.765193-1-michail.tatas@gmail.com>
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

This series adds support for the ROHM BU9873 to the rtc-rs5c372 driver.
Its registers match the Ricoh RS5C372B, except that the XSL bit is
reserved and always reads 0.

Patch 1 adds the rohm,bu9873 compatible to trivial-rtc.
Patch 2 prints the client name in the probe message instead of using a switch.
Patch 3 adds BU9873 support to the driver.

Tested on a BeaglePlay with a MikroElektronika RTC 16 Click: probe from
DT, setting and reading the time in 24 h and 12 h mode, calendar
rollovers, the offset, and timekeeping on battery across a power cut.

Michail Tatas (3):
  dt-bindings: rtc: trivial-rtc: add rohm,bu9873
  rtc: rs5c372: use the client name in the probe message
  rtc: rs5c372: add support for ROHM BU9873

 .../devicetree/bindings/rtc/trivial-rtc.yaml  |  2 ++
 drivers/rtc/Kconfig                           |  5 ++--
 drivers/rtc/rtc-rs5c372.c                     | 29 +++++++++----------
 3 files changed, 19 insertions(+), 17 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

