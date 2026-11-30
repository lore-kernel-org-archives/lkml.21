Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062770;
	b=YaA78N+Wio86cSK7caw1UT4oxUk8ACxqvNO5ocpXgraLHY3eXJPxhjPf1Zxnzga0xRu5
	 JqpixExx0J2QU6vhqdbgaxnwynOeoPoBoUn/Uwd7fINDr/oqcc/LqEFGC3maC6hFYavYL
	 KB9Hyau6hGM0dIHwVP18wmAhFFZFlzrN3Jt2mAxkuKC+BkMtQM695fHI/i+IwsoMTrIXP
	 xv/HjGHCXxxSr3X8rWza9zj38Y7RHqDBnPzLeYMvncYGnOTcKNSGtXx2F4WmInwSttWSb
	 sluy/scWSysAtIMOCwTPt488IXNEMKNSd0RSyNU8uPKZj8NBPf7NO044Y0YNgDPt3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=STHszbLFjQZjD+WHr+gVHIm6TZI/JiUUAnSu+PJX+Vs=;
	b=eBNXecdJ5XryABQ/tZpoj4ULLxoGgu3NQSAdD28E8pH8Fq5lHR+GLntoUoy/Ns4OWMQf
	 OAQ93HtHeioG7F43OBVpVEfaCayOGSJb/h/1g/p9mV8tOLhMsYqWiRkrDTanJh6f0OH53
	 g6otitiWuESy77OgTpi4fTNKeT3B5YHi1jKf6oPdmVwd/DNLUGcgUuo8MRMQCQ0zWkEfe
	 AVHPZ+iEro/Ojc8R+Eu62Y753GNRnefvOw7YtIsZTyH/hsMZUQy15WkXGQxZ/QaZCdUiX
	 nCTyWrLXqDmlW83l/0Jrc867e5EnAPxKnvMDMklJBcjAOzrKQTao4WvYRqT2SQft9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RQ3LJhNL;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3978A606A339
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3978A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RQ3LJhNL
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7E21F3F68D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062767;
	bh=STHszbLFjQZjD+WHr+gVHIm6TZI/JiUUAnSu+PJX+Vs=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=RQ3LJhNLO/yOy0Dr/cniRVnCZQxDS5l0Cw2UdOkZFzaaPV/YyaZpJrfP30wOlj5vN
	 eOBIeX+0m++6nRBGuQxCec4dOgpTH95NysBnim1vc/8/93HqSQUpQvOubdhk3qGHeR
	 Db9N85+4oVh9KITdMbynkJPNjM9s1k0OIb+UWrP3jtSakSXMv7C/sZNCeKZgiTLnQg
	 z/lBjPCKRDBoXWN4ToF/jOhMP0IU8yTqYm3HxuozA4KaSWZ/EgmqeW1lJPAwQJ35It
	 hRYcOIHP+Kkm5ZM+988L8+Xfx7Bx4puP4tANiWEb0rzXhKWJ7lz17Lr2Al2pqbU1RO
	 D0gKAM9ebxXRLCkfNzoPKJAIE6XklMGsp/NOrxdlDOWgJRYacHI4pd+XAtx4uP4pBc
	 OCH2aGj2xhk2s94rJ8uaeL6h4T+/naNv33tTvYF+TnC4HbRMCbWH5J7VH2BYrIEhS9
	 1DOrYTm3oqelWuFa1FTK4wIWmK6g3rmwy1JUM3kFLRZ6hPKafcdmeYTVbT4Iw3Yunu
	 MiJQ+TzJT1Uln3gCBYQ3HVE2umKDSZNA1r3Dum9WPFlaWEkYWvs9ogaIVTnNWzy/nx
	 luRZLjUAZeXqsuqbfyU5VjyNUwtpGr8nbITN0/COLQNL06M4m4GrCejVi/Gka65ZrY
	 gaah8VAG2xJyXLwkKeLRzclY=
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso6104330f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:19:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062767; x=1796667567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STHszbLFjQZjD+WHr+gVHIm6TZI/JiUUAnSu+PJX+Vs=;
        b=2vxHanV9hx+rRFtHU+evitwfNgD8Kh3HhHX8VElJJFIEx7uNJaJdb7YFXYolEXLPsp
         FcL/dIdA7nCbRs86X8XkQVPbRViEvpTS2Meq3R3jb6fU38Oi0dY+NFPlQVbJRLz1a9Ik
         CgQTgJwY3CFObsfX7J3LESN2iRXG07ppbGf9NaghnJ/SES6zSAsACfyW8SDAfjzor/t6
         upggIfqVld1kV8FHY4dpXo80lURnNnKH1mAeX2lUgtxRDn7Y4erZyaH76JWttGS01yPL
         bZGXXyEH1P/Z92oAscYhz8Z0KUfRNAa1/iYW1Ni0qOk5gcOBrcMBDESlKZGoOKk+dsAR
         HpEA==
