Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772963;
	b=w+aO8lYBUhrThZeYJPiR/TsoXdR8A3gcg5AJV686Qggl6Y5cnNWe+nOJjajZ/qy61fsN
	 EAN/Lj20/LH4x/gZiVsxYozFl2smGwPJ3STPHjpF1L4Vxk3sx7kdMWW+U46Qrp6JhGbPn
	 wqg8w/H3t5Z5N/mh7JqfX/6TmISgD30K7br+U5pL1TdwIxEXUv+k8XGSIOL6l2O63EaK5
	 mlr0i4Qa5YsFphhzcdbCRDu73E3Skl4FqoI9P/frGmtRbpB+TC++Z8PCuzwntnU7B8XDz
	 ohzDdLOBUnuNS6Izlaz5rKOBjPqvYrj8qlZszR2tdeoGkRCs/G89/gcnEj9Oi3VT8WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772963;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l0RWIIEaylCAH4mvTfj2cEK7ekr5pQ2ouqK/ZIqLPZ8=;
	b=caEvInHD1ug9BMwmubdwpcAS23s1L1min9tgFI8B1711pT0BzWndtIdvXliZ/pIpuR9q
	 D3NaATOnPliyl/vQQhnQCeGJQ2/tWvVJxB+jicw0Q/tQJqOBgshjklZgs/H7KigThAXFX
	 yUqGaf/L35fLq7/jqj78fJyjV0VJL6+/XiJO0A0SYTDVLz/jfzMm2HWp1h5lIkjJlbGHv
	 rEct6fyefjdmQL91jWHuc2JuscWlP017Y6McykRL4prxkjAkPCdRV7nAXzKWhcoaW3zFR
	 dUsVUgrDjitKlNW0UpJf88WCARVemyJ+Ws1YKPoLVO4mlCd23SuFuRuHPIYiYYnRlGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwLOs0hk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592A0606A334;
	Sun, 20 Dec 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwLOs0hk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772963;
	b=iIDtdciEcqjuI5HU9kUnx2mUUEdq+hrBxqd+q4xqWmv9/W3/v3Sd27WXoiuK9DZo6TRd
	 VVl8rh6e66fx6jpk7o5OuGJ8sQ7vYiP5dlTaqyLv7Kq+pPm8lc/a0vvpIOcl14tootHsQ
	 MRPJPI1ep0EkYBVVhDvjOoRXmmIaYu4nIfzllqKSLQ9a79fW9o98Xq2uiWlndPhr3xmNi
	 DRpg2Fn1lbGkk/QwsarZzcBbphI6GHhJtgoYf6LJRDOSSE8mA9Fp7vByvuIKnd5SeSX8f
	 MXXAuWh0ecBlr6JPlIUlEWTKn21iz9Atxn9PnHVyORbE+kYsSfaIZxeDc8wzxQMoDtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772963;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l0RWIIEaylCAH4mvTfj2cEK7ekr5pQ2ouqK/ZIqLPZ8=;
	b=vA3+lmKIUZQ0hm8z7mmvYoYC/Nh26KfxyjSJsLbr17ltvNAjLP+OUbnJ9oS0RObm9Vc8
	 XW30S5PXsmOQBXr/V2bbtQIf3wdTqQFYs9sKEnn+ehAvmZEMQFS3M1nxuwHx3o64Vci+h
	 KE5qXssAOweV4P5RDfk4nYMLyu9S+y1iR+dgZNAhGcJ5hABe8wXQcG01/YYp71aA0Hh+u
	 iHMyrt86EuOkR6vP27tLGfc5xujkPHDt62L8OQiNtCGWtEErV9qnHFrxlVUF+w7I2LRk5
	 leXrQfNIxmvvKMpqIJo5MdKYHgKiWYD1msZ9+7dkcaTMbFap953BULgY2Bvj1a+gD/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0A0A1F000DB;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772963;
	bh=l0RWIIEaylCAH4mvTfj2cEK7ekr5pQ2ouqK/ZIqLPZ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HwLOs0hkobz8I10x2/m3SUZ43WiohMqVrJ7SdgxiO6b9oNoGOco2o0TDqrSp1EPuz
	 tZwnqe87svu8JuvVAJCV1pYl/GR3iH+zmqFRuyybe6rK5lg3fZS8yvROwdOvr378F4
	 hDi1TOoO3oqiFN1+7MablCp+zC0aELqbARSAivtociRHUS8i/h4FwRE3XLrfYaabhV
	 Eo5fG1ZxfmKb+SmOveaxiazWugiT+r1XgZuWA3QkXH015ZNWew48LU8xmUKpdDK6MK
	 AJthALjGs0/z/cF7HxLMdpev8yTXpRGkkYiiSl6skisQNx7XsH5QyytKLLVHeaA82o
	 wwCeRBcuwzx3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D5DB55CC3;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:22:40 +0000
Subject: [PATCH 2/2] dt-bindings: arm: amlogic: meson-gx-ao-secure: Add
 Amlogic SC2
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
Message-Id: <20261220-sc2-soc-v1-2-0aa7688ec65a@gmail.com>
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
In-Reply-To: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772960; l=1013;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=6LLcoevUI4AiGzex+qG18zrpZbCPWC6asSNfG1F21T8=;
 b=rtLSmNkYJvOSQTJ5h9gCbrBK/5mnBPBJrP5cuA0PZBZPVBQEuqugsPRYJbAUmlO9gYWMNCQBo
 f0w7GI2b9x5ApA3zcQkA/alCV+oBv9f+xSGAVlyomLxVwskWXVuJPpi
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add the amlogic,sc2-ao-secure compatible for the Amlogic SC2 (S905X4)
SoC. Use amlogic,meson-gx-ao-secure as the fallback, as on S4.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml b/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml
index fa7c403c874a..4ae71511c6cd 100644
--- a/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml
@@ -34,6 +34,7 @@ properties:
               - amlogic,a4-ao-secure
               - amlogic,c3-ao-secure
               - amlogic,s4-ao-secure
+              - amlogic,sc2-ao-secure
               - amlogic,s6-ao-secure
               - amlogic,s7-ao-secure
               - amlogic,s7d-ao-secure

-- 
2.43.0


