Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539933;
	b=NIAlViCKb9xX0PUQGtwEFz9oSUB/QNq/fSi9rumZ2aQDbHiAYpDTIx6rf5CILMJnohLD
	 HPufZlgVg67Gc3FoeSuQQRoSI5lbL06t/gf7ByVG6onBlMdmPjVFX00J3xI/VK/pYYDQs
	 DZZbrYPNqzuRigby5C4TNwPDpH/KGdgdIll0tdkc6byVXhG/WQxZ8s4hc23pvuAD/UC4d
	 nK2MynA5Jpmd7ImoFXyodFXmqjv5DRbbOQTyJ1+yKc/w2uYVIkS4hKKJatIJgynLHsvTT
	 yGThkBppXmxZrIk1y5siBHA+lrt/39+9veM5744GA3TKqLEhtMXbXO/2Pgg/N0ccoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539933;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=qi8xF868m8oDXJRHT1KomZJ/0tWES55Mxia+iBPzpCI=;
	b=rhtk3YcQDPdoyidyOfOOTDsEJs1nMV9Y/sZl37YhWJ4YdQw9AGMtV7hAMF43bXvmdF71
	 yK4iDDhEtb68Y8Cgqzsp77AJHH3P+ehumG4yu3fKKpkLkCAvu1Ojmg+OAT2B9latySYtH
	 aMKIKZy4T8E3BbC8MZOow5WgtgKePlznV1Kh7d8QcFAM6SJnzIwoW8VlcYoaVkdXQ2v/Y
	 9PjBKr5HjSpB4TpmpvZWFa8XQcUYZWQO0HlcDNnzRAkG+I/vgXRqMuqafKFweMcmI1SSS
	 QtWl34y793y+mDyNOAiz+i59sfpu+wNYhdBpe8R2KoxC0heWj2YN3ze3G/0DjYnjhjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=VT0IF8Dq;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=PvDDnIxh;
	arc=none smtp.remote-ip=23.251.234.51
Received: from e234-51.smtp-out.ap-northeast-1.amazonses.com (e234-51.smtp-out.ap-northeast-1.amazonses.com [23.251.234.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6547C606A31F;
	Tue, 29 Dec 2026 10:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6547C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=VT0IF8Dq;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=PvDDnIxh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798539932;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=yTonse6NCrsDtfbzqfiMhosJPN+a23SOYiReHXA2Qp4=;
	b=VT0IF8Dq4pqOE+gldykVAPybfSYQX4vN6GfBheUYp9JTVVqRUM5JG+ZuV1eodqQg
	17yQqjEvI8yiYRuVhlA9E0pAnOVscmExcCt/UOCRoYRmeCgwIf3wnr8zdZrKilB+I5d
	ua+7wBDaePqog15aKAtlqfDgL6ToJ9mdiIpf9lrA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798539932;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=yTonse6NCrsDtfbzqfiMhosJPN+a23SOYiReHXA2Qp4=;
	b=PvDDnIxh/gyPZHsvmIGcV4O1kFgFu1ZdWC7s10qET3cwmmSpJdeG5cK/cokFTVgv
	fCErKnzONOcKXUPYz+vLNdqQCN/2fqpLK3onCZTxFi0dapSoQD4abCHVbWtgjEdPamR
	dGOErfGkqq6ZwDLubpf3FFNBJUritEQbdEFGJJ7s=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, daleyo@gmail.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: x1e80100-romulus: Fix backlight
 saturation
Message-ID: <010601a2c15570af-2ab6ef1d-fb2d-45ed-a14a-8b3a5837bf26-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 10:25:31 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.29-23.251.234.51

On the Surface Laptop 7, increasing the brightness past about 94%
has no visible effect. The backlight requests a 5000000 ns period,
but the PMK8550 LPG driver selects 4266537 ns. The PWM backlight
driver still calculates duty cycles using the requested period.

With the default brightness table, the LPG duty value reaches its
15-bit maximum at level 3851 of 4095. All higher levels produce the
same output.

Request 4266537 ns, as on the ThinkPad T14s Gen 6 LCD. This =
keeps
the same clock, dividers and resolution while allowing the duty
value to increase all the way to the last brightness level.

Fixes: 09d77be56093 ("arm64: dts: qcom: Add support for X1-based Surface =
Laptop 7 devices")
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
I tested this on a 13.8-inch Surface Laptop 7 X Plus using a local
ten-core device tree. I could adjust the brightness through the top
of the range again. The kernel also had a local LPG change to keep
glitch removal enabled between updates.

I checked the period change =
separately against the unmodified LPG
driver using a mock regmap. Levels =
3851 through 4095 gave 245 distinct
duty values instead of one. The Romulus=
 13 and 15 DTBs, with and
without the EL2 overlay, built with W=3D1 and =
passed the PWM backlight
and LPG schema checks. Only the period cell =
changed in each DTB.

I used OpenAI Codex to trace the saturation, prepare =
the change and
commit message, and run the build and software tests.

 arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git =
a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi =
b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
index ef5f3578a7..1fb8d7e21a 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100=
-microsoft-romulus.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-r=
omulus.dtsi
@@ -51,7 +51,7 @@ wcd938x: audio-codec {
=20
 	backlight: backlight {
 		compatible =3D "pwm-backlight";
-		pwms =3D <&pmk8550_pwm 0 5000000>;
+		pwms =3D <&pmk8550_pwm 0 4266537>;
 		enable-gpios =3D <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
 		/* TODO: power-supply? */
=20

base-commit: 457855803966543b2fa0d6407e87=
df50820ec572
