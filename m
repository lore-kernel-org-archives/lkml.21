Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740318;
	b=YeB4UTyP2qs7ISL7BmerYJo8dJi+2nKlcRQTmbJJqb4yfPa2DMT1HWks8i+JinVz5Xa8
	 JGWAkupEy0sP50VUfOltri04LGnFQs24yXHGIYAmXoO5hrwhW4GAhMdjadr71JDEq/8Lz
	 BDXXpo/t4rhcNYPWhW1JjpXDSLxbktnHtSyqKLbcARQV6wTvxHUxTHJhPWIlg/1ZsDAEb
	 4v7WyyEQDME/o+iUpz4OvAeC8dgAKGUS6pagu0RDdmAw+6dZXPGxbKGU7zzfV/q5fzTOr
	 /W7yg0BZvD68irTtbDQEDh7jZf3/WKpDkblh28QJTkERH6yoQrdyvU082S1tPDsHAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
	b=pHxFvjcWHMjXdlGoPdVAsQCXvU27kUlOXXoNpudv8DOlGkDW11cqEm+X5JLNljUAvIPz
	 FBgv/Oply4JZq182cnsHaK1vtsvAlSC4aJCcc8BI3kezuRnbcxrudRR5t5efIcwJ5QC62
	 2rYcCgZQctc0W/xO4Ct7hfNbRJtgI1CfAiJho5q6ATOo5DmKd70104gjUsUv+UgbcWd37
	 1+/r/K8SzYqJnETV5n5fMj24Gczvtq+fGTis3tQft/e+ubmPhicprkJGJMKIcqAwlpspe
	 dXcOip5MdpllmvTZoaSOI2FFi0rpw0FHqZXoS30kSiD5K5wEj80FMbf1O2cG4yeKzHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuB8c0Iw;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8683606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8683606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuB8c0Iw
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3655849b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740317; x=1797345117; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=cuB8c0Iwzjeh2gY3S+vOKWUResMf272w2OR4M3p4PqYXyn8sLUZxFWAn87gr32P+in
         sCelNwFMXxlemyldYyTDBDiLV1UI5JFbo6QvkuOOn40RJ8uSkwpRJbF1iK/hW3Et9u7p
         cUfLAIR+6SqOU2Kjo4o+/tzJQLmhpXaFI8W350EOVH2HnZ4+lVp3u0OIaUSbzTFjZq6I
         /2LaGLYc1YB0tMtYNAE26GOWAkdNmuvc/0Z95JssRq4J8BlnGyZ1zpp53ye+16lGaxKL
         ea5BApYmBrmVObgwBZaK13xxn37035UKu6BTXXC7t5Nq+hKEXxVHtDFveITjWwnf6Tas
         Bn9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740317; x=1797345117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=APoP+PcsTw76v4kqIaQE8H9sKCeHe9V5EYT5zZ+jkKLwnJxtdpxlxniUiY4ts588CQ
         eBuXVRy67npfkaJ9R+f0OotMll8das4xNr5hEbos0L6NBW0QdndnUazQGBxDE6vppdFW
         qCQGcGahjN+bM9eKQ3B6L1AxZYv3rkii1jUUls/AnRKlaGzOLQdmRZsWTVkHBiu1poex
         Xm0l5CxQrds9YRvaCGnffu1fogRX1ljV3Cq+EOjgj+FvvA93Jw46AMvQ6/k71TXIQpcX
         4K79029T9+UQp2YZ2jXMGX001IYLieWjjWwGnNUiH+6FMXdQ/3CuuDavpBih0SC1YB5Z
         RcKA==
X-Gm-Message-State: AB4q+uFCDWFmgFxYqlimM9Mr8pqGQJEGvgRFLkyrsWBAHpqL/IlP4cxf
	C8CGmdQwzJ4mok3wBl50qds9L4HL0FZdUl0IzoS+Yl55K00hIPKA8j7Y
