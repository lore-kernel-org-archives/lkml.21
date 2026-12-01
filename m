Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167679;
	b=n4M6hIvdo3/1TbY24yO/WhKbaMTXN4WY+CcUqv8A7ReTo6DJwads1XOnuUmew7lIjY9j
	 I3x5yl0rAlUxgFkIT4LkiM4w4HSqibHSuTyNhe/xncA/hUQYG7srx0cu2F88bUPBilcnJ
	 VeJbrHmXRamznRm4AGXvhgfBOgcGEccaG09LyhCHdqiUmTbBQxiA6m0eDS6ZtcFdm6jUh
	 ixYNtCW9VHaTPCsXJCAQXuMp/nmJwXYlgw8qLnHUPH0YTSMXpBiyckHeNutrRE9wukVp8
	 lIxeGsACPO+QyjhnfgbflN5tZLm+AD7scB29jOoZojkmZMV91nZqlJ9tdPLJCBeh49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PhgW5o2IAKRrHtJPfmktr03bCv+vV3fushMOgOaDfKM=;
	b=Oi0zspWLmaoBXbBN16yl+Q+xUot5L9UX75QFgOBWDjWn1LnbqWs12DQGFhYWVucz++TK
	 FowMtzKywUTOSETAY2U3Ro2r1Yl8Wv9uffd1PfqskqEibXYQnfihSwdVc++UF76CabwE3
	 +ECKNQ9NK2yTyILBWUdvJo30R0HZUG+t0+Svkg1BCgJWdVy3n8vETSXQqkbN5Ku0u2dEa
	 JU+y68d3iQCzEGoMPx5Uyt8rSwuJFHKlGzmTIdOeMULO7YQ2qHrIe1EtywS/sPEqQ+JaE
	 dMqsC3ZBR9CQRplusWexwKCwIRfiJHCDdPOei4hQ9CkR0Fa+eFINexMCW1rWrU/MFmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt817MUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDF2606A6A2
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt817MUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949121F00897;
	Tue,  1 Dec 2026 23:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167678;
	bh=PhgW5o2IAKRrHtJPfmktr03bCv+vV3fushMOgOaDfKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nt817MUBod1poVkmfH/GuCf5WudRCvTcIcc2Rv05bgg3zyHTtgJlSTdRy0AQwHxOs
	 4mfMg/gm8D4WPkbn5lphQmLuOJK/GlQcnY7LESacvdkQalXl3eu5uZEnoSZ9a1GP/q
	 87MlNLdkcy/sCxrp9Y4/HaUQ6Z74As44qA8ft6ySrWVmSpOA6E3hNSHckAreaMOr9Q
	 YzbjMVc3Y1cQ/9bSQXuMIEcOfUJEX7Exb5mPL56wWIzFplj+w1JwO0i3LFoJrzPAdW
	 X3zfKz7R486+IohKqUjBZvnohQhein7Fn7C0zCopRJoG5J4x/rjsok9TuZWw+KJevj
	 l1BAboVQ4foOw==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Thomas Bourgoin <thomas.bourgoin@foss.st.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 5/8] dt-bindings: nvmem: st,stm32-romem: align patternProperties regex on nvmem-deprecated-cells.yaml
Date: Tue,  1 Dec 2026 23:27:33 +0000
Message-ID: <20261201232736.537847-6-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232736.537847-1-srini@kernel.org>
References: <20261201232736.537847-1-srini@kernel.org>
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

From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

The patternProperties key only matched node names of the form
"name@address" ("^.*@[0-9a-f]+$"). It did not match nodes using the
extra unit-address index used to disambiguate cells sharing the same
reg, e.g. "trim-rd-cc1@1e8,4", causing dtbs_check failures such as:

efuse@44000000 (st,stm32mp25-bsec): Unevaluated properties are not
allowed ('trim-rd-cc1@1e8,4', ...)

Align the regex with the one used in nvmem-deprecated-cells.yaml
("@[0-9a-f]+(,[0-7])?$") so both patternProperties definitions apply
to the same set of node names.

Signed-off-by: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml b/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml
index ab4cdc4e3614..a9988b1d63f5 100644
--- a/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml
+++ b/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml
@@ -31,7 +31,7 @@ properties:
     maxItems: 1
 
 patternProperties:
-  "@[0-9a-f]+$":
+  "@[0-9a-f]+(,[0-7])?$":
     type: object
     $ref: layouts/fixed-cell.yaml
     unevaluatedProperties: false
-- 
2.53.0

