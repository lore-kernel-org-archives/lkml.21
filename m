Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982982;
	b=SFtZUC0YWdtmII0MLv0mvTF80CEpk6sjngy0ZhnlJJU2aDy8bRFhU8d/cCtkBS0orOZd
	 Bt0o111feSpsx8ydw2iGGrixTaiuilynMZjVvM0xjymlYCP5NfbdIMDDfnPdDP8WvWpx5
	 S6W5BcAOcNcCPtqg+w4FltEBFDpA/4TvCHDAKlbWlbKxM1XkeZWbCrNrl+3u//oHic/eq
	 BMLk+wRjci4Ipq1AbRss82gIT/TahsxgL0f6KmIjgEkYMXXJRLdkOWare69+9KiTfi5p5
	 zUGG4UZvuW31KeLr73JE0P7sq7GNxUhVrjsyfG1uXcnjbyah2m6uidzyxNkM+ApIicg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FEfWlj4VI4RwSW4jUYgHGt/d31JEib/4fDTmnDt3AjU=;
	b=m6a6l/pPPSWeNaLc8UnY3tFoYh2LxnvWzneVUXv1XFsdbxjYaIXtzCtBkV7APYSejlLh
	 0JdrKfSEoLrMa8dARHqdqrNtNStQLUhCT8mZ2mQ1748VGbBTFS4izv2jhSyOov67cHvhJ
	 ggChvz+Y0RhNbaQ6HNmfPxgX2PWjjvNywf6VK19Z2M1hQgYWntH2uYOdSt7wrmXkJSwHA
	 8PcwHPB6ME5IgzTG/OtUgUiXXyfGWlIMMMPKaFmgJt8BVGOdUSkrPaGswlXlGQxFA9LuB
	 JToqjLHpLvboJimfW4JpnSFp0mt9AFLStjP1Cnm0IroMNs2rODlj5m+d524AvUqXV7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njRo+xaF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494AC606A693;
	Tue, 22 Dec 2026 23:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njRo+xaF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982982;
	b=RUa9yil3xWG1HWqhTglbUzjufiGiXgws9OSK64p0nADisKGxvCRg49EeFpEoQNJ0ZWTb
	 ANQXUxfHeai5OB8bShzyd0PoervULGSz8hJyOYxPBkqppBdwz3F02g7Re5JvTpWO9sQb5
	 VZSYrD+YcYobDJTxuGCLPkdiHEERtThFjq3ujD0BWtiugLe3ABPaEvz/0FxnfV2jvQH3l
	 yFAgMuHldwJF6CW0BUzQ8o9ernZ3r1tquBdBH7qo0H8BrosGArQzvOEXbLEbTpkJObwsa
	 Uckw9yX+SvOHwJiGXKK9T7HkolWs+5viABHI4a0yUqF2hi8nuvL6+AY7OA41AasAT9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FEfWlj4VI4RwSW4jUYgHGt/d31JEib/4fDTmnDt3AjU=;
	b=ZjhuQ6MOMOHlIdp7LKlQYtJO1egxh/BOXdN4X7/Fm2gtHNJxrrsgPB4GcX7VA76la+d3
	 mKikA2kN4OFftfzIoIwOaYR3kP/SLDWo//NZLyR7m3DqchDaG5OM1UGOgO7vCl+vyhOS5
	 hQhE5SiV0IkI9VbI/z9jfVFvzxeZ/guaN2gZeO2k8Hv1eczULZkbmryFPKHpVzqnBSw1f
	 XTAcN3PcMh7RDLjoHEknnFLXziRiLNPJy5VLl/Oqrm5Pgprgxj5Z5E2nNblpySlKD6Mf9
	 Zh0OoTkuYpBuACQBAQflmrepksWPp1TMkR5ly1Ygiho6tiyG74AdODp5IChqAj+i+7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 648921F000DC;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982981;
	bh=FEfWlj4VI4RwSW4jUYgHGt/d31JEib/4fDTmnDt3AjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=njRo+xaFkwu3nmvPKLgdig9G0XuMYml5GufwW5BM2K+OufPSTz8a11NS9HZyCgoFo
	 lka0+Q6dnxcHvFOHhQwDN+SX6YINUiZ9bTdSaVMsf8DNn3hCMok1t7T1P6dynsBC4H
	 n7Ruf9fSJslO9wY6NdbxDz+ffUFqyfADy4u+TpgwdLqI7Crn7yfKxxIfBHdKTBuyXu
	 5SzoHUnVN04nAVVoY4oJXIAXf0XMTIF8XB7qp2e55/GmKJlIR5P9e8itcnUiTAp0Qb
	 2b+IwDeiAO4z+eBBhZN8VN1GZCbH+WGG9Fftx9jsroV/ZzV1MRbJVmu+LTXniHqKo9
	 CTsVJFCEbHPHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA10656C06;
	Tue, 22 Dec 2026 23:43:00 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Tue, 22 Dec 2026 23:42:57 +0000
Subject: [PATCH v3 2/4] ARM: dts: qcom: msm8974-hammerhead: Fix the IMU
 mount matrix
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
Message-Id: <20261222-b4-hammerhead-imu-mount-matrix-v3-2-46aa9bf73c9d@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982979; l=1214;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=YAwQitI+dYCBe+7GFD+uJ40iJnV1uMcMH8QY02rYXw4=;
 b=4QMoeJbKDzvQMsDmiizFzIfjOIXVp83ZzvJmuc1HwWzluFOhc3svzJiPLuOkpwt4KWEy6KKoc
 AOf2nsGnFMHCQ4uCcObB5RNYr+FZnZrOeuCS3jc50djRTbme0vVRT9Y
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

All three axes of the accelerometer are inverted: held upright, the
phone reads -1 g on y, and userspace shows the screen upside down.

LG's device tree maps the axes as x = y_raw, y = x_raw, z = -z_raw. The
matrix here is the negative of that, a reflection, which no mounting can
produce. Use LG's mapping.

Fixes: 73c9729f0fb5 ("ARM: dts: qcom: msm8974-hammerhead: add mount matrix for IMU")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
index f26111628c24..04da683bd79e 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
@@ -214,9 +214,9 @@ mpu6515@68 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&mpu6515_pin>;
 
-		mount-matrix = "0", "-1", "0",
-				"-1", "0", "0",
-				"0", "0", "1";
+		mount-matrix = "0", "1", "0",
+				"1", "0", "0",
+				"0", "0", "-1";
 
 		i2c-gate {
 			#address-cells = <1>;

-- 
2.56.1


