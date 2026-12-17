Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501698;
	b=pZaXmXROzN+wGL3HvN7s0zpwsO6SzGkV/Mae8CcO2lc2B1nDWEWlB3ZU+3sjtlz/zPvE
	 Siyldewk0Ud/VWDbreHc7D9LQzeEUzRcCdoBbWcGaiePfoEBsx8AlFGFR1aESLPbw8Gt8
	 S8udCv3N/uzxF0w5LokYktBoE/x3euk2/pmUTBBNmzSdsImVDCm2IAFBOHtpOr2WSxOwH
	 qF8SoKj/TDX2N5ZGDyn8JN9sgyetf1ox0IwbXDUqvR686eCjf/BhNmCwhyABx8iMWWhZL
	 4PS3Q2kYIWnC75bJFkAIZYvwuwNVpq8zAwrw9FQEGXgGaKhd/lE3zpUyRs4pel3n5jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
	b=URuAwQIFRg22F6q7Z7Sir0vV/mWRTP+2T+9mUZkQ238pQwkkz2XKap/lIO65lFobC8uz
	 Fdx+QWyzXLuVgEUJtL97NDsp56YCsM0JcF9IjoxVeRgo8o4I9ewpZvaCZFRMiTGcH+wc0
	 +ABqjqJF1lT8hcRXM0lARxl69oCEc14p8P+2CmWYreEQWee/GGauNhQz9YP3jar9clc3c
	 Ih+tYimVPj+FDuOGb252RQEICp9ewKJ1YLXbFSzQB75/rZao9e1qDX3xDaddWCL1QdcM9
	 wwe2B7UquavVr1pCpkleCQTBDj9G42TPXYC6JtVfDoNNkgl+soK/BnJ4P0xNhhtTM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IHH+K/bl";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654F8606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654F8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHH+K/bl
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5881965e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501696; x=1798106496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=IHH+K/bllqX+1ClSSCe846gEHApbKtXKNQ/7vGJifqwPmJIkXzKhfvNPsB+cwDhzL8
         usBWuCnuFbkLB1FOt7nMsExg2BdXWndtvOJOivzKbQE6ppXYy4w5/9AzOOD0ryA28VAs
         ppdOxcmqnhBVw1hf0Shu2o/xdx2tf12oSHgwCoOZuKQ4eWieaacBEs82xXlXFFK0XHbi
         ftWxkul8gwhix1c1FIUUGrEXZIFcLqKznxnEZcKStGQVX01ITaLR26pTvUVZwukofwkM
         eHnjgpXz3aqNgxE2sJbSNHRDUa2ts6UwERFBS5GlhmshEAHL3OfPPDLQ41988FfV54V+
         2wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501696; x=1798106496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=DWv38zuJ6kGS6ic6lw06jEwgjT08zCt6PkI//RTYmyKTGjTzgSYJti5MYdSdZMBl1U
         uAA3OmOl2pgpwje83yeYcsH4HdCeYmohXaZPadTEEZ+5yYYSRJ1Jk6teixUp5NunA385
         5PHu5LU8WP6qLArZkaJdbW3brRjsPu49KBv5CSDUlCxrprdcatKbzd02ACQb3vHuAJV5
         WICJtyywmmzvgRCgy3UEQLKJICVKShon85/CNpCJCFhYEZHZUqtzW/iwaA7cwC2LEW9h
         dEIVtDzGGEWO/fhkgMMg4+eDaf7BrhpHFWW4FudAaa7SHpYP25GfxWEPf3pGipXI4pGh
         H+Fw==
X-Forwarded-Encrypted: i=1; AL+hErGQPBTXf2VbxsDDx5xHPNkW+2yHB/LTiKwOHD8E4RjNbtZuei8QB63MqNn/cobi0jbi3mP5kIlS16Hq8Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcPnF4sNydCahOqOMrQ0AqzW7c/IOXGFISzID/NC+gGjnGAdXa
	orB6YKmEDKVZfK2AynORC18X0UE5hPl4DA6YIn7tR8yS9ZB1wMHKIyjo
X-Gm-Gg: AZFdTZdOIKOqAt3BAFU8coo0cZUYijSHJ6eagV4R7Ze3+kSlcESUh2aftec7HpXuhbC
	fXzJgdgA/g1pb41T0mY6hksMBTbPDfkvqwz/hFSib9kCoISruoPXmx6nvflocn9ULmG+PR1bflJ
	tZlo9v7+XXuKGWShFxMXpwKM42eSkNem8xbv7DShcujJ/397iHCbzK4C4FNH+tAyAFyQyuhiS1u
	8r7VCiCcrnIiAGVG8wePUaJrEbo1Ppgh9MDxK2ohv33Q8vXLeozKizRykFuLwc5ORCsLmdzG+qy
	w4ROOJVH98guvqpzHgKuB6l8jrNaiStySqkxPBYV5/pxtVvuAC+JnfH/Ns0yZ7+pWdCjfFDMHdK
	+18yUvDvcsEtp9i8YOBYR8NZ132bk1CXmZsPq/1o394m/OrQYoufO+N1++O137DykWBHvmpt25q
	DKotINJ4GTyjdN2NCVoMA0EaO2MKGfcFE3uLT4q4KfSTxw+RQ/Ed+eI//qPenuzcIVRZjx0f3ws
	ZNz5KONE24NWGOjVfOFsqu1R0TE/fCT/8ZJRC8zVeY+eIukeV1K/2gDp6LUMwjrIWyg5tNjqjF1
	vyVYJ5jANDoFupIXK7sQPif1/X7t7QrXbOCiL8yYGed80CHpvKB0pWJ3qQgs69V5p0AuRsi6ZQ=
	=
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr24164195e9.18.1797501695627;
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 11:01:28 +0100
Message-ID: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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
UARTs that do not implement the CPR register. Their FIFO depth differs
between controllers: 64 bytes on UART0, 256 bytes on the others. Each
controller reports its depth in the FIFO Clock Control register, like
on the A523.

Add a compatible for them, with snps,dw-apb-uart as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf51..1e41fb8d359ef 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
-- 
2.53.0

