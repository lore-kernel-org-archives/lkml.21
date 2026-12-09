Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843938;
	b=p1Vg04goqXWQ6HJyNx57swEU5nykRHystKHh3QRR33BWWUCGfZpvVs9M3eBQUm/WzdB1
	 qKQVSOX0WjXAzrgdaKeUhxX9TqBftgdxHo+TdfvYojem7TXcRyBZLipA0l2IGJjJ0Kci6
	 r9sDuMEufq+teNYz33Da3beSHZriN+8qw54cSiL3Tyd3G4ulH4naKrHCmwm7xVFrmPYgP
	 A+LQtjB6+Xgs3QWfJoTtarnBg1IDpWcB0medjmsBttTry7oNwZealQ9xxugf3S1jqydQc
	 Qzv0Zp51IXIniLI2BNXAGMh/u/qygeoO0ZtdFwQIyLojHTQFcmUSvk69nYCYcOfcHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
	b=zba+CBgB+02DecgnoysuG7QCgX8M03+++U0E3EWfgdnh4zwTdWrLJMA+brXpo2/LyZxp
	 yix9rbfORk/n7ed6xWybPMME3cpl/GNWoX1gYejtaBWwiqCyAad4No+DLbJB3t+X2MK57
	 Imom914iuZr12E0zM3r+xhPz55Yc6sKNDHaXdnGY6WLll9TGdVE5wtV6PMwmazzWS6oPi
	 yShGoyxKTrXyq/3vOZBAB2dkcg9eYLAjoV4MMGdqFOJTIQinN6CxVL3+vab5htfeb9m3d
	 ehld7WeSv3ZEFcDUd4KFfHoteQb3GWQdI8sgTZRqq9YXHIOkWuZQOi4NhRqtunNgZbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpsfz07v;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B37C606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B37C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpsfz07v
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so13317671fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843936; x=1797448736; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=Rpsfz07vRuhoGvhvst+KJnc9Ly4wsxRn1YwKZtY5n3QufgrJaxgk+mS+Hbb01VuJg6
         oUE7X78wwJ8rPNLR6uWsBaob9McHx7OwOzubT3TSGh20gwsqxr3c9QLOhfVcZnxKRkG8
         K+JlbDDk+yCAYto0nhWe9lF9Wb2FzLKd7yoWrn6Wz0pjA6TRPF0DoL+yWN6yLE4QG8QB
         b5wTP9qmqdDhuNfRc5e9PnYdIaxEAirltqbE9RRWC6kTBy1ZwYZ8O1CS8ocLNY9ZPkzy
         Yzgmvevva4Gy9wFIaUn5e7ZYzIof+Ju8GzMN7yuTrev9KmoJ+Dy9W1lJN/b9vIwtXfEA
         EssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843936; x=1797448736;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=kRFp1f7aZ1KbrG/cDY4k/e9oesExqw0sIl6moLGD3NPkgCBMGCMtk7pQO3xxNr5JXI
         7D7Cl0EX6htPiekn6gxpzSqRNI+MqChnknAVUwHQGM7iFWeVXhQdjh+/OMail36AdRyV
         JonYAX1tFoSjYlqkjPJ7bK7F9brHZ+MWQTtATRp459MqDsHidRVI1a1AdXcJ4fx6tKL6
         YJMebPqTW8xxAmBQzWQU8c+YiaZqGMMWlZeAOuM2Za+50apghWd7HwP5cDRI0Siv3g25
         G7cHo/iH8eQgcbmHczr3BGzYyvZ/MAhMYjyTFJwpAv5HDSAB0Zp//JjgBghmALHkqvln
         njRA==
X-Forwarded-Encrypted: i=1; AL+hErHo5T3GxV0wRdzOaHuIYWcGNOjLRayBM8mE1cFmrL2lEw7uwlaZkmmiYuI0Z4KI+F03IE2vAn2r/X5ltAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIfNT78tne5NskPtTPO3Qcj3FfoyXbQc0SAV3u7HJsx8YsATnW
	siQks1JDS4tqJie99RMkecSiK2f7NICOjtPoR4TT4J/S6qexKnc7N2AC
X-Gm-Gg: AZFdTZfSN4Veql4Mumy9in78h8Zcun/CbsGmoMxVJpoh9BQVrW1PFgU59v522lg0LNz
	/zHyTsqwOaTWZHScyx7DjVax1Zwn18vJsxlTL3T2n+wN+qmQDly2n3Uozg7B8813Hn/eBPM50nB
	X8Up1ts5KKwhjeBD/+XgkI2czyxDfhrtf3SQVRA95/b0z4edRd4dOGkaH3H6jyC7rZxNJkayJ4c
	ypIHo4tQav6V3BCDp94sRxClPhjLIo1Jgr4rLhIIEGQLs6HZMACoIUWWDC9Lamxoj3XoE8WQGx1
	iU6PSk4V2tjS/mdyakTbil+xqwojUffG+FSRZxxMbPw+7ANoV+FbB4xHesv2kOAQZAvlpstzn0i
	D4iDMYtcqLLmNgmc2Q8Wob5P5/Mu8kfOOMJh4Wrgz3RjN8EN0GKnRQXl1c4JwnzLB1LP0/SErWl
	pDKMkQhWfimx4EV5rg138YpmNEo6C2veDHZDQVBlq318PiYVOvG0RD5jWkChvocAU3Fe3Fd5K/r
	MTwambm2dX9qiK/dFjkS38NKvAEnX06sCh4yzZY1D7LSd0lZkoVh2oZ7ZEMrGsotJx17vdsVrwy
	yarOeOnWrFgVGzHkKdHRSkQsWFRwSaZNd7jXvzRzCKhxNf95JBJYl205
X-Received: by 2002:a05:6512:31ce:b0:5c3:a6fa:4f27 with SMTP id 2adb3069b0e04-5c3b49f4f60mr965517e87.8.1796843935752;
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c8desm6093041fa.10.2026.12.09.11.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v10 10/10] MAINTAINERS: Add entry for Cortina Systems CS75xx
Message-ID: <20261209-cs75xx-platform-v10-10-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add an entry covering the Cortina Systems CS75xx platform code, device
trees, bindings and UART driver.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..83d0a528d425 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,17 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS75XX ARM ARCHITECTURE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/cortina.yaml
+F:	Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
+F:	arch/arm/boot/dts/cortina/
+F:	arch/arm/include/debug/cs75xx.S
+F:	arch/arm/mach-goldengate/
+F:	drivers/tty/serial/cortina-uart.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>
