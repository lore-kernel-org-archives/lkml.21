Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839364;
	b=0KM6pU7DDTxhizbO252vSF5fN+/3EUsebPUsagKc57PjnFLp9s0kS1AwM9RBCd31zLUT
	 Roec6sQwt6ApC6Sd6ZKbZ7jmjq3khEHQe06BvFu5qOZKg5Prr8RuY3WETjm9Eqwjhq05Q
	 20goyH9yqKTNwNkZqcTCiO33ySB4rTL3anJQRAk3KUxJzEFTUQqCMYhg54XkvO5b5N4zU
	 hHWFGLRS6CkeTygBhO1CXc4TPM4cFSzieY74bEaCrgOHkLQZpzauWFdc9kPsRvhwoG9MK
	 t3ZEAKhC6+eBqKZ3zJfRsCGfou1Uapz1aGEXfxLiCvm7HKAvc+Tbb10kGMWotne+Pcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839364;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fdukWMAJ21p3AfTE25nG752q5xuE7Qq+J5AIB3zylDM=;
	b=X2cqQGLm8eaXZHsr4YQFrAyeONPRHRl0c3FQUlxFIO1ObxUcLaoY0Yhv8HYStniqMWfS
	 u+mJ/+G1YgMM7P5JJsKKCyVBeC+JT/JE5WoRAv12GASAfXjeayxR617n6H1MWiNlBesvL
	 XDR5N1X5hlu5rXXSsfEVDhqGQORCGj46q/idzhDtwpbKfaKsgQ0YZ6qCLFeCc+iBasi8W
	 I4UUBrERb7dUGN8XQ+6c3Nj0BQcL+dNORG5T+JrariURJuM2lRCDldCIB6Qkp7y5Yr3g1
	 DKJd3YuYgqdn8zd3XfVAdHb+dw1tqWCwiDyVdf7PaNqIQnoJL0f/mv7E+WDvFfVAtoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDBMOyUj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A446A606A33E;
	Mon, 21 Dec 2026 07:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDBMOyUj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839364;
	b=EGyrSg0mGux04ryPAETS698Z48mAe8eeAvsSztYv7840jEdjH0o6bsBzyoSdSn6mrjsN
	 CEuFnzSSStq8uObEcMfSEXMhR9jocN0MfqMUzbVMa0xBIzX9S2XNSuV4/OoB7nfk+p8c2
	 vphc5UTqflQxbRoBdduPP/Os5G8J47GmxcL7MkPiJzk9gSuHXmvQErd5YGmT13nB5p3bo
	 fimE/aXmzVybsxEqlGzrXK87FgMJZtJR8y4Vr1KzXdk4wJG0hWZjoUktqkPcMdchosYMt
	 0PJvwIlVbZOp4DEmsp6utNTnYJjAaBGKewj8ld82ttaeb3Clu3QwAZXs55UxVaYIXJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839364;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fdukWMAJ21p3AfTE25nG752q5xuE7Qq+J5AIB3zylDM=;
	b=sTLOIBrsYkizU2ZkhGIdMnb/gYxp4rAfV/yDimR7zgJ35VFdkIiXd0Ie8AL4ARKvq2If
	 NVUDR4S+4oij3R0OWs0kl8+xzpnmUEmCsaJ/04TvUotWr4brAIyl7lphBYz/RT3dDuWtp
	 u6n9VLORc2JHYoaoyP3y0LPK1mO/Bn1ILpmd3EES2r1J4AKFBnnLpeR3Dwp0s6/qVnN8D
	 8Cbm+ADu/X5+tsDDpdLf0d/8Lkde/I8NlliVjmzZN2ntNW558pCY+77bILw/0LmkkHvFh
	 Ygs2gsi/OVCzrI0OTtxFBuFCUa28CM5biwivy/9LtjKgO9v/VzeetUTa7hzhy12LSMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C60F61F000D9;
	Mon, 21 Dec 2026 07:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839364;
	bh=fdukWMAJ21p3AfTE25nG752q5xuE7Qq+J5AIB3zylDM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KDBMOyUjaJ9fgeagqS/UDixtIOPzZHCVIkV90PbqgQGEb0NLZYZKlK3bywbSzJZTj
	 yrePMEcdoGyxNU9cV90TeV8gGM04Vs4rpGnmqpBcimkeBVwjC+Y5+u0750p7xciroJ
	 Mp/Nluso7EwvkafAOAvgArvCN6KGQ4jC8O1laGnwT3VSh3JJEJ54F7+tuXFj6v7jub
	 sXST9RxEEESsmud+HylBhmT39AelGqsLmZQwT7zsNq3Y1NwM8kPNMwfDC6a6z8hnXA
	 Pi1NpT+ZDCWt5JoY3nFXpEmrUc/zwAEq2D456k9hOys6U4cLm+inA2HJpo02DTdhVe
	 5BhAvqTVifJEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A0A356017;
	Mon, 21 Dec 2026 07:49:23 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:58 +0000
Subject: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Link the fuel gauge
 to its charger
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
Message-Id: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQQ6CMBBFr0K6drStBtSV9zAspmWgNVJICwRCu
 LstegCXb/Lz/p+VBfKWArtnK/M02WA7F0EeMqYNuobAVpGZ5DIXQkpQFzDYtuQNYQUNjjESxr5
 /L5Brrmspzki8ZlHQe6rtvMuf5ZfDqF6kh2RMCYWBQHl02qRTwpOjeYBfHU8hY8PQ+WWfOIkk+
 2vNJEBAQVjwK5G4YfEgF5892o6V27Z9AOBWkhb6AAAA
X-Change-ID: 20261122-b4-hammerhead-gauge-supply-6c0cf213ae0f
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839363; l=1916;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=LiHwfTaik9K8qw4LAF2HxUwNoL310SBHDCtsKL3dwOA=;
 b=ffI6si/6ModDvE39D1C3SgXc+dfm9UExZJLfG26c/nBXj05XZrUSlTdDuYr6+e9pfz00k+BAA
 dTGdY7DsWdcDJ0DvH1ijrwc4YsGWszZLMeJdLWDflmwdskkIqhsdpqu
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The max17048 driver takes the battery status from the power supply
that feeds the gauge, but the gauge node does not name one, so the
status reads Unknown whatever the charger is doing. Point it at the
bq24192 charger with power-supplies.

The driver passes its fwnode to the power supply core, and so finds the
supplier, only since commit d7dc0a8b2467 ("power: supply: max17040:
pass the device fwnode to the power supply core"). Before that commit
the property has no effect.

Tested on a Nexus 5 running a 6.16-based kernel with that commit
applied: with a charger attached the battery status reads Charging, as
the charger's does.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
Changes in v2:
- Cite the driver change by commit id; shorter changelog
- Sent under my real name; v1 went out as EMCP333 (Bjorn)
- Link to v1: https://lore.kernel.org/r/20261122-b4-hammerhead-gauge-supply-v1-1-7ea708ee19a7@enser.io
---
 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
index e34d7b864e30..48be1f98358b 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
@@ -120,6 +120,7 @@ charger: bq24192@6b {
 	fuelgauge: max17048@36 {
 		compatible = "maxim,max17048";
 		reg = <0x36>;
+		power-supplies = <&charger>;
 
 		maxim,double-soc;
 		maxim,rcomp = /bits/ 8 <0x4d>;

---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261122-b4-hammerhead-gauge-supply-6c0cf213ae0f

Best regards,
--  
Erik Peterson <emcp@enser.io>


