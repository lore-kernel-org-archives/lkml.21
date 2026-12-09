Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851040;
	b=CSeqgA/ZVe8hBRd9wv0XciqAQumTkGsl+YkWkcbN9SGTikon3+26xCzb5FJNokBH41/W
	 x434AkJ6VdM5LkQ9l8GtZj19NANl3NnUAp1eKrt+UuoHP1W5n7lQsczo/a6b56AnGOHBh
	 7YR7a8yvQ4OljrlCHIOJMqPeP27z/d/dg7Xh46Wvd6Re/5xLYCpY1NMOZQ4k9UJIexQ7a
	 eo8kVm5Yr24Mn6xCxqT6SV44I75mVBsBQnN++c7192d5buqFhUukNVqf/WUtw9F6iG1+j
	 fBcRhZbcji6p8I/hZnjzj1aPGopDWrciZE5kfIygsB4wdxdf4W0/KLItklQtjRGcFbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
	b=PCKLtMVycsJ+vNPg00592JRmOJ71yzCzCX0YxfEEcfY8LF9Avx1PlPU78zYQGXAhfV+J
	 mgwF09fXc+ogWMx0+g3rkFOglAFd5tgMJePkps+5r11ja3XCfmG3wnI6K0mEt9Am3RuLY
	 lJ6CBtC58RM8zsXCKuOpe+HGgBMzLHIK3+lQSbn6DYLo6usjVZUdlNFicOge0TcqNzOQC
	 1eZNooykefRHHd622Kmw0wNNA1IbS78y6b17rgYYGncHZ9z980IF6dDTO3d6STeC/zgf1
	 m6QD9F5E0pd6hgFJTjrFM9nHVlBhBq4TZRpK6YmZi/iSVPGXv8bBglVZWZK0aa8IU5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TQZWxCv/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75190606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75190606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQZWxCv/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33c10faf6easo213439eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851040; x=1797455840; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=TQZWxCv/KRGzcGJgwdyMPj89+/99wd4fZovg6MCYK4cMzaB32sm9+P7rCc7lKiS+NR
         9ERBHG/1jCyaBj4FeyHpm+wHGaMkyNrQAA1osb/bsDtseFtoVqSQgzrB99Fte5u29zlJ
         ZNhOFRJ1hD6tsZ6DgppEUQP3P6z/k4bHmv5boVrqOC01EXIGEsTtGhyFJRFWrA0Evnsa
         PqeLIrB2ZuVI1eD0ZZQPJ1nLSxZZbM3gsC3f4mhazkKcB/rm16ssDSYz0YEf2/f/FWMn
         gZmshRoDJ9GGfTB7jAFxz96aDn72KBeEXReXmwpYik3m+ATRXaN5RX/X8FuZh0afupBp
         CtLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851040; x=1797455840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=KE8W7SiaFr9nK1NwtrglxQWSvRCSjUe8NH8UDRzzw5KBDH/TufKk66mNKRvfxmEnnk
         BUsvML8giH2r6znnMm0NF1S0CStLr6oEZKUyImeUkgQY26qTwrokUclhWjBdgc2UpxY1
         DJ3pMH7ktdkNyb4EkUmwd6/1gwzDD2f3uAe4gv0e11T29itV08Uz7+ZPjU29RH0ZkCpn
         SPT5eJxhwhop4IwX5VJ8sV9tZ/YdFcT5DpEI4hZmzKLaJjcX5YJTtHZFin5ChV7xH0KL
         Z9Dbd+7GjZXp9W/QBwbhjpTm+LX5pS4r5+XI9crfRfGTq7+hQh200BVWhuIfcUeING5z
         w8tA==
X-Forwarded-Encrypted: i=1; AL+hErH+teHr3Ul1AyNSoUfhiXg2sZRQPoCHkTCu957vhA2l1rAs4KLsfuSbq4TaKzCmjx1uiyWaHwlPjkwAvWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9OHY4u3VCStkI1/+3QhAVKiw5Ydq6YKly9KFMH/cnTU2qKP0R
	ve4rhTbKWHnVpMdIUsRDTFIUBETXDTKdDSb9okX9+BhT+HtkIR9yzUiQ
X-Gm-Gg: AZFdTZe3LW+gZr0yfWc/KvrLV8/9SOy6Zvesa2Hse/oHgIsNxVS3TiG+GdDEVOxeIRq
	waw96Fh+BMsTX6GOHSnNBSaOpVSdxzA3K9MlPg6ZxQj+wq1k2heJIkzDRUggRxsitfTxyS3fSIC
	FGxcNdFt21i+ZGuYUNpB7rucAs4Z6Nv0YjF3auUgdmkHnZjR12vAkvGfPgiYOLTvZIJC4yHwQ05
	ZUBO7TJmup0niOL05lEzedUVFMOQLKxVYZhe0CTNkyZFyu6/A7JBbkZYij32m5WLkqFz/SiscmZ
	0Do38+Ek06OKpkZ0XRFf2KmJJQNnIZm2GQ1eomrw1ULSqNHnd1G2vCoa1kXyQ92/TtmvHSuqedS
	+i4V+5i0Q2vzd5rxGNliJqsUJcB5dk32PMAg9B2WYcCB7keXQWwYkHd726CoYPwIPQYIIvhHEXb
	OF3+HAuj88T2B8bc3YXyziozojtvEbLaBwPEBW50cydfhfcW6ZHpyCXX4cUexFOPwRyhweCLCEW
	59JO7ja5/3wj5cFY/+P487t3cDRnvGvnOhiQR8ykOEVdw5lhau75ej9V7BENjt5aMPt6O/uq6Ac
	VLc3g3UJzQ/kPnbz+EmnbBKpzfWsMh5f8elW32ixCQ==
X-Received: by 2002:a05:7301:c00f:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389c3b9d136mr3728852eec.2.1796851039632;
        Wed, 09 Dec 2026 13:17:19 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:19 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:14 +0530
Subject: [PATCH v2 7/8] ARM: dts: ti: omap: omap4-panda-es: drop redundant
 fallback compatibles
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
Message-Id: <20261210-ti-omap-dts-fix-v2-7-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=897;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=SmNs409/H7+v1efIkeAHUNJ+HwrPcpf9Bgf7WKxy1H4=;
 b=fh/e53DhUrwqcoXXmxS9rw0Vh+m8pdV8l35g+al7ZGp318ANlF9yFP1gkqBYnk6juwCm5b6Wn
 p24uoAyD9KTCAOeJ1ZpIuU6FU/oK9DnWuucc6VOszqikkAbeZjHNhYz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

PandaBoard-ES uses the OMAP4460 SoC rather than OMAP4430, and no driver
matches "ti,omap4-panda". Drop both redundant strings to match omap.yaml
binding.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
index 70c609811d119..2c7de0bb02d55 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "TI OMAP4 PandaBoard-ES";
-	compatible = "ti,omap4-panda-es", "ti,omap4-panda", "ti,omap4460", "ti,omap4430", "ti,omap4";
+	compatible = "ti,omap4-panda-es", "ti,omap4460", "ti,omap4";
 };
 
 /* Audio routing is different between PandaBoard4430 and PandaBoardES */

-- 
2.56.1

