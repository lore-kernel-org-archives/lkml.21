Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427900;
	b=bEb6A/iwZraNqMIgMFO1QEW/FPeaNsI9TR89ZYR0DTEUJTBavxj6/5Wa7HenYzGsbL8I
	 mSXQSiMUXgbV0Edp+eweJHYg5HUAE3CMwyncjQcq4AUrBWRNfqOZzvq+mXnobmvdFwKGg
	 2jCZtxYtrw/GPWwRefDm0bj8VrvQiqfqcTwniPPObHHc3lZmxIRONL8ERt5bHdz0pWASp
	 Q66pl1B/JJcefj3oI6Cdb0A9UrlyWAP5PzVlAHqn2BqHAKK+5yiylcWEwC0l+pzyi3Ej3
	 ulF8MlSRwkXb87g9VRIyMS7RlHvLaFoce65Bgm62q27SXUUssM4tLPtC4+bMDK2slxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427900;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yj9nE/Ssx1EPVtIFCwtCxoJUwaMmyjlB4j5jMU8bwzk=;
	b=2HmvTuGzkQrT6YP3Az6fIqbgOflG2AYCLasKrk5Q48yhT+8I8GdJbUQMOhdZbgSyhASU
	 WGm7Ofh/3JKLqM7xuPCSY303qYfFEJYaOTIp+R6LktYnXisOGs3xwAMLRSsy01SQFaUrt
	 kQXJF5o15VBLu3CVkp4SFkf/7IOI4YVBaCxzBwEZGhg5UIO7yVsgxCkC7yeRcGVwOE9Pt
	 6gcWyI5EOmIDhUEbXsPwPHORmpexytLbfwBQ5p+blA+G+bpGhFJ15blWtKBmusBPGqXOt
	 hZloyDT4qK3qkCuT2KPFtbCSPC6tMJxXdzE4hfAfGxqvpgxT4tD43ZC+eLBmD0BC3bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCvC5GfN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D2A606A680;
	Wed, 16 Dec 2026 13:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCvC5GfN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427899;
	b=gXZfYv/ZpviveuVQXAM9wlMVkuz16kIFd+nW/zgR8rKblFsFXGX6bRbbhPgbBC1XWtkE
	 lIDiHYXFt0od+eI0UDdOgUfuqTl82Sz8SwyfWs0Bxz23qHO6xdNyiT5xl70JjvqCf60wW
	 HWdGg2QQsOAzKjlOkRZiuoTsxxbxXOC9trAGHdyFk9QrEaExDewyxgZM4Wl8qNLrrpcNr
	 ROu75lDC3Pj9Dipe19SB7hdG5OsVNHOgQsu2lsJr8VSjlJrw3PIHfNFlM/6mZ7JhrtA0e
	 dzQeqKVFSLWCiEbJUbXyYWPd45CqFP5TSciUipZ2+dJ6dj28sDNsUtare71SVxl/7jA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427899;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yj9nE/Ssx1EPVtIFCwtCxoJUwaMmyjlB4j5jMU8bwzk=;
	b=IUWvng+Wt6JNwtKmbEYbfOxv0/ZcMcQQvRcen2XZ0H2kFcNoCEYk9L7NYyTNOm860/B0
	 37Jk6R8LMkHTBmEKQMsk8sZhpZfEj4Fxt3M+82nmgANleZREhVnkRV65GQXh0G8wCyjeC
	 o06LPVWnXCYugNuF70aV17LC+vxzGt6YwWWUrzGetQLMjp1jE0ihbsf2zsSaasqfQ8J+d
	 Nm0Cp1kwzrnCckYxiPiHBkytPDPxdmb1+seHPwH9I6WsAK2GWWdz6PN0ysukfRoV/V5sz
	 3PODNGVAj2Iv8HRnmSU8DdFqzIUkiiwtM8b1uwSlOhH2h3AWkwzqcgAI2hTBzr+uoeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 009891F01562;
	Wed, 16 Dec 2026 13:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427899;
	bh=yj9nE/Ssx1EPVtIFCwtCxoJUwaMmyjlB4j5jMU8bwzk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SCvC5GfNCpV86SOrVl1lTMKgn1crtFbsrd+WQj8cUvVVJAtVmtHi/SxQc5NgzJHAY
	 +c8P1j2vMT9Mb2JcEj05AcnHqeixIvnVbdQisMU8U4ZXJjQd7zgZOVITfh13FLm/NE
	 RfnOjuZ5MLOqi1MFLJwM9n2PPCVuE5XQKxApGyV5dEovZI1dSPnrfkcFisxc/6+W1S
	 ojWzKM3+Enfoaafkr9wvLDEWhf673Npdr+w7c6n1qvMWa8N9R1+MM6tDa7Om10KVEY
	 BLTsXHETiDsBg0LT2R0C5GkpV5yjtgD2kQlfEEovtJlsHGGP0a+Ls8ls9mHF/7MDpM
	 3quVCBnaSstKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80BB85470E;
	Wed, 16 Dec 2026 13:31:38 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 14:31:26 +0100
Subject: [PATCH v4 1/3] dt-bindings: arm: qcom: Document Motorola Moto G5S
 (montana)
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
Message-Id: <20261216-b4-montana-dts-v4-1-b2dfef9bcbf0@proton.me>
References: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me>
In-Reply-To: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427894; l=758;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=wCq240mwQwkAwXwfZIz6h5sEGgCnsexTCldr1p2FWCk=;
 b=18w39ihttJM+EMJplHsTDQxvJMGW30AqzIZaSuYPFDW461Gw4b2taTFYr921Sx5rBaC7a2piU
 iorbOMzTxTyDI6S/y6t38mm2za1eR7Hd4zgN7UpIMXk3SC4PaAKoi+V
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the motorola,montana compatible for the Motorola Moto G5S,
based on the MSM8937 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557c..d4d56e5a3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -295,6 +295,7 @@ properties:
 
       - items:
           - enum:
+              - motorola,montana
               - xiaomi,land
           - const: qcom,msm8937
 

-- 
2.56.1


