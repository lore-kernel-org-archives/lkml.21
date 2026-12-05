Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796492695;
	b=fvhYGS6xSWDiAZuhED0BEQAkmlFU5SWYgXq1R/+gFjuEYO1kXKxkEa97EKlLhhXssznd
	 DaXI1ynPDhgXN8g9+Jhcbeyqyrf39+IipbCpm4cOCAh5GTi4G6AzlhJvc7hOzjF9SdNUZ
	 Jx259lIBCQnyPHyun7NTgI99J9PtHG3zhVPxcFkaKVUpzKb0hJHNyXZHnAXuUOPihXIKB
	 jn3g3zdDAXzGPrrZLIKr8PD+QhmJBbLDA4Y/ChXdYuGEiVbNgUwTlaRpFtlD+DPL35W6Q
	 Y9buDY1yoNI+wRWCuKNLe9Q/SKJ5xpYO9bripOw1f4qmEiBbVn7doWQ9RMwUQE0cM6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492695;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=DjxfjDXlLffsplouE/N3PVSJyjE5ls50LGxSazsJXjhHxJAvpoPyTxubLRRvGJYIQART
	 aZR64vFtZWGe5yqbYkfPwU7VnBle4FQPZLQH9AwWVJTwu/SlzCDpjr2ToS7DHuv43keW+
	 SIgbzF/A++7ORIu+ummv8YEt9cfAxoO/dK7anBgToyoZT75MBc002Yj8vHi/t4EFmbV06
	 ykwDGnoNGpgtWV0/IfxhU8bynKDz0v/mnifDrcBRW2WnfKDbuP2gA2izH0pWJ9/BHdeLa
	 1VUrecUjRelRc4NDKxsWB6C9D1FswrlGTiM5UvQ+PoGikaE7hxzp2sttkIEpjYMlotQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpNSxV5I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26769606A31F;
	Sat,  5 Dec 2026 17:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpNSxV5I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796492695;
	b=v7rFT8Qa1+r1mt80nVvsBTbIsrtx9lNUdVMrCiKilJs8MCuN1AYpInlUUC00FRYeWQ6X
	 fzslxbVtGcc6E3S70kWl28sxrbrMYshDtD/o1xe/eiy6E6Ju9s3f0Y0fijhBpX6Y2OOub
	 3+TOl42k/C/9h6mqOzrGSIxTqcArcZ/nPwi+25q9aQs4qAJhOm7HwLD2LvR0R4t9ajK2L
	 FOuF1F4X0NwzRtmnUr93b5cgIn0K3nn2k5Hhz4+XOcSwtUz+nMlaDnyxI1ssqFxpm8KuN
	 mM4yOA7HSdtVb286rGNd7HfBr1UHMxd8geLhYfsi0+QgzikiYtzBrerjGp8pxdusydg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796492695;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=gAc6no9rN5JJUBR13xzi5O17Ff5slvxZbmexKeMnMMbPzPIiwa+Dg0pfQbwizWcnJrY3
	 iuhqo4HKlHRu0imLbTBh3rGqD3+HRyHNE5vldBbXEZNmswyeWSNC8n+rZwhVi4oKfyh/W
	 XviLBy8lqpAxe+yGx04OBdrTAQUc8xbPoriRS/dtOYkGwBPjYSZy0Dx+196pnKXsheq1H
	 UgIJUzJdKwDxfXmvfZjbc2L+C9zCxt7PfuGlbvmq7P+EGhVwMj9O0o9tVRacdkVF+ehf7
	 EXKdYK/C5FXjfaQleKXuPTi9g85Domo7slSJapYcyPc/xgzMpjtWoEMhM7sRx0/ChaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16CA91F00A10;
	Sat,  5 Dec 2026 17:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492695;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fpNSxV5IVsFURsRW9z3GGF71M4/vDkHUaV6+gYvi/c4I1tacGGTQKhGR1scsc0OaX
	 8s+sHZHaHskoNZ5z8hejgv5eFTZwp3cNNPS0P30ab13Ccu46lz8XJL+KA5fXeLlFlN
	 35m+Xw52LnT4XO0/RorRUObJ8mjrru9meg8IoeaSW/nwoRG/fwD1dMcBHPflzdlNzb
	 GFUy/EBHFnMjsK5R/DtCwKybawQbljIPGH/4Kz/j8URZl/csc59tbVPPpTynt4B0tx
	 j3kDXqQ8sjtfduSe+sV/EPxL1hx6lZV7wyejLV9R/P0/PCzW19DZVAfMyxDlzUdHWo
	 UHma4TE5YVdOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BE93503EF;
	Sat,  5 Dec 2026 17:44:53 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 05 Dec 2026 18:44:40 +0100
Subject: [PATCH v3 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
 reComputer RK3576 Dev Kit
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
Message-Id: <20261205-rk3576-recomputer-devkit-v3-1-eafd1788c36c@pardini.net>
References: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
In-Reply-To: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1003;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=cFgv5d2r8WC1J0/sB1273VvTgO3lOmzQAs1/bhhbRdw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFE2T38zavheK7OKip1tqCP8VRhegFBRcyUGbn
 +enRFDC/ACJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxRNkwAKCRA7Xj/jnsft
 6QY/B/0fwUlF5J3Ja+PLbo2r/CkQvn15hmy3Xdje1qejdgM4wYBtNdfPBDPQcPYE0EJHoNR/Rxl
 tiLyCr7Eutz58kN6dFdn2VnalKSFr4FVlNTFd3ybfG7FWK794Vu7RDHm/KNnmzUTvk3/1wV5I6G
 Apmn/5Cy80oL/pBlOnbyEnd0pjPPfpDzUQmuU+OqzfWHB2SXUCez3h6kNa0S/jXIM3YYZowLoPw
 Qfp4WjBP/OafL6RNR1aojmTM1tJ5vD2CUpAXuojrGVs/VyUg0F9xOb9do9CuQEBTO7Gykv/5kxc
 kFkMSrFeH22BpXMQVtE367HVH+i7vEt8mMcOHWJvqfwqovFA
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

Add the board compatible for the Seeed Studio reComputer RK3576 Dev Kit,
a development kit based on the Rockchip RK3576 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..124819b94263 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1332,6 +1332,11 @@ properties:
           - const: sakurapi,rk3308-sakurapi-rk3308b
           - const: rockchip,rk3308
 
+      - description: Seeed Studio reComputer RK3576 Dev Kit
+        items:
+          - const: seeed,recomputer-rk3576-devkit
+          - const: rockchip,rk3576
+
       - description: Sinovoip RK3308 Banana Pi P2 Pro
         items:
           - const: sinovoip,rk3308-bpi-p2pro

-- 
2.47.3


