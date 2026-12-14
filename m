Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237758;
	b=WKU8bBrWwgqwTJ7Am/3v2xh3WKBeck6tUMRrRsyOki+rsRN/YejC2/O5tMu9As7v6s5t
	 O502bhISGSyGfAODxpe2iunow1sIzU28bDcyG3LvarpDMg7FZ/Ix4qQ3VQNzYsas2sZA5
	 A1J7qLArpad+k9pmbXUz1fg7E6zCrdMC+F9XxffaOWAxtLVtm6MMWUopIzqxhgJBILZAO
	 eRY5PeMyHu5Of9ZJ78ikzAX++0J8s0ID7bqEUDLXdGFasvBFokoKvMmEjAxSFIHwSvf9l
	 RvGqHNB5+8rx6AUsO43ipPwJxJE+es9GLkKEw9/vn1xpDYiqFIoOSLJRoGMtichhgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=aaU8tmssoWgDxf3Ufl2hqxIvHezbpkoBgx8Ao9TcLqrc9ycYxMUpZpfGZTQgQs8SoCbM
	 enzRI0jA0EIWTUsx+lZSbMOJQRrjGr6bHD4XIyGwRODN/pbvIzmhhyvx575sddJvpLsUr
	 uLKhpU85s9+fhoOlLRKVySdU5mxnmb0HoQitS5DJi+lka3rxF/uClS4fQqehMfWl8YVX/
	 8gC8NM9ncIx7Cwb3/z/u2ZADfoSf5XkwOw+9LQX8AHDjU1gdomQlE4U1pdtLCN5vAZxTT
	 xiazA7WHYSHvn6is20acRl0A0HndzwRRH2FUm2afO7Rjf43bo7SGhRkiPD0kimpsj0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GNMUD7;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A884A60A261F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A884A60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GNMUD7
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862bb0a189aso1081814a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237757; x=1797842557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=y4GNMUD7o+XllUp8iYwPgXU42kKbJ2h8zcJGdzJLGasZmYLLlVlmcnCs8ZhP2OdSzr
         DrKGP4cT/2V1du+gnFL5wa6sVMOem0ooww6cbo8iBTRQmpBuCrw3C5VCk2zyWmKtE0kA
         dzEqiSAMRYJOEdt26rbR1vW59AL1w2O76X8Kh3D5EWG0T+iXqDrYVaIU4FddKUyeAj3v
         nD8B7xw3QLHUKiFbfDoh3jiKSMn8h/2cso1RGwdv45r+YCwKLErJmsWN9So+zJgrb5hF
         Plk5+Jofgy9bKJG4y6OMJEHzyuXeejgO4I+kLwQNv0VG8vpag3F4RzZ2E9upXssyQKYR
         tyRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237757; x=1797842557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=wHYdOe5icPqB+xiPHfaPkPFgJccJPbYLY//lQBbZQb0TgPUZxmGaJqYKWOHnNvGq74
         vl9jlqDoTv7LeJ4Q8j3HWEEjYqX6AHYyxnx7o0ls8HpMQo9cpq5qm4/y8Wpy+ORlF4zX
         GtDMoL5fRy7Uw3aaZ/M4OFrPUCmGZ9QEF0qcwvavIMepCppTbaoqUjoIFvSDFcPIcd56
         oRdqYXW8MCnHHrXDJ8HJIuxUc6yv7/NcgddO/ktrkdBDHYE0POrpOAsJN3AKGw9mn4qf
         cWzJ+EBTksxvkD/AGhORhZc+1UfF010Hn7NS/EI7bqX8pF+JMjU/YS4oqnftx6dtUwd0
         YG1A==
X-Gm-Message-State: APuU4Z9ZhcFMzQJbYDxA1RaV8Zf8yBTMtzicyErmx5AAfh1/vz1r7/uS
	QKa950w19pqkxzbVOmg6dhYNQm6bxYoC0+8h28aPi0UY1syFLNARy/VP
X-Gm-Gg: AZFdTZck6xLtwnlaRTdogwvtuwtzJUfDTMRHr6+SRbBOQKR/1yMRAjwcVcNv5c6Rk5z
	+ZC87wJzylAlpy4B24t8BKlUw7V5xWMvJ8n86pB1WqXgdJTXrIaSCxugpouoXuLUwIIVKxaCL+/
	+k9h/6lslsEy3IbTQAaBOncEZ4pyBxe7S816oXTOPS8YIH69t1HIpouk7ogdrqPNPoVRQcXO/MW
	Hv0YrM9dpi37nZZWjN/yl24eLCS9fZzjIlsek9+YKDHYrcAAiWDpspOPO/6SJw640TYIGPfv0xr
	eogI+EZvN7zBnKtnpNMn6dOvp4IyilEUFTssrTQMeqJfGOMClCn4uHiSeJk9Lk5tFd86HpmgUSa
	6F21oBbFzd1TIsAqt1uycbCIq+7iRJACtIB7BobFZqPLUCiwUfQyAQrU46lic7Vve+t5s6NYmsJ
	VxRCUS3PTSH1ZAiIe5JDsOtn6tOKZSpNbKnKX3FBcuBXvoNITOxWQLgTuJ8G9zs2Xx3fLxK3BJb
	zTMoiEb4bMnQON8f0zqGDJWJkQ9ABsHRghgeiGyr6/drzjATO4jWrVVn+SA6XXYiMHmj+vEN10w
	Izmqm95icNV2ANEe2QoXbLvbbeERhcmCmAxTtYcnioR8zhFvU9Ft6e2S7XNtifMhSI3YoxdWmZ/
	UDZLCKZiIQs1qYQlUZUueXekfsVUgFz/KQvw4BD+DRWVSGF3kgl40C+p78+Q2imnrRAzUfHiM+J
	/ubWwhFUvNXyp3LkiYMYnx4HpKLF+Ci1+0GbMUj78l+K5CwA+578odcN70lCiW3C11CAIjCph4t
	KIv
X-Received: by 2002:a4a:e912:0:b0:71b:89ce:bb6b with SMTP id 006d021491bc7-71c623dfab0mr5159290eaf.63.1797237756713;
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:25 -0700
Subject: [PATCH v13 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-10-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

