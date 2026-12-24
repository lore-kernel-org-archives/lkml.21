Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082518;
	b=U8rcgZvGrVKfI2E/R599K1qbf1Vr0EITZfygCtxrGgco82bpQ49Xppf2UkbGrM3Td92E
	 zqTGXCex5mGqQhM6YUQeznSOMGKYlFxykLIQuV1GDda3atQDBDLVKO0l/XS5L2rYapMTe
	 BvyCCPpWwvLZoGD8LdJH1TydZC8GUOQ2RZ5tfz8Ig3aF8V3dA5yW+lGqK0gmlDL7CdApM
	 OcE0LJzWRH3d5fAM9r+vVB6z7b3hQd937bhE6fvxccwUP1vTMPE/8D6w9TexC3q4jXcaC
	 d0AGgx96ug2t9T4668SpKqNQ6q3ItjlT4VCGTeOgqajWX0Nd9hQuxhQ5Nlm2FvIBugQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082518;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0HTzIWuasRtrJtYrcjvJJZy9H573A+sQxlhcM6kx9Uc=;
	b=wLF4gCinDHKc3d8sLYEseoAXy5LVGfRj7zxe/4E4VM2qzScmyLX2pYuKKiQSTAkpIoOi
	 BG/JAA4ouGUR8mBXd2xGulSMQ2fX5OmHURpt4xZWvxayDTPwiy2cWSs5eUJxUa5ahxTDI
	 I5Eqc/sZM80sJKrbpbnEW/V5DgvkKyNshUgM3gRrrAQWFoTLu1wdDag54FyYS5cVkr2VN
	 0wwNA9ckc8DsveDluVHEZbwXYcgeppGSUHz6bJ5H9mkRvicn54/ronViVp4J+hY0A6q6d
	 jhmAKhJOlSaC/yzGnAbZWD+OyAGy0p14ZBiu91k6x4ulvTjuDZFoI/kqJOh2d5mY2yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSFIK2S4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE2A606A31A;
	Thu, 24 Dec 2026 03:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSFIK2S4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082517;
	b=TaE9StrPNK7XYb/CUc/RjosruDYg6jBVTaukHYTUboAHJRFCc9Ayn1tDQxdIsfqV8Q+1
	 Kp4u/VBCqzQEP3Bc9QQhAKaVOTZ/mFFSba5rd3X6yEpvpR+CJQsTmJs5QpHdWGGz1V8Vg
	 rSm8hoUOo5LQpwHY8VBr0PR486WLYh/JkBTRSh8eKV/V1XlcDkmqrMwI764QjoRhwP/i+
	 rzRTnXh1BG+NjntaghpuWO3qlhE9CoxJQJsHpkbSUhq58yObYVKO2caxAHzrts887V4Yt
	 i0b2XFD6O7WiF2aKgyw5CFKnpmEsLbs0b1k/wxuS5s0wMVVCtk1Kj9+TH0tZQyLZKrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082517;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0HTzIWuasRtrJtYrcjvJJZy9H573A+sQxlhcM6kx9Uc=;
	b=fSFPu4ag+u3tg290LeDvj2HxIBdbav7e3bnTwm5brMRKwCtV244cVSG9vIkik1uWY7F2
	 BB8sIQIvuwwOCiQ245IA1wWRtnRG5jgkvXHFBOdRs0sFsFPJV3NE5x8E9lJjVp1RDYjFg
	 oMjaym37yWV8iLdmwIjBKz9t+valyZt8nfDgazYWe0qkbmwq+bCyVZtTra3YXE6WYc3Ia
	 CA49ICIB5wRnawBzTyJxxT09Bs2sedwEea351w4igfzyQzWgyR0YZwxX/14G3O+fbDcBn
	 kx1U96vWOQTyE/nsaGkWwy4C29/txDtFpjS00JhYnlZP1ve7gzmvA4w5HahcnI+4IoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD0091F000DA;
	Thu, 24 Dec 2026 03:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082517;
	bh=0HTzIWuasRtrJtYrcjvJJZy9H573A+sQxlhcM6kx9Uc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dSFIK2S4RGoN6pNV8/hHDu13AMxep0cc8kC2Q55BRzb4gcCrsepaADtD3FJTVKwV0
	 dXBB54YRYBrMqKMzOZNpCnzmSlzqRDHCrdVQ8c3cE4T5kRcWnJH2+sn/8SAaHlc7iZ
	 xHl9qyKWH9fRcxh0lUR6L2tg81TUn5Z8/oMjFux3FLVkv9lECiu2p3KpzXUgFYboZq
	 NcBU8EqFF6+XdJRXSsCTT51+oFxj51KpG/EQ925/MGEFLbpaXpPXbQ/ubhKL6+uVFh
	 PfgCYL113cFF2WjJ+ODhwNXk5ntSYCi4oAG29XCa2p2Ae0g2Vx6/WAog7VdJ7SITtd
	 Z1YXd9ThAxpyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DB03572D8;
	Thu, 24 Dec 2026 03:21:56 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:21:47 +0000
