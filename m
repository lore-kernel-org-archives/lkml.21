Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619092;
	b=zWAUgGsVffUOJFUWaxZraNr0sL9rYK8GFj9QosyFGRcg38D+H++BKc6qsFRho3VSrM+f
	 CnH+H52yHwn9P1Cl+MItfc8b9Ajb0bEGYh52r7/xpzOmHnqEcRXSjBDQsRwfqrz1b4TyS
	 /624HZySwla+ApVSsw8evKFDUfu1wXvaPjwZegowKmFHbh0zgrJnMl6jbq/MwLFWqAPvc
	 5DStR42Us8aW2k1MH3RRpiUERmzGUnt57sW5I+IcTAYSupLPvLisJu5sQn2FkVntTMD5v
	 FGvrb62mI1APipoXQVniF/sKcpI8lcvqln5+ckQ3YAwac2n+xuhuZSoYij2JXFDcy5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
	b=FXTLap6l4tM2z89qauJkhSRsftV9ldLYu8CQueeSCLz2sXk7p50YjnDQqkRr1hnWQf3p
	 792ab5t9lFmjbpBmmDISRAIfgZ/T/pkIW9ZEN3bXSQXR+6sPGOM6VHjv68M5UXc44ZUCn
	 rOkFjBESysEFfLYQaLHrDAJ1nWwXyIn3xe+WwCQjgbsOtmd7uPY4nrWS+JWJ47PcZwJN/
	 NUgK6VKdYs3nOD4rVKvBp1S9+LCmezTfvT3WpozpJbntWQ5SGPysEG5s10gmlMv7TmFAJ
	 fKBgLyiNveWY2PQGEnvhUfJsNEep10PYw/8fKllk4zgActhmvN+Lu5jgj8Z8i0tXkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGT5q+QB;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2087606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2087606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGT5q+QB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f76f7542edso49473435ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619091; x=1799223891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
        b=JGT5q+QBPIyuzbXEGs3h97l4noIVQ+QuUivk4D8BWB38fKApNGAyzlrQv28rTkW70D
         QKsgeQzrmA4bslO7Luei9jlB1HCtbBApwzF+5A4sRhNXOLyQzxFtgUiQOs5thacNMakG
         16lr8stX56Eg9WbT6xMvWpNJvybkhBuRYIsa57ld5v/EpMDnUE4TCjZ/EmoEFd1Fax5M
         P7CLrWU8G8iIgqmqbAXLPx3IoKH+H439nhSgVjUvRhU7UxLGMWjhikjhg4FWPDKX7xou
         hj538TtsiHiq0rUk+HjTmiMDnnSO5/2sA6Ptk7I7eVxqZC8xCI4IPG5PbAHih9LKmo7v
         IE2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619091; x=1799223891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
        b=ZJiAfnDZNssSl1V4fkAnt5Zvp3OayN+X7rSLdKR7sqYrei2mD93BS0yqiukPd9vldt
         VlVmOP6sJ/7mSbnZYIqEVh3VUQNQ25WfFIPjkyQapNnIGge6rOj+hYpPnvAZtTZ1c4Uj
         j/PZtrcJaufq6UFq7dz2kYc+NXTS40PbDHE5cduofg+sLjDoCGBhfvNK2MBNNhDz2ZgC
         ruWbc4s/FpyIYzB6sQKBCi1bsQUeWXV6I+C5C5PQ6lh85VWyFUJoncgaEL2RdepaaZg1
         Ds8EaiGKuug6xbx9yQChAKqd6wqg4zsyeH3Eoyk+QqQF4qtgEnE3Vy8NsJgH+/w8Z+40
         6xdQ==
X-Forwarded-Encrypted: i=1; AL+hErEctGSHc2nGJp2AT4DxeCBIEAoQJRFkGlLOsB8QPva29q5mztQ4I7Vl5yJCmuikECrTtu3NplIHV7ioN7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgs9ChQYj+r63e+Ytxoj7EkA93P8KWJJlmKCmWx0aUndPfGymu
	XXcUKblvuCW8H2lLzEM47y4uvBtpqD6ZjBOtMu2xuWDMNpVoUS7dGAhU
X-Gm-Gg: AZFdTZfh24irkUbsvc/NIsG2D24K9ti2/pBNsSg5o98RRgNxSj0N/hX4vZQ9si9G/Oi
	xizR1QwSh0dR8yskK+FIt8N5/auKPC0Ci0ykiNWLm0XZgV4Ip0s4XEdcP6juSm42KANhE11O31k
	6BWWHwEU/2shB+rrViCAzFwIFf3oKnnTzEhtIVw9eogh07//jVeY9a8N9kSkMGs7Y/e3HF4cqdH
	Zm1LjGIDvFqDIZmggMPDEzX8he/mq+xHOFXb6JwEKgyOe6hSov1np5TL7qfhVzuScXt3rujSrqd
	7uNUQvd0Z4qf1Rg1XbC6Cjq5/5QqAXRBYPXZe1zBYSMJuHdagajPqPRKaHFfqOpHaL8E8lkqHUf
	J05bd/FF5Ubl332oFu/hoq5inpp57j59mPdT1WgQDQVaz6mvez5suuURAB/J476/LLXpkC5AuHJ
	3LQvdwlVw+UonAPRmQpu4n2ZAXVYXKnt0oANZf+ZYnuqUtNYamIVpSS3VNqBc5iCGlfx4d4VSEZ
	w5PWuhLTCfRsRmiSBpayv7zK3bCtmpodVvm11td28LDEExGHyZfxBarkfuAGp1C2ebDtzMpCyyj
	5h27xuxSzVFfQwzYi/eJUMy4l/HRqxo9mZZ+R+lUNr5woGzxdOMHyd4O8MkJnn+vspsD2RzOOzE
	vEvvqrombbP9XroN7ystsVA==
X-Received: by 2002:a17:903:2284:b0:2f7:653a:5d29 with SMTP id d9443c01a7336-2f77210dd16mr211376485ad.3.1798619091055;
        Wed, 30 Dec 2026 00:24:51 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:50 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 07/12] dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge interrupts
Date: Wed, 30 Dec 2026 16:23:28 +0800
Message-ID: <20261230082334.1664618-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pin polarity is selected by the LVL bits in
INT_EN_1: active high corresponds to a rising edge on the interrupt
controller, and active low corresponds to a falling edge.  The binding
only allowed IRQ_TYPE_EDGE_RISING, so active-low wiring could not be
described.

Update the interrupt description to allow IRQ_TYPE_EDGE_FALLING.

Fixes: 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml format conversion.")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index 8e094651381c..e298443de933 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -36,7 +36,8 @@ properties:
     minItems: 1
     maxItems: 2
     description:
-      Should be configured with type IRQ_TYPE_EDGE_RISING.
+      Should be configured with type IRQ_TYPE_EDGE_RISING or
+      IRQ_TYPE_EDGE_FALLING.
       If two interrupts are provided, expected order is INT1 and INT2.
 
 required:
-- 
2.56.1

