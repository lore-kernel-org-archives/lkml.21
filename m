Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844877;
	b=ehSWw99goi8q07LL+lqDQdRuJvpX5EsU0kAqTEDRCnOQKPOMXGCj34jKMXOg8faWYhAB
	 lL5+CGtScveqGmAC7uicLyZO4HUUZ4aAFhiid1Aa5QrB15ZoChUGlv/QwXmzkMdcQwIiH
	 ZcOcEcma+Oaz7OrcjJ1gpwAZALnW3RwGG2WcC0vbo+eUmTY10XSOx2QurbTDzpjWF9dsQ
	 aLiqXao5570DVM5Yf1irXLww2eK3neuHeRztZRcOD5sGcE3BFH48FQQUO8U9tb8Ry90Nn
	 egvzZfRzFwCbYEcB9QwZE4V/nbtZK7mawdsWYSFnNjrT2Vs1fJ+eExYM1bfiOywiZqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sslpKIl7OLPFXu/OG4m1XLmPiNC8mQpdmitGa9HWSWo=;
	b=J7aGOxf3ICDx+UWODahTQZEYIKxZLD2Ck4CulakjA0pRTHMb89ONE6+04n/J7mB6bQxR
	 2kKqVEG5XywnIxAC0eIEK33krR/26uWef/bIMqdvtVzQgtg3jh4vRKz2HYM96eGUVRw9q
	 SsghoBp5z8T1myPbmOfuXjHl0Or4NZyAA1NHyfqBHkJ2HmVR162bBXGqS6NRGi4Z2eT3w
	 ki9SH5HwBoAhw3EOpwEAP+FCgnQZw0gCqBw8bAGNa7urRtHVeQ+fBspcfgT2sIlq11cZ2
	 LA3DWSMHsXHsGZM8/Gc3j+HiVcAiuCF7cGpSy/cgo7xjajZOkjRJnp4rAmlFFcmQ5Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ip/6x70o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AD4606A327;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip/6x70o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844876;
	b=qduHeBNK/W7ppj2JPP7pU1Ff2Y78XsshYmFTe21gaBFhhpYPSUO8IcVBgGJ4hI4Iyq3Q
	 1E0z4HqdxAmlLlv0isQIJaFgg4qH0Yjrhe9lb95AfDvGK/z7Y++4vED5AphqHPx8ZXJt6
	 1lwDvA/i77YR1MtLxqSeSNfYNpfpEfGRGy4E0Wf3jCTqGf/szxvEQDneAyux5rlgxG2VC
	 jSg+5Lhfqh0eV3Do4mkvgEEUmTUQ91d2nAUgrFrqyRPWCujT9bQ0/ocKDyxwrC68d4zUy
	 5VEXndOtftX8OwkfVE6H2rXGCVGbw5SMIPqJQwdL7Q4P+2CLx47RObzbUYt6l1CPmfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sslpKIl7OLPFXu/OG4m1XLmPiNC8mQpdmitGa9HWSWo=;
	b=qU2+sTVWzbv8hK74H8weSwor4fo77TtQsC7wAyWXUNwBFUEEcSNolDfTvGGNKmTYS9yt
	 OBvUVmDs24I5UmPlppdIwgcjvi7+2XQ0HTRg2QOldloWgivU3BpEeZbDpvBOhi/hgxLdU
	 4uoM/XS8BAYX5/xshzjjXSMl9uCJRNZr2j0WxQuKdamOXPlOueKnKM/q4QR+juDlECogt
	 0Rk+gqb+XeCV67w8yqA33q3UpbmnZYjLp3Kln784PXjNAjszPaTpobpx8CtyWlYA9IpLZ
	 rjltxINJHT1ZXpYvEqNU7A4fPGN/MC6ZrjkySVPbCmscwq59HoOzv6L1GYkKuuU12PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 582B01F00A04;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844876;
	bh=sslpKIl7OLPFXu/OG4m1XLmPiNC8mQpdmitGa9HWSWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ip/6x70oTQC7qFtH74PBGzOw3Ra9fd/MpoHDHgGCCp/1gjV1Gr/4IHraMjgIVzTnA
	 0DB4zOV/HoHRZsZgEQkXCXsQfsNSryIQvcTn12qCSbHolnHwTa5QAdlR66GySjHghs
	 GwerbgBG8Z6V3OyhVRmyeibG/N3/zwdCgIzCHnyx57kpkkjK3urP5L8Pk0Z1TRTGXR
	 SG7Z+CzQb1bF5eSm8o59h+NoLmGYCldf1QNTETd62PISSbD4xnOm0W1AiL22hibnTn
	 EsaA6XTNZO7WQGsMthT49ZytTdsCY1j2M+PDPB5/Geu/X1rKgVm5dqMRuJ/CSs9FhA
	 jrGAxSBkgaUyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBB0451B25;
	Wed,  9 Dec 2026 19:34:35 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Wed, 09 Dec 2026 20:34:32 +0100
Subject: [PATCH v2 1/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable
 CDSP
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
Message-Id: <20261209-b4-gts9wifi-followups-v2-1-c40f0d970149@dxdmail.cc>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=938;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=m/HTD+Oi1n00aiY3Pf8YuGcg9ZJLjRHjVzJ6okEZ/3Q=;
 b=DTeF2ufWU0camXh929/ubsZ8nekbG8zC1Vh5xB8VbF+qGNipbqbFxC6szTfNo2gay00M0+umz
 pTChlD0wVALD650Ye/uk4sj55NnqMydv9muS4LyzZOizfuMVXpj0lde
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

Enable the CDSP with the Samsung-signed firmware shipped on the device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 1e8bfafcc8b1..8e906b7e2af4 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -714,6 +714,13 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm8550/Samsung/gts9wifi/cdsp.mbn",
+			"qcom/sm8550/Samsung/gts9wifi/cdsp_dtb.mbn";
+
+	status = "okay";
+};
+
 &sdhc_2 {
 	cd-gpios = <&pm8550_gpios 12 GPIO_ACTIVE_LOW>;
 	pinctrl-0 = <&sdc2_default>, <&sdc2_card_det_n>;

-- 
2.56.1


