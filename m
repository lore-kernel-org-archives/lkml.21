Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844878;
	b=ngyJz+9IFn2LvBmoHm9wMRgf1eP6SQX+EmWRKE7x2L0HiN30E58+ZCPsSuyF4VfBeUk8
	 mn6Y5+WwKDVgoPYLXGgYVPW+lNerd3QfLK/9XYwgaDmT434T2LbYzaZ1sixcDJMcN357a
	 61bcXf4xH08UKUirDoYlVn2zlEVIgbfJhX05zZ75rPOkqbtR71wiyB5FA5un9UZNkdQpq
	 mcjeAMp77dYKgfpvBRvdxCRosuXt/Pr8bbf87NTUEfXRmjKoGNnzBPmbunm7BTuf1EtAx
	 p5DGxYlBVDp6nKPgfuSlcqzXgM5M4HYxDozEIeniFZVLZTt8oAKwJYGDvxpCmz2Risg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UkIzqxF/q9bxWo76/oLNcZIGd68lOqWPyX4+fxUOs+Y=;
	b=Yf744qLp5cBJKkr5RCNszBVsM65wFDXKxIFOvIJZ2sXEXjuYI4OROo8gRlCVnaU2zPJv
	 QsB4HcG+/2WeSAmkdbBSLmsQYp90sr1J0VK1YOcmpmi1KFflcEZHuT0sibbV6UYQ52Ij6
	 qwM+fcQ2sz2r8/gBMk5hNE6pmSjnhTFzXl9AIqwIEztnW/yLBKvzkANOSuQG1UtzSz+b4
	 t1yb4+JXOx0wSU2cxh6xAAAPfQeySOxZ811TYSToK/KthjHEWmrfLfzi5pa/3b7apkvAc
	 s/OFRXdo/zlvZb8YkoIprmPfibqBN08D4n/0rpFl/yQwK2H3CjJ8+Is95lNTco2vC4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eow2zl5z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E900606A6AD;
	Wed,  9 Dec 2026 19:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eow2zl5z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844878;
	b=h1fCg7lMOeZdvHR9zPOxHPwdsQTniUtKVH2mQ4A/AKM2Lk8+YXm5b0ANDCCBVzEVS5op
	 /46KZty+qU6bUx87KvF8RrfIHBC5GuN2G2hPjFivR6+RskwOyEwzf+KRn3jPX8aDEnHi2
	 7Tt3pxu9AE2FN0Qx+CiAZevIOvLG53fv7KmCXO3L7WxJ+I4wZcZjMXznrY+0xJMHQYwz6
	 9hq6QfzwrCBesqRdJVG/vSDQJpFXIX9+okYea/ZB3d++krmqEt011M/c5D+tAIT2C5cQY
	 PwcrPfR8iFgmbmoayZGRZ93HPr7CMqvsuPoqhCC8D4y/SHlye1U4aWnOyOjaahTlVzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UkIzqxF/q9bxWo76/oLNcZIGd68lOqWPyX4+fxUOs+Y=;
	b=BjtimLwm/fUKw5Kws8Fev7Wyn4XAIChzsps73C/9DGRgZyADsCKUOwtpes0zQtS+bEDG
	 Z3JOV7X4M3pWzzWxHc0R+cHo940lywbUwxANw+iY1DCMX07ZIpzDxhSAlWAM4XCco8Zzs
	 GZFgxVPZCoplR3bUy9sok8hJ6qHAZtGtVMm6whaiiL2jeEis4cx4F7JvM5wdGjODK7IjK
	 driyMiFRvQh60BXgCzyOm49Olps61r/dFxISUCAgH7ZMHe27jbItTH9s//XMF8a6RIXWb
	 /QOjox1oDoNGKX2OGgGGUerIOUI1GUNqeQK5q3M1Lgx0+bHRyjn2by5eowHHDn/SBVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C4EC1F00A14;
	Wed,  9 Dec 2026 19:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844878;
	bh=UkIzqxF/q9bxWo76/oLNcZIGd68lOqWPyX4+fxUOs+Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eow2zl5zQiCyEbjf/LWtZMvMGjHjCQZyLscmxSnt2N3VUpCuMtb0/FUKJtnxmvR3T
	 2imka4s0vgixL4N2PcoSPQZDnEHyVtYmY/1JTetL2J8weaNU9FRK/vw6cgARsyTbYQ
	 vVfZ7QnA+MMninhy8wxkRLXFxUeCmtDtdUAP7gqpr4e3oaxvalqjV/HIcROzHWZw6l
	 tVzz96zOAvHSjgOFbjmWEDtuHcoUgN1QY9NbPjYye8XBzxKONTOybvdY7htmqgCZr8
	 jQOjyWGVb0pOwAV6glhmd2vLNm3Bp/WHZE/Cv9zOF/Txrqaz64/HGNt6Zaoi5oS2Qn
	 O872F1r8b7bxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DB9151B4A;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Wed, 09 Dec 2026 20:34:36 +0100
Subject: [PATCH v2 5/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable
 PM8550VS-C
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
Message-Id: <20261209-b4-gts9wifi-followups-v2-5-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=748;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=3kHRmfqz+XiILI8ITAx+YXryPRNDu8r9L0E3oaf5MfY=;
 b=p5l+pnv/ezMqNepdNdDP0iZdkvk+2AZUUzFmWE7VS5AJtbQA7nu4ImfjbynAd5TLL39lLrrDu
 fBWGPnnwCDACYvstk6YywOIalEpj4Ix7/ILUziymQ568TJGLMUL64BN
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The board has a fourth PM8550VS, at SID 2. Enable it like the other
three.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 5e51ac82ac92..8281649c44b4 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -724,6 +724,10 @@ volume_up_n: volume-up-n-state {
 	};
 };
 
+&pm8550vs_c {
+	status = "okay";
+};
+
 &pm8550vs_d {
 	status = "okay";
 };

-- 
2.56.1


