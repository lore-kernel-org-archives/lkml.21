Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=tsFt/gemmD9ntVUOzfMsg6ucDK4iYE/gNr3/NrkqdNellhbgAkv+ObnfygdMvPK1bDQa
	 5e0vxGkaHefXiOPE4HnBecLQfRAmd3g0OrsWj4/dO9enW5bikAYNQURxe6r02uAiGJxO7
	 LJ9puK+Rm4y9iX7p8THgOnpyNNqNk74ur2mBixTFBsDZFf5I7Dixpht5OHV2MCIkRWLvA
	 nLqMdBObjaOeqHeutk9vnn3LwxyI9RI2AjPfjRAikECl1z/zQIUwqXoypZK/C2XxiSpLC
	 U21XAMyI3OhCnSTdaLeMolqnGADMdx740sCZtX4LVStyLzPtuA7cn+1R6UUeMrUHyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=SO1RSuRuOAUPgkcrCj3jm6Mc5chbFZedEUYNBqfoljGBsZ0hq3rjTzSRduRNdD+Pi6w7
	 V70MUWPsPiPQlfTHZIHjMrLc1eF3BAAlKW1HGmbdi5VSCeeuHTPF12rpdBNCCSw6FDouw
	 VG1jw5+m+o3z0pdN0plZxqO167aIlUBg6k1EhY7iF5P3cb5aKv9ox+oHMIP2/ekY5yaMQ
	 eA+X8gg8IREjdjW4W+hXEQ3Lric17GJNMaJVxMeG2JJIQFh3lKMOm2Nt1RFzEjJsPb0Yc
	 /BSefMwX8yPTODA8stv/5qHDPdbf0CLVaB8kOaxjRy4bCzJdVy9m3NKvF/A13zvS98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umE+PdG7;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D4760A2625
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D4760A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umE+PdG7
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86588998470so681606a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533929; x=1798138729; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=umE+PdG70mBnu3vea6twSIvhLIkNM8xjscI7qCa+V/dKAaXBOLI6QUV33oD8jSsCOX
         D3oACvjSG6T/Zdt++2xZ1Db+z6nv92bB3mF/e0gY4F1qYAn3OO1PaKJete5LwhLfJ7Nl
         4TXNol16WRhROfq42OLCT892TT/uXGbQ4WcQuUBYAF853jdOMJ5WcvOZTNNQ2ZCMrfBd
         TbGhhwoTP3nh3lo6/O0XphCRJkFbabtnGwwmVI8N1l7i5bUa5EtmXHXY1ApfD8Wlsoz/
         cBsHK4WC+N4x9Tb9pclCS7hH0pMwjoz1mc/D5mK5/dffecLpX8dqGWf+aN5P3kzCMlYD
         et4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533929; x=1798138729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=Rxfh2q+Bya/XvbQAJPGF5TDeyquSCWhAl9Ujkk653gjYhud2nDkv8NaA5Y6xUFSMF7
         8RwL/11hxZ4ZTeCIg6Ch9a66Cz3Hc3/ZmAW5K9SzU9MtGuUDQRwJtHB70RL9zA8xCcXT
         AAUyA+PDUa/bgMNt/E8mWSvYBFzg1mpVh5BE8zFpNX7PrEzoqe5A2UXe1gtMblhfuLfi
         uRfJ57hnZM4RTIff07Up/HCVlxV+RAONggU8Fq86JVBvgn3H+SwcoOqXXsrnvU6OLzXF
         AyQYdgGS2MPJjPakVJEwBRILWeelPFlTcyIQw7xZiD5LjDMG1ZXeAdSE8hu/D9VWkod4
         F4oA==
X-Forwarded-Encrypted: i=1; AL+hErEUYJd0sTNq1VTGGg/Xhq67iukEMlHD99PJhQMFOnzaBuDiSBYNRfzagLP3nl+RA2cUwzDgQhhRDOsFgLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjaSRPhP/4uXvf0GW/PzvUOK7qP5IwgiBfpZ+m/qiQAOEm/K79
	aT7mIM5SvzbH5yMJ41t/OGrT/koXdjgHEUBaevQ7YmK2X3VtEaJqFkla
X-Gm-Gg: AZFdTZcPviM0/1UaGjeobBhsC4Z5HUTSr9NVuUBUYZT2IpcZyCTZpZEJjEX7fH5rOSN
	8r+fNIg1vnM1sEE7Uyn0A0hvoj9TZkZOXfLXqu7CRCBQ0MaCezCyG6zts8Ex/6rv9f02mF4nitn
	ckWLEWMzjQFX1JNa5HeSxTRaYhYHFHVhRyfbDL9gm5xJ45YIYyNSJAt3MjMUQkvN1DQco5B4fkq
	+RMWnVw9f2ZqdFClGIrajqvt2B6gabYrakYsp26E+iRPKwE0OzIQmUFmqLCnZ/QFGwaH15nBy1b
	KV696zn40bc4pvG+1ENSIqklE3zeWM4JvSW0tOIa1WdvGv3HTbDONwgG+H6kDa34sN0WaM36J6r
	dncf+DKVZyZ4ITeD+fO0U26ffOsLs+6rFXkhyO2ooPedO10PtHs7jwdy98lvOuHxTwu0fuHatE2
	45OiNxDgPxrfDcCXlX/0HEeWp8Lk6eQNiFi6noKZOxVpYfFiDemHk4q5QLqpE75hxyj77mPE/+P
	cYg9qUXWiDdfeo0JaV+Mh156TRitp97cs/cyG4TLAMZ6b9a/P0KR8uyt5YaBHLHAAfGKcNLgxZa
	LzOLyKGW9i5eyt4dW60f2OfcW2M9IOGQsN0kF6ECtJ0xPTKtsEC3E+/+SYgiL5yeeYbju1yarMR
	G4e4nRygqZ1AJddVkdElxOFcX06vbeXWhvpVFktX6jdO9PdEeeR/ouAE1ZWwCFoYPkPXVKA2i4K
	tWQSCEGjL0JPYXb7ukzpYVn0vvzoZ2n2/X9XLADBMQ6g3x51cwKBYpzBvyQQMiE+ntI/M1usfoB
	Wc=
X-Received: by 2002:a05:6830:b14:b0:864:4a00:97ba with SMTP id 46e09a7af769-866303d5d5bmr2193017a34.2.1797533929004;
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:39 -0700
Subject: [PATCH v15 08/12] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-8-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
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
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

