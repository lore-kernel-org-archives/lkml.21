Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619025;
	b=RkgvaLFpTZE3CRe0SoLpl/q/7GX2gM94aamgmwuQsbVAp8hNNalHgpYFf0H9lAZfbCoU
	 zaH1gb+didEeoM2nr2vXpLYxUgqiL8cntWUWtkOg3CB4nlQtcj1Dafx9Ea2nWfMgsPBrs
	 eDlFgDSRcVO/AJ691t1CG1uY90Eh3N8ySgIyQB7og15OokPFDzDDqe5cuBYcghHSWsyaJ
	 Mf9D5oBClq/6TPAiynR5NBPDrxmAOBzpfeQ9s9++ZXEo9C+GnGpPNc/wmc6YF9JuwgCNR
	 y3VuvwuDw58wlHr/5QZdcN9v2T5Y0wcpR4D6HcaocAKozsr7ckorvG2q34sObj08Ycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
	b=EAAPTJEMav56DKzvfVt1Sl/ESjN8RAR+oJB40Lv7z9S0bRp6MAvEneJ8Mo1dTJcCnkWP
	 n8lhaBPRC5mwE6iZHyKVF9a2DbN+nvaCtkgUMwebLTbC/daOGsUpvTJk5afqcIdMDenWy
	 kxl/6e6hRX/zjTS5HAqR7rDNzhLdYUR5eOWOt6zOlcRI2P9/K4dm/58NGYNRCNjB02+ra
	 N0GJRwywGqIoZe/MZX2l6DZOCpe0g+zXwtQ0BhXysJzuuXe3iwTk3J5iVjkBTFcgOKdNr
	 Q3cw6ua0ACyz/ujMILDt+UewYa1W4EtXoiQdbFeZJffftIEn2/Z+952sBSkI6i80zLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5fxLa1+;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36978606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36978606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5fxLa1+
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eff4679153so5954105f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619024; x=1799223824; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=f5fxLa1+Rx8L15zsxdWWCL8Y6tUR5/cc0fzb33pRVbHAwxunHTCuG52xmPTzDCssLH
         qtaHxn+dCbaoKtkUtSkZvPFf2FqACUi+/anpOi6/v6rS5Vk6b8yVzyH4dbPua92maC1u
         9AZfW37O08jTXx8bQpCYyfrXa9PjnFy3KqlaATQsD1snLQ1ebkRu1Hxghk1Gr2DkSypE
         535bPoNNGSvgOMlRK7b92lG2FRE2GeCUT/shLfx7cfBdPiX/FU4XalZEH51Z2a4DnpTQ
         FRdkl4J6OLpkkfW4WCVnwN2NxxctnSokSN4tUxguJRWb0UplaZzZJ9uxjjCfYFy0tToH
         q+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619024; x=1799223824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=S2R6a+62BiGX1KqEcJ0zOz2pgQm0qkK0WRyOzgUF6BNyQXX+zUIIwa+ToUdlSVJWm8
         ebkVZV7WqkpOl+xWopBOvRP7K1Zh7wODsjaYn01h38GI7LXERfqf2UTFhpgGtEC4at9W
         EIIEDOUyrwpHlFKsPc04veLSI7I5+KFDYacpZEBFFWS8HP5h5/Egw7Rlig9nfD22OEVl
         FvKeu/mKB4nboUzEiUUwhFwoMEMDnZlb092WlhgTtEI9mEORppdv0yeixr1B5VYOM1Zp
         pzaaOLAovWnBO1uxvmHmzwL+AcI+foJ1Xcn2SNuZ88TEVpB/yk8NRK+bX0im5X7T7b92
         VHZQ==
X-Forwarded-Encrypted: i=1; AL+hErFiytRYUZaJdTR24onc0w5JRWsSHZFozw/OjfsG8PK2M+x7c+h5eqjSGG1GA9tM/aDb3FHSrDON0nETcxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9OUScjYkVvIDKEZKRWWZm9PeerQg04ivp3KYLE8/Pt8TWnUuK
	UyXXclFp9eSbpmiIJrS+AXNhifCex14TX5DzEi+ayBsny4ia+CjxaPw+
X-Gm-Gg: AZFdTZfl7fKMbu8uTzJDwvU/CkMHkPLAE12VNT27btrR7hObSD0DKOBgRTveBuDWRe5
	fKOsfM4ZOJ7Pq2tR7BIUyMZ9Bs5bHhNe+CUIKW+TvqYr44G6xK57n4Xk6p4vptn4SG3VxoYzScO
	75g03J9HOWTAUrYDMOqYTL7qpj1AyjiZn8hrtFjvTuHmsgGcHXuJgcqfcwRvIKqgJsmDYq8qBWo
	n2t9envkI8WSMSkIWyHzTRd9JfCn1xI11Et/xD5JXBav+OzICcFtsrwQ9G2OL07m+QXpDj4Oloz
	B9AxsbuIp/ibPlRiPp7IUCfUezfRku+8LQhzmp+SjzJJA4Qt9y3ZFES9PdrHfMQrKRzn+rOuuAH
	CNZb0ayNfl+wsaUZOX3kL5VNM0QZC5h6+Y1ljouSLFOLH32Dz8ou752BFh2PI+wpR9wi/3jvmyQ
	MrGHarUzGq4PrezWbzM7BA9Ufgy+xddZYt5I2qWupU9378luzCT/M+raEnhb0okUuFdZ97AkC2v
	V0lvZXLLHcyW7KI+CK3HIb4GHWp/juP626MqjZevFxEoH5EiwgF9ey6hnXlaUPs5f4/DEgQqQih
	MpbbBPHWPnhYlSSLUs09dcl+UzdvGkpT488H7WVp4QpEb+Eq
X-Received: by 2002:a5d:5f88:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4f00e1d6a2emr41811992f8f.51.1798619023603;
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:28 +0100
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: add Magicsee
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
Message-Id: <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":

-- 
2.98.0

