Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653024;
	b=dGNopdGVkV+U198Ym30/Q08JqzwMV1bvuFygS4mcB4IC0rBY/aFfXiowP7umY9Ko+dOc
	 rDFoMmVD9gI3fQG6m+JAIjcc5/anjQ6jHalHKc5rpnlFKTu5mu46C+aaEAMbKEVER5uwJ
	 NRcOnjGL+OL/MCrP+6VlI15uxdm5/HBZ4dz4KYTG57SIlbG96nmeBvKNXntBHzFq+44ba
	 bqyV3JJzKPDzn6FQm6fuBXOsTytKjtdoDRmJBVQ2RN/OxRKwiZcrto6vikrxiZrv1ML3g
	 UItKkdgUpLH3w8Q3JdEBLgPxOCt3r/6nwAPfQGT0hMm2myoddfe6J4CE1uuuJCXoaiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653024;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRgnPrnENoFlJ52QsmwxFLrdDuDt0K9BNAY47rb9Tuw=;
	b=tLYIifw16ExY3MoyIvDdVY9WXV50bR64NyF944yrEjpb4RBIY3RFh1GdP0VJRkM139zv
	 hSyLCIH0RE6LrzS5cGrwUVkZZyXeSqNH/mNGi2u3VF/xrMGrGOklS/qC/fzEvnh33Yo9K
	 kzqrJvgbCktRy8ZruFOWHtNw1qKKhVJ9sn47rghEt+8oTIRk0NTrFKNJWI/c+tOShAyyy
	 EmdVw6s7ebaCneShlhsI8FQyw4RwQZDfOittWn7hFA1oOKydsaE/xo2hVqhkJWI70J36b
	 6Shh15vjEZ1E5YntftlfLc50lyKCHbiRT98WKTxtaLlPjugtoPajO/10ZzqxFOU5OTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDjPa4+2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9D5606A33E;
	Mon,  7 Dec 2026 14:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDjPa4+2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653024;
	b=vm442mWDpzT7tyRMFbxqR0/c+TvWRwZ189nY8ZnBnwmhL/LyLSfKMw4vPMlwMkOhZNso
	 1I9pDiZGVvF9c2BeJr3u8HOrVn1OqCTNasXo0GqgyI2gpWxxxrBOY7M0eQb8F8eO71PV+
	 6y2nptd19GOV0lKgfMMFYQ8x6hqR9bftbvrHoVewVUes3zvAsHYeh0Zbi/kloZQFLubTh
	 xYu4rkIfBMcRQXYij8pdOgh+DmjSYA+etflC0IDKVv4oo3ZzD2xTrdganu4b5AEoLMl+g
	 tAJC61UBo+Yi2bnywQ1RYdkib+TyUUzGLv3jszUKC7pZapueOeAIq9wZA0wLj6Y2Mqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653024;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRgnPrnENoFlJ52QsmwxFLrdDuDt0K9BNAY47rb9Tuw=;
	b=NSxFz0W5a08cdTqId+n1srlSSiap0gVx26g0Zp0tCG4e1WJkcibJGBCx8IpGktUDJJ2U
	 +cBLqaQP7UE3yIQosLEVv9gNUmuqLK9Ztuj2flohg7wdV3kiHSfrHuacAntGyZBP6rLHY
	 Mc8H5+svOmZUsBZDN7EySv/iIO18QKdUMEcugaNkz0lsCtNqWeMMhiWPaVuCLXOV7O2mv
	 k3nqrwVAn8fc9IPGR7GHroI8KH5x4gyhI49n0kQWpz1VzK9zvOow8s3/Q3XeLS9b6DZWS
	 4+VXddHANe+eooQy2LFziO2TvqkDymG9uOsap689uv8Ixbe/SeGd5y8G9nh4FAcCplw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 541FB1F00936;
	Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653024;
	bh=vRgnPrnENoFlJ52QsmwxFLrdDuDt0K9BNAY47rb9Tuw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZDjPa4+29TtIPh1gstEZAck52mfIwTRHff5n7miUObfUYNkMf9CDojLNoSs7TSETY
	 RzTTDBvLjcYkK2/C+UZF02opIzddi3d+g3EPuWBJgP0YN66wQ0i6Od10U7teXd8ahS
	 h+nnnjRaMVik1FNz8bkZvuvREf0yT2+UHPxkMNCzcpQ6MvOjeRihL2vKOZxq19Se+N
	 4KOY2hH9f9Qfx/bGRalAOHrk3fHfdkuXgkIsEWcZJm/nbP8Ud3jKGfNUwJbaBZJSew
	 8naoLPj7NdPUb2HBWrJfCWZTTKDprJxO37VaBORIezNXPa1Bozd+qE3TJcJuZsqRP0
	 MQRBdGPje74xA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3B9F50D6E;
	Mon,  7 Dec 2026 14:17:02 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 15:16:57 +0100
Subject: [PATCH v5 2/3] dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5 Pro
 5G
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
Message-Id: <20261207-sm8250-xiaomi-enuma-v5-2-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=v3j7C+Sv9uOZP6DbSoUfT+gZFROn3RbmtH2bR4GEVUU=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL7b+7/Vq1C8+cmozAyedbVI/PUZtRy64q8kqa8Szn/
 eN/fzr0dJSyMIhxMciKKbLopQXtsQp++f3di9/hMHNYmUCGMHBxCsBE1roxMrT+Ub4s9HzPR05P
 3k1nnig/+H2Ed9O8YO9/Lx/I/g395PaV4X+CwMuXKwpm59VtLNrI4ewdYNTIadp22j/qkxiv7Du
 pSwwA
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The Mi Pad 5 Pro 5G (enuma) is the modem-equipped variant of the Mi Pad
5 Pro (elish) and shares its board design, so it falls back to the elish
compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 23d12e07e20f..fbd0077620bc 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1192,11 +1192,12 @@ properties:
               - xiaomi,pipa
           - const: qcom,sm8250
 
-      - description: Xiaomi Mi Pad 5 Pro
+      - description: Xiaomi Mi Pad 5 Pro and Mi Pad 5 Pro 5G
         items:
           - enum:
               - xiaomi,elish-boe
               - xiaomi,elish-csot
+              - xiaomi,enuma
           - const: xiaomi,elish
           - const: qcom,sm8250
 

-- 
2.56.1


