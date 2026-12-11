Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012850;
	b=kaglWKQlD5nOysErifGJJcbFazIQB9FFm/2rH2xHM74DUHG4pTlKQ73HpRCFG2SHT4jC
	 J2aNjXI8TOztR1KODC2fwcf/Jxc6ejpNeMeX6RVtMTQdj+Gf5bKIL78jgrQKK0VB1uaMe
	 2YyeCt6GbNj4FQmWzDjs5ZvCRH+a9g/8e6p1YqUTnNTNmch+mRzv8363ib47LkqF2/uMB
	 H7aurJvvGYGRHHdMYPkJV3UIfrosXBzAaTRzfjYJPnPFfaSWBfteyMwgYOVn8DSBd4JB2
	 SVYzxurRsI085Gyh4VTiIaAEkHTQY+hyAOH5D1u0hHfXZjlYgdczruxtrv35iQNjvxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=CZjajTRHi+PB4K/u9SNus4W88NCRjsCkQHhdYjOOlCMTr0Y17FCcTgPTEKyy/nfdKib8
	 nm8N4ZO8CnReMh5dKMGnMyCVrzKXwHvJOPluoDono8jshottp5UT0oEDauJ6CwvvFV+wO
	 QBwDetRXIWZ7J2DMCjr0KvlsQAs2zGuHTicVDpRCEY/OL/ackMRVCMc7/XNOHUy55V8zX
	 2EACo8s9ykSqn3seoJamz6PdfRIIOsTIFffHBRCP45RmynOi2190m/YSuheKouGtp/CMN
	 83iCLLMo0wqMluRAI8L6V4r+HFszYJ8oyBxqlws4bAXItSx4ZE0aSTTTRZnOVtamaQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqLN7HdH;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EAD60A263B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EAD60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqLN7HdH
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71bb0f27587so746914eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=eqLN7HdHJmlV7HaNUj0pf/xVAB81U9P4gS09Mn+ZGdxIa1DEX3g1FQG4e2wiTvxi1v
         NEEvDfloXwftxM8XKYT2zwYU6BP64oZpRCdczF9ToPwZYqd31Y3hdsIM+QTJv6CnLCTC
         dQPabPJmatJ/WKbTVD/F9xxu0hDvsVfQQS/r+Mglk3ItRBtMtOybFnYb4fySj6YRE7hL
         G0ONczaYl1YeSNauieVWcikWEaczOBh4Pz2cYv6tlc+CRLEfDL3jbEA1tql8MLJHOK9f
         bir1hoos6NIp8k1vAq+5dAP5/OuwANJimkjHMO+TZ1lgKWNYTDXemywdGPoroYIEqOUM
         ukJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=QJQFJdeYZbRpQGmauZkjhJOWljpkNCnjyrG05NB59W8YJS//Q32HWIdj65K/1SNvbh
         SLyxYfN6l0sZ0yQl7pVLtiCNdTISUPTofkxfeYH9+bJ+oXht5A54kVphGTyXWXgot/c+
         apHgwbZju0Bhoir+S97Iar5NDHGY18hE4HvSuwXWECjPndZ5EFhIdSBiduHR4uZVz4Os
         zSFAvaZNp3OJp5Szg7DwNClZHvayeTDjrsJDJe9xE76I4JJ6goHyecimHCNtvt6M8uIr
         aP4L6IQLCDQ/J/IWLIQoPVZ8hKXB9m/pL/ZPVHldoqhxrA687hWOfWULGvlGtUtPuhA4
         0/+w==
X-Gm-Message-State: APuU4Z8G874zN4U1gkJ19UEEQkVvtNui6hZ1UUU6WW43ePkYT19f5Z1t
	LZnaRpG3RxOTfuerei0Jp/LtL51NckGd4ib7wgq7r5aGu+6atLPZjMXG
X-Gm-Gg: AZFdTZdSFey9lKVY18brxP78qCO/Dh6VJJlwPsYqvEOq0/QBORNT9AL4xRxIJoiQRqp
	ltFg0ZP0ASwSiX0Iu+vDv+nGh7+t+7JJVudvMxPvI0tmkTcoiCXnBxN9sNxDJnJ9D8Q3huoEtq8
	MDoSn5Drux0w9nfEpUyrApPMAybOUPwta4wA8WXgrGICvCfgpNTA29a9MmKBdvVSKNdecY2cxvK
	D/3sZCgd0HV4NQscqadI67GH+WmCCVW07Cvt8TZs6LidYEXiyGINazl9fwcMUbA9ljcAR1UKZBz
	lg0Z7ZzkwtiCSlW6bJmQRStOXuR+l8JMx1sms5OrGKmo/pb3dCcThX1IAq3YbjWgjAkJ/cKmuXX
	vnI3diAvsW+m5Aow1J4Uku5J4eG+DQOxZBcYnJGxXDdDr1pcShM6+vXlbGnd2ChGm6H7LenHPBT
	sWLOOVq9Jij9Qlnpjd4hOqkBlfOn2k5pA7dRTzVz6BdIYM7GqzWMynd2uM9hjPOEdBv9MZpyt3k
	QjYoRmECiVrpyHrHToHj1cnUAad4ogEsP+fClcQNHlBj6xt7Qc4/3wARfnx8H/N3tpUANFQe6CS
	syVZ6USIF2mDYhiaGS7S7LvJXzN+zPCofy6YQ3/BdU+63HRRHoWuo0ig88ulrhwNSFTCY8gzuFX
	OMbCG0KF/RbVoG6I3JKlnt7sQOgeN5jy+5fbXnfC/yQWMBM1+FraAWkn6EEkK1t9DRzJxCm418r
	hFJwenuYBsN8pHrc0WEhimBjASUq9dPTxE6+rBbcEN/l6dWn/FTOmfsV8od5JSPTWFk/cX6o20N
	1I=
X-Received: by 2002:a05:6820:c7d1:b0:71a:ef28:c18a with SMTP id 006d021491bc7-71c58b81b44mr590726eaf.52.1797012848594;
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:00 -0700
Subject: [PATCH v12 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-9-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