X-Forwarded-Encrypted: i=1; AL+hErEgECSZtIPmxJVuZA2894JJ49HiLGe5SFD4BVnGF7FdT6O8/hxjK10U/H20vZ1Lbqeq9SrGgq9QS4hLenk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PqxawFh1RJlwXWzUA9ZS0G7Ga9YyTiL5sG4jkpJOXC3bLDtFy
	a3G6Trj6jF/HXBQH24dBgqPXXT3EyKLI+p9TKKuGZTS16xlTJ8txGCwJfZw7h5SxAc1Sbgvxfb7
	rMDYyQWxo4tUb9zaxc9mchtiUbrzAMVYRgDbJkEVKCWGbsYgTtMgNAPOXKRMLOik5WkW/1V126B
	NHz0KpNIaTw/LF6iPh
X-Gm-Gg: AZFdTZcpTgl6PgWm8MqKUcKwfKUFVH7W4312AQBMtjvm5TfPmRrg0sHyvVQNNvJafoy
	kluNabpKCevh25DAPyVWyOyDPWNbW+B5GArTGYNUeE+oH9tQe5MNOzL8hMl22M6uLnfQUIMzN6g
	9363t5RoQ2uY+XToS6bC8xespjPa+qjhHh+fBXBnC+ykkfJ4b6ECaWbfbcjw7JVPvt+721RxED4
	G6R4JCrDC4q8DwfiF4hRs/LvKZqy5VNTg6RhBf269R+wUWEKJpyXVToXYzQjcNzXIDnuWcCDR4I
	E9owxMqxhsZf8/eKqeZmHPrEX1WmeQgZjvnnSlRUHnilbWtI8jjRDFpgvmkro8FG6H63LHLi1/X
	eYwKT7zsFUWWkyEF8HiypB1B/XHqdPU46KNhg8M/FTMcavVvpMKA+vUskGowOM1D2IEoVn/2bMy
	BcOXVbmZ2+3055Ihrfwdh4+H+9
X-Received: by 2002:a05:6000:4704:b0:4a8:5a5b:3b7d with SMTP id ffacd0b85a97d-4abb5eacf4fmr70140942f8f.56.1796062767087;
        Mon, 30 Nov 2026 10:19:27 -0800 (PST)
X-Received: by 2002:a05:6000:4704:b0:4a8:5a5b:3b7d with SMTP id ffacd0b85a97d-4abb5eacf4fmr70140906f8f.56.1796062766777;
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:12 +0100
Subject: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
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
Message-Id: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1988;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=WI4bK9hSf/5r2v9c5I8vtQQQfcFduQpwCZKPA0updQI=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4pFv4wXXGJTV8b51Sw0k/6l4yyQ09zZTHus
 qYCQbu2zxSJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KQAKCRATSY8DLM/p
 2nIiD/9dwq63YH6INmq3Uju5GGWBGcmvcXQQHHvj0/Hh1+l7etcBJPlyuF6kqOWfGaa+CgZ9quE
 GAiq4nC/Z4afQz0e7oMBmYf936PiZurQZl5a9vZUQR2IXqm1yyVf6sUOcBSg1acwUQSLaEFuCA9
 622fqGNPgea17oh8OkgPN1P8LIA/ibWTXOQTbSvG58Lj3q/mXwPrO6eqCdEe02RS5CjlQ1RChOP
 24/xfKIE+8Bh9kRnEzudpUnjxoTDH6bLEZuiAHKnuKxql1ChpsdFn2eVPRJlS5/aDox4BEXn+YM
 6VMKTQTrtgORgqxzdYqGHc0gRuuFQ8QD0WYD6sEV3MebJZ486x51oTlDyXPSSx2MLgDILvUx4pa
 VbctbFG3S3+/L5ZjGUDarztwtEPw6nxX6mNDjkqY4PZgLPZw6GWKPM0EsBLRtN5z521Apdw4HTE
 6qJVxOMKU8eK7ZEYOdSSM0KC7aQflbqHPmI/AL5JwoLtXMHgFTtIPGec75kXpIFCz+DOfSnZoiO
 SgRrp77lf+oqzXv9xD5LY7pLYokhxPrN3upoecHHJjl12rkJPf0YGr7HhNBw+MdhD+2+PhYxCjP
 t7elqsGqQXL7NGfCS3PAUMTxxQ0GruonAyJMZvjZsiJzwlutqDLZYw5gI7uAzZnqCvK0k1HFYnJ
 n9zHEDttapVcZ2Q==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

Update the compatible and model to include panel type and rename the device
tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
compatible.

No other functional change.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 arch/arm64/boot/dts/qcom/Makefile                                     | 2 +-
 ...ymur-hp-elitebook-x-g2q.dts => glymur-hp-elitebook-x-g2q-oled.dts} | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d0..080c348509408 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -22,7 +22,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-zenbook-a14-ux3407na.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-zenbook-a16-ux3607oa.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-crd.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-elitebook-x-g2q.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-elitebook-x-g2q-oled.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts
similarity index 59%
rename from arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
rename to arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts
index 5a55b64e70948..c770f6354660b 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts
@@ -8,6 +8,6 @@
 #include "x2-hp-elitebook-x-g2q.dtsi"
 
 / {
-	model = "HP EliteBook X G2q 14 AI";
-	compatible = "hp,elitebook-x-g2q", "qcom,glymur";
+	model = "HP EliteBook X G2q 14 AI (Glymur OLED)";
+	compatible = "hp,glymur-elitebook-x-g2q-oled", "hp,elitebook-x-g2q", "qcom,glymur";
 };

-- 
2.55.0

