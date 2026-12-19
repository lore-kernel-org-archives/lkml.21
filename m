Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677956;
	b=mqlteMw+BVNYhbd/gkBvliBTu/wJzw7NXO+kKSsU2ZWOaaUDu03kel8Cq1Nx4deAykRQ
	 2WrgjalKlK2gdxFCOCIeSnqYtB/zNKL4P3kBLWWGk5ZiwJCvGol6pP/K4VyMhN3en/qzk
	 9bCzgNmikTQHK3JB0no7KlHersOK8hnFtrE/xtKDPZgVXwk/27qwBVWbAumBog0IL8ZVq
	 nodolbwiaTjjb63nFp3zptl9OEzL+FCIDDO3CZOIptW+azjFmIl7rwVIhTZ9S7H43xQcj
	 fG7pZVy7N/tCqbjzfqs5tAu87DtRSFqIUZyvzxg/HE3V22aWJhY69tsda2466FLcpYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677956;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rFvMJa8yRN9FjagZ7ePgXKGCwUJJgK1tSLZY9eK/k6E=;
	b=QNWM6yYRa3KRwh2Lw3b6L30dogP2BnpX7bx/jsh3g90KbZzuxZDKVPoGqRn0JfrB/n1e
	 hE7Ot7cyexWVeTyi9YZLuo8VxM76aphNiJ7QwvpV7KFHtF4590PRHhaMJMTQU2BWHpdfd
	 1LL70BjuB1k0CZIeep+X/Hs8pSYPn+HJan+n/nILIsy7lJ0TWbgJGOVvh+t99UXwiyPU9
	 rw+0uujS9lyHjlhk0pKhVW9FerbKCDgTbdBhv/jEgNzgjBWoZd7mYo8sIDL40yYimXa+w
	 9OBLc2RgnyfuzjHqWkqMBu/4hxPuP4TG8XvMaFZ08Hzy1fWAx+iG7dYLfa9y7RdHayw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hUq/sPE3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53150606A331;
	Sat, 19 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUq/sPE3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677956;
	b=AiXayCWXwx/uX2GEVCR6M2PW1I+T7EuDWtgFzRzkofGs+qsoqW2ywXs/KEUhLMbQpIoz
	 LXCEpLKPPa0DXmIccxJmHT0px4QS538D5kXxRlePG6Y2GWcqBZUyZJI1NABQLVPAmCSPA
	 TQ5KFk7+aYNzUgS6FMvg1ckB2RzC+ZGTcRKZD/V6v402Y2v3f8yCWWORbajqQ6uh8TzvE
	 /U4sRPSlJPHPnHMKTXcRw+M0OjjO+ZlkXIw1t1GkEywRb4mxG1N65YEi1g+TWxl6Lx1HZ
	 ZOgt0+Bf3nMI+YBUydn7+eGGc/HFa6ejSh0GXO3dVY+4++D2mwJd4mJQ/ZzghKSl0BQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677956;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rFvMJa8yRN9FjagZ7ePgXKGCwUJJgK1tSLZY9eK/k6E=;
	b=0W4Q3s6cxcxAC64oCGaga5lxSebhOjXrV8NHXp2Ad7KmOt+EQIlO9PbW1P9fYe//VEBz
	 RLnuyE516X2GgRsMrjXbIb3fXhpS4VVgvbenzZrkWWH6x9dMWHKNarVEIngJoFSHHiBQY
	 ipCEoDs4l1STcUB+86YSgcG/cefMQ4PCKN5AATymkZZb9fI1YbdQ5IKVuhDOQN4HluC8T
	 RNmgR7HFopb4W188F+jvt0gP9EaBshcHsl2u1Hm/C/y0u9397821dvjbbGMAzh4s2pHVd
	 e4JZ5asFfZD9L0HqNJDNOuOi8EK9pCutcXXjZyp4IaMeTVSbzLIz86Ad/D6pI7nBkZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D7AD1F000DB;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677956;
	bh=rFvMJa8yRN9FjagZ7ePgXKGCwUJJgK1tSLZY9eK/k6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hUq/sPE35zRWnWKKpWCNe/oTj0p58yThdRtuFYvysYxXAGDSKXRQ4Ia+F2rMVLNIu
	 da+nolfWFgC5dVuGbrf4ERoDJKLqXeJRuSjN6G/DmetRtlEkiQF66djHAOX1uGemS6
	 SJtur5DNI4M7Bne7moF78b1tM6PhhO16pX3FkEYaB5+0O5h3sA4FwgrdwT5diR8vT5
	 n650laFGfKn8Nktj8BvyY9/GK8vcoWZjbKmeTu8BvuPS4ur49Bt/Owr4DYvJH8MqZI
	 G+5CjvWJyKe/F8D0d3tY9FEx3BgOGEh35I3ambp75naSHa1pgD1lyAbHdQTvVug1wx
	 YvndkqwxHOFmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19E9755826;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:09 +0000
Subject: [PATCH 1/2] dt-bindings: reset: amlogic,meson-reset: Add SC2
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
Message-Id: <20261219-sc2-reset-v1-1-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
In-Reply-To: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677955; l=1165;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=+00sIEGVoXxjqMtnDlrBc3pmj32s/1JYQzOFUKOnhuM=;
 b=RI8sL0+wx9d/D9x1kWBdBmyxCnffD2AVoAmvzeQfNUHXoG9h6k2tFg7iCh4Km5ZCS1wOja9li
 b0aiQcsjxkQBxze78BmLDocnLrpFtEWZoKT9ZQhyWAmkz4FK3NnAZuM
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the reset controller of the Amlogic SC2 (S905X4)
SoC. It has the S4 register layout; the reset lines it shares with S4
have the same indices.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
index 150e95c0d9be..6b8e36dfbaf3 100644
--- a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
+++ b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
@@ -19,6 +19,7 @@ properties:
           - amlogic,meson-axg-reset # Reset Controller on AXG and compatible SoCs
           - amlogic,meson-a1-reset # Reset Controller on A1 and compatible SoCs
           - amlogic,meson-s4-reset # Reset Controller on S4 and compatible SoCs
+          - amlogic,meson-sc2-reset # Reset Controller on SC2 and compatible SoCs
           - amlogic,c3-reset # Reset Controller on C3 and compatible SoCs
           - amlogic,t7-reset
       - items:

-- 
2.43.0


