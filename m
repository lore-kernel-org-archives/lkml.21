Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619097;
	b=Eum/dFxT4Gn7WOtgnGrvwVhh/0ZnGWEMS8jNuJVOdMvhlvEtIegndc+YrQqhffTAy0W4
	 YhCgoPNw5T8c5hc+BRotQaPbR/j8mY6k9dJahKlNGsE8wP/2HTnIW1oR8Yee0TqzRMV7d
	 uLr6NTRvev344hsZ3WXbcC/izzFuYz7RoQ4zr6bxOTJIfm7EGLY8o7qBSKufc8Y3+WF5N
	 vv/eyAp9vI7sNhz0YRm/8l+4fbp8P94rBPz4yj/UAPI01ZoTd+7zjYJgWZXeRMJr2VLE8
	 KLaOc0QRdwukpPWSPHG8FOCnhG0WjrQqY2UFeez2HK4hzwtmYEBwdPSPSuOuVIiZX0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
	b=fEMmtyDdZBYfNUv97WztjQrjM3Ga8PO7ugdCltWAeJBARWAZiRsoMNio2BfUbeWPV7mW
	 yCrXCu8rT+yMRP8NoekVVJGdexpu1v6qkoSiUyKCTL81rRcIsvccU/WTSv67My6Xnzcsg
	 gIq4M5lsnbsiTxt45XFAWvAp7VFk/K2Vu5w5ckCLzKgnpzX643C241at3HOflzsrsBJBv
	 cpqEPmqYMjHgyBGBBDiWdEokLuYreGSt8nciEK+ngkjxPhNh3l0uKy01lVme+FMvPYppe
	 DM2xpb7V2+QG22+uygAxW+mo0UNE6wCWdmGe8fOaazDpu+lC1m2vyRko1wObPsFFraQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULSr1kVM;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71EA606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71EA606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULSr1kVM
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f843a0e381so9556735ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619096; x=1799223896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
        b=ULSr1kVMoBj89acKd7Sxg3jqT7K4jyaR/wJ08GAG3Vbbzl9SRlhxfMIlkjWncKLLyC
         Te5Prox7oaGpG709byFlinq3D7Mcs6K5ge5ptglB/s7ySFvF0FycjPYoG1RNvE6sY1cC
         w8MwAGbj4iBzpoyqpjsanlZgrH5Rxeqb20QgVNYcDesBBmjIGGwR18kGFXE6oRSUT1ib
         z2vSsDNFAUGgzIUIHTZON3pagurUJi1q2Z+z9/pCsJ9H0pHDGXUPY1TLFiiX895VIHGp
         unlAolA8aE4odvyCVpmqj8wlfCFs5XHOtkpwmhfFidm4hKaVQ/NbCLL9HIahfrvW7taq
         A1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619096; x=1799223896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
        b=0uRCCOcDgU3GcszngLFzHx5Xh5ObybilRTNa9MtWCOXAD0g2XAZw2f1jCPh7X7kkiy
         9ajxVd9beWDhY0enEUcDNnyDDmEaFY1gAMuG0ydiIijaNogAiDg9C0N5wbZu9ifovnYK
         5YHeHs0EYIY4+xh3XFvqVSQAq8COOd08XU65H2teB7NUoiK9oq6/jnYRfChgHg4G0Jnc
         BiYapnfHMMWjCTbQuTz3uSXa/Y3jGqOFQgrPxIyqrReKFy4+icw9i0pC+BWR2JBDXILh
         mDyeymfGprEQiCNEuHk5EIdLpzcoOr4oljFPDXgR0KRdqKGfc0qSIZSGQ+/36MyPhuLi
         VyUw==
X-Forwarded-Encrypted: i=1; AL+hErHK5xlhvP80qh6Ps7ThDPdztrLPIeFQOZMY+JjU1mzDqFk+qu/xsFG4UYOQzGyKOB6pGud/fJUIRhC2+9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLo6lmJe2wVFMfrPt9NSdWb86vhscQqhNH+jPkRDh4UdsvClvJ
	Qaq9DSKINFeQ1ncoqkQzsvbgXVx2g7C/nUTfQdtshfWjKbLilZT3qqSN
X-Gm-Gg: AZFdTZcSKuLiVRFU7pWg3XoGDBfGMG6jPd9tlDhhMXySoOSF5KJqMMKNn4E9JvjpcyS
	Aiqmd62L5ibbaThG1a7ziO038HuywPTkVR+i4s1jhdk1T/woSsqGw1XEl6r37rabBCCFsc0yqLO
	bGa3/LK5CAD7LI0jUhIdMajq1P04WwXu7Yc4mveDWFn1l5Fu7NigFLGTVu1I5Kad7yfqlZBdJNs
	IZK/2rsLiQn+fQlWHYT6STgLcic629fQF/gxDsgoL3GnMWCnKVI7dSiubG8hUqs4H6sRTd2p4aK
	0C1h/aCci+lkZztYGdBJjMrjnsencxbanxhAwi2aQlI8oawO0RroywwvRQ9C8ssmnnW7YKC3GpE
	HnpDJDVbS5tvIKUEPm2+Qm1CVIf7AnMpGABqbXj0ml6F41qpbGNYioCvKozvoBGyVOPyfBVtvdv
	1Ge4pkmJSvHvOQRppJQURsIoC57R8njcYh282avuHn30S5L5078QAZ7+eF1Yc2ZPOf/PVE/a0da
	THoZIY6uMFo/LAm6uCbhScmpSaQh7txyaP1xJ/Gc0Y3A1qsbI1i8ZIP6FXXoR1LXUap3PBCRJY+
	qLe6AG7ELEWwpRoxIcymaRztaGEpdStigCBT1wGp+5+PZivxC0tcc9kW2J9GFC7MUwa4HnhGfgO
	irdL8vUHIj642FA65zhkXHg==
X-Received: by 2002:a17:902:d2c5:b0:2f7:16ab:1256 with SMTP id d9443c01a7336-2f772148a41mr218334965ad.44.1798619095933;
        Wed, 30 Dec 2026 00:24:55 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:55 -0800 (PST)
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
Subject: [PATCH 08/12] dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
Date: Wed, 30 Dec 2026 16:23:29 +0800
Message-ID: <20261230082334.1664618-9-jerrysteve1101@gmail.com>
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

The BMG160 routes its interrupt sources to either INT1 or INT2, and
boards may wire either pin.  Without interrupt-names the driver cannot
identify the wired pin when only INT2 is described.

Document interrupt-names with the INT1 and INT2 values so the wired pin
can be selected.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/iio/gyroscope/bosch,bmg160.yaml          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index e298443de933..d044ba06f0ba 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -38,7 +38,16 @@ properties:
     description:
       Should be configured with type IRQ_TYPE_EDGE_RISING or
       IRQ_TYPE_EDGE_FALLING.
-      If two interrupts are provided, expected order is INT1 and INT2.
+      Without interrupt-names, the first interrupt is assumed to be INT1
+      and the second (if present) INT2.
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - INT1
+        - INT2
 
 required:
   - compatible
-- 
2.56.1