X-Gm-Gg: AZFdTZdcF++tqCSPtlLz8kip/MRyzdqxO7As6Do758ewDAH42HO8z4PkWyP9QByz+K6
	varePpFpEQdbTccAm8mJ0yU28NTLh+s+iyPdiHhVSNSun6VJ2idz7L64WDY7wra0yLCTM1Kpte3
	Q9QXTcwA2zoCjCBuPOm4YEFR5/TOpYr5P8R2dgXs/GBvSxKifN8aCPW6pWXU0a9mKgliN+yHJvX
	pbQsdR7L4dxMcgv9xrz39fBiM5IBufwOdxj8xWO5KqhdrKs3tP/ah5He06yd9ti+fkSI0LHxTlJ
	bOwXDlBkhvUIiRuUxMMbXuke1d+3FCrsT7G1F19ltHZcgRWyJHG2VDR3ylZztWxeTsWffufNDZv
	zJk0rv9iC3M+dU6A7Bu3+2oSTtIET7Fl3MS196nQqUJ0EOMD1iglYJKoPKcrzvv1wwnXC5YXYDm
	hVxoN7nCWfcBcirsVQPvhMMlvDT+5WhlRA3t7IRvfm0MBZfyPnxQnhAMiugokqqyZDULTtbS1yr
	fPV2CGxZiH1UoE7r1K8GeRqn5UjK52pEUHmwXs0QBS7hRmgtUcYs+ctbqFcK7LpyMCIoU+fRoDZ
	JCnyaIzpz/P7Vs05SqMaZl9uZ4X+lnIYYD/OCBpECLFGqQoHN8h/3oHvcgG33L0oA3/fd+Ki+Mu
	ulNznDHa9gu3douXPllOaZ407/7vROut4
X-Received: by 2002:a17:90b:580c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b5e067ebe3mr11079334a91.36.1796740316812;
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-64-96.dynamic-ip.hinet.net. [1.164.64.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm4752667a91.11.2026.12.08.06.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Date: Tue, 8 Dec 2026 22:31:49 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Stefan Wahren <wahrenst@gmx.net>, 
	Saenz Julienne <nsaenz@kernel.org>, Andrea della Porta <andrea.porta@suse.com>, 
	Phil Elwell <phil@raspberrypi.com>, Jonathan Bell <jonathan@raspberrypi.com>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>
Subject: Re: [PATCH 0/4] Add Raspberry Pi's RP1 ADC
Message-ID: <20261208222326.Gc84b@cchengyang.duckdns.org>
References: <20250925000416.2408457-1-svarbanov@suse.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20250925000416.2408457-1-svarbanov@suse.de>

Hi Stanimir,

On Thu, Sep 25, 2025 at 03:04:12AM +0300, Stanimir Varbanov wrote:
> Hello,
> 
> The following patch-set is adding support for RP1 ADC driver,
> and enable it for RPi5.
> 
> Comments are welcome!
> 
> regards,
> ~Stan

Are you still working on a v2 of this series? If not, would you mind
if I picked it up? I happen to have a RPi 5, and have a v2 that
addresses Guenter's and Conor's comments on v1 and rebases these them,
and I would keep you as the author of the patches.

The v2 also adds a MAINTAINERS entry for the driver and the binding,
with both of us as maintainers. Is that OK with you? If you would
rather not be listed, that's fine too, thanks.

Cheers,
Cheng-Yang
   
> 
> Stanimir Varbanov (4):
>   dt-bindings: Add Raspberry Pi's RP1 ADC
>   hwmon: adc: rp1: Add Raspberry Pi's RP1 ADC driver
>   arm64: dts: rp1: Add Raspberry Pi's RP1 ADC DT node
>   arm64: dts: broadcom: Enable RP1 ADC for RPi5
> 
>  .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  46 +++
>  .../dts/broadcom/bcm2712-rpi-5-b-ovl-rp1.dts  |   8 +
>  .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |   5 +
>  arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   7 +
>  drivers/hwmon/Kconfig                         |  10 +
>  drivers/hwmon/Makefile                        |   1 +
>  drivers/hwmon/rp1-adc.c                       | 301 ++++++++++++++++++
>  7 files changed, 378 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
>  create mode 100644 drivers/hwmon/rp1-adc.c
> 
> -- 
> 2.47.0
> 

