Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588679;
	b=azZ6Gm32uUoBCivAT1Kn6haMHZmk2+CV7SETIhH8go5MOwgpWdRrcHTSRo+d+6Akhu+8
	 7kjPGjdk5vHyCNUO3qeW5xMSxE5I+T1HuB89xgviN22Eq2sFMEI7uVG5o4KnwjKv3vezC
	 LPTFVR5OKWrhWXgSU1BlnC6cwYzCyjQUGCEgdGBPFNkPGJknAlQW8lwwBvBPSOcRm5Q0C
	 gOP5qU1ZXrU11d0VnxYY1AQXmQ36hFHNkZwu8vRek7mkLrQBELkwqfBOuBtmIEBWDtXPj
	 AR8THhPOKEyVILcAVEMq9Ydt8vCHNloA35t85o81Q3dLZMVrEd7/KdJ3KgVa8cQgTbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sffK4KZgOXwZBHx6nmbRwhcejN9+2agzBtRw3kBScNY=;
	b=a6K8k73LYEeJ1VLkxEJLqqO6VlzaS9Ko8r1IsZZdJfoR0zSehjEL4fbHdh6cFfQLpccx
	 dRGFmthXg9xVKrMHupGceJoeDplongmPtuRzwyG6adhnRUDhMnndjTno+FEpvjJ5R6E94
	 2umkqdejArm82fvHriJGDqSWUuJ75LpKi4VJpt/QXy9tOcaBNCih4IGwl9lSUyHDi9d7r
	 j37fVckfU1LdP2L+k4XKT4YuQQTX7ugA3BbW3vSwoJckSzeL2P4QwyRvnCAisNadNLs15
	 fL0RojauGRXblGqX6ivp9TrddTggYHgs2V4qznWmbeT+bPcZjs9LHb1zqOCzd0dvUwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROHptjMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016B2606A321;
	Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROHptjMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588678;
	b=hkjc0pKxqEW5i/SLnZasMx4TJaEzK4IVKn40uLrL2bb3YJf/RaXP0D4ZumrabISzhFoq
	 LfD52Wpzw7+AXuICQPyhXvsA+9EaBbjl1F8Q/ZyG1MLmMUViDeaddAKVw36OsDHemONKM
	 FXj/kho/4STlLgSLj829XPZ7PvjyzkDRO+XUMLZP3+q3ViR/u/IkTf5EXgRVI5F30MFEL
	 MDr0eGXhyrInh1w+PDqext0tjVDDGMKEwULgRC6NKzPE9/8GpqwqZ1Q1EEeoRCh1ruQtf
	 nrB7QJ5yJ+19qVzsBXjkMRwPWFHbcG1SECpBXRjQ8EK9f42av7M02098SQnLg/ebw5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sffK4KZgOXwZBHx6nmbRwhcejN9+2agzBtRw3kBScNY=;
	b=nyM2+/fmB2nQny5dqPtTYqniREQASLiWSl/r93ept7KAPScOjNqyUQJ9U8s7xC8u9me6
	 urPSfK+7pMqQMgpFvFX4hWRr3YFE6S+l4c6hpe7QLVbnAGZ5ETS23d3PV5sZaFwldkqIW
	 gWsnQXt/Xnu7Cpykp9t3r8JUO57D/62IosyuiKl8s9mUwc0TWFo3nelYifHEsrhV1lo3j
	 8xIzlVLlhhVZo3bYTQUcXndTtCqDz56wncMgAKXVwSRD6nuRFjSsHFTLvaT0Z+xEvfVzN
	 j/E07wbyuTQT2AvWhv+KYZD7P3zw338PLh9QkO1X2OT/zvE14FK50bxAhkZX4kgPuUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AAA71F00A07;
	Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588678;
	bh=sffK4KZgOXwZBHx6nmbRwhcejN9+2agzBtRw3kBScNY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ROHptjMsB05m1L8dk4bS0hSDErCa52+gtSimZVk9mCaTEdOf8O48TyPaDv135C69i
	 rdwsiQQ7vpmmkFo257ZsoT5ogsIR9x0DgXKz2fsElu3OnpEgu6p6MBqAgaPPVNRunX
	 6Ueym8v9d6mZSGpeVvogWywBGoT4pthnt4R7q4kK/aHxmR7Wx8igw0cQhzsZ3UBulR
	 3za9sVpFoH95ZMNk+keh6XOGa1Vs2noI6OLSNeZYqHtdhs2ks4JL332phdTDhlD972
	 KyVtv8kC/67OVeNGj9NiPWimt5mQFBsZT8MAATUlPxTNTQ/v8JcgVUKM1MMVq/rgPe
	 k+aDY4Av9tyvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E3B750914;
	Sun,  6 Dec 2026 20:24:37 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Sun, 06 Dec 2026 21:24:13 +0100
Subject: [PATCH v4 1/3] dt-bindings: display: panel: novatek,nt36523: add
 the Mi Pad 5 Pro 5G panel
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
Message-Id: <20261206-sm8250-xiaomi-enuma-v4-1-1128494edd0e@dawidwrobel.com>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1225; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=Ey/jhIR5yOsA1qck4RWHlD0dxU1yOjKgKa2nbGW9qWE=;
 b=kA0DAAoWynV8R6nV7u0ByyZiAGsVxITI6JNTmCJatWdEj+8O3jIvglj44qNupKGTZsQ/WTl01
 Yh1BAAWCgAdFiEELmZSvDpT6ffu6PtXynV8R6nV7u0FAmsVxIQACgkQynV8R6nV7u1fbQD/dhAy
 VuZYw2oYU6niAMGzleyNKP8AceGfYr8KsVOcu0QA/1pLRDyJgZn++Pnyxm62UsPkJfRtVEvJzm0
 S9n/ApbEB
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The Xiaomi Mi Pad 5 Pro 5G (enuma) ships the same CSOT panel as the Mi
Pad 5 Pro (elish), so it falls back to the elish compatible. Give it a
device-specific one in front, so a later difference does not need a
device tree change.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
index b9300a1f2646..2f3f34d08f29 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
@@ -22,6 +22,10 @@ properties:
               - xiaomi,elish-boe-nt36523
               - xiaomi,elish-csot-nt36523
           - const: novatek,nt36523
+      - items:
+          - const: xiaomi,enuma-csot-nt36523
+          - const: xiaomi,elish-csot-nt36523
+          - const: novatek,nt36523
       - items:
           - enum:
               - lenovo,j606f-boe-nt36523w

-- 
2.56.1


