Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265963;
	b=RBzVGwIl/ZVcXJenRQRiYpZW8RAwcAZYobdZT4w5/s0mY9g/nZzYUoGJ1G9zIkU6drXs
	 OVLoroMMFA6AfXuqtdsGROclC56NxjG88PGSFHPb4RlAoU/wUKnIwer7ZeohztAUUPhZU
	 iKLpuiajGa9MbWsLsa+U/tMJIbhGOt0P2LqoYHc5xbuy5r/65HA0JKlyCEDyZ0Bd7P1W7
	 nusjFa5guAQYBuOskvYqbEmvHvmJ4zb/VsntgZXMaJy848h6V2rLmRrWAHTvcNg/R2Li3
	 B3g0TEZYsevG3ubEqpHAGbCcMo7aGYcEJqkuKyKg3+7xII7qN0w7y7m4mzvm1mMvn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
	b=W+rC4RO/wODGK5oy1xz+xcRE+j/EjSsrBo8je21NYItQwaaTaW7ahpe1qT9IXnzRTQNm
	 32FNvmoZP+Fom9WeHlbsy0HL8MDQBjr1/qOvDDHejvRCwML5xPTn8bOWp5vsgiBVA1g2T
	 H3zqcvLFQatGKk0rYjf0BOKxXxnBi5Ii3piB3AKJBq2R0e8RmlA/W0HWn3Nwck7u65TlN
	 7aOJBVX23Lsnwf6KolcyacIqLCQIH/dJqFs0yaO0RWcqv2xayxA8r9h0yg0bR1r+sJi3S
	 KATHUylsVVY8R4mairLbFp1KB6lOY4GVOg4ROnpWFK6X0h9gnLZ0bXMls8NvO4qYXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXjiSbdN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292F5606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXjiSbdN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10715002eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265961; x=1796870761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=LXjiSbdNJKHmogJop4BcfGabosOmkaSWSnbhNcvEr2ZQzdIxJeb/bwfQoC0C9qs1Xo
         sBtOCAHpACY1N73JJShTmhlKqJWx4A+EjFL2rVuo70Uaz9OwQEkX9YpOyWMAlcVQlsha
         SrBh/h3EyQWhhwt+tCPxDh0kPeJS1mwyEYeLR8alc1JNDzBT/T4ZPEONwiDnm24jwF2B
         akCqtHG9d5ONHpdR1MkrAMNKk+QO4m87J8V14DgjVCjQQAqW/KNSzklid0uIacfhrjNL
         aGzW6Y5ZBaHmiuZ9r1JOZQYbS26NhSIVredRtdoBqrN2yk+7baezU6mjgSiXpGtKcDDT
         UICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265961; x=1796870761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=LvIlNnbHi0yi+0dBmL198beu3I29mGev5GNpAb3HVG9XvGbk3P+vVxZ4L6jmZJEOJF
         ssRJXMcc4aDMAIoRfEf7l+o8wHuzWokewt1DAiBrL8QRbw/9QLjfgyHD7f8KRIDQDloB
         XHeHOFUVu69UEPco4TeAPIN+91PkRGM5RdUAX3MUFn9PSCw7JINGAbybKDqEDA/cZjlD
         CtpJGk6KMZdKmdiE5cTSQHkOmEd3SvxRjlWPNJcI7Fxnl0stpzELOGq93KbSEuYwL4uM
         SJWjYyWp9Ha/nYfdbIc2hiwktytnjeYtq2yfmvB6YtEdkfzs7t3J+xA1nz9q+JGrcXfY
         526w==
X-Forwarded-Encrypted: i=1; AL+hErHTpbYdIjyw+CEH1fndhMo7EsQEuT//CyOavF3wt5TFmtp97IeRaUrH3k9Wvr/senyFPR6yQyyTD8vInB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PZXXkES8YmPoz+8yMLTo8BRLUNQ+egLh2SWV6lLUMxXwttAME
	rk+DySzSFfhoN7T0LROaw9F5FaaYJ3gmIlqP50/YkXva/3wOMVu8/TEX
X-Gm-Gg: AZFdTZd9TX9F9upx0ro+fns7EnAinukSKPfFE1B9XpVaLD0pzjAhsrqzZHSPaT7Ur0k
	YNAIvvysladJUHUC+ik6wiGoaFEqILnP942KkvHa5HHB0u/qenPOUkMHWFVZmB7BkZulSVPxPjF
	6uCw4u/H9y+7iBoD8nqlqIEd1AWkfRS2Z/iEWwOb5xdBgqLXviKSgKnHq4KJwfZR/i6vVJxKaAP
	+44iN3vGrBRGdnEO7bfVXmJI5kXwunXuAIF2N8Ylt9n0DBYjYSTWjipwWS3+lbxwN9065pdzha4
	qmDEL/edkKw9jPxhyPl6Fk+X7Q+72ZhQY7SF/fKhgKrOEswb4qNdDr2sQKDBURnjJMqCYDTWliG
	7L0k/fFFyspn9q+Ay0olnhZvVSd34eEhwkDNFXaMqaAPaCAQZ+U1i4DYCMy3gk8EGI+5P9MooVc
	kpLbmXijNlVzgTueaG7prHU0l1KBNI+K+XQa7yXDz+ftdNggTY4oSPui1SLc1Q+UIAbu8uUUobx
	oMiZNPa8EF2TodgdJRyiuVq9+0VsYcPI0J+Pw6tDWMHGpzMdMML9W/ZJ3EWjReWx1FAMjpSo/zo
	1F+vqK00O3hDjkH7YCzGmu1/DfMNh9s5iFFVhpNweoRIrP9F3mWatFM=
X-Received: by 2002:a05:693c:415c:20b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-386c4f1d23dmr34056237eec.21.1796265961242;
        Wed, 02 Dec 2026 18:46:01 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:00 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 02:43:34 +0000
Message-ID: <20261203024338.13729-1-pmazzini@gmail.com>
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

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 5ae02132d8038b5290a21e05c0fa5376472c191a
-- 
2.52.1

