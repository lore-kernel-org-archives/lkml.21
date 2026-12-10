Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894639;
	b=sZVifEl0q7/JalGA0c9j9RuMB7fgIH9RRgmPtBzIaWuFz/tHGK7JoFNGx7PCIKFyp2Hk
	 BwkAeJkewxo63eM7XnLpBKHwC4UBg9/M6Uhs65qm0CThvMB/jQwgYO8iA0zEkWjX6Jtoe
	 1x416YRtPeM0uVU7y8aBs0AFJ9oXjKJPF7yLoSOdOhSaLTYohUuAltWwLlK2LVl/wznqa
	 q/Fys8HkRN46AHEFA5C5cRvx8RfXSHUQLjlnxdwo/5UXA+6IXcxnuJm19CcmoF51OTqTs
	 5f79SldC/Ene/YP7zGRCoChkwMbeKRRQe+obcTNiFIgLAztZrJJKZG1FIqUPblwL9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=tHHXZatloBzxKeNDO/d8L89boOrk2y69IAg7TbKO7soe2IndbePicqzzfiHzRmcicU1a
	 FyzNugezG4Fym88c5HL2pdGNkjS4CGzohhe3Ta57KExQmR9Ec9Oz070LpjOf3LlrZq9ls
	 tAqDvMju0WWShdq9TnG8s56j4MceIKgRKeVaACCoz0rxbCBxOAwYy3cIRpVh27N8XkpZp
	 aYGlfiLQy51wahu/01VIyjQlj4F2pIi3KnxJBNGWqb8t73vEFTHZFf0ENcX70hhdFanW9
	 MZ58Ub3FK66kIzE9xS27NkZRe+cw3b1BbMNIcJetOxizTXOe1X4BAYi9IguRkUXaEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOYbRrk/";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC4D60A260D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC4D60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOYbRrk/
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85a5455bd3cso218015a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894638; x=1797499438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=JOYbRrk/wsutECfnge/vvmBn+T1pFXEo9aY3Ew4zSryIBgW7L1nAdsnwwZ+5lD70Sb
         ZtD6DwSV66v9lSKgnSwb/Xl1PYOJMMsSdT4ZUCmFcjgXrTSAfM+hvWAzu0jtilgkFfjb
         IEOFOLUJ9JqEdLnJOQ6VUBBdKcZjq+1z8YZgmnrHnE3MjlhvRb+qo037ymFKFNoFx/mh
         NIQKx6TEyySxgLq6CHJ+KVUaSxRiFwqvZbV7AWEu2JINHfYWw+8uzZEkkxbDzjLb0T5l
         H7uLQNK8ui7T3UB3Oj4DRmnses8ZkbgKK/EH8JSHekPY8MfhuyljtT7bekvOI5bZJ4TL
         j/3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894638; x=1797499438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=SCeL1ti5tVBPUN6VoMUyXTFxL8XhAZkeqIJ/SvlkryS7wkK9Wzz5ni0EvzgcBo77CE
         ANVqdq9knIAn6tTY8eo0HiEFUuiGimV/W13Pfuw/4QMxPKYe8OME1bu70ZrSI6BQzrr/
         Rsfy3+upaW846oR8HdVr84dUkUTGUYkCWxbgaMnaS67aTNDGfWP23qJL3OgOw6tFWadq
         D1Ai5uVG7FJIe9Qx/rzlpz8bVKsG/79/cdfuqJLvEJME7hc6sv28On3q3dC3TEjB75IW
         QrPJEosB11J4es8qP6qx9TbeXPOnjhacBkHaQ68M+csSOThCEIl6ElbOnzboWA8q+KeN
         4dNg==
X-Gm-Message-State: APuU4Z9DdtLoha3MNsF3UPPiV8F1Xl4P4jb41PrBGegH0r1XLtRoql7u
	srB58IBwb1FORGgxTjOcC82RwYyJk0+sPmkyJ5Cv+KMsPNwKt2y/uH5Y
X-Gm-Gg: AZFdTZdD4zn8ljeW3IPoRVEHXy3whzgJpt42zcv7rtrqUx3ilLSUEFu66kJ4+ywOPWd
	UrdbK9dxCEUQK9J+FwnLmH9c3v//jhA80tT9OH3APfWCOWlWViHY4crYCaUbn2G/WdFmnbKAHtx
	ka4KQNqrGcZIxSXFuTdLCCCsQufT+Ir09sofnFooQv/StckHpxE+jIOeXppKFrigKz/70ShhSaJ
	SbLqw7HD7zB6S/nt0ys7yodFcXJWl6hbwqb7oG09pyCa0zFPzegLyk2btRPm0GDaQVvFPPN1kUw
	LRtRVfn6m3EiNwKjjT10vI0lvJG4/n+8iWIFbWKVXH+yJqWzxmCpGkqyvJ5kDqWEhJbDVivR8D+
	OO902vXbFwTaQ1RD46yzI8cCpPwARDhYkgmr+PUtHHnUCs+NjzjacCBfCrg0r3wEIMsorfKgg3R
	mWOohSBu8lYgfO9Z7p0uxEebOubQylxg2vaUkzkW54/Nj9Fq7ygsh88gBN1HGD1qNIf2d75yIrG
	TrdR34DdmrIWzim+k4nJKVvcewlHRZILhanKwaGZhPs/j4NCANbJWW+uCnq1kUUxr3USPvlVa6v
	8Uz5I/G01RYbsMKz4piE3HGyH6kixeSkS77RByOoNiekyz6Ni5t+XHEOHXidcXS4MSOBoS9sBQ5
	j6uiyci/6Ejo6zwplqkkarKoBowlVF3IFBr1KqizLAJMzwkM3x4Mc9kBE3Caey+7Z3FsWnW8xRx
	c4yKVBf0kst9YvpZIcx898w2FJ32IJpFN7kd8kpkuo6BfDyqtlHaDzCcdtKzz+uccEcivl0Mh/G
	o8=
X-Received: by 2002:a05:6830:a1d1:10b0:864:4153:c67a with SMTP id 46e09a7af769-8644153c8c3mr2526638a34.26.1796894638366;
        Thu, 10 Dec 2026 01:23:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:06 -0700
Subject: [PATCH v11 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-7-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

