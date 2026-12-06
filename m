Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578705;
	b=hvAF3N+NzIp289+Ca+nO9/tnL7gdSX/k9AbFmvk9J+IDvTY2pEaw8gHi2UhOqqVfRRjZ
	 WpV0OQtc/scdtcVzWZwLoexNehxdqjCTGOShAMmQByHltJWJg9yd5um5WtT798310W7cB
	 ixPbkl3M1ZN6hQ+o4xVHdJ+9fiwgGyt/3E6QMh2Rew8mgbsrkg9B95mTcicxLTckRS+CI
	 M0h5XXa9TWkXo3WC1mbQuBeZEVWRb69Kk7IQve+6jyK/RSvotGrch2e4vOlwJH0E+YbvP
	 EBaoqHD3bt25HOo0snaoLcauaJ5qL4qVERkGu3xsqi8t8BzrSr389knOcfgCsy9vbNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578705;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qabb5UQ6yt+4AqPVA0zRO2PNqqRscRvNUSD1hQ36NMQ=;
	b=gAj4kpk420SZ6Tmj3PXi8N+QFMsmt0rXuoCQClMoqYBOJrC5+jnuFw9EUvso6yf8DZXN
	 cMOJh0iUAmE8qf1E6JwqiHxP5NbXfW9AqxuIVKo74G0s7a9zOQy07Ps5Hx3Nk62bLZtk8
	 mFqCHydpYiTI0G4RGKrbGUHXtoWE0dKYxJnUMwbczzWF+pL7fgLD6L4+SA7N41PxhcaJc
	 mX7HI0eGNtOKv6JDqusWzM5GqEM45WpubrjAPOpoX0hCkuivGYS3Ek0ySCO+q9oEug2QE
	 uHTOC0ow3hVtLHm0Smw8Yv2mHJrRVClrIcX0pcc7Wdr/bVuLg2G0/F1egY55sYx7nsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1WAVx7j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3313E606A333;
	Sun,  6 Dec 2026 17:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1WAVx7j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796578704;
	b=TiPNJHFs7s+DFvWIqiMm6bFkK7AmsNN2Z+XFkYPVB0MsX7j7dlA8XL7Q690XGbKmJBAp
	 hvMgyaN8qf8siAISzJDpBSvYGJlYbDg6KHlqtVbLbR4qgvNzVuAHI3Xhk10LqfEbYbCmR
	 ThSjJ1c5dIrM8z/rR3qYncc8AC6icXwb4L5pOFp8v5DGY6YzdFVdx+HXWetUzqZvaHUO/
	 DFqYZl8K5Go1WkgLz/+IsKEz/CGHopHo3DZvvdBro6CLl3Es6AFKF29f5nIAEYujlKYMQ
	 caVA5z5nRXhx0F+WPlRVp+gLB7dFMbJpZj6YGf/5hsOEPP9tBPLa5+RsPojV2+d6HDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796578704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qabb5UQ6yt+4AqPVA0zRO2PNqqRscRvNUSD1hQ36NMQ=;
	b=RiqpPgdqM578OCqe2UCLI5gzoJ3XMRNYPyC6XMuV5+c0zxmHzcEp14QmZhYJRvO+unEE
	 5zd0d+Yy2zWiF2OMArSuL+QJz5XtIhyeXq0A37w6f5fNGoMKoUKucMEzfdXPFdsNBqG4f
	 H0GU9tATYLYlp1iLXCwunOHsMiz7JZ5MrgMVqgXQHsaEWqS+4fdkKNukTGfqpf8QW5WRz
	 5+zPTWbWszWucmpZRZa/rqMjcqgJquvRweo5pDuYW+VHlox00r5BwuBfhEkRBxb50pg4D
	 fVUyZiddIvGhlEDSMMdqCybCGgUgiaH0cZk3UFG2WechgLZSfvjSIwLsG0kd8jSXk2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7C5B1F00A10;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578704;
	bh=Qabb5UQ6yt+4AqPVA0zRO2PNqqRscRvNUSD1hQ36NMQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E1WAVx7jsAVRRjFnNP/gQZMQyML80uHAmOxqmP/VetqkTF0qYJ95iNTEuq3qlcL3o
	 BSTV5abr0U+6rvfdoeNzRsIDMAVaBR6Kp/lER3RnV52SflYWXzQORXmJLdwZQzJdmX
	 /fIcYkvxkZnnk0wn61OCDZ9y/Xmcg+Cu5480lwT6+Brs/5kqPeHo0/g34Cfk0a4M06
	 NHqeGP71Ni93dzqGMEqCloceGHifjgedyVnUdO7+fFTWoC57s+x2n+r95ecpZ4IWG7
	 xqwNOwVlvyQjj7zIyf4X7H3zk7fdrebLUCklboWpWtAF83CaNTFaMbylXk8vGORFl7
	 shHwlXwaWdQ1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 720655082C;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sun, 06 Dec 2026 18:38:04 +0100
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add Mixtile Blade 3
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
Message-Id: <20261206-rk3588-mixtile-blade3-v1-2-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=893; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=TBRSUCjwozvfeaDYU13ZEARDv1Mpq2sPYYf9kvxgCBc=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFZ2LD881fSx3pk1E9jEf2qBz4HWzcREby41Cd
 scmTAb9tPSJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxWdiwAKCRA7Xj/jnsft
 6UavCACHXIwh4t7aSvuUysXUjnnhSbWNNmDpJ9CAOa1vaahaJVDIl8XGe+LHW3eVqDzaFOdcdwp
 qH4XVtQInKlglllWm6+hgPgBWZIPf1EdMAOUtixL+hA63YiPEjXg3S9UJdV+RbaO5OQ5eMjmQz5
 qFXutFYBRHEaYFa6IvTal3S7whFrUlTvCjP5hayVWBoh7bpBt4LvobXsRIqPW19cZb0P1AgyBMX
 Qv/6vauyG4SR+8410VXdKJKkk0Q6hevcx6FtdzB2i6ZWUMGeKeAAk/KB8HzmYkhgJUdWui0DFwE
 CKb7kY3IOsYL43TUOQ7Y4Yb/66vFr0GBNg7hoac/YFlyBiFQ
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
index a24949b163cf..bb418bf56eaf 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -864,6 +864,11 @@ properties:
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


