Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018429;
	b=5L1ijCnB0KSdu8Uuw7UIySuAjintkM5fS9T63nj+6waHIehPZiNSfTw5Z7TRW4dlH6wi
	 Z/+gzNJlP9HOKaEzcUnPiuMP3j0Ltf6gJRzRlxVhG8Qi/PY3Tlwj3K8LMhGb0v1CmnDP4
	 e2qab1qgxfiiK3gZMONWYktpHsoU41rrFERqpLyJ+ENZZO4ILKmhCOJyWa6kJ0S4OlJXg
	 mV+vr/sub/lqjNZz1nhqZE5fi897j3efG1X3uOqqYA55m//04GgKxQnTTS9t8pSLrVyQj
	 vXyNo51OP3o133RhRlObkukmP1elbdbl5xCv2XtpxT96xixEvvbK7VlAWe7RI8oHaCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018429;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JAsEkvzbRwP/RyNB9iSQzWRtUfLd93NuBkz0+GIVWa4=;
	b=UqaeXvyiu7MDEcAeDoUHFyx+D4oDaFOc1TBO5LELaa9hx3P6aAOogi0dR7lp8mGdKa3C
	 G8JL3C9YXzmvXTTLOC9vdW8LkwGnHFxHg65Ja7LLOdLb9wl8MtYoMuo506cg51PVEVAZT
	 hKd0F9WnhWNkJ0DdSsxQwAwasYqF2FeK9lzZghzKVtI++nTcAsDTpOJbzGion5DLUXDYL
	 pLtN5qXhFuoh1aVeVCztnSLOJDmwHFZyjhn+famkkBX0ZkfexIvMb0axmUaIr7RsfL7a0
	 yT75QeB7rsoYbnlkqQ+IeRQ4q2AMlmzg+8ii1IJe+RvJGpFfycyhAgTTAJztokcrxpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmXuAy0G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67804606A32E;
	Mon, 30 Nov 2026 06:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmXuAy0G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796018428;
	b=cEOvk6juIedw6xBx7XLmWPNTFb/55CxeuSQ5ZhV3a5lNM/O8t2vWvH8pVXhmchEYg6Lm
	 EWUHfyh56YzApBG2iJ828W1KpaHkcM0ahJDHuM2zo+gKalIR4hGTdROelrLF1YjWCTbCC
	 eRYldeDULkLUYSg59e3VkqfGdYNzNqGvZ6ydILoqbJBc6TKGmYAynQ62LNR41dS+w+E4l
	 n/K3kHgKcoGTvdUYpBPOAhht+e2a0CpNAu3upChRsQAiUFg1WKu/tVdMehTlWnhIxlwKC
	 L2BxONhTT0HfOnN8kNd97z9Vi3HruTZvXcEex70FSXTe4LEnpfnwW6xGje2kEhcoWyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796018428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JAsEkvzbRwP/RyNB9iSQzWRtUfLd93NuBkz0+GIVWa4=;
	b=KBWZgfqeRcHIz6InUP4SPQv0w0/SLtxGOcIxZIAlnuLZmwbhxVib/q4Q16qabxQN0qlp
	 sJ6PIjC9jnl1AAr1BEaACei2dX3NZPOFdskpbGU9VyGegL3HBjzqoBOy65noLFN+4ZsXS
	 5jdhhVwUKH1LdY4szrMsRAvj6/n7zujpI/73gYE9GX3VhxRqPbYky5qS0+bloys7Gqpiz
	 PBAVkDdT/F/NiO9xyLkyK1tGyGXoX9TXOXXrqoK5Ca0Tr9qwwo1wkifQLbFeMeDPNfXf0
	 FkJyNwckUmOgHq5dSczo3xbLEoT64UpJ5Z2ytJq5tJRf6YP4rgpm3BBGfmdr/9vm0uQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FB801F00896;
	Mon, 30 Nov 2026 06:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796018428;
	bh=JAsEkvzbRwP/RyNB9iSQzWRtUfLd93NuBkz0+GIVWa4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PmXuAy0GYLCMI31VYV/yFFHZ5j/QnQUkI6TIB9T1hpxJoC6JLF+3ao2Bb8Ij1RHNS
	 LOP45YD9WYzWlxFDDrGDu6hfzix6cE8aeY8yo7hYx6GJkPxJB85hCtg2Hu+3w/frw6
	 L/X4XQgYuEoKxDmQn4sM7+0rJCei2S9sVZ21utb17Cv68pfhJcvfBk5q0wWk7kqwA9
	 drdMaOKuI7RZypHRqhMyyQvzU/vM7vWb8WJCKdFFVELIyHZeOOUX+qpDg+/MNig9+f
	 tl3jgVNNB1z0acWzSRSpc95cpWDUs60lXiT2DYqLc3nFgxZT0YF8EbLz915Uh6xbez
	 H9bDLmQN80tIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CFA684E6C4;
	Mon, 30 Nov 2026 06:00:24 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Mon, 30 Nov 2026 05:59:43 +0000
Subject: [PATCH 2/4] dt-bindings: arm: qcom: Document Razer Edge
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
Message-Id: <20261130-razer-edge-v1-2-7cc9274057ab@fromdisposition.org>
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
In-Reply-To: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796018424; l=902;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=XH+8MIvBVq/HxaQm0BgZUh+pjd6tMNOzT2a0qhklUTI=;
 b=5kHHfewCuM1X5IkEXe95T8MggaDtNzTyE3r3peDGstekm75hJs8GcdYBqQ2x8Rkh/WMp0oVbm
 o3vByFjp3r3DO52PQMgPJu6AbIGXFhyUZwhuMZ/IqgCiw+90AhEMwHF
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

Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a71577958..c2079b07d 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1197,6 +1197,8 @@ properties:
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


