Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380160;
	b=qdNYa9qYDERqTw4waGu+So8T8zILEri+0gi2kSGp8dcn8EZ8ZpYHqWjGpU5TiMDsjSbu
	 1hmgHcUEJroLmemKzireikdfHd1+HKenEXNBbrvpbNShlumoW4zaENmi28DiH62ZjuY2Y
	 hWIFQnx6yifmwVpoTeyInmNmljdh1j03RiEm2r9EqUvN3tscMIPWPC/3BVQeM/o4n8dhM
	 9TIQlA77oKddk5aXrmZOhWH2E3Fo1RuAMCIFcA828QpE2d78PCh6zW3osGSNNT5AYFfBC
	 /FfvEH6CkACq7tD44MM7f8SNLDs5yVb6eL7AotOju4U2xggSKn7bHc7TH7HGEU2vKEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=hWx+ncw/+slhH7jrH5cY/dN0W4QxcyFJxtGL0pT0Bywy9gH99qdcNWxiZVNSZaQRm+FH
	 +3cZMOMMCwTKx7GG6enEJxdwOeAV9OLRUu19XtGbIwKcXkX4xUisUJXH5PqHuD2QHWCR/
	 Yj+43BeJm6mByIodZpZR9c/1Chr9NAp9INHWsc13AIfXuvw5P4BtNmlahyvA/mWuRhOhf
	 IByBsiA1ILnH2ZrjKpPGRGKwsccGPiy5pBD8kIgMtJyOrOnJM3bVBTrA2BoD8r3wR9wNu
	 yuv0y8t8mhi/BsyolzZ7yhdSgRkfrPrmIim7Tvjtp2V01keJwHX7wri3doImTp6BW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wT4gNFia;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731BB60A261A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731BB60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wT4gNFia
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ad047710aso441252eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380158; x=1796984958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=wT4gNFia4t7PSjLhklQKPf5KCwsBB04k3v1dQFwIyxTFjKyU4rZqHvK5rade81cwU8
         ya+RCl9J1Oejq7ou5sDgg5IAOLdHcrS//VlxVZOsh1lP4w1P7o8RKsePax2hRtPsz5As
         1RM72QBDbIlDuCInvY317YCCqKnbObId6e1VFk77SuVZiNOVgDFd7gd31yPIygyqbQSP
         etAX5ATL80SaAxQOlTqgwmlk/+BysGHDT+Z4qMc5NIjOXQKuxiSc8wMKhu8w2Njl6CeL
         LSRtOA1YzgtyLgQRE/TgCVieg7aHHOPjG8IKsMT844naJkpdR7ZF7lGeP8gtfCSxT0Ce
         hNwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380158; x=1796984958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=eF7hhFREZmy2YkZpetdJA3ish4g4KtiYZieMjIxyDZOB9IkJbM4J0SKTUxp3cFjCIT
         iW5ngmCU0biiCRleJmMrcjGmGj90OFCMHhnISVtZHT4WimxlRPT4WFCZadRXqYKWAfou
         vX6W9r3JoVlWqXphePMWZUAKu/s8j/UQOFB/Cj0Axem6i4uqyhakf3uyGinaOrDPz0Vj
         5NP9J6ZnKMim+/uUcRvtMbMzLwcCKapU8OsooXN6CI6hBrq0lddb//RG9M13PEMpM0bs
         /G1AL9ZXIULhWkl8i191s26fDXjtCp+zmYsTA84gcbGXDQBTudqmtlxizTX85qq+zdsu
         zmsA==
X-Gm-Message-State: APuU4Z8Dl3X2s/e2H113b5P1bkYQ5KNI20AF6F2PmEpFOVbvkTY8mii+
	scG76dsefJ/+NtU8NwK2yAp2MedpMZVZYgEZ0NB0GRq0dZBJFFoCwmwV
X-Gm-Gg: AZFdTZegDNYifcTRmawA/ucRPKkHWLa39MEmO701lskl1gWHWfkZer/vP0DWW6gUMix
	50itajP3pmIctnRH3GuL3NBN/y3vBu5nSPrulfjwDHwZbWSi7nvKybdsGWIukeQwU23Mh//4L4n
	KWJOiuZksUEFSuAtXhMwru9VnAR7WMvDrhzk4TAxh8kxQpCjSIbLa3Urs5Wn2nW6CUXDGvtD0vv
	/0wxgHSBidbDbs6y1Q4LHu3N6IpOfBL14+t/NuL4wiL11Rxasz0yWuBtlpWaJPc1zar1+FlQBkQ
	epht3wGnKDX0/K/n6KXFagV43wCPoouqCnAXQf4YHvXNpeqZ2xyI2msriPV3SZh22UdmJLDIOrh
	zRgmtOuKJsae5ae/hnQkNUrSJCu1BScM19Fd6JFPuox5CquX9blFIAOUGPcHbCFaRXD5w415ZP5
	Mjwf+vw/5FwJh82+IisYH8sEsmEwQ9F5Hv6MEKnrPPI1awwBx7dvYWI6OxjSMRG/WntrPu4O5HF
	eaCoAV4BYRJIy1o7NcfYq8+/THmV0VvHXyQGB96m0HcEzAIOiAss60bH4kT6vUg6t9tpksoaULA
	+2Bnzjd4DK+GLpBDUJuAHYvVRx8xjPHZjH4OCpDVvwnzlKtU61F1jBGT8YnQQay2FZo5gKaadSS
	HbqEZZy22plCOY9f+ZRuzgCCdOIqHJ1rwwHxjrpdtWMrPqAUEUfNOEeCNEwwu5wxTErV2j482If
	i4XCpsd0QgX3/ITRi6pgjAWEApXKyd99fJQN1/MOmmJnYceoN9usk0IQ==
X-Received: by 2002:a05:6820:418d:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71bf22d7e3cmr876868eaf.86.1796380158581;
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:54 -0700
Subject: [PATCH v10 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-9-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