Subject: [PATCH v3] arm64: dts: qcom: sdm845-oneplus-fajita: Add the
 battery's design energy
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
Message-Id: <20261224-b4-fajita-battery-energy-v3-1-a08052d5ecfd@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQW6DMBBFrxJ53WnxxIDoqveIsrDNJzgLE9kOA
 kXcPTZdtKsoyzeaef/PQ0QEhyi+Dw8RMLvoJp/h+HEQdtT+AnJ9ZsEVN1Iyk1E06KtLmoxOCWE
 leITLSspyg75GV1e1yOe3gMEtu/p0/uV4N1fYVHxlw+gIMkF7O5ZRwS+PJdEexizL0uhimsK6F
 5xlkb3RZZYkyaIZqr7pOtXiBz4/+ukmUarM/OfJMS88nD3S2CNXrUJbq3+ebdueWkhY3D4BAAA
 =
X-Change-ID: 20261122-b4-fajita-battery-energy-4c26ed5e9505
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>, 
 Hex Lindqvist <hex@freenixos.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082516; l=1938;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=n6vb6djWGDFqlTOz3Py/VPtnqCxwhdGH9c3rRZK6rC4=;
 b=lu2UjtuVYOhasKEjLQR8EEa7OGp69yGcQAbN+0gX/MCKgbGJOg6+RodLMCJ6E+ypSRYQbbiAC
 3JpuUEfVaqtDR93ywkpZBNM7GFcHRXVHBoeDDTWLDD6CFjiMPLxJXmH
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The fajita battery node has charge-full-design-microamp-hours but no
energy-full-design-microwatt-hours. bq27xxx programs the design
capacity and design energy into the bq27411 data memory only when both
are given, so it programs neither and warns at every probe:

  bq27xxx-battery 10-0055: missing battery:energy-full-design-microwatt-hours

Add the design energy: the node's 3700 mAh at the BLP685 pack's rated
3.85 V is 14245 mWh (the pack label gives 14.24 Wh typical).

Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on a OnePlus 6T with a bq27411 gauge (DeviceType 0x0421): the
first boot with this change, on a 6.18-based kernel, logs "update
design-energy to 14245" and no warning; later boots, including
v7.4-rc3, log "design-energy has 14245", and energy_full_design reads
14245000.
---
Changes in v3:
- Move the test results out of the commit message (Konrad)
- Add the Fixes tag (sashiko-bot)
- Link to v2: https://lore.kernel.org/r/20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
index e9d1a1c6ac59..dc3a7a8f97ba 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
@@ -16,6 +16,7 @@ battery: battery {
 		compatible = "simple-battery";
 
 		charge-full-design-microamp-hours = <3700000>;
+		energy-full-design-microwatt-hours = <14245000>;
 		voltage-min-design-microvolt = <3400000>;
 		voltage-max-design-microvolt = <4400000>;
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261122-b4-fajita-battery-energy-4c26ed5e9505

Best regards,
--  
Erik Peterson <emcp@enser.io>


