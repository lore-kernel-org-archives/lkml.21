Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744876;
	b=CU4j3q2GaKQOdJt5QUE1nFH8fyw/Ga8na0VV5UuS0Aw6yti619XKNXXSG3O/eteMIQW2
	 2Ro10w9f7Umw3OFTtR2yjp2croT/BcS9uxGwGgGNR4Elwk7jWfN3/pga+2mCy7yByXpyI
	 JkFRsIQgUgHtugy2EIogbzLRUUSqre9rF4ThYn+iD5LyKbRtmDeT3sqUW1S9t5y81LULN
	 iDBH5lY7VWrLFV82U+LQa4mrJrvXYhUj//7zdD9kq5i+o1IoDW1Llt6oU3sj02WJRs2N8
	 NzF1vBjdinJ8PE7NiOb0I1EN9BlAjMM7fL2SUyDIiqiFLaham7dpBvUSISAn5/bLi/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLvA/G9rIEAtC8cxRVug4VfhAwnUe9VRBH90m1M/2a0=;
	b=DwNtTKZ64F6ApQ7JXgNaFXyF1Gk0QjU950Z0+cm119CF6Qz/GFHDWRhUPRSNsae+M32t
	 6q8nC8V6Iw2pn7vmYTA3wOdXrdgV0t8SlpyRi8IwWDl5nWTYATyCpZU9ofE/3uea3T3lj
	 Z3x8TS5svMyxANZPFwP3ucg1QL6mpAQAmJi7jUFpBBfkf3kktEpXW2BQ7kDF4lHmw9Eun
	 7Scz7AzYr2nD0PpyNNNGcHBXYR9/jpHUeBg7/oxd26Ki8wAMa4gcyQckyp8CY5RKA84Je
	 uwIdCo1gDmOh2NnoTCPSyNDbqQsYEzfJqTvsXEBQiLJj02qoaIfK/E9zo2lc3j3pOxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGZu6w6E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721EF606A338;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGZu6w6E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744876;
	b=jchMCeb5Gh+7OIWqXdp0uP+k9csT9QUs8PN+WlY9i30FWRaZBnkkZaqh6GgGAnfXov0s
	 IIXkjVQQxTp1VLepUUo9N74Botge3V65/3o2ekov4VkEhLXdXUNUPE6KxYCudR92CaFZf
	 Hb9HSkIb+O4uozlelCvsIkMQHDDHiAGBoocF6LHVg2rHfgURocBHTUf5ZAB1Hy87P3ERU
	 86Ht5QiQqfPlsC7u1gHGYarGTeeV0zJY2ui+T3qgCGPzBSzcTds7WqcXv+6j7fwJRA4KP
	 fNY2CN9s4KTILuCOriifJOC4Ir9Ia1zaSBoLOoqV2dDpELa93KEZwnHYZu0+SaI8riw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLvA/G9rIEAtC8cxRVug4VfhAwnUe9VRBH90m1M/2a0=;
	b=bfPXeScn1y7dee4kLpc23l7xwlVLzmnpbLRFEANz3OAW6EJo4JEDzLrC8M73wtZb1I7n
	 7M8USbE7AyNuDRDkhmJMftwXaYfq8+AQKwa8TOkdJfIf7S+CPWk19tNF6ZYHKI/fCkD80
	 evVVPN6lS/Sjtkwqtf1IGMxKEkVH18WiT4TVPXYxQ6nIsthUDPhgpsYexbem3XGlt5oCV
	 z9WILL+XEcNlti1awd/EPDNRF5X817JtPdSZsvI602Dy+fX86W5X84gPojMSiPpMtuDBa
	 BAp61ZUg6VDxnK+AxVPeDsOe+zT7NsPUU29ZFHiT1AQBYZAUPuLiz8sGYpM2b+Y224g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E4BC1F00A04;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744876;
	bh=jLvA/G9rIEAtC8cxRVug4VfhAwnUe9VRBH90m1M/2a0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PGZu6w6EPvk+IKsOp7pXrMDAKUliiqR/B/cH5EHrJflb0BYaKoY1fDv/QVFVXsSIz
	 YuBurwREDkl7D727/65YjhgYWaOfV5lERPSsqjOkgUwzsuRKa5xWtD9LXnmiH8MEy8
	 HbvxTyWa34aBpqYkUgYMY+KZKa/kMMNLxTUHlahH9n23LYy+NfKtY4phFp/MQDR4dm
	 3ZLAR1EkRH5qpH06cVK6aRKQOiVVsuJ+q68lxeLbM815OIsuws0YxlpNmcecoIDN8I
	 ml2gA97PemttNyhhkO8bSxEIQMCEW5mbZranFeiYPx9IxKR6IHHtIfCqiS0Lc0aD+S
	 S7qvV0qxj98Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31037513E9;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:47:51 +0100
Subject: [PATCH v2 2/4] dt-bindings: arm: rockchip: Add Mixtile Blade 3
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
Message-Id: <20261208-rk3588-mixtile-blade3-v2-2-be24817106e1@pardini.net>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=893; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=Hvv9lSABZCIFfgXoC0ToKY/5u3EBmLqCY2xIrvvhDgM=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCao9OW4SX+nyq9XMd/1L18Hd7YENl+YB73da
 kbz7gTx68CJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmqAAKCRA7Xj/jnsft
 6Xb9B/0VoqBfPYtBKgzjjwnmXunZ6IdQKX5q41L7glZufGiuQCmd3wL6G1DzDE7T6sTqWXAgfVA
 WrMwtksclZ9h5b/y5JDYXY4fltUZONs2MXby9A0PyQmgdu9zPEXT4dQfkhcnpXOROPRjQ1z/675
 G0zQPSPJpRF42nMkPlVUiqJdDs+FyKX3wLRkZqN55CwK7XSFeyw7xlEtNnTH4liV5jeiC1uDzJ0
 ieboipXcU5PzH7QT4lL6fTb1qho7yNr0nFi4mPCB7Ze7efdxl2gGoNmssmr/acM+SgaGJcHOru8
 HiwOm8192lLi7Jjgz9TIjqdmg9soEvnksGVdxerLBv5T8eNc
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

Add the compatible for the Mixtile Blade 3, a single board computer
based on the Rockchip RK3588 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..33e0ce08f1b9 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Mixtile Blade 3
+        items:
+          - const: mixtile,blade3
+          - const: rockchip,rk3588
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

-- 
2.47.3


