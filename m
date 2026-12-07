Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796686498;
	b=QuNPBg+xIY3N6PbiaEYs9m9Oxgv9+Hf7G3st4U3Wx8rRriB/sPa3vI7MAxYeWCth/4LM
	 yhvxJOYqINDbj+sdQhvvQ5MlxVAkCYKB8/jBJDuucwgm6LCsk798Q5K5FFVkXI06+vbyl
	 dP2KfkbFLD4qPMPfK48Wlwg/QRdmG9u+o+zltkpyh+VEI1g8Itnjx6gqhQKZRf2/xYiFy
	 W0AII4OdjW9PJEOHZd808biX52+js3k/MufoAWVw/+0ZvI94fB3IRfNmdrU/yC9pSln1I
	 wTjcbMkl6o6PCbRT+Z2JNH7sm8ShDuqXSEHFT/i82fwtCTsNxZa7NWdtDAug1JuU5+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686498;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zh97cTgHn+iwtvbsDMbZAy+/nb3l+1/oNSdWixWeg18=;
	b=fbpleGFdmLLyNfpCN+Wxf+qgQkLz8GlnAMawpuWyp9/1GvC0wNr/OWNBu+sBcWTkmNcL
	 A+4FgeBeLk99oPFKf+Nsa7dmryi6sVBF765teb/IQv63KkjjOEprLXUeGqrWBg4toydZV
	 LC0ytebYmouC+Za4zZ8slsbe9xU583ME/Kd5Tdff7tmOMN6K/bbvuTkN8Vkif5g3V9wc7
	 r4orp6F0ZOq8jjTT4iTtPNlJM22bc8S2v118IYgMlxkiAnBRm5Nmkyyi3pAmKsk1kq1L8
	 Rv0a4QjuU8UC5yBL/C2Kzl/XkfZ5FG7e2fUSQQY2Ouxl8sMH0xKYHC4PhoSrW42lEaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXV+l9ke;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37296606A682;
	Mon,  7 Dec 2026 23:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXV+l9ke
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796686497;
	b=EEsD8yluthaFfevjZ34jYVFC1E+H+sDZQJhy55r4tPDXWLzgqHSW7T7MwNDcER8lk7SS
	 WHfedeUTh8p0slpFMANDyKiQBEYwnYDG5QNxGFmp4Nqfp+U+/PRKBnCl2V9g34uydyi0D
	 Lw5cWTY8PuLPixyVjEFuu3g2QekxIEH9LmP9TWTHb9woXSjvCpg5xKJyifwnrCO15rx7L
	 Oxr47xdidYZjwZdYP/hRrhMn4gNjlJw6GYpdGlcUO+Kgwu5ij1NMqI2YS88YoSvReYb9K
	 6n/4zPHOXMe3fsp77+osXjWGHOim8SrmpHvYJK4lm7XYJlgzr1HRRQLrzVMpFEUcFBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796686497;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zh97cTgHn+iwtvbsDMbZAy+/nb3l+1/oNSdWixWeg18=;
	b=UFr17eg4NONF7rQ0PdMioHLsgzD0bbTxWnq9TSR+LCBZkv5nj1Ojb5//NM1Q1lW0RcLB
	 EWxXQssDD2W6z2t7xm0usXAHsnJwcnbf9tJk+t0MfG43ef02KfKMAIv+JArPpSvKvmr3A
	 G6TMXVsHZNXWPP4ai9twkUcX/Ir7QebDFxmbQZwPaZ++IZJ63kxVad/K79+KHswKpW9Le
	 Y9sALF2dcWbcBj7/JW2IiWgLVUhP4VCbuHAnkaQoxH2heVmSZDxaWQYSl5BQ/2plMffgb
	 EpiCca6b8BTjhgb3X6wsUgp8A2GAXvBA2TnD3ic5ufqTFTbt8FKRMH+cCDrFIi0JhIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0B441F00936;
	Mon,  7 Dec 2026 23:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686497;
	bh=Zh97cTgHn+iwtvbsDMbZAy+/nb3l+1/oNSdWixWeg18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GXV+l9ke8wySO9RYx61fGFaQPQhI39sj6AdbWqqYu34HqFBoxT0gQoDcsrT6EKZay
	 gMZVOJheyTL/BUO5c1N/jujtcjrAuhcV847mcw2ILI08ltE/NN1NirYMANdH4T8tZm
	 05/qSYTDstqhumoEk8v9w/bVZ54NcCWI4xTfH+U0Y375KvsStkPZM+ekqiDhlTlvDD
	 B9vUFu09bomMfD07p3T8HQCkls+ufbohYSp3gOP3693aan8DCIj3afpqyTq/orsnFY
	 4glKfrMIh1Xr1Tu7olfkzE9OSpIWykrzdhJgPUrdgZB+D6mH66f5vxKCvXxsBEUy98
	 QbeZZPXCxBZ+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FC6150FB3;
	Mon,  7 Dec 2026 23:34:56 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Mon, 07 Dec 2026 23:34:29 +0000
Subject: [PATCH v2 2/4] dt-bindings: arm: qcom: Document Razer Edge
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
Message-Id: <20261207-razer-edge-v2-2-f45990f9d4f9@fromdisposition.org>
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
In-Reply-To: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796686499; l=949;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=S2HTJKMIPPgslAn0kZlOdR+YbmhbeyHctqxkvTnvd7Q=;
 b=QbqnSe0iBJaZc0Q90VyEcL2zdVcVsKllk7FHbNZZbqknEzWFCiD7rNs9VJLNHWcj9LMM/VXpX
 J51JyXUAVprBJkYjbmUGup81tcVLt7LCFAaD5vfa5w7mkIbw6sGEfJv
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

The Razer Edge (codename nicole) is a gaming handheld based on the
Snapdragon G3x Gen 1, an SM8350 derivative. It is sold as a 5G and a
Wi-Fi model.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 23d12e07e..8259d1add 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1205,6 +1205,8 @@ properties:
               - microsoft,surface-duo2
               - qcom,sm8350-hdk
               - qcom,sm8350-mtp
+              - razer,nicole-5g
+              - razer,nicole-wifi
               - sony,pdx214-generic
               - sony,pdx215-generic
           - const: qcom,sm8350

-- 
2.53.0


