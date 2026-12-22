Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982982;
	b=GYTY5zugJ+nZNkGZAMhzxJfa1kIraj4gGQLXsQ6JBOwpSW9xnc0x5A0D1cCl3ziHlC5h
	 a0pffBTm0asMO5m6XRmX8/WQ+OgzUXY2Bi70ayXMwcX6udSWI6aKw4fjmGUWwdDSoirWA
	 mZl87GdVYV+ZEs5RkTwbDUI0AFagxyS2/te0f/496zj3K6X0WFq+mF+QzalPj7erZZZZk
	 QIKfG1MfkvvuYKY9GeqppxMCgscyXzlpvXgUXU5xcGXD7oVSl81lqRNr9YCRI+GJ9Gcs+
	 4R+dx6zLRJFI4qux25dV+OJsCLEy9PZhf6XG22XrfSKM68zg6gg3o6AKz5ePrCuzYHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xui/gNGrmSuZhLf9LUrvv7jeElI4J6A3qIUsz5AaT50=;
	b=BeQCbDcJnPfmHfHJiNMYcq5hob08650L5I1hbiZnt+RHJVUHV7cYv9hFRopCq51co+2+
	 M73ceQ7beV+ymYE56ICkVR1VbcHSm7auF4O5QAD1W7V5ZP7TKy5yK4s8fuB0fpIn/XVzn
	 QnUHWHy3KzGRquvxmvPJch0bnf2r5n/vqPr5B1IQXvaBsQ49+zMNEhkJdrLi4lwh8C83+
	 CiJ9G5sqB1wvwgCXtEXfZg8WCTsJXxNGXvFkljwd4fb77le6Sii2bzIMC6vkjoVXsfuO0
	 EhlDGP7UNsoLEVtvRcv6qpJyqUPMpBboXbNRaK0qjyO4IVPMdOSMkfQEqruneE3ZHbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRGUiVgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1F2606A334;
	Tue, 22 Dec 2026 23:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRGUiVgK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982982;
	b=ALzuMJ3UAV99Nl/D9Z1tbiBO5TkP/IdcUifcHakaOQpsNrQsK/Vb/YqIoGLsmzwAmlVA
	 KEJjjCi4olGSObcHbl8q5fzbbuBLEykzZgQwAAukRh+iMgjmSaDykd2sd3Chlr0yD8VrJ
	 KmstYGKyzZm33CNhkhegvsPUoKpxPtUWs3bq42wMd9UnYTHrY7MDqoQd/tOqwJe619m7K
	 2/vvTaBPp5fmeyfLytcPERFc2M98O0kCJyQbk93O4WnN2o5VtUU7QlP60mI1MlxBFoGRq
	 eMLmgx8EKTlhSPEjoyQrLkKyj8fKdp97El0PSh6Eirs+oJoe7eeA5PZJCN1aPzdYOag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xui/gNGrmSuZhLf9LUrvv7jeElI4J6A3qIUsz5AaT50=;
	b=d1RBMZlqbuhjfY0ADE3MgYiAO6ICqV4qG4QS2dtnVvrZnM+JZXzM1aSilNdFj+MwLJfp
	 IanKeCSzraLATGohlYqkVDmnLOxahx8yKte/G9aW+hYarXuB8cJIJtRi4Nx+BVYWE1rAE
	 5A1y0rA9AfCO33nm1jf2JkNcU6byeC1w7j0MTzd95cz3dsISf7tiLC1KUGBlUKmoK83D+
	 sxVGkHB/WaQ8b5X1YQywqFawPfNJj688j+q3FPsFdHa1o/kuv9lgag85voWN1kd+/lygp
	 jAXt3UvlvrmDUXrs0sHume2G64mvOAbwX1zpgn8SxtxZ2fg2SsjpsTu2xgDtiyD1SKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B0D91F000E7;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982982;
	bh=Xui/gNGrmSuZhLf9LUrvv7jeElI4J6A3qIUsz5AaT50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MRGUiVgK2hK6MK+ZkTgBG11OaPogZDWMi2JoBdkP8x/baY2GO7I1qwExLw2L2Ox6L
	 55aXQsZYXQexEc+XcAcyXxdB+hs3PG9FlCz2i10mviB9OJDRxnt+1coTPfunicopZ5
	 eGHBT7b+8mnriG0E8abvanUuf1qG8Nopny0chkkA0eesA7RTxUDfFd6oTLQmmjfheR
	 TQs9O29D6t+Br9M6EzuOU9/1fjmJ0t/SKpOGaQ9opFyURasBch0sYzmW7lnobKvG9i
	 bWRCZK0d5pPPaWpJvuofcX3pF2RV9mGpnWVwhQhuC95jRCvMcnmY5AZBlEXehZad2D
	 dNVZBk6HcOhCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DBB956C0A;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Tue, 22 Dec 2026 23:42:58 +0000
Subject: [PATCH v3 3/4] ARM: dts: qcom: msm8974-hammerhead: Link the fuel
 gauge to its charger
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
Message-Id: <20261222-b4-hammerhead-imu-mount-matrix-v3-3-46aa9bf73c9d@enser.io>
References: <20261222-b4-hammerhead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io>
In-Reply-To: <20261222-b4-hammerhead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <masneyb@onstation.org>, 
 Luca Weiss <luca@lucaweiss.eu>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982979; l=1045;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=4ammfwOmnjJyC1z+/jI65peyX8qNTlhVO/gCKIOVjtM=;
 b=j6l60sAM+YtRh7Pc9EUOl0MvcddVB0qyYtpDZTd6Lxk2HmoBOlIzjkMxVbEdEFTzr8M7CwpcT
 HAb5ndobSCFCyMjeFDRVrVWNpOrzfPHtdl4x9sgmH36p04gi7GGtsrH
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The max17048 driver takes the battery status from the supply that feeds
the battery. The node does not name one, so the status is always Unknown.
Point it at the bq24192 charger.

This takes effect with commit d7dc0a8b2467 ("power: supply: max17040:
pass the device fwnode to the power supply core"), and is harmless
without it.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
index 04da683bd79e..06f26b604225 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
@@ -120,6 +120,7 @@ charger: bq24192@6b {
 	fuelgauge: max17048@36 {
 		compatible = "maxim,max17048";
 		reg = <0x36>;
+		power-supplies = <&charger>;
 
 		maxim,double-soc;
 		maxim,rcomp = /bits/ 8 <0x4d>;

-- 
2.56.1


