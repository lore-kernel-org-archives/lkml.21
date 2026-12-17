Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466374;
	b=zfiK9rni3/dZYUHcsZXScxD3W4GWIbMohaXw8obpeu1pEH/4RM/ITQOPiCI5XU37Rjii
	 lrysN8wJ8lzkFDeVeSDpDeTfQ9Gl6hkHxXATRc3WW+K/0HFv3U194wCIfPVO9sZBBotw+
	 IK4X5d9DRrruxkzkI1mXYExIUONPLq0W1ehboMuC5l9xccOnTl/FLjDazNFc9YruFBuLx
	 8/R7oO0B83Fzx3ubI7gN8kc34D5BwBWrLvalmdzpZJcisOW5myfyZdVvjE9yNgjYxtfJJ
	 JD6nclQ5+8hJ573KXxmCUlZtmS+QLo3sjkJs1B/K5UgGw56A1Bfod0VfaU9ep37bdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
	b=c61c4DWcGycwwBglD8hIzdde6oqjiHZoFsqzMaTVqtddINzhbbHj/dGHwc8Uj9Il0On1
	 LHPju8Ev1Azylz558kicBaQhU2Ktbntp2FQfLGGQnH8hL9o59zL76UeUKy8OkMgu0BffO
	 5GcJe/Is+0hHV9P7+8nI6n6iLvdxyPmYInXUhd/Wnb7tme4k8c/OjWt7qpjb3HL077TBv
	 hHuUilhP8D0WGMJLwToyt0wPym4UPYrpsUbIdwabh6eGDg0wbgD4sxDk4xoG+z7I64icn
	 DFZnlfxJJZaumAtrCcodtwYMof6mmTZFoeCaTZf8WhSJ7euy/Z+vtAhRgPA3H4cElQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035A5606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035A5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso122846fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466373; x=1798071173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=HXnDGzGbHhOefe1HYccC3udq/qI8DrTLrOjzuJWyxOVuLqpTzrI9kY7cc1w0NZt+qJ
         Cu+UkLT7C2xniqsaYhEH0R4e+IHZkJzRVsGK1fB+2V2Gj7afrNzF5+gWJUyUqfTadhoj
         sM9nkFuwRkSjgKZCNujeNRmE2WxekHw9E5HsKEeZDFluMJSwo1BgP/D+vmR1bcl2z/zl
         Ed2vnE5zTWQy4SXFo7pfy02zXlmFtlpwoQAoThngRr/D+82wB/eC+QuuW7Hnfj1z5jgq
         YiqdV/vHT9gLd0PnGsGoDyG6HG+LjmoVFQmnI2iZOc3bNnEkHB8DjfaPKXSuEnIKeMG7
         jtGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466373; x=1798071173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=A5/wKmrEQZybZFjB29vIJu50lT23nrw+S04UJcWASQqaua/XWQMmj1I7FUyfl4k110
         RZrMgNGsHVDebj9LHDsIUmdMGVzA/E/fcMS9ULVxyTKg9ZIxdHdJN2JnbH12VOs/qxVV
         fViUlH9qBWTfM8j3ZBBX9ctFXK15o1/dnpHRqA6vP2qMGYEbOxJF83CtWYbZCPlzFuc1
         T73CkTDOPmgD32HRJrb6esaBd+8QJ0IoTow1nGNkO5Luy1rT2tnvWvYDkLcFDxCXkbXI
         HKQTqAKEUDmT7MrcJfFQgJITBtBvMZsjgyanMSBxtGMxzx0h4RaO53RSfeG+etjGut+D
         9+iw==
X-Forwarded-Encrypted: i=1; AL+hErHXgURUDr3dRDEskyBCZrpQJhEF99AxKGv/rHHRAd8RlKD7PaSZaMTTnHzuARjueNoybgsDnelpS7WHick=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI1Ua3k9mGiVVtUMHaXdze32p/Qatiw4vcRgNSSuliV6eIzpjJ
	6aaI/4jv9b80u6qgeH3ZGLsqaizMfYBbSCwAxCNldHmW9wyzZO0goKglsqn4ZIn3sSE=
X-Gm-Gg: AZFdTZdq+ZcOgKnJLNGn8nxse13qShRBWo/jvfHd/IKFwFnsbDO7j67KAZNHldnbt0y
	g06tIDFDZj0D0HppgEYD+OpYKYBt0aO0lUvSXIslEqKZzYG6lLOLYyZe+F44+c0oF8asNN3k3Gj
	B2kSlSu4HH5spds+P7hsfmcFEG8gW4PM3i+6EQNdWvg+KNlVYA+hgo0IDUfPWNWUnq1bTUaKCUq
	VdCqml4IT1OB1jGgTrOqqZ+GZcxoEQLe7tf1ZAdZ+7uhUrHLdPfXiBobI63RyjUBloG30cfjEei
	spxE/k3qIdJIBsQ8ismbpYRMwIPAKxez9xoNNHryGJaJ/fM0S0CvdsgaP86P/CJ4lRW6E7v4PcU
	DzclS9vZtr9CcI2pMo0VTde+qqNJMFFXnBG40V6suXl1FItiXcgicvRImW11QUP+dmMyx/17oHt
	j7yM7ovjRJPu8w9cH4rW6glTnpW+uN3krBXvi4tXSKN0l8jaXN1NxXh26ol9lsuaWlsJxthd3YP
	o2rhjaUvEYw9jyt2zgB8Knk4aHQSlVnDz/fYT9oP6bAXokxpeHrYMdAIk4pEknERL1FrOa43LQE
	ZoPRtngfD1mOEYs6/Xbvhn++YQSWvI7kAe4KAknRTMrOWTTXKsH1ZpMKSuYxLAkpOt7s16S6Hy4
	JJD4=
X-Received: by 2002:a05:6870:3c8b:b0:4a6:f698:df8f with SMTP id 586e51a60fabf-50c8c7a566bmr33740fac.42.1797466372991;
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add regulator properties
Date: Wed, 16 Dec 2026 18:12:46 -0600
Message-ID: <20261217001248.2558159-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA808x has four different power rails (although in many board designs
the different rails share a regulator). Add each of these to the
corresponding DT binding as optional supplies.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v3: - Added Krzysztof's Acked-by tag

 .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
index e2552655902a3..03daef1c7a4e6 100644
--- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
+++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
@@ -17,6 +17,8 @@ description:
 
   By default this special PIN is set to LED function.
 
+  Additionally, up to four power supplies may be separately specified.
+
 allOf:
   - $ref: ethernet-phy.yaml#
 
@@ -25,6 +27,18 @@ properties:
     enum:
       - ethernet-phy-id004d.d101
 
+  avdd18-supply:
+    description: 1.8v analog power supply.
+
+  vdd-supply:
+    description: 1.05v power supply.
+
+  vdd18-supply:
+    description: 1.8v power supply.
+
+  vdd125-supply:
+    description: (1.25v to 1.98v) LDO regulator power supply.
+
 unevaluatedProperties: false
 
 examples:
@@ -39,6 +53,8 @@ examples:
             compatible = "ethernet-phy-id004d.d101";
             reg = <0>;
 
+            vdd18-supply = <&phy_vreg_1v8>;
+
             leds {
                 #address-cells = <1>;
                 #size-cells = <0>;
-- 
2.53.0

