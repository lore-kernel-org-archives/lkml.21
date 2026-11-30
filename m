Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018432;
	b=d9Yf3iiawFETFhPzXyEV1jqmPaXOpuB3lTSzxKOfg7PixfNPPIPig97p5FnciUN2bejt
	 EAL3Sr2j3TzNQck+LBjc2y0LO4rGZ5rn9IX6qZt5/te9j6iaUCKijR+8v16gFtXJe0oW/
	 37NyFjGYgRJX19PL3MCeAdUKvLsPj7/HmoT7x5+gtoSlotMcc46OULQIqcnSt//CVOQfZ
	 8Pfod/VoKRMX1mp/uqALAPMfWnDWB33vFD4GmAEEK6dCuH6e/f2+tIaB3ZOEkfo0CgeEO
	 jDKWGF+B+v3zJm8ZajIX8XBS9IAkyD5kbXmnSx2Sp6NnMdNiKa07JFi86H2jLTLv2Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018432;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QrWnLWXptaI7oriXMk4Ca9YxiNdEuz+8bjPeLHA7FDg=;
	b=MUVGCwlwgtKmmfxzSzW+GBQTc6LncY7X5EiErZZuIcaOQ26C1NNBFPOx40y4H8Gry25A
	 8P14CjNAx+SJldZnCKo8wOp4ISc30lXOZu61b/bw+dTjgY8tulBruhQXe6qx9l+NspYI+
	 6w70Mv5pjV+97rbIBMJojKdvtxd2rguz79wmFdz4q7RQzA9eLg9XSiUpAV2MhHs61ia8f
	 2H74DIKaGZtvLJHPxe7YW09adzIK67dn3kpHu7G9JMqX2nLy7QaOr9lO4JTBXZck487QI
	 POkY2pyAi29704Zv78h25crHLyXsyWneTdoCYWe2xD9M7g1ql9RCfQkiMlaGjTTeTlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6XPyGlb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9C3606A339;
	Mon, 30 Nov 2026 06:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6XPyGlb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796018431;
	b=RqovTf3AOimCAwVJwvoY/T2DMCuTg+9chWo9Ui+HxXcYOaB49sQc24zrVGZvr1Vmu0e3
	 SZDyFB/ZrS+YU6KoSV05tW1jHs5yFOIR6WwH0ISHh8fdyIXJh8g+jPaMwQmRIWW2Z3Yrq
	 kIRo8mjZjkS3XfkoKW4eGt84ouHCeqta2TOJ4aIHtD3U0Nq0+1J4xgMo7x/urBb0ESCZK
	 vuSkeHSorerF3v1Yo0e1U0euWBxS7UxmCaK6BJpRl7cuOhC0i4F1k1IfqL4a8VvD/Iccn
	 zri2hgra215OymmUbKoujxRsmkqIcIiZgTP3RZLw5p++RETbs7uTfL1Bu7ME5Gqr6AQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796018431;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QrWnLWXptaI7oriXMk4Ca9YxiNdEuz+8bjPeLHA7FDg=;
	b=gmt1FSYkw9YOQ1KekPs7z4Z2QQWtITqRYeaVgAWQaK1guWvHlm+UZOXm2BOloNWA4zvL
	 YvgGG8qZliNVvASfH8VeBuyfET6evYuAR4/p56XQ/mfA5XY61Nl2p7i1XXkhfrkExX4Ph
	 FKEaM5kS08pASM80qKwCLJGFSzLLOs32OiBR3S5Q37jyB7c8PNdAYptxgQeyI1xhyZJqZ
	 LCkZaybehEckj3+f2imCj77pQekvpVASO0B/JgujAQCvby3y7c9jToMhS5kzN1S5hPLPO
	 TyMQY98WDGRtjn3rJ4N5btyjuXrecPfpLRvK93Pc5LQl0K0mCGNXzKTMVAxNj3CNwsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EE3D1F00899;
	Mon, 30 Nov 2026 06:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796018431;
	bh=QrWnLWXptaI7oriXMk4Ca9YxiNdEuz+8bjPeLHA7FDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l6XPyGlby3mtb5JZkXcLQ+V4Hi9z1ZdWwA/6WQHjANSgIWZczQ5epU0rEj3eKFWn2
	 00T6aWxhIO/ZFMMN35oNgKqRbiUdsbc9mu7w7IXQAm8985fowPMC53TSb6+6y6zDay
	 Rq1RzANMfW9VGfmmzxSty+MdqWBHiwfYyQwHF761GHWQDq/fWQIuhganUMcOPH/W4K
	 qC+h0g5cS+1F6hoeLxS2g3TQhxAPHEfFr3iDyckkmECVty+kIKVs2ND5eNS6Qi9HzV
	 q1xJrSyaHvcOsPIjl9UXPSg5t1ikUtT5ljkTp4ZWwbqgbYYlkGbTY1WbHnqktU/v8E
	 fElXcVIXYYhEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFB6D4E6B1;
	Mon, 30 Nov 2026 06:00:24 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Mon, 30 Nov 2026 05:59:42 +0000
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add Razer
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
Message-Id: <20261130-razer-edge-v1-1-7cc9274057ab@fromdisposition.org>
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
In-Reply-To: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796018424; l=811;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=lG/mel5yQVFoK8DE0y28/tGK1uqIE/adjABFJlCpgbI=;
 b=9Po/+63rU1vfo2359Ph5VfX8eO2WDAh92mbYsUk/+8XIqDtFqDzJrmym9wZHiFigvGuLQCIfa
 yPygs54MPoCB+IT4se0pdPhOGDANVJ1WKkns0EFX+WzNhU8mZFN+VVJ
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

Razer Inc. makes gaming hardware, including the Razer Edge handheld.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index d307d3f62..4e11de551 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1435,6 +1435,8 @@ patternProperties:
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


