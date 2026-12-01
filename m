Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131184;
	b=OJoOE42BPRpgx5FfsvIr9HSAkMizy2s6ZVQReo5kLrJx6V8B7Qeoq0N8BxngCkXrBWrG
	 jfHkQbb6MwdxauXkubA2fBD8Kj8txqChqv9W19qtYuYeon89B180EiNPK0E1rOoZZiMSV
	 mOucHe33NokXaupKvKtAxpEFdLEvELNbCTnTbrZYNwcnMURARDtHmpYTKeWfOtdWAvSZT
	 PiU4W22a1PFlNyyqB5J/t6CkCeFmFNnzhmh/jNUU2CW6nojT2RMVWtC9P5FYm/vVXuBos
	 yoCME7e4ulLeQ9VhTqXRlgX8NV2zz0K7uoyRXpIdhIhWdjG2RothJf5sMLJiIQt2LBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131184;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=e+XQVodfG9GcNN3opmW56IX99amLj78XROO1vdY9Qk49zE8oqDjZm2X3ESvcNPpb+QLk
	 VNK6uhEaYnj5Si4rd10QTpAGHdR39obE0ROqz6ask3d0wjUHvNXCeIDxW9N26EGZiG/OC
	 HFU+JeKF2Q+fLAHRYTyg2qFaoHX/h7fvw1RmIIa6rJAsNZzKSZ/SyNdB1G9/uOtozNH87
	 gkBgUKlZQ0HpITHZNjThQV/k9+Pa18fJBzZLjEFTWDwYrjAfmzzUF7IVxT4l3F//Ma2dD
	 YxsTGjfF/vycacnerVMQAgRy7IyEf199hF5twFgayAmQVybPRklZgGE0JylwKxliQxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApYIXSvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F9F606A329;
	Tue,  1 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApYIXSvR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796131184;
	b=QI0iIBmuHosur7iaeRpSVLvdRCdE5wF2m6KQQVAUfs9N6yrbMdnhLdAQ9D2VWx2uYam0
	 XNNvVqxhsH2q9QTEqefeJSBf9YMmcCIUhUnJ9tTEQUxyTrH6QZhHgX/7W+O/tw+v48NAy
	 dY7dvkKKpI1u8zpIwCdqZla8Zi2bu1Ss1zsNEawCmQZWMmcrtoqFjEEmI1lgZwXIIfm4t
	 wcUM+qBJXGMj3x/MogzmOJB7D1bxbEi/wEZTLXiLsMxeydiYvCjvUv++5KhoCo1+siPWn
	 6Ym3KCwwXce4SaJ0GymfgxWFz5PQKMbbscxvDotJ17EiSljLWyH8wYlMQyc6rHIgQmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796131184;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=rEwqmmMPPw9ctzn4855ttQfg7m+USvHEvWGaWtgGAn3v51Tvi+cP9HQXXzwGDmC101xH
	 6i71KL/cXV8Kngk3kWVfS1hv+n21Ly5cGFg1WK/c42pzywOKHgycopEEjsWaZU0pjD6Bj
	 23B7B3DMIwfse/1EzbSKcutqGGUxBxEMubWKkL98N+XTltuO/dHMbMHPScML15SRPnA+i
	 /yNQO2bHMeWAwCvjP8jeREKf/1w2Sf9uK9Es60X4zyl3HXVlAkNIy+JJu9hS6YYoVDeeJ
	 X0cAl+TlHDwkWFEdP+p4TQ9S1Q/z3IPzB5uLN8dtiU3Bjw5equGghjj/7iI0HNE01Rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B1901F0089C;
	Tue,  1 Dec 2026 13:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131184;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ApYIXSvRITyVjcQboaxFz+Tz79y0xdBaJok1ExXd3JXj8yy7AjMPoxRd9mS8K8QX0
	 Mm/Lqqos3excz1CtQ7XSoMMZLJbOp4DcrcB/LtJn7nh5RMo5VRQTZHn5Ic5dqzqB3A
	 DbCyxZkvlb13FiLRJ6bgPHupYPagnk1OxVOSxsaaCz7S/PNYYE4gZebazgY11XJMm5
	 A8trgoe0dxJEjDF/hqm8WRNqf/6qW9nflqYyYhQ1/AjHqrMMEF4T8ySMWPf/wPNI28
	 FCCiZmWkl0kefsmBNLLXhtju7u5tJZoo3e6gvo2bi9mg7/g8bdqEcqs27NuIyRulWk
	 VVGJfXslJipxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 876A84EDCD;
	Tue,  1 Dec 2026 13:19:36 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 01 Dec 2026 14:18:54 +0100
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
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
Message-Id: <20261201-rk3576-recomputer-devkit-v1-1-afd8fb9d7d4d@pardini.net>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
In-Reply-To: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1003;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=cFgv5d2r8WC1J0/sB1273VvTgO3lOmzQAs1/bhhbRdw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrDslnUWTEJptL+bm4cMCDSzAhW+HbxSFuHnXVy
 CD3FlsWO6qJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaw7JZwAKCRA7Xj/jnsft
 6T+4CACGTZnDsqoYwUqR+qHqq4la2xPZRLsE0wGqdq9wVQz+T1bLhS7TkLs5WkEA0mneK549s2k
 oIRiZWSKvJm5vNksT2IuF8qwiZRq8Cf8rHhTnnF6g8KJZ2f1LADX2jKehM6WNtWiS3wtnKyRko9
 gKgvRUoz2N0akeV0AkkVNYuPf7yHI1Z4P+BUjLsEOHS/3HBGnAJVgUiHuqdJo2BQMBmKGTGzCDN
 W/olxCbeDSbwDBBIgqQ+wB2eP/lII/SgKf0jVjDLtkjPgCU9E2A0cKrSalIKvrujojoz8BTIZps
 u/S1KrstX7VK/Ea731nGg4O1NA6KT4MDfGWyDUYisBO9YO08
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


