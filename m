Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429510;
	b=x+XgMrHtnaLcm5MMiRdfNNxulkSPas9ONVkOTYTW+TFDQ9dM2CQxA5EdqxnvSRfBCalk
	 fAkRrWAQjqp1njE22kINlFlI4Up81haMoH/yzJwptrXBuegso1w3T5AvZAVBgt4fmSeA3
	 HhaCS8M8BvqETyu8mbNSeZHvzM7X9tH4slJ9kVTm+qZR75Sntixycf2WsCoopcewd/UBV
	 54h7OQfQ6IxPR7ncqjIZccr2hjBgzp0MH55YDbYp+wSebBarEY9GmlZjjlgZZpYs24lu6
	 TgvodIy4fR2GQYZyuw35y8YF5ai+vXN+KOQZfVtFrxqKWu3uhYAFdZuI7NE00RznzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
	b=arTzIRkZY2ewK1+Z3bNxVW7nAgbj/Niv9O7V93n5KzKWH8LFXWemafMimDkD+xvub3b3
	 Z0RtHsRLjNgky/zlSNzO+lF1Dj4VDYEYs9AwIUBycWPdBqnxufOjhr+YRBJbnLxUNybZJ
	 Y+7M39ASC5V1c0iIka1qPgGTX/OaOw97vSvEtXdableTRnDM+OeRgfaBS7rPZrBysVGCt
	 H+YHDFeFCdA8b4NlCG9DT6KiO3JR2hjL5yom0ZvVWZ4KwB2yzsvA8WqPNWLhy+5+qZqVs
	 DV0U/IoucW35ZC4sR8qG0X/LZriZN5I21f6YYAdeFplcOBeaiFrOLmycRnfHvjy4U4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5cxhJVq;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09069606A6B6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09069606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5cxhJVq
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so4930919eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429509; x=1798034309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=r5cxhJVqS2nn9dElMyGkF+NdAjd60i72LpDObZP+jx+hqOjbCBLZHuX/WwQC+b+LSi
         j4YZsGcCT8po+5ucXHZieZEwTUUydV2mibSASsDXhLJZzCaLSGy3/TLHGpELlerabn/e
         mbkji/stUXuYM5h6jLW6v0mHvT7k137QiWCF6k4g936xyrj62eEnkLtaMuFMl6KjKL/0
         nYcY+cag6ZqAAeVyBUmd4PSlAeAicjLbSuHNe/CBYJzSu7Fu7qR5EsrzilI2KjpJZRRl
         AG6r5O0azlQ567vlpTMJSK7nz5p0hUVRYC51yWHtyB8NB7uWYQ9cUP0Skga7lZ53g26u
         J+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429509; x=1798034309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=t2ODxLrsIRGHSmNoUVWSgI/TWSXt9CcZBJ8AGYaHutZbaQ4cjlzSs5qyefl9+Spm4Q
         wtLEcIp0mKXOQcNqDJ9dCFoAfkJwx65EKPTPdXV5WRRrSrPNAKdtGrz+d94NveEqMOmh
         7HKs2h1Ts8rknLod/5z5BgTj4Y2foYR+7T9fYl+eIoRXDP1FJvZAQuW+dNdP9uHQOS1s
         +rXeRA+E/4hqtgCvS3Wd84QQs6hYgjcdCAx7Y9/tBe6Lp4J6rEqqKtNRT9OF6P1DQ/x/
         ClC6QXcydHP+HxHEKa35IGzUYzaxZH/SJP0VuB6T4YWVlsTw7ZbA5v5iRmEszekecgOO
         m/HQ==
X-Forwarded-Encrypted: i=1; AL+hErGk5dpMj2ccwEvJRWRQksIlu28eDSR4dAaNPeBgmMxWw4zdeUl4zuSzmE1f/t+VbAkR0o1sH9QV9jf4tCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsdrXWmOQpJGTEyCAn2OWBVJ9KviLmfFT6aOduFZC8lYlkgNSH
	WqAowfI+DLfICX0uFWvb3gW9y3Dl9Jn+HYO1gsJMPaCatgTZtV+tRzHD
X-Gm-Gg: AZFdTZffxBxvsPQnPwPcCchaNSi8dSdXPaD2uU8a3Xg4dmp9iXYefOLu1mhUeOxT1no
	N/QvILoWKOWA8OWxJN2VRQ7vll8sk7S2c6Nv7La1mLn3iraFiciq9Jrgp96vMUNj/HMFECN8X9D
	aHSX1WIJ3rC7uJQrj+VBrGFVWuey++ncLRmZ1fO4fDbzF178s8Q3/iCbjgLROo0VNRCq1W97DWn
	e5/v2dkWoG5uoN8TS54jSw6VIB76JcAN+DtUiwh/DJ+csA9h9TXeexEAJDhJCvlFhhMQ7QsE36p
	Axc0FweMiwoA/zoy3kH7gpzyvpZYbng+CLv2AcNBZK/noK7K262/fleiLKdyIOTCM8f7I76T2md
	DOYBxYqejLjbXyVxOaYbS+rmgZzXXBrQ/95UZ3vFEKIIBYFvqYOnX6xJJ0nyT4ecoiETCxHJJS9
	f7YHh+hZb3XQgvfTcWqbrtUkajT7qkt+E9NMzfI9iLSBXV5G5aFB4f1p2ArEU6CvpzLQSZLZjP6
	k5TchL06hjGVRrX/iVjmMwF4wvAOnj9XYc9BcY0/qD2lWVbszEOdpKgxDAMbBVyA3rpTTHBnsar
	0BI/SXPrqQVOQ/1wWJ5biOjlt/GQZXF3MlxrOvUyvq4CO11yTk+tppFhCOdNb+tNEj0wA6Ut441
	vq/D2ZUNXFrnoOvvAM62q
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a577d22c0mr2823034eec.24.1797429508963;
        Wed, 16 Dec 2026 05:58:28 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:27 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Wed, 16 Dec 2026 13:57:56 +0000
Message-ID: <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 612d21123a..a0bcbad345 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:
-- 
2.47.3

