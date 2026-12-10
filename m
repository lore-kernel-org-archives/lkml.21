Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894642;
	b=ICozjxVxErFqNPo0OQeEn0PxP1+lZZDfTZLW63WAzVwaxa1mFgvgLm4EuBidxslSD6QL
	 8i+AF3kzm8PGumUXnRSOm8vZsduLIYKzXpJaT82a7hAX/JsZADg86sXFNf87P8+z80xuB
	 3uLfLz++HMfxn0H/hFatKH/sqRQRAHuchNIVCZfYW7Os5fMDAlFGGNOhpsAZNICFhn7SH
	 1nrJ73AkknG89MicIBawkJLPUnc+M7gMODXZKPkf/+sziy8Tx1NS1scLr51sp2KExLeuj
	 AZHMBcVJYAVwq29figIshvVvZxrTiNdO8Is4tE6GYaUD6tdBhTEunRFcL2ojrK/SA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=UxwprNQsm5sWI221LVu2EpI+ZxdlK/M1J1JzTzM2/zHAXywV3INlnAEiEbVY1n91jKzf
	 8Ni4bPI4n3cJ+u+WTuI5GKFCBa16kHKoe2rbl1YRGisSighYbiPFBLQkXNnn+ZJVp2otp
	 9eREnCWQfztEQbwuJxHvjwrf0s55shNnslPQZEEeXw27dcGZvmvUlpkplf4pJd0QRecwR
	 FyOdTyUOXp0URwBZqlivnfV+9WDALqsmbMkr2tuetg0zQnT6pFh7HVl4ueDug9sAJXMmV
	 QEtR3z3wxq3wpygXAVTqeBW4nxW5GlvLNVQwOYyHXSBvqMgJ6S3xhJBjz0rdTjsqLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoQOuBd;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506BA60A2612
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506BA60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoQOuBd
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86288992de5so493055a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894641; x=1797499441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=LeoQOuBdwC6ksUYnuq7BgWboT3arMJ5cqr3L+tpmYHB1xZyJD8UW9MCwH0085lU/4J
         jSHjV1+V1wBUhrnZVjDl9lEZzx/0Vs1YuLmk1oAZT2upQgB2Ks2hdnZuF22V8koBz+fv
         Sk9JF1/L7+0lOwkGdgWjny/H8MBgx2E7IaaHk2iD9Ip8iDdT4J+DMA+CAQiBv3CP6EK3
         z+7g21d0cHvw+2uMyNolB1CEfrWhAsn6wcafCPrDoLw5qLW5uNEIY2UHiv5A08JQB9k8
         bHNc43GnxJ6p52WPmhozh8iyuJpVQZVa36DgU1KMwyHuk/ls68buj+TN082lB+ZCZmzz
         itcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894641; x=1797499441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=KRRCkvfE+4gZ2wx9H2jxNi0PDKMNdt9azGrdB1J38fvBfOlD2Xv1Nd1x7UlYknTKw3
         Poh+Rsto6q8HxMgohMovspPRWq0bm/shu9aoEeVXeJnlaffhMm4Vw0Cd/W2vHCX+rSps
         e5i57OzKYum30YHLqFzjw4f88P26tt2fGmgwX3xTDFzVjdObxGWCHVigMuMDJP30NDHD
         uAJ6MY2mc8lb/1u60xZTiM41U54Sc+uQLaFR1/Bb8G3Cm+EYWsYrKM5k+GpzC60D8+9g
         gkqbZ+1h1kz7B+s3xrkrX/nu33woFofLzMdcvHd0YXqkG4/8E+js6k4F24dWBFkGus6I
         4vPA==
X-Gm-Message-State: APuU4Z/mUDDF8wEcfKFRGS8Q3+vAGwdmclI7a0KnoC99leNwwQhwmhsy
	/+eZVgK6W3ve81bwy/WkRvEaEcM1HxQgAXLoGDpmjSSWSE2I490DMZ0B
X-Gm-Gg: AZFdTZfDOKPfYNK0Wwo7A41VGmLMDabLXrgOmdOHri8LBC1TyKmtj8kggjwXotQkepK
	uWqQp76OAnArGyeaIk6YGKRoewR2DkZJYWva6dAo30SdwjLoZrohEC7h47MynQ8+2sW7ul8fveR
	1+gccvynuAswbG7pE3il8crI44ReCua9/S8gtNWVEXTGW0H/PRMgQXtXeg1jehq4JEq9qkIwOaO
	T+6ssg6TkYnfzo6Goq1p25M8JV8lsyPRlTa4lao4yuyrsQ0G7vHcaRS+XEP6yLPHMTQ8KsIzQh6
	inxYfDuksVGkwbdMfMvYtxsCrm+rc5BmltxsItxIzkPdo24AtreEJXS3myQclIJgwE77FgGCAXA
	QYLs6tDzllHpXgTJCHbrDxZO8yqyU0f7RQ39zCmg1TGnIErAYl9DhJJsNY/TAzEAA4tP1xuxjwG
	BlIpV0SHU0m0+xbic8E53KjK2z6IyGK+a3h8rYEevmhmZCC64WgKsMRlpwnhSBw8njSHMHHoTRI
	vYDQ0meGMeCWOgJ5tw/AURbtvuOiNw1AoF9fuUoj2LTRPk4HYvqlTUTiInuV3Sxetklyzj9gtXx
	f6C1EbkYONsoQKwHJKdqFjOK2PTfcKrGIByH2ZDTulVx1HNAn9cTyefMWHV2g7ET94WrhWRN/8V
	KzhZ0OlZaO89rCk6qKe4ySvh5tsFGqF7gpsnwEMTYeODz6AsWcHTR0Favdc5MxjqM1+Y/yP5WIa
	64aCn+UHSXcfpjzDZL+lK53pXn59WVUcLfPZy3J6/e8oII+IlJrdHvXYKRde4ArxkL3LF5ztszG
	pA=
X-Received: by 2002:a05:6830:4c0d:b0:864:4c59:b0b0 with SMTP id 46e09a7af769-8644c59b106mr1434596a34.10.1796894641350;
        Thu, 10 Dec 2026 01:24:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:08 -0700
Subject: [PATCH v11 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-9-fe3dc3b3570c@gmail.com>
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

