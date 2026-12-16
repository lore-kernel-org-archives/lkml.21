Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420255;
	b=w37OTgu0yhl/E2Nz2qC34RuV2fTfRWa1tZerQuMDrv0/z+LnNvrYPkimuH08+qeruVx+
	 n+ziU3I+/XbTqIE1bVqftCPeH7cQnHI5tC1hQNDevXIw6wNWIB9jx+IcSYGy+WSn2mYx2
	 MzhcMgHYe1aufaiNWvs69pu+rwy5G14kSldIe6w1nDzMNGCMVNrjX08rcYxXQotfDMjWr
	 fPXV2t8UVF7zifwLqtlzqzFzZgYwLkxCaD1GSGctS8d8/10vv5rrRIn9N7McaU2AUlTzu
	 lo2DfIFzxDQO0sTMUu7LhaBV1WCltktUUcBv7ksP1zsKmflOdjOcYF1Mer4+0sbCOrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420255;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zYbhE6dEU14ptVp17FjPy+PMcBpzszf//BrwYgiltjM=;
	b=1US1207jYfhEoXdiVwjRvu7x1BtJszn+beucCOQSwgrE/k7TyZogrNA7SLVeuTtwWH9u
	 wA3hBV4upAluLswTHI69XDvUZRjiUCRbJSyqkxtkpyw4KzWP72jwQ8DVa/gdTefq0nbrU
	 rXg82UcQ2/k9BS5KHxnNyG1E9+y5UaHxmW2cSDxd6x8QHbgI/Y9j3wIeP7eFZz0Ue/h50
	 Y7nbUYmpa8n0lXt8EMCIepaMxehm1OM6XGjwGa24BRgNWd17RGKxEMr1vR4VNSgOJ9Vbl
	 8TDaYjA4yApF2zmdJjDDL8fyFrNLzI7iNkZ3uNrcs3DXDqI4tTtp1ao5h0o2Z0UrGIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAEFkwcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4892606A33E;
	Wed, 16 Dec 2026 11:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAEFkwcF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420255;
	b=twwA23ANWALyZRlJPcvdOYz2cHcQR3y017wB3UD6xEwHjNlQlWQ8ebV79wIqvwHce3yd
	 nYLEBzSv3eEUquqjzwcN0oeB9DPyjwJLVYlyqU9d+3SWcpixKSv4JgfCscN8eQyVk+hV7
	 HbnmSOje2U0hNxgYR6pckxMyjN3ywU/YUy8kX538H1N0kNa+oZxTl6aheODRfyiLaa+pu
	 TeXtIHh2cgjqmQtYNO5lLBzKSs7HNbxlzTw8kE5WbD0dkux/ldJQzIJZPy0HLM9dhh1PD
	 yDXgRGrxmerLSIdmkhCC27EmBbXbHUr+4WRTg2OZRQG78Dktp8xYBun2K+A9FcihSXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zYbhE6dEU14ptVp17FjPy+PMcBpzszf//BrwYgiltjM=;
	b=d+gcQX6yddV3bGPJlibAGWQgx/+6RG+DHZLVNOH9KKn6mIT/0mHVzcJ+daSizuBFyoPM
	 fo/eIG+fbnh8hORmoZx+4vSRB66LBc7JuewpP4+kyDEH28P8ilmNl8dQHumiU84tiYiXU
	 PhisukKT5xfTMkmoo2n1qW+yeeOuxJwHrAVjbVw8kZGnDHuYRHZx/GIXwepZUOtptl+NG
	 7c4yThxKn4TQ+76ePcanIQWOTy8l04erWbLVK2qWASDh+aS4TNvpM6hs7n3d0RnNCkwTC
	 71BrU1l3/kktDyJiiNKbXVBGAEc1cUZqhQoYmVAQG0jM1NjDHf7D3Fvc+2XoOG/hw/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9E491F0156A;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420255;
	bh=zYbhE6dEU14ptVp17FjPy+PMcBpzszf//BrwYgiltjM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AAEFkwcFeLwL7AUw1xuJ3UQfqNO/B2Cop6Q0b7dysjbSXlCO5iqxcadwAU0uiDev3
	 oTFjHUPWCucgLavvHWBDC9L6pm5+BfnjGnFAeMbNtS4+7siuCUJzVMV8hgSl3Tm/G6
	 XAofvRtKT7J2zAqoH2ndbqFOZCQFB/peoTD35XABzQwb8kiOFfFAmq6Ueqv9FDfO64
	 ezHw0a4iSoRD+Zmah2lxakzEfJMJaXsBeZK3n1cy0oT6PI0fFIL/cXHmuZkFwJ8gsv
	 DZnnqpQUPUZ9LlfNHKLxafAhOycecII6jRP3YvvpHpiuSVeLwae1IhFzbslKPakCOC
	 4ojsPat5dqlZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DF2654662;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Wed, 16 Dec 2026 12:23:51 +0100
Subject: [PATCH v2 6/7] arm64: dts: qcom: ideacentre-mini: Set the VA macro
 DMIC sample rate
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
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=902;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=KrB4hG9fRdRpcPjwOatFA04mX0X6lB18TmBDUd59/Cg=;
 b=LKDulQXUxAfnr4Hf3Q5PPN1l44Lfw+r/vwgbezpY4bN2le4UTQ1RFgS8BdslhHZ4q5Ol+PmXB
 Ll9+7cRXMx6Dnl6qxJwYUqbjosZL2iPmTjDgGxcKAMNhBvn1moAL6ZL
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Set qcom,dmic-sample-rate on the LPASS VA macro. This chassis has no
onboard DMICs, but the macro still provides the fsgen clock to tx_macro
and rx_macro.

Tested on an IdeaCentre Mini 01Q8X10, Purwa (X1-26-100).

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
index 38ab540d6e74b..84aba32e99fdb 100644
--- a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
@@ -649,6 +649,10 @@ &gpu {
 	status = "okay";
 };
 
+&lpass_vamacro {
+	qcom,dmic-sample-rate = <2400000>;
+};
+
 &mdss {
 	status = "okay";
 };

-- 
2.53.0


