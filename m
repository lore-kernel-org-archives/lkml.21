Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455300;
	b=z9+lCs0cEMCFtXA227sPeMUuPqAr+6sdV4QfI0TW4DbFmSKEdQHNAKtEQauRB1sL9r4S
	 JxBFTAULzGwmKHR2eu2J/wNqnPmaeZzbw3mpLx86KdAl04z2B1ReUOK9Cz7mx274/rQ3a
	 Y9Ug5FtOCHcWInU89KRnR5+v32g+PnHGMdXlXB30QoYJtXCkVDOwmp/Gz+SzUKyW5sw8T
	 4dCHOnh5XI0OxMPT7LeLejPRsZSdjuKTGNbUk6RiTtYn/OGgNS2QkLBfMtle6uux++ISO
	 nWhQXzL6Rc5+SGb4pioCEyFKqUNmrvEScZzeLBfXxMLIPGqDRea3VFu1axqdPaq8zLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
	b=U13EGMrJL0QLVSDsUxU9nXlN9tN4ZxGAj5casjYk1IujGXOUeYOQ1seGFIVpwjmaVw03
	 WQRhlvnM8Oq9AijE84kZaaXXHTJ2n3ifI/GRpwAXBcWZC8ZCJQbZAa6l06p8maAdeUKIs
	 WhIFbVhVGVKPKRDt6LvELSdkQbVt1eJaHlykoShT8Iuue1mqqsd2IixdvXCVBuDqdGBn6
	 AighcaeB/43ahoyqJKLN0nQCjrcgqKb7Ac/PwtyKkFXxZXO1Wvfx5Dtm1d3lofRRhEqOz
	 FrRCUaF6J1/3dq7fU2em2JeEFtJ6Y+D74IlgBqfEqvFMyoBZWcNxU9ZsLiZj6ahQXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhy8kg9i;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D7D606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D7D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhy8kg9i
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so4005476eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455299; x=1797060099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=Vhy8kg9itYELPq0pwbjMTur2dt0xMt7OBRQAIKXFycLbXAEEVibutuQwhp61xdSTMo
         +tXOqWOPjAxoNdNP0IMi63ZA/K+IQwyZn6VU9clqqfdky7CsyKIJW7zcRBbOTo/TacE1
         q/zzcg1BO6KZd9Xxly3HH11C3stdk8dfISnlZphDk9hB6OtwqJ7MJn1z4oQlDx6wJi6g
         LbaVClZcC1AdrjkzxdXbvKL+taZ0DH0CR4cdfpJqaxdFJl0SAeoh2egtjrVT7xdvt/Gp
         V5m4LcekyV+rdtVEW8z8JEYfPTLOR51Bl1wbLBNRXuJN8UGOOyKyC/LFgq/HOcuUQJi4
         q7+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455299; x=1797060099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=YHLpXN35RQibrYHvYXWsgiISR/+y+JIEg44qz7yk3dN0xjYZdtDh/p1uRdfCasehsT
         ZyjgjEcFviazFACuznNOoLSJ83B0as3fYDmOVFDYXS5H3kmz4DGDANMvOyC8hJM/o7C/
         3hWNIvvkO6x/c06GDlhl3BxFbDRJ593gq6NO5ylYiK8rFYo6G9RUVeCLnkSYDRFROUtd
         I8mY+cGgN4H8+YgzkHJObVi33/KSZ333oFmkmhjREvlGLGjfNyt5RzIrE9+jlasriUYH
         7IwZSFtEZr4koMRfItuUUOAZRQZMfqoNua3BGl4BYh3kCIaG192Qbfak79ngs/K74A62
         wI0Q==
X-Forwarded-Encrypted: i=1; AL+hErEMazmqiuG0FZwKdZFCr3AKq2t314856p8pTNKZ4ZSDGHJflxl0RE3GjgVELAZJVps5/VUipyWDYKeULpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZQqxZYS8e9j0gKw2vqHlhskBl+jTiUQUxsaIOuYp3clwGWqNT
	iHOnHCUsP8TCsjFKgjVQWMNgGifiqQ5BFEomfNcP1vMFS+uY5fsSDCZv
