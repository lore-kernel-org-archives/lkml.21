Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855562;
	b=l5zQ+xlVXqgwQXklINGvIx4a4RBijOA26CUb9at3M0HkHtBJUBs793uoxCebOk63s1wv
	 npLZqkJfvjNfH+//VMK9WYHFyP119pMYqS3yoW/0yJs2eaZJfjJQUFPh0Q898NSSEM0Xh
	 MQBNSwm4mTp9TYDIS4pxW7/rAYYultLZ8+2vOcmLisqHO4HOOGdMWWi/tUXikJPY37lyO
	 jv5EmRR8mhtQhXR4iVcc4AVX8cg8kcjkDe++zKQk0u++luAOuigdiul1Itifd5NZT1bwD
	 eWpENu6Mnh0X+OqitUSj1uq7zD82M9kjq8plXDLCbyRQqZLOOeuktLfHGrLMCQCRylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
	b=VZ/AE+OP6m1MTH/LiUHhFLap0TUb6YrQJxiy225L1JzERbfgaNSIH8Jpp++6v7hwdflk
	 h0BYRx0rOpkIbjGW3qz8z2Puo8rfp5NQ6tD3OTyR+Hdehl0C6lQb9cCNVLG5H8QxdRaHM
	 8a53ZIc+nJVjZKPXrIue/hFu5ce+iL5ofJerg0+DJ9gPIII6+qMlLro5aU6egI2UYk1pJ
	 6ZNADswzD5qPXqnyPbsecbRDAhm7QwsXSKZK5JqcZ6oh46Y2PQImtuSWVkfNDLjL0YKN6
	 Q8nR7eAT3Pu7ToPvytrZ2m/d+ep/yfNI038TOjG4UpCIf9ayEElyhNYTNzzxmfdnwgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajMP1d7r;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D78606A331
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D78606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajMP1d7r
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff917a861so12925891fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855560; x=1797460360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=ajMP1d7rWIOk6fhFUb9jGwyyFN96/Ne97y52CLLEez3MHv2g8JkGOYdE028TLhgdJC
         7fwp5MdhWagTlX5T2MwK+/wyMkFEgk5M1OWtrAbINrfEMv/2jbUbb6klePkr2Y8rO5LD
         k9EI9wCc25e+Plal7/VSXezpp6vry764YeiDlWw/xH7rqVJR2gcZJkRAfVyoVcfowogv
         kLeAGf6K3x3tKQL3CqrXG5kaM+kYuhf9At+cHdiGPD+RXHNTzhOlMyu+VaRk4xby+c8W
         DrdmdP55jIPEBTQzObXpbXiNjcXWTXJFV6TIQJpaskeV1WenNpmT2K8Yu5I+93jgD3DE
         mlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=c4l4xsPjD2PbNvxBCrdd9unnv/HFGP+lNXieyFeBGJXHR1fYGlbC2gGPYHGmuZEjhp
         lIRxs5IuVwdHLZ7RwQTOCRFjUrWlvsIp+WY3/aYVXIphRPz+SBwYq5qVHuvfPiOzN3vm
         tfwlVlE4/fq6bZwWFQgrd01pGk566o64+4AotkrzLnofktFrw++kPisakvelGuyInTe+
         H5G75qiUv1BfHM+pm1s8HOdgx7oV8XlGjjdk+tWJuEDMkjhUPY9/2HzWWnAKlDy8j+l6
         5YL7JiqWvTCvofvsNfqE9IYcWX+pFNb+yHV6VAkKBi8EQAayUqk/9oFo+gdT4aRrGoTC
         Xr7Q==
X-Forwarded-Encrypted: i=1; AL+hErFQztRLp4w5lDCWIk+ivo98KR3QzvErLWcWUJR35bO/PBMpq/w0ssfiE2ZCMCVcCs55GVaMogkLoQL3GxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXEKVmPVnpLhgnjnLVCA5hgnyjoM905WL38ycPs7wv6a79DwVt
	b1ugSro9GuCHh2+6I4epZy3SKzMJ0SqnxPdrbbHDrBuARLHK+QN5141OC7JX3aI=
X-Gm-Gg: AZFdTZcuMs+IjZrf0MBnTZkiivFpC2On6MSPnhXsM0y8k1m6njxuQijivc9VXW2nkCj
	c9q0WQS3odCw3M7EgKpmLBkHEmEyxp8F1QEsPTx4iQmDaVgDfUL+OGfgB6l2BgfYAMpBtw6LWeW
	Ogppxrzt17/wzEHfR6RFNLep0n+VeJ0Vd97sFis4EBfaB8MPDNRmomxx6a5c3QNlBqcwtDQfl0v
	B8FtNbbGRF2LiFJBa08JT5r6yI+kVMRP42GepwIVkzynG43qpujaCvJm2Wx73Wd846PWrxgO0tI
	3tS0U85YYkH7ttlRuM8727qQnJbq57bxXhQR7ShSoKWmGpkpMCNw5yiwSawRihsbT4Xvab3Exjz
	S8bI8pLBkmrz6/TnjlfXPm7E2tTEECC9OEYbYpPX2Kdmlaw1xdgUiXJYLmhm7RqHDIE8OtPhQNv
	slPEFWMpObVOqON5m3/b5U8rFVqsS8ecMwoFdjVXVEp/CzDqSULdf5M1kaSTACpQ2rfQ90C56/k
	j6d2MIMRABMS2pZMgqXxn3Gpb9dn3JW7LJC/sT4ifYhW5lpRgeOq8stcabb+y9Hcw4bJPRQhyKs
	/etNaSp9rUGdvMfd7xT+anVkRAkTRyuq
X-Received: by 2002:a05:6512:2353:b0:5bf:e540:85e6 with SMTP id 2adb3069b0e04-5c3b4b5c8d6mr1048552e87.24.1796855559977;
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:38 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:17 +0200
Subject: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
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
Message-Id: <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
PVDD supply is switched by a SoC GPIO, so it has to be powered before
the chip is enabled. Document all of the supplies, so that boards can
describe them and the regulators can be handed to the driver instead
of being kept always on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
index 12baee457..280509dbd 100644
--- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
+++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
@@ -34,6 +34,30 @@ properties:
     description:
       Output GPIO pin used to enter firmware mode and sleep/wakeup control
 
+  avdd-supply:
+    description:
+      Power supply of the AVDD pin
+
+  dvdd-supply:
+    description:
+      Power supply of the DVDD pin
+
+  pllvdd-supply:
+    description:
+      Power supply of the PLLVDD pin
+
+  pvdd-supply:
+    description:
+      Power supply of the PVDD pin
+
+  tvdd-supply:
+    description:
+      Power supply of the TVDD pin
+
+  vbat-supply:
+    description:
+      Power supply of the VBAT pin
+
   s3fwrn5,en-gpios:
     maxItems: 1
     deprecated: true
@@ -84,6 +108,7 @@ examples:
             wake-gpios = <&gpj0 2 GPIO_ACTIVE_HIGH>;
 
             clocks = <&rpmcc 20>;
+            pvdd-supply = <&nfc_pvdd>;
         };
     };
   # UART example on Raspberry Pi

-- 
2.53.0

