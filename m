Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431891;
	b=vCQ+eoZcvbtCmjBQ5iNcLJzIbITPHC1zURAcjW8EHilIYGOtFXm2tLo1plF+PPHOA8KM
	 +HFVb0NsU+OduFKLPY8AaJDJ5NpS7PaDSgtKWqlOXa9Ps+arI/vqOP/KjhcRx03K/Kcz9
	 w+/cS9+hqy+4DupjzeZ4oomTGwVvhjV0sdABzvZuvRCPrcOtk0HcvVV0eXVxEnN8CJ+fG
	 as6WCa8T7JQaLlL8oDUM52NMzNcm8mrIyrPkZIGcnoBASiKHHXrbJerdiHjphAZO3cx7v
	 /zN0q2ZRWQOGEey6ffrwtuI9LSjViPIUoMFFGOkXOXVcWZGI1hA1wAA9p5xhCEWcJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
	b=nyz000CaN9M/W27IzTbfJlbtNttyt+N6X4DD4PCRsnvHZ1PRnHlr+6U4SW0/yG38NQJt
	 r0B9N/ikPLczppOeokHyE+LP+4t57vHnkj/z47u9avgcaXcDByihoq2H2S1jBpV49caUG
	 mgLt8pQZwQdseVnVbzuvjMhf1lzgJzVjw8sT4bGagKrO1SuMqWwz1AlwTSrvp9orS6G5M
	 WXTaTrVGvZHo8KGiRnQlMNTlqCQ5OOkRgY4FfTEMoq0F8qOZElKRzMINCktLFYyX1VDcQ
	 3wiHVhoC+XP3qn3o7EGJfy9F0QUU+WXS7OD5J0Msblgb+3Ic8E5bWlMZPSxHo7FDYGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF075606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF075606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10490905e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431889; x=1797036689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=bRPsJPuDy5jVTFJjMp+KNTUsVq5SNe40TTi8e+NOukaRAHGrc/iKW+odskH6Tu27ZB
         6kw6aqY5G3zaZkC4Sd57SIqjN5SQoQWp1MUxtPwWRCGct1W+/4gpnrRBx5b5V64m1RtW
         RQdOZrvS5ipjHBmhHZxqXUvuhOekg/1LA7V94A9VU43vnQ7u2Gu7yXs2xvo1wzuAnAf7
         43ibSe0YIeRaQ563CXNXHw6244BGG+nKXmtQRvQvGAIvzJ4TkvTlOFiINCrZdYpsybjo
         ZOpSId5mqslfGB3zINiMPOazczrASp4yVh2rTD5MYe2n1VD65VxNXALdMg3//4nSuHgA
         ZBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431889; x=1797036689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=f0flO+pK5NIKQqeybTqQaJ+s1wtJabuDmL8/EbprTqUVAgda54jq63dYqLR+VmoTqk
         F4Lh6xC2LkoctLaSeOzzp8rlKQiTxJWDXFB2NiHvafKWZZyBQNKotZ5LfriB3lvQZRDm
         6SFsqgeWDIAlTf7S54BjGsBna4Mktp/bjMfIhb3G/TpT+kTFih9j+4NFFH6p6CyXWpaT
         vzZGtIGarLGEYQxOAGrNmRxMziDrtcaqlsFpQQaJvZY7Go3vx0Ojp3PzTawnJ3JUWqSb
         R8oPh69m04edOyMtR+8sJ91tUAWXYM8KFa8f1mrsBBpLsSnR5Ty4jUsnTA5qpOIGHfG8
         T+dQ==
X-Forwarded-Encrypted: i=1; AL+hErHu9taWOAsQXJEVCG4LhdjH5PzMQDYGzUpZjAHK51atxuCka0bCnPPQTfDvpK5nR4vWQjLxd0tOKYRzoaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TBKcii15gt+v+kXby6OSBUj0cqhvMb/y0lESX9MuDPus6I38W
	9fhcYn40zPqHjxfcnDhGFPoyXN0fUgfKh1a9+FW0ndojnA4aKtJNDHcR
X-Gm-Gg: AZFdTZeMakkgzF0mzCMdnH27X2yO+OcgCN1j7LMPwuc1+BaSt9/pJzF9i29D1VnxPN3
	+26+mlDznjosFhXlVmeCEdB4oPOo0s40jdu9b4Mp39KByMmjv/HkmiNPM4K1ZFI+Px9Mt6aVmNR
	1LaBxLZv8cYON41pG+8B06AbvLEUi7aDXsF9H4kv38CgjmNXCplL8WrA8Zt7cyinZHb+DUA6LJq
	U62121oJUn9iEuWt7pcInpNJ4OU8eVlQtjtml8j+RguyDED+kg2VEIF/+zPYPyv+hB+tm5TuQcV
	Xik9obRItp1Acq5fe1NsemLk+RAUnldUz1MSI8/fNyesmmChuitu/x7AazD3wWijHe6ZUAOxOKp
	szVWspkGJq/VuWU1IPV6lUiHEjrgqytK01liIfwLM2k0a/2/i9tKR5ghkRzuCW6NU2e12P65gNM
	PC5ijF0a/7FdwDmojomtiaj0CdQWWgvBKb94TLaafw8NxeUysMeHUdMXAkpDiXFv6S6g/O7qRJS
	yMSUywZ5+sITaVMinTc9lARkXRNAg/MBSRZ7gH+UWSigwsL5t+zb2E5wy380R/rTVzZyXEKeZXV
	PvlD5xPJ6BT9OFjcLji+nJqx0uOLOST56DSIFVFTB6z0otZ03MhsA98Mq1Q+TER2wCM0HZfLC2H
	zztlu6aOo3aD8azKq05lX5R2GE2Ex3YbHR9Ifzd4hN7EBR4J4ed6iCPcW9i3cdCvd/aAOl1iYGJ
	Oi98k=
X-Received: by 2002:a05:600c:4714:b0:4bb:d8fc:22f9 with SMTP id 5b1f17b1804b1-4bbeb877146mr68792755e9.8.1796431889328;
        Fri, 04 Dec 2026 16:51:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:28 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Sat,  5 Dec 2026 01:51:13 +0100
Message-ID: <20261205005118.884885-2-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Replace awinic,iled-max-microamp with generic led-max-microamp.
awinic,iled-max-microamp is kep as deprecated for existing device trees.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../bindings/leds/backlight/awinic,aw99706.yaml        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
index 60eae50ff742..0690e0e0de65 100644
--- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
@@ -45,12 +45,20 @@ properties:
     enum: [ 1500000, 2000000, 2500000, 3000000 ]
     default: 3000000
 
+  led-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 5000
+    maximum: 50000
+    multipleOf: 500
+    default: 20000
+
   awinic,iled-max-microamp:
     description: Maximum LED current setting in uA.
     minimum: 5000
     maximum: 50000
     multipleOf: 500
     default: 20000
+    deprecated: true
 
   awinic,uvlo-thres-microvolt:
     description: UVLO(Under Voltage Lock Out) in uV.
@@ -93,7 +101,7 @@ examples:
             awinic,sw-freq-hz = <750000>;
             awinic,sw-ilmt-microamp = <3000000>;
             awinic,uvlo-thres-microvolt = <2200000>;
-            awinic,iled-max-microamp = <20000>;
+            led-max-microamp = <20000>;
             awinic,ramp-ctl = <2>;
         };
     };
-- 
2.55.0

