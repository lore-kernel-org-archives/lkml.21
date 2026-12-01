Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125000;
	b=dHVXoT85WP2ysr1nlX1rElRZPpk/A0Yjis3qNXYjGrWvkdSPLG9CXwsA/XMdZNwuAfgW
	 kJe79SHJX1RQNMzX5ox2PRhE5DZlnYKfgp4pMf50hAEVVWx+xD17qLeM30groGY37mT8L
	 IKqod6dVbixn7pPoh0SdbYqqgarNetBM4eL1gnpDFbUk7LaLUOms6FmGDCRJFHfK3UnYZ
	 EiG0eZ2ga39TqctsLF4ZtAPdq+sUDTNDhSEdN65JwQ3eW7gtUvNuRqSgERT378yGoEA2Z
	 d2TUXmOM61TyHQ3nX1FClOWJpqtoLryd4OrVmwYhh1J9oddkOBKhBK3DEvnz7JlaNtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125000;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3ZJxAyc329gi11zUef3tjHEg9iS6z29SKCF8ElS5WU4=;
	b=xAEfBwEYLYvCxFJk154ws9kcZc8NIfTeJhSdzQZthZzOaq9DyQmS4t+B0iu5jqilfz+Y
	 IAAoqzDsKxkj5tex+7+V2hGmgnVXvtxzY0xcNW6mTnS5K4lodiQZQek52Pco5GlKbIITo
	 fsp8ygLZGiSOeQMiVvkavlKt3efwa1jpvvRikxVQr2PNmJ3wmWn+7gUXyRsRIJn5yBmkh
	 u/I5UWBiFuvwFizTrqZuGvGBK8t03Ylx5KxNHR2RMCAsNyTe3QjCETlYDFZ6o3kiOdsoN
	 YQFkNhhJTbuZHz/AmRFCp44vc98xHz/+dsRqU1hxx1HsF3fUf/O++iNVF85mG2agMAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9xmDdmy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9BF606A327;
	Tue,  1 Dec 2026 11:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9xmDdmy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125000;
	b=Byfn3iUm0mRxhz6mNB1AMl4PUTiKEbg3x8746+VMgbn5LxSutRo4mTbwrdjvh5xCDXOq
	 K4w/+AzUjzvrYgnhoLZ4HPLOYsnBLdtJG+GF7hjSbarPtd0J+ZIJvl5XzjbQ1lLmRGWOz
	 TMpShpljpKEoa3lWt5OnB3Z/S9/8IN51NWZ5NjreZEzok2rRKrem/74vruzX3dWAd7R15
	 mGikfyGE81PyPAe+7wGSJb3s2uSk8pPfN3t3EukMAWmfCY7mmQ19CfbdW6KhfXcuN5/JN
	 vB7+jrxNjIzUEehl74xFax6X8ZFXH0ahb2WUg8CuDNYpe3tlg+gZt329tEorjgisqgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125000;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3ZJxAyc329gi11zUef3tjHEg9iS6z29SKCF8ElS5WU4=;
	b=FFi8lpkPkUWtVUhD0Huz40PPjqegmfGGGkC/VpZWtz6fTmqOX0j97LEVNV98dodVn8vp
	 AZt2vkHI9AZSqox/DgXSpgzxPMAxjjTY8rtT4/ChjWV2VHXe0+ZPMeCuqSGe+v8pUY2Ub
	 4DksPCqjFJEwddx5u1PB88Bmwz31BRq2FiY7W68DfcShLdV2/UcsrCG0SMRjhcoNzVRbw
	 A6gylLuKTz6AON3d7lKfAieOFay5OaXRR2dFlK9ZvH9j+vzY3SHv0p40NBctrPz74h6Pw
	 lri4ddwClyibQ+2FGWb1Vtml26MTDwI6B3VSBcLryFTQh07wnqOEadnOG8cS4fuS1vw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 655F21F000C1;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125000;
	bh=3ZJxAyc329gi11zUef3tjHEg9iS6z29SKCF8ElS5WU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N9xmDdmyHBwwpGnWaS3B7yyakZujvtUNE2sWA+8Gxd/rLRXOG3doioV2v9Rs6DMjO
	 l0C8c1a4p9ejXYbkCyYg7eRJzWuHmS9Lsasp6hbZeqO+AioCbCTh9L1u2gqnF8vAfq
	 JBw1PkxjXn5234PbJda0Ymltzt92sY1VLYN4xXuCLiFsi3KGfmyGLss81zsOZYKubg
	 DUyuEWobDEmMIWDdunG4pwuosYiX2K/VJkMqapupzDw6TWRaWNOQGJlPmrrMU75omh
	 vZx9KeN6EggdPsEPEoJUQphnQuMOOlV1tvc3DvMgP/51KhV+Z0iZh6mqqRedkzHave
	 ZlfA/V1hxj9WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE3524ED66;
	Tue,  1 Dec 2026 11:36:37 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:37 +0100
Subject: [PATCH 1/4] arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs
 from MIC BIAS1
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
Message-Id: <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124997; l=1480;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=zis1M7v3J3ic0loFX7wiGgDBq/hiy/xYxR102aSp+hs=;
 b=K0IQZ8w3qWn4MO1V3fEK5GdzKyP34YDQrIYSL7gJKlooqOF/SP7RuDyY90kIZsDxrGABvau+4
 Wbky6rqupkGBtjTQxAg2rJ1n9n0S4uFpXwsEEbRowMa7zTNoBiyhbXT
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The OmniBook X 14's two internal microphones are on VA DMIC0 and
DMIC1 and are powered by the WCD938x's MIC BIAS1, but the tree routes
DMIC0/1 to MIC BIAS3, as the CRD's does. DAPM then turns on the wrong
bias when the microphones are captured, so they stay unpowered and
record digital silence.

Route VA DMIC0 and DMIC1 to MIC BIAS1 and VA MIC BIAS1. With this, the
microphones record speech through the laptop's UCM profile with no
workaround, and MIC BIAS3 stays off.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi b/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi
index 1ae68a71b..3f10a7612 100644
--- a/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi
@@ -177,12 +177,12 @@ sound: sound {
 				"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
 				"AMIC2", "MIC BIAS2",
-				"VA DMIC0", "MIC BIAS3",
-				"VA DMIC1", "MIC BIAS3",
+				"VA DMIC0", "MIC BIAS1",
+				"VA DMIC1", "MIC BIAS1",
 				"VA DMIC2", "MIC BIAS1",
 				"VA DMIC3", "MIC BIAS1",
-				"VA DMIC0", "VA MIC BIAS3",
-				"VA DMIC1", "VA MIC BIAS3",
+				"VA DMIC0", "VA MIC BIAS1",
+				"VA DMIC1", "VA MIC BIAS1",
 				"VA DMIC2", "VA MIC BIAS1",
 				"VA DMIC3", "VA MIC BIAS1",
 				"TX SWR_INPUT1", "ADC2_OUTPUT";

-- 
2.56.0