X-Gm-Gg: AZFdTZcS+DRimrVYnNvIZZfvxl7eq0aDClXe8lgj8mTtbbQ8vE0pmEMq8Z7E410LpaA
	Vfq9Z+QPusO1JYVi0IzV6mVwFME+qK+kHd3Ep5v1k2PmltD/qqB5d457mabFDsg7cOdz2ILINOr
	gHTlkJk83HsdM2VvbgCGlugMlbU6DCtcbNnT08+LXhKR+m/JZ4BrWwxkzYIXxfqLd7H9X4Olths
	SRNxRUZ+WZeOkzEb5sby/iZOebjfhj9kAiROMY6vHgniT5eUedw9Gy5dSfkj27jlPVmzITStPdM
	Js+HcI2YiRW759gZe1fbDP4WugNgeFXJ7zhbjbnd/arp1Cs3ii1GMKVb/o/J3+MDlFUMBsnMru1
	Ui9JRY0TcUVySxGIHmeXPn7GhJAw4ZaWWCyss2mEKytkwS4Zeyh33Vu2gEu4JpxaWLi8m4P+YPl
	ODXtez20+F2Glfm4niF+VOUqp4ebXoI9ggLM5faVflogXU2O8EgvhCTNAffBsMeBelPiJ3RZxaX
	qJnVpApPls++yehESW7gejinPvXU6sBnJPE5QMY6ai5hB9os1XCy01aYJSZtlCtpVQvhM8EXe1A
	SQFHBSIxvQ56T9AFdZddXl9VhAFGSZmE
X-Received: by 2002:a05:693c:880f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-387521699aemr4239404eec.13.1796455299550;
        Fri, 04 Dec 2026 23:21:39 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:2c39:1352:d693:d1ad])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm16150988eec.28.2026.12.04.23.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:21:39 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sat, 05 Dec 2026 12:51:24 +0530
Subject: [PATCH v3 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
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
Message-Id: <20261205-tle493d-v3-1-19fc44f81339@gmail.com>
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
In-Reply-To: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796455288; l=1913;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=G3DOmLo6CeQyb1UGLN4bpicfXWj6QH+XApIWVhYRdDg=;
 b=Sa+bpNQvo8P8/eWWw+p8a9FrTqSqn15fR+FqdWArVmI37GY4YNrYjdu+Sk6DckujoDVR2QpZt
 +ilrZ2u4K0xDFaixGTXJxV8OIl7qQQXbPC+vnLDqHu05PMzLB2+Xl3Q
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
12-bit resolution per axis and an integrated temperature sensor,
accessed over I2C. It is a second-generation sibling of the
TLV493D-A1B6 with a different register interface, so it gets its own
compatible, but it has the same supply range and the same /INT output
sharing the SCL pin, so it fits the existing binding.

The A0 to A3 variants of the part only differ in their default I2C
address, so a single compatible covers all of them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
index dd23a9370a71..fc1163a94910 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -4,17 +4,24 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/infineon,tlv493d-a1b6.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Infineon Technologies TLV493D Low-Power 3D Magnetic Sensor
+title: Infineon Technologies TLV493D and TLE493D 3D Magnetic Sensors
 
 maintainers:
   - Dixit Parmar <dixitparmar19@gmail.com>
+  - Viral Patel <viral8854@gmail.com>
+
+description: >
+  3D Hall effect magnetic sensors with an I2C interface. The /INT output
+  shares a pin with SCL.
 
 properties:
   $nodename:
     pattern: '^magnetometer@[0-9a-f]+$'
 
   compatible:
-    const: infineon,tlv493d-a1b6
+    enum:
+      - infineon,tle493d-w2b6
+      - infineon,tlv493d-a1b6
 
   reg:
     maxItems: 1

-- 
2.43.0

