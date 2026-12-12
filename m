Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080000;
	b=YBhzoqOQIpC8IlS+cp3Fw9/0ZMU9Ei/QH6dStKQ4RwqGCyOa14ouwQxFCrDZ7fueMrDo
	 elfIeh/VrxnU3tFWsugpR1hbMLll6xGQjThpuuauOnZmatPHZona1Wy/1fsXXp1PLshlm
	 c433hCKK8sFPsD2emRbqGWAUAvuc9AMfV1bN3zPLSB95a6ygyHLOc16fNgpq31cJmrHop
	 8rw1k4OY8EH+cy5+1K6hbjI51OMfgupEggkeoG+UM0JlNL+DR9wPYDIiY3EEh2jSDGj5+
	 bV5pCiIxWB3DqQdCflGJvgjO5WruWhSCB2IeAra8IVXGaMdLGa9hN+EDPxdNhhSaaeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
	b=sfilW6lQORr43YMd1E7cgv5DPm7h37cdAjfQexvd77gJAGXi+G0fYixhdyLxImR4Ya2g
	 MIlqulIHNNrPtl47XGuqnfqfotHKjxMBeyZ05UdM5vdUVd18XLplih3o1ybczrRBtthYd
	 FtX9ccZlYnl6QiB/MvVvzhM0AkpoAqLnZJruMIIBHJ9NW4hddZjgYyLNWMzUsPgiTqN1d
	 5n7e72Pf4AVMX7uqkHcUjlpszogIaBlsVSCeW3/gkDryP+Oq2qhDOpMYylG4BkdQwFDCh
	 a/MHr6ZC4GOwhoXACbTkNoMYDw6T0uUlQm1sqiNzyjuDJo9rWI/G1cPp4fB1KAyQmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1me+1Mq;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72C4606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72C4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1me+1Mq
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so704951a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079998; x=1797684798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=X1me+1MqVA1YrIvcWlLRRVr40sw/SnZ5SRvaR+t5T7Sbq9xBoYPiIejMjIurzoug9M
         mCpMG1Kn8VNrg3fHEDuv4n35uWoVMUCqevGIm8EURaqBqpumK+Hdw5S9JbfBJtAsfOm3
         DnsUhj22PawxtLOut5gCn5keWirg0+LTdTllyM71OSOHrgZAyeHeQrr4P+if4zN/ZSXx
         5YqTm5wfC2Lxb5HphNiLdS3erm1t8iRBWg80oS27yxc4d8zm2MdquhTjlWNp9xzNFMRP
         iXSDPGrybMPativurvgC4icpGnRvtcG/rRe4XTkIgLCtSLsH87Mrv+yuVlAXUuLgopTM
         TWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079998; x=1797684798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=j/hRm9L4gGPDut3sVhxPZUMOz1FJbVrcuNBkmI3zljgIofsd0Y4ZH240hhB+jmWo36
         547jdNl+Yoe6YGjSTZCl9bPMUyEWTfKjMJ0ZQMlKnFfIDt3nTcVLty+VHFrWML15Gwfw
         D5esg4uf6uYvYc6T+i1Hkd6SROlz+iaHAHiTi5YOEGGz80JrEzZfa4Bkip4QRsnYbnow
         ai1RrV/QHPcuKrDAx/gpgKLSEW6HpPRM/K1AXmtToe2NGVI0fC9sit6qT70gUUQFv2cN
         Rou5O0pY7K5wZNISDV+u+d7ouI3lm7Kue/foCuH2EQ1s2Tw2FiLuDP28G6Bjgh0NUsUE
         1jFQ==
X-Forwarded-Encrypted: i=1; AL+hErFspA0luG/7xiBxSQQ1n0ksGcZi6gmyJ7mj7lO8q23insYd81Vqo0j29rvMbSBk+NGr1QYwkbSRUidfYME=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGCMlVM2q4N1O2v9qOhuxsfK5EToy5Najaj1a7ImkweTeaWqGg
	3BJBSmq2j3iVaByU76oteQs9dbbdh5QNQ+ADouEkDeP9OkQMlvH4GvD4
X-Gm-Gg: AZFdTZeRJ+3C48WvsMGAIm6CreN56ZjnDkFMXZZR+Kj3+NlfmvAVFnrV8Bz7ZHm1uRp
	p81z4zlkT2xv4jPQ7yXcJPFip/vVPPN80ex+0kQqtcS+T+/vQ+rFx0a0uT6iYFom2/d1wfI5nv0
	NIPeG+gNb7HeYE7fH/LVyRDvV7cs03DSsK5PGk9xjDtI5QrwXGKbZjJch9dzciHUZ8rEryppJkZ
	ybzeJRBJAfv45B7bbero+rVgmOHTPx4W/UHsge0frLkPJpVC7yUJdApU+/rKLojcMvivZJ0jCZR
	KMl9LVGLKwLeesju5djOuBbOSNrwv3QmQ2rlFBys4lh8u6/2So6LFpX6Jn3AdsDKcdzEnOXXzXg
	dHxvH9HwD0uftQVZgdV78zqMbWZjzzJtgC7ZKham3MfuLrH6CjyAFzhbtSacfLEL8+qv6XVxSX2
	sKE6coVSzn/DYkccxUrd6QrN/QtYZpnaFjeVdUKkGLYRqN8XSMvCTSmbsOwhmb33/0W7STY8VLD
	MOy5da3gafC2B3xzVA0o6duqyG75/rCUbskzwNJThjjirHolH66Ghn61ASskYBkzzoy3pfZeq2c
	7aZ6IYbOvDu9Ik/o89ktJF5Yc30=
X-Received: by 2002:a05:6402:c743:b0:6ba:201b:ca31 with SMTP id 4fb4d7f45d1cf-6c368877fe5mr770956a12.6.1797079998184;
        Sat, 12 Dec 2026 04:53:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9de7sm106300a12.4.2026.12.12.04.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:17 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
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
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:09 +0100
Message-ID: <20261212125311.1494299-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..62f0ca8e1775 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,8 +25,11 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
-          - const: brcm,bcm47622
+          - enum:
+              - brcm,bcm6755
+              - brcm,bcm47622
           - const: brcm,bcmbca
 
       - description: BCM4906 based boards
-- 
2.56.1

