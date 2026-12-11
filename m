Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012848;
	b=eXkcpIxkwLTHEcM08iVTGCaItJ/iOK7rLM9i7AQn8Kw/zHWW6l/EwXby3iruSM9uMuqD
	 JPWMS9pd+Ua2mm+sN2pi5cGIMxQdeNZv+QeO+ZZlds+WBQCbnO3n8F+ae7B/HtYEpT7yP
	 RYeNi7WhQ2UeQ0z8OW1IYIT9emYVe7Nh+pP5oB/JK14OlIkZH5z1eCv/YGgnMg4/uaNyX
	 xeKxIUiHG6uKu180EeonS8QUEMdHPy431IqiiS+hhRpWBH1DaWF9IXyx6CKN0wwNZwsNC
	 RP4DcTHiwTru9pUewYbOJmFNxkgbA0LxPp241RRCvrDRPxPYBdvbgPhTY0bLPG+YYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=hmpKXA10jOW24fZ8EmR3TD3Rk6mhjQoaBSu3/3/F1ol52hy8EnkCv7ezF2Q5zHW6+eR3
	 z2OsnhpXmC1wIjq8sUVlz7nwdrQDLghl0usM1s2SNvMkG5NVyr2Ei3yOutoISFtqfZCAI
	 VpeW9H+oZEsggneE8Kf7VEd+dpfm1MGgFhpvmAJ2c9bIe6FlvzWgTAkCVKwzoaA8qsjFB
	 GliDrvHu2Bq15fKEthHE134dlqYTDbv4f74Urq+XyXM1Qm97r3h4PN/MvxvdziQfiatjv
	 soL1pGhmoxOudg8jak8sMbV8BLOkhXplnKxJzvAlN8tEoltB8fJPmsR0nFGgMdGSkYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqwbL2K0;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D184860A2615
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D184860A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqwbL2K0
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-843cf077f10so1387082a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012847; x=1797617647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=AqwbL2K0Ucpg/WV/fORzuu7dioHMns8UVkEq6/o0R9y30rtz9xLf+jOGXSEVAEOtLG
         rwiVUC+IDZvgB39UpwtYBDzWZfSTv4vkVz5v8F8HpA9NFrdCSrY95U1/ebrvc8pwhm0m
         v3QgFPg/Mvm+oiaSQ+t84GHkVp+UjiMvhY34WH472Uy13+3Q1PyH/2bEb+QLjRDp3iWB
         JqQL8wCbW9t2EYbjwq1DT7US4oiym/B1X9fwdGDSwijZeQZEx8HS/fXACoCNsR+6mjbL
         +zzJ4UpldYJwhw45DtvEDwy1TbIO17Plk1uL8ROmlWZDGLwPf1JPX4TLtAwiBsS9DRjk
         zrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012847; x=1797617647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=QZfFhIXFthi4oviqYSzcZmi1OzEe21vF1PB72Dymm5TM4Am1dvY+MHdA1WUVi+h8P1
         UIpwgGL64UzVy7RP5iELT/9YiWm/ATQo+ATSWJtgGbM+1KLJWFazDBsAiH3oN2rPiS69
         R2zz+AjX3YpHcueybsvs38SMj7Jy/SIvOuQlCMQ2G1VlnQPLi6iq4DnZPGHHVgkRpoad
         ZgpW8XFdyTWt24IoqkjFPQeCM3sVVwPg7wlUWWQhBZRkz/M2c7gaOmXZM0+ICVbFDkdH
         xfIXG6h4T0GGRXhByiF9YfqckRNfhf5mdFUUp6qEEBK+WSSrgpk+SCDsmWrSiaP5rhBd
         tzBw==
X-Gm-Message-State: APuU4Z+hlFOJeVuymWb1tG2GUl8nT8xu1E1eP9e8jC477Pa6QR9mxeNn
	jdAdg5TunGX2XgUF0Ly8+cK0L1vL8rknm1KgCqCnE0II/wfCqGj2uY1Z
X-Gm-Gg: AZFdTZenjNnXom18h9wb+tlL1/Gs7T+y4wqzsd2EHQ/+MNfEAC+zYfjXw6gym/AQ6yP
	NnDi2hJoALJr0Rm/82Jj8v+HlqjVdSaiP6yZaDIS3HnXIJTbBlmY2x0n9cigVBphsahdvXHmSYO
	pxOWiyRbBk36nEBwkyDMEYiAbBz7Y2+PeLvc2Lvq3ecMg+8FpDRIBVYcaYeUcHhf8yj/tZwTlUW
	CoLMbWKA4iWnJzTXUQNZDV863qDh9njoMZNfB44hq0qAf8u+HjB2ev8II/0Ju7NgAC79sBlm0sB
	wYLlCS6xO0vVlQsOFTGF04ZpoK3OkArWMoJOUWgDLB6BchmwG8SRVhHqZa+l9Ge7qZ0SiMycdjF
	r8Hueu0i4e0PKFY04GzymU3fTPC0XFFIRLSAl225U1WDv72L7HTAo7XmbbeIg8HHjNY3Xu60uGC
	u+wZyqKdXo/gYUI8hKSD/6jNO1+mMWgUaFeqlKj8SePNt3tftagLLGJGBnqiFu7ytxKz4FPOBRj
	E5U9QX5a6eQUrQIpMZ9911sA9woUPAR9CjSDq0ihSqpm01otaZ0ySTg456lbFqTvGNXkWYmaOVo
	IGq3q7qQKtRxU/72cFBybKuXEm6uC/ZV4QRi+Fdu6VSu1ffoYl4QrYP3JpML3Oayaqj7FJkFWiN
	e3sf+Y43mGH9mIbj6PtABlWEZ4NRAmnxBZpuw+s79FlCzzwkcZIhMD2rO9HGFIQBwsENPXEdr2B
	gMj6GmK6x4gNIXMxI+xmckl7tRHoTe6JWj8niCQZAEnEziwK1Qt5jH7HjfWelY4PwLL9hSW3tLx
	ho=
X-Received: by 2002:a05:6830:3813:b0:863:6af3:7c32 with SMTP id 46e09a7af769-8645bfa8667mr3877034a34.29.1797012846779;
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:58 -0700
Subject: [PATCH v12 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-7-baf5da5c300f@gmail.com>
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

