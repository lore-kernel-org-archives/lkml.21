Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079750;
	b=TDHVZg/ly4n9UBFDRrDXUre2cT/ws5YBJDyX4X78MrMCV89jDTNCL6pL0fF22tiv7wWx
	 McVdbe6aUHUfp3LnjKP4INjQY38iTOfNa0MNen2MEisk1CIi5V0l/WIssmrwcRXm+tRJW
	 Q47JMPG6lw2iHFqKm9XcwcU8DY0JN0BP7LhhW5kA9Nen/vu88PpnIfyvqqavndu5T05NU
	 h0iquc0JIkxcGW+tIYohjuHGpavXI86fUlLgO8GkYapCrQU9yX+bYuU6N3gxeq2Lias10
	 TLzykqq0c/V8RL2PZTNzhFCjfey5apE4HLOLlbdN+XTodC3dfAKTxQFuO9ukesuZKvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
	b=ioRbA9riIfGxArDNy95QxTlldvBN5O4H2UTTeUSXz4FWHznrnP0SEKBvhGI2DHsOjMgw
	 j5eviys6tQyIxAQwLaZcEXdUM9iaShLX/FLhsnd6mDikzu2ZPHC61QYmtWqTbfZx/tASS
	 ElYOb5o8mhfoZBBVpJRWnbLCnTz35hn98CnEdkxtPSQTv9m6o6mJ1IIfkM3HY0a3ScJYf
	 IqiJ2uFFnydh0uoauY9ihhCxchJVxvEA5BW3+isC8/G9jNSSYO/XAJTtrXDRnofYU5Lmn
	 5GDNmQvXUlB5lyPUn+3o4CX240704brU1aXuRB3CXFh7mILyH11FuqKtnKwHJHDiXYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix01oCb+;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E2F606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix01oCb+
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so313386566b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079748; x=1797684548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=ix01oCb+HD2G8NBsUQOw6blg83mprB2fu6X0FP8JXsxzdlA571OT8BKz4nIiwBQlVu
         SrhwyELriciLuTtNDmPy7T29gZqHZ5X5XtDk2Ftfy9vgJaC7apQwW/SiS5nNOt0k98Uy
         HbQBwZtpcbedPbuuIiXy7zH0Nf/LKKu8CtqXyWhucSriJChixRz4LaSM9CI3Xl1ulAWB
         tHJ6DwlKIkUL0aKPLKI30vPCvduI8YnVatcE2oBbnykScW2u4yCb2Loh6cDpTsP8id2Z
         hh3+oUnmQJ22atTJhGEdJN/2E9UZxH4reytIv4vZ//PjsX139sGYz9HXs18v+c+b3ANm
         HJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079748; x=1797684548;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=iF/7VvqgSVgYx22xPV6TFy60Mgq8e0ns32vUl8DyNuNK1JyyrrtDf19q8kPA5o4DMz
         aKNipTVHmPdGuJk34m5hR7CCJQnd6ru6mYU3UgSYoHHP9dkRfmxBlyMACLTd15B6KxxG
         BQUfgqbxKcOOy8E+EY2DblP5BP9V/b5aCwWrRMgPW6OEs8d7kbCPD/vyMg31LiAxV6jd
         iuJ/ZlUA9o1Y0OwLOllqMow1sXdQcx01xsPZVbRWNZP0/Cst/28ULYlzjPtmymTqbLpt
         3vqqG0P3WmiCNjyEuTOW0SYymj96LwLFHQXaxMBwroPPUQ/AJn6YLCi/oiwrfzkDrOHa
         nAWg==
X-Forwarded-Encrypted: i=1; AL+hErFO0f2YUY8GzJkvEyaT4My0w/ICS/XWQseCDCw9oN1V+2QCNrNpzIkLvayB8zz8Eixr7YJsQBMJYrsexJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvc0AKzrXgxpw1okzUPdlL/TlmxrKUOYqh3VbqtR6BQRFw2fHB
	36f+GU4WaJsRw1WvjaUg+zqOPk5B7VA63csLxyDFD/lqBxm/KXV/0lEU
X-Gm-Gg: AZFdTZecEjPkTxb0t/iW5xGZENRbqB9Enc3RK5PHeaRMOVUzBijcUqDffDu/65sPW0O
	vPfbVhYen1WMjGmNj3GByTf8k3D8ZRI71HPdaYeZeb9PM3ulrOgjKgW4XHnm9nkvGfb3EGWnkaC
	G9SJJ1AQwTFKILK5JNa9Bhhkxx7syWe+pIoGY0JvvL1wpMp4f+VvF2lZuWF3iDFXRZpZdfYP0th
	30ScJZ9mnduEt2gb7OhC0ab9tKTHDFGsjosDzi8Az8X9kg7WOYoe0wICLvLZRHwtPHYRavJOUSL
	M12X5vtK1R7na1+moLLEe+VGhtgWnTj5q/s9Ulkc/WKjAio8ka/TCE4U3GQLxtNCNdScPe74H0b
	MWGzd+y132aGuKpsa7Q+I9kGIu0E5m1g4t3YkTklfen7WZlpTUx0eL6X6v3QSqLyItEVAVuiVLi
	8bpDMj/0L/fPL9tBTnHOMo1vF1BYguFfdfkoKahz0uG3786+GCuGXzcil/TXfKUOOv3Ixe7qVHt
	XhIO1qHnhM0lzeWrMfRnBzLdpF+UuA2DlQWEjZHBl/49MYKIkwdtHGeytf386qSL7+ffS0DomfN
	fNxJxC6WG3Fp4BIsFcUQsYI5J9NyfCUFcf7vpBrQ3FbpuD26Qfs7d0RkosB2ivcBQpxDRpR4DQ=
	=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102476566b.21.1797079748357;
        Sat, 12 Dec 2026 04:49:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950074sm189118566b.15.2026.12.12.04.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sat, 12 Dec 2026 13:48:57 +0100
Message-ID: <20261212124900.1492494-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-2-wafgo01@gmail.com> <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

On Thu, Dec 10, 2026 at 09:16:52AM +0100, Krzysztof Kozlowski wrote:
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks! But I will drop this patch in v4: Linus and William said the
watchdog is a separate block at 0x480, so there is no TWD node for
BCM47622 anymore.

Wadim
