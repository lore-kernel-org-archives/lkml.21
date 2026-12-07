Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796686497;
	b=VGR8EbuPp71st4aEsvDpbzp+SFCVc5RksRYcYh/WSUzYIxJwNlSV7pX3GWntforxyWut
	 Q3DMnG+pZKwzzX0OQI7ykZV7ccQRHBH/ghqYm2DI7st82JoLaTz4gqk0JGNDZqynwJoNn
	 rPHmL9KQwtzKNMNnSDUUg6siNwEUOPWhtbBS14EnPO/5YL4uMV8t0m4BvcurnzRq9Of+l
	 Y6pwfWZcOK/wnY92d88eSvygExCPzvZskHrxOAmsCP0vKnayUzB+KFEDkGWAmkQLfAZ5/
	 lz0to8QUgueT0LcLs0i1X5zU5IQz6jOZpNT143z/zSsyaRJ5oxDggKRfQmB76K5Xflw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686497;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=35sR7iD8pqAwy7JVVQNzEBk1Tp1XKdtujjytZ1k0HvU=;
	b=nQjDNlAAc9A57riX+xN31fUCztK2mQCJbZHoU8N1yuYfEK4EciOuMufq7PKz89LCYMmn
	 t5aGA40/TD5FKr7y+3gLOZap3IXnRHe7KQsGPkOAzqiiL27Nj6nSNUMu0GwjqWJbkXsLh
	 BBbvbBJCnnLn+Io+Rgw6F36Oa0iW/kdpcoNhj0kPouNZ+HUaIgoOPMhl2V8WlVyZShBWf
	 jqyi6WNAE1Tvw4+w6TAHyfTeKnbbCTsEPtA8N2n4te8O0xkB7qOMtOlBMD/FmFltG1mPM
	 AmXBNosFfY1k3XbV1aY35A+Tp2wxTQ5OvAhjxPPCsSmr9Lew12unfYafF9rTRcxCgaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgRzZ1c+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D52D606A338;
	Mon,  7 Dec 2026 23:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgRzZ1c+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796686497;
	b=IJhnBiHxBkCSAKj7jCTtQAtozugY68dKN/eaxUsUTr20D8zI7ZHJm/QVGfA6JfTbDRJB
	 gEt/lTb6MxffVC4GjYy0QptueQP73N7N3dsmFA9sdM3syFpL26lpxfLc7xdhC+xktPnPq
	 ELoHLADzpIKYuFkW4/sfXG2LfFSoJEMErGiaFTeOfi0aElG8DVkq/K2DN4zCFN9+eZgpJ
	 EWdcygqPJSsjRJ/6Y+gzPQuTgBZ1JAL/OcmiidB7rnCGRXEz/NkmnpDWKZLr95lwrxfhj
	 mKpN/SsGZ24nP7d3jvMCG8BnZPxBtwySRxgsXjH9p5irecY5EOY6bB2TD+v/v/lBJ1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796686497;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=35sR7iD8pqAwy7JVVQNzEBk1Tp1XKdtujjytZ1k0HvU=;
	b=gvi+l/VNeNrZQIUM93D+8ogOhnhOckMlHtDl3EfWQdcJNXyRw3DHRrt3rrdCdaQoQtcR
	 8Gz03GKfyxGLhT5J9PU6KSM91vHzdjh2/TsPayFLE1k1XyDuoVlQN+GSoInMLl/y5y5W6
	 GweUrLg/CfPpQ/dKnlA2WmlSHESG3wZNKxWCsNrYkSwgPDCEG2T1bybBnEZV9d/dJjxHP
	 nJRFuqYPvUsM+hHYFGP6FXoldfMGmIKiAwMVTIpixbsorbwi/kA+Ujvf9KHC6eCQVcX/A
	 rd56o4R9GZHZD4zH78DkxwsCzFLlvu/E5OIDaaCTYlGn6bFELG3PZJk8Gt0kW/6Ih7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B99C61F00A06;
	Mon,  7 Dec 2026 23:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686497;
	bh=35sR7iD8pqAwy7JVVQNzEBk1Tp1XKdtujjytZ1k0HvU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LgRzZ1c+DpeDypL0l7aNGPpXhn9Y5zE5WbxflLgYHIAWkHIj1AA1C0gqOdLviv6gA
	 vu4RkbMyHbTqkS2NuM7FzD0egBOAWcJl5REh08CGwWS7UTr2t0otK6nUwbaEWxLJIK
	 qouR9aCAN3HJ0tks7Z73OQlfjp+f5mlq9SpR4VoMuxT8dQMrPMLyRuhI4Vp4tXiOGp
	 79lW5B+tdUBoMCsSJF+FYNiZ5pt8YebBQdna8XtgwXY66gcQoyFEh9DhUK3AGRAXWn
	 yTZWqC3ydFfRmhhvpOPYKAXhRE8YtvnGVaOEhGtR3BXdiiP+im3CW8O+nwTJdgma7Y
	 ddASWUi+6LfbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4875750FA2;
	Mon,  7 Dec 2026 23:34:56 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Mon, 07 Dec 2026 23:34:28 +0000
Subject: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add Razer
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
Message-Id: <20261207-razer-edge-v2-1-f45990f9d4f9@fromdisposition.org>
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
In-Reply-To: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796686499; l=858;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=hII/W7BDPUkRezNfm9XR1BhkVzXK9breRFq7wqZEhnI=;
 b=QkPxY6utmvgJ8sovM9/NHnmzAlU1qeahsIc6Rf1urLYYAGoTpvy+0JWSbKJGHuwfh/ww4/Fb8
 I4CxdVt8kW7CDxcpU7yg1/0CXVfKFG5uv/S4bsTIhBBbxdUdN8SiPNM
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

Razer Inc. makes gaming hardware, including the Razer Edge handheld.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c7a61ccc..704eaf9c5 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1443,6 +1443,8 @@ patternProperties:
     description: Raydium Semiconductor Corp.
   "^raystar,.*":
     description: Raystar Optronics, Inc.
+  "^razer,.*":
+    description: Razer Inc.
   "^rda,.*":
     description: Unisoc Communications, Inc.
   "^realtek,.*":

-- 
2.53.0


