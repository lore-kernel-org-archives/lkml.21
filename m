Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420256;
	b=Fs8hoXQVhO7QcyhIYYhY5NCPnM5+B3GbrnUizxukBNyTu0v9+tNNglFqbvfw1H/kHdsN
	 2+qVCGvNUM9cIdhWf4Fak1veJkHbNZa4z2MmC5yWXsgDLartK3DJAnRZMRG2CJFlRvPtA
	 NBOR6Q4NO4P7a0bHtbBLatcCzf0OcW8AmXdj4EhANKvwKkZNydj9I4NwnlbJYf6SxwNaT
	 9QSTorT4dQZwF+iocwmWmH7tSrks5s1XcNUzfQnG7h37kWFj1rhJ7a0ZtigU1h8mSHb42
	 qfeGVPHnBo/liSReUJuRfxuii6ES48ZejzeiS27Gji0CsPdlmcfS2LWTlM5ceQXX17w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420256;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fhGSMkizt9uhAVTCh5DQzA10c13C6XkJqFOagK0tVjg=;
	b=NrYa96CaQJtl5Sk8umHeZMBosvF7Yv+1krEGsEXeaY8KkpKk/DyJBsgEbGQkzbhEvndB
	 WFx/GecahWsbTBGMM91DUfsI8gKd3D1v40jWZtHqBQiUTTLn9HVRhQW7TGnEwiYc61Wou
	 qsV2ejEEomsrVRkyT7ohcwKNsk6Xi/tdYsXun6Nlow11lTkBveb0et+Tsm2zoqpPQ2fzm
	 e3dRk+wW19za8/kIUXRrteDSlQO+hQ6pYjjlLoYX08PUWQVl5YFVNWufdzgLcB7f2VaUq
	 FTV6NcE2fGK6lS5desJhWLTx14ZLV48UgeTGVv65eMJNlzu5gUkUVYlnW5pnF28/dyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7gBY2jV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE516606A32D;
	Wed, 16 Dec 2026 11:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7gBY2jV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420256;
	b=lBXbzhpJJPfyqSic9oJ5cl0y24LyciQPwoQzAlmgtTj0qGw9VWqM4EvginIfb3br52RH
	 Yhsywzts1hnmJ2Ke2hdlCybBBKVkID+ipB3WHzzbvXWcu01bGRdn3XEbpwrNbGSfqotQ+
	 ssJQCurCNkwfA79a46dTW7TUOZL/zT5o493drT1Hvt8khcnmGsa9mtWKB8Dp8yl//kQLj
	 vfclMsSmlprfGBVgWScbK6Yew/zLGqHCzy+yyuRuXK05+jRkVyJx70juBG2aOu2+PZEYc
	 tQJHEMhOPYYX5Bmv5ZjTN6K5Q3bFDe/MN9n+TUnQsll7rkgIhW09mD1vwsDfVNjSwtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fhGSMkizt9uhAVTCh5DQzA10c13C6XkJqFOagK0tVjg=;
	b=abim1/9C+qitUg6jUvLYYLafyfEM17uUiZhZL9loWR1h3wcddmzSLJoCRKDb8hqyziae
	 8Sv3pAXgowEwpETwEsuZPipFgGq+WrDfHCQ6oiCDL4bpynlgA+GRCfNNYGT3CfGOtl3Af
	 h7OZqmknKIPu5y9HBPRNgB02Zj6LDo5rWB8qiFNPQiScecQaJ7OLTIA327sya/WIkzIkM
	 e+SYNHIa5wPnxD/MuDOx50DyCDrzhCwXbvClkw0mhkhBdbERDAPeg+gL8dTAnevvXzHHJ
	 Gd3cDO+M73j33IuCaVU8VzBSEZl1KMc3iBjYdKosEyfAvH3ap2Fn4we0lfq5jkgCXPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A9021F00936;
	Wed, 16 Dec 2026 11:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420256;
	bh=fhGSMkizt9uhAVTCh5DQzA10c13C6XkJqFOagK0tVjg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g7gBY2jVwOkhMjPcV3nW0e/1Fz1hBkjbVrBbUqOvC/FlOeH6hy44q0OzcqTU7pyZX
	 bUFWuJmKx+IKpnxaHpXM9K/qcT1FTOUMR+ZaQPt4+bR7zu3sYRq1oN+61FskIU8e0b
	 qZ4GFvQzqLRmPql1bL0wxoDD/ekBanZuJ5n1hXaRgEONbD3z8+W93S64XHWLz90o37
	 rnWA+nTlVydwCtOzqYulHyi8mPE7PS0dlA/mDXzoGIT2UnC2B8ag7Mxvbh1/c06hP6
	 5rTlPaxuSHzyLVD7vmzjz/Cqg2EAcR467ICdnfqH27Pn0iQ4vKKV2OD7fidLZ8xUYo
	 DKl7dm9i5Ok0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 679A154666;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Wed, 16 Dec 2026 12:23:52 +0100
Subject: [PATCH v2 7/7] arm64: dts: qcom: ideacentre-mini: Fix the usb_mp
 port 1 repeater address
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
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=1557;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=3CyWe/WHH0MeGgh1Kv/4vOFFYxyqv7BrV3w7XRhsn6I=;
 b=8gNOtJU3ym2OHc7m6tqYGDyYnqn2Y3MUC6kBKBe3V7gKzLJ/MfGGkQ1jDxLxiz7YI2Gmi4Tzo
 cWnK4e1MS+JA5Oy5O6bbZfMXdG/u629b6qf2vJQ1GAFyvfkNY1Y4sPf
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

The PTN3222 eUSB2 repeater for usb_mp port 1 is at 0x4b on i2c5, not at
0x4f as the DT says. i2cdetect on the Purwa IdeaCentre Mini shows a
PTN3222 at 0x4b and nothing at 0x4f (Linux i2c bus 1):

     0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
40: -- -- -- -- -- -- -- UU -- -- -- 4b -- -- -- --

i2cdump of 0x47 (the other PTN3222, bound) and 0x4b is identical except
for four registers, so 0x4b is a PTN3222 too.

Fix the address and the node name. Label, reset GPIO, pinctrl and the
phys reference from usb_mp_hsphy1 stay as they were.

Tested on the Purwa IdeaCentre Mini 01Q8X10, Purwa (X1-26-100): the
repeater binds (UU at 0x4b), and a USB stick on usb_mp port 1 enumerates
and survives suspend/resume.

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
index 84aba32e99fdb..fd21fe72f8dd7 100644
--- a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
@@ -630,9 +630,9 @@ eusb3_repeater: redriver@47 {
 		pinctrl-names = "default";
 	};
 
-	eusb6_repeater: redriver@4f {
+	eusb6_repeater: redriver@4b {
 		compatible = "nxp,ptn3222";
-		reg = <0x4f>;
+		reg = <0x4b>;
 		#phy-cells = <0>;
 
 		vdd3v3-supply = <&vreg_l13b>;

-- 
2.53.0


