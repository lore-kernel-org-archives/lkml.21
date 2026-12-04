Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397063;
	b=FPRV65nDDpKRluUYube6oOvlAas0Z17Ku5rk/4VaCXiyqscrwBc146ApJUtV5KIteLIr
	 mWDkMJdKYmDmcqd3AR39CKBT2BJs6kXO1AajDOIbHoIRV3CAaWA8QVc7N23kFQr/vaSZt
	 AN7z4nBXMqRrePNIXMJfpENxGUajEAraoYO3PNYDYyOUpaMLJ2KhdqI2HRdYsWfb74Y+S
	 jIXxUkpqm5KkK+/XZyqmH0w3yU3tK/BjBGTlpIJwupHjQ4Sv05UwVDuS5I5sv7IjrrdrK
	 Mro9uFUaBOSRRepF5QGSrlLtX2e0Is4G7718sopLFD1PTW4jBVE2x/n3IpnZaD3249w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
	b=1eBIbp+K90mFrSCOiD0dydtNhOZiaePUijgCuaKYc5TzI0NMkcRMezQ1R5hnXthvUuFG
	 zcAQUQL4F1TVZykMwygfGp+4nYRePZRpfaqGdq7gvZl6RRAXfgFqqsQxeOPhA4JriHNLt
	 ipj7cDktWcD4EK5rJOT0jGPr9qzmImYKIPfd7fj2h6uk105QyeB9qEVUJmh0MdIgcFZXS
	 bvIET4nPruzTgPu9rt+S91wK1Bk+K0Yf2wqeYf1nK2bLT8qQCmaYsghhjoIiIJBOGswpx
	 29OvbTJ6M2+xMKwWROGIpJbBTq7z9TP1ap0vQDvk2wcPk4sLXO+VKKiGH46S+PB0Lzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKu2Z2M7;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DE9606A689
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DE9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKu2Z2M7
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c525b413cceso181541666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397062; x=1797001862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=dKu2Z2M7WTxw+Y/3B0uJE4rivavthDLVb8jiW5+y6OOeVDmoNnLpaf/HMUbzJUGVXW
         eBAZvVtyPQMr03nKzbPZggSclqdA7Z9ToetABI/gioxk8GRwpdvPtLH8ltQkxJv0ue6e
         Q3LGliH/K2KvFb9lNfSMWP/GTreYCysNxvK5SfKgDia7wqXTJag7MoiniiWvc7a+tFbp
         jZ5x+OR40WOulDTmYOtX6Efw5GuwFH4SvtnVuNdqh8VPPXDLJcpwEbw8pScvleV00MY2
         K9iNtdORNwFSzz+wJwTizF6JSIWX5Lnm32OVK7KTQFSBFQ8hlbciDN0+9oFZ9HqQG8WV
         ZBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397062; x=1797001862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=TyuemBAxK0mGQthMB3hwHi9P3JRycKD43JL8K05PecKkKFicq66kn5bahFYxWfdebj
         fzQ65cTZaRamkin5QMgTxRefdQkk6CR4kSRMtZ+tLyDq2GNgOGvugQ6bX32IYpAERIQn
         +SiOwPH/muvg6eTBGlEHDs0To1T1nBRsJHaXIUxJrYMlWnVPqWiWEUM1xkUweZvRh+wS
         Y980+xMvV2ZoDNmidNrHv6f/0dZYIGUbHDYAo5CHDJ1AyFbVcKS7XfMRoLOira23O6u/
         1zZwvU8xXHAoVqZhhWxl5YkPrym2N+OhWb4U3W93/b32Op6ASprXCcrfDqoxWWRW7o8t
         Oy8Q==
X-Forwarded-Encrypted: i=1; AL+hErF7kH/Nyg1Gepv82a/Gi4lY9eyRQHuOJ3VX2e58jEpHfKvfx2brTQQmE0432ae0ziuc8pbT4iZlwiLjqY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a1AYUPdvVQT6V17m3wBBKyQCPkNArUiTnQgTOEMiUG4y2+l/5
	6jaRc72leGr/UFWINkkCxIpZV2H1yON8kfwKo3WejtD2MK7KfcORZDj3
X-Gm-Gg: AZFdTZfZsHCCqoP9bbY7ZKmBBCy9uXBfXkbKITL6FR8/XJBnCzk6G73xu5fTRlX/fkt
	P/Gt/XjerlMN+FeY/CxwUBrvNrP6FMK5EYZfQrPbJK0I0uj98rSS1ba1RImjgGgxDSRsIH5DkGa
	rgvXnaTuWlYDQQu+Px3GQ5aLGHc0E/zRtCUl14iKjL8xZko+xa6hepRUYLacuSGz6ezK6GjpaK3
	R9vax3WgLyjFOuHlPlnL/b2190aK8MOTHClSzxFB+rPoQKBfipJTyxYm5WO5NktxFaCC7B+FRk9
	k1rO3DjfqySsB1qwfyvpbBdgWQg158YzKeVaMHRWEiJslVVZ+WAbc3XO2k2+4A9ao6MWY0Aaonj
	B0bSNtiQTd5cgLOv+lIE6Dl96b/kHTCbFOtR0z9PrZuJxTGd8jyhRSMgMd+RHNyUn0aRW9hELAz
	sADs29o2HovTUDOwWcY4w1MgtPuBKICjSIXT9Mkf/JVEfRhOYh7p74ruevmwXE0/YaUHVGVeCMi
	cIrPMTMM+JB9hIZQ8nTTNrWhlcf9SKroOaAvE3KJMdfuiHQNB0vmV/h92yNzkq8qo/B9wKY0Kzi
	3bxUYtKF2Br5XEPFGufkcClaD82I
X-Received: by 2002:a17:907:73c2:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c526200212emr173743566b.3.1796397061803;
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm128070866b.50.2026.12.04.07.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 3/6] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Fri,  4 Dec 2026 16:10:49 +0100
Message-ID: <20261204151052.393800-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b..217f621fa 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -20,6 +20,7 @@ properties:
     items:
       - enum:
           - brcm,bcm4908-twd
+          - brcm,bcm47622-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
       - const: syscon
-- 
2.56.1

