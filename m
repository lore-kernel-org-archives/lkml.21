Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496830;
	b=HdZ7rjObwyY5HLp+UQsSgametq+GKPvv+rejT+Mn7MTDM6AtZsSEDjtNEujctwtlThC9
	 TGhexfuc/JGizewUOCh1FElkKXhq7O3pincsr5KOJIlMDakv2wU9+2n726z+DkP/GFsy+
	 7ZnoYIAx17Ktrqwla5rDIkqKqeUnNhUMXmzuWNlIKuTcHSPT7e7W9++MTAO1/hPkqcjTU
	 2PzyTYmYmu93uqwVmJ2+25/ysk+MNvtcxttXP7wu0oHg7REj/wIEizDQwobo5uBWuqeQ3
	 ZNUU+/ZC4mlvtthUyw5AHwlXs/SnS9XxYQ4gPuQAETjaX8JAFYWB9sqRWjVk/6rkJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
	b=wbtIuhZn4lPmM9531aHY+pyzfSzMXl1Z1xrhkTVkSKh+wUqVCORknjpi3zg6IDBsTB6/
	 VmnwLGMwWR6rF+z5yxS1S/BoX/VnDBtTou+VDY+GhSEqXHr9sDFMA2NifbMuFL1tWBpeC
	 kK9DDX6AA11qvo8392dh4c+bI7K8eB/zPkk1rcF8gYFgijy7/uwAhs0yEVG9JfmulQ4oc
	 IgwoZAkPoSaNWgJT/DTpFl8HtA6IzhXHDk5A3VQIWc4U9VC3DORZHb0bDMl6YIXKsiBIa
	 kgQ9QHUSIY5jpixAZaQdMX+jQ3DCMeiOtTGfwasxSctPQQXfLIW0t7qW999VppKJyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQu2lFd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196C9606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196C9606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQu2lFd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so3674245e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496828; x=1798101628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=IOQu2lFdF0CAruywXlrJ6X2GKSpzeblR/YCI3DDBPp70ER+FT696vi+xtAp/a/6mt1
         0Mtoy5Jx9paLJ6ZVwbB4T27g1yhFlvAyjZZtn07BdsKufHeJ5HSBTlGJdqRG1hxXc2OJ
         +QiYUs4R34vTgjroPiwHj5dJgXswIDhNGCLoFXA7HRjaG4SEcIv7w4fyiqyVVqIOYeMQ
         9bg+3RADNjrbHTeCBhw9GlBCXnfLV+TOW9BQPrfWZt3J5d8OqwxFSxAuCejx39MdkicL
         1TfSiO9ANBH/wm91p/TkZGZmVBNVFaDSce140c+Zm5TjhUoLsiY3gc+d9imjKsvJY5JM
         U6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496828; x=1798101628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=sMsqCXrEKKs2FruXaAJaB20V6RnCvI7/2k3EJwlMyAQLEtEyjbit7DY9kSFk9U2ReO
         adTZhSv9q9nVN4m7ZZbOH8pv5qmiZ6OaoqbnoxYwZln+5EGpGb8E5K92mkxS/VIitSM/
         UZcLzt79vg/XIihqhwrDg/RDey884T3IsHnqQgZG8x62JHexIGlcXRF5PwaD8QRIQd2w
         o7R5AOgL0fNKJoPa+lQrNEUqllVu0l4Re3nGeUZA81/9k+S9mlTqsBKMckDrdh5USyCW
         ROVXyRpvy6taR+kp8h+WbfpgmRbvXrmJfo5fHSXhAfzUwRt0cG742nfWQnfqO0nSXy0/
         uCxQ==
X-Forwarded-Encrypted: i=1; AL+hErE346LuM+4cMGe+4S36g4j5dcMyJ18SgrdvjwrYbQx4sd5D2ufqMn6HvMeJjWiVu5NhWLlSomHQMC//Kss=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGQPZqsKbeep+Qi+FLEgViBDlIDqw+gelMPVjr3gaONSzsNcnN
	u2uamIAjYW8BUJ3F5zk8aW5dO5YPGOCwTxUfQd3gS3v5qU064XlKv8sp
X-Gm-Gg: AZFdTZcCiD5RrFSSqckzlzYI2g422U6Bj6f0K5jHyvo/LjXmFlrDrOYeK2vjxGFEVmh
	S60Dl0IBF4R7YhKa8Ax0gZ4wrZ8+bVv5jp6Nj3yAkebtyK5eOvotl8VhZRbPBe0uwKm0SXZDJ/H
	waOlKQKHSVW/bWyp84u9SXNqmJVXDRGZnl5SLNJSinblPArlzao6ii2WJfQ9lleuu1xl4/1RssV
	fVC/Gtgmhat/muSQ+CtYM8RtSyVlVa81ciKv/Q/3dWS2aye8gPQXHZZUrzJPMtLgQOqSO5nvWLV
	zkve2CcRvGGst+gY/rKnaqIxH48ZOAUQb1TDdNg07AIoiJ/CQdO8GqtwFk5SB4bYgKJft/83UY9
	Ifv48ed05SB+D2D2hZ2ZKQwiqm35YGfeoj3v6AoXmn+cDES7CE06+GUC3yof1YTGdwY0viPQO14
	QXxOpgRkTWT/CP9AxAg4zyJgSRceKFIR9VIwrnxX4ndZfysDjc+IX3GRteekri1RUIvnq5XCqEb
	IBC++IGjpxOwC5OeT/DzBxtR5nmiUmAEaK6+vPeUUBSDRzcUQvTbZ7g/4EB0hnI9wifEKbZm80y
	MJkudnsigZi2gstP7QoR02/lkujcR83aM0aI0MpEU1cwMtVUuFGzRu9pag71ASUQznIFFIZRPQ=
	=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr20249415e9.15.1797496828245;
        Thu, 17 Dec 2026 00:40:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:27 -0800 (PST)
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
Subject: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 09:40:21 +0100
Message-ID: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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
UARTs that do not implement the CPR register: it reads 0. The driver
can't find the FIFO size and the features of these UARTs.

Add a compatible for them, so the driver can use fixed values. Keep
"snps,dw-apb-uart" as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a96..417f55bc0ecab 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
-- 
2.53.0

