Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839400;
	b=akNTRNcNJe+K9/AWX+wRJDFYKhsB9Xwo06UhkVJygRGjit3uRIgomcpH2fQ7ww9ookxh
	 p+62B6OP+uM39ABsBVwiak0sGW56EVCYdD3PtMiqhYiwEyULgOunuAwGGIBxEn3/36q2o
	 5jvnLbQuFxmqgPKdxO05oHi9QctrHqGFFI9cDjgRAqjbi5ijgDj3h+hgmkowMudEXw7/Y
	 pYW/VEGKupd9AVq/9FovJ73wBl9pD8qMgjgkVlBZc/kO7qB1Otph4MZwdSIpSdlnfrXEr
	 mQec5VWm/XsLrqnHhErwJ53z5QukOJZciuTCtmslS64K/d4NBLX6QUsY2WFVLSC+fMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839400;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v5ja9nHE/76FKzaHIhoaNwZHWgtQoS7MxlHsQH+0mbo=;
	b=D2ZtJKrFM1mlRpZmUXjnq6MuILwI0FeiGKP0xtl8LVxgTflURBU17Iboou0rS347Jjo3
	 1fhk6Tno3/AUrrn+t7Vm1FB4GUtFRqXeMshNhTuDZ5TBi8BvLsVVAS7KCO0ubdFCMBuuL
	 3Pmr/B0bDPvQO9uScTnygzu68gAnzYBpA7ns4CKouM8oICGtIDoUTJbvxl1Tp6B86+PKO
	 shK5MiknpXodT+J/gy2FN+Dt/M1XYBOIv5NFLaZf8eD30uXWoZkudt4tGWOKiky/+HvUO
	 OcqYCBNW3sLjLcsgNycwkfaJGQ15MPdOQdCu2o1Y1mugFEw98CbBJWjQ46O25fwooQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPK5f+wG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD9606A334;
	Mon, 21 Dec 2026 07:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPK5f+wG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839399;
	b=NfMf0yW3mv5ET9z0jpa+tV9i488zwqm+LyUiyGfavDGU3PAtkr6QCSWISVgtWWxCzTcB
	 r0m8hix2Ve/dG8dRZutBhjeu6Hx7DUrhDPK1lxLL1g2z+sTiMKJRhjouVXXZ60RreesCe
	 WzS68pZgjdemVKl4gbgbeZbcP8Ixl2ad740or0hbH8VDZIOMPq5OCVKrKa5vptqKyMrdr
	 c/qTzIx/Adey9gFBxabVDfvmxF2c7fYVQf59tSmmxI1pxnRX96qFwdoYdbK3w4aq/hoSF
	 0njaijMXBcuQOPk04H+oJL9vBxKELd4voqUaldWCALqwf0w8f9ZZHNCWYetAkLsPgKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v5ja9nHE/76FKzaHIhoaNwZHWgtQoS7MxlHsQH+0mbo=;
	b=ihP/TyA2n3buX7GzdOFfbkCCGKUipeowOIY3WKXKOrlkzGOXKIDZYRosxD6BhGDPw881
	 MDHXm/M5yoLbNlSGOnJODg6uM6dIYVlRx94u4+wplGN9GutZNllo9ne36ULLKM5Oe/kum
	 waPUDBPpV7ILYKjd8XwO23gqe0KhanY9D5QE/5vJbNt5LQ9/5qL6BL28MfQjRcySB+K1T
	 7/WVvw70wtrWf57yz+1/pOXV6JpKg1wg4xrJowwyFP3iPxo1+cC6qz04pwA7FW1vv0x6B
	 C/GUHSFyO8Z13Qmp0zlLYeNrug70PViFXpzJyl5+EwiD31+O3jZuAMJZ0UuSVhGRroQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA5191F000DA;
	Mon, 21 Dec 2026 07:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839399;
	bh=v5ja9nHE/76FKzaHIhoaNwZHWgtQoS7MxlHsQH+0mbo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WPK5f+wGKLr0joAys6b2vnQqtUVK/9I30nuT+vOULXobBTMvab2A22rBvY64IHnkI
	 o8NesZmWUSBWW425KTF3g/xApkcCcHE4G8vzk1xgUpMGQf+W8Rne2ZmPgVd9jeU0yE
	 ak8AN6KGyE7ujaNGuKgBWvjDYjDtHClwZpI8iWkXnN8FVCXbJKKH2ReK9C+YsNCmxS
	 uUtmT7OfqhHmuBaEe+P/eM2OsaCoWUZWxqj10HUvibFdwJSxXxYQXhs/aOPehNmNPz
	 +R41OBtPZa0HiL/9gXRlrtm8kbMnpug9KzzMQKsKD72BtxQz/6qYw6NIVEm7+b1X9t
	 GDzIkjhcy3Cug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E1C356017;
	Mon, 21 Dec 2026 07:49:58 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:49:38 +0000
Subject: [PATCH v2] arm64: dts: qcom: sdm845-oneplus-fajita: Add the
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
Message-Id: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQQ6CMBBFr2K6dpQ2UIMr72FYtOUDZVFMWwmEc
 Hdb9AAu3+TPmz8bC/AWgd1PG/OYbbCTSyDOJ2YG5XqQbRMzUQjJuRCkS+rUaKMirWKEXwkOvl+
 pNEKirVBXRcXS+sujs8uhfjZfDm89wsTsywmtAkh75cyQRxmvDkuk37EihwYb4uTXo+DMs+yPL
 jMnTgayK1pZ1+UND7j06MVOrNn3/QMnYWqq9gAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839397; l=2015;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=nDR0SQ7ze0TbKouQjy2jAkWuOGgN76N+MUhttyurTFc=;
 b=lrKpbiTK8UZhfMC4f7dpCjqUCyNht58JL5K+9ZJj7eykpWnS96NGe7cLAsSyJxaUx2+2wC8Wl
 Q3MmlIacvPoCQtDyUhmKkP7sCAOegcCY4K1RAUfFRdn1GhduXQGeVP9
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

Tested on a OnePlus 6T with a bq27411 gauge (DeviceType 0x0421): the
first boot with this change, on a 6.18-based kernel, logs "update
design-energy to 14245" and no warning; later boots, including
v7.4-rc3, log "design-energy has 14245", and energy_full_design reads
14245000.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
Changes in v2:
- Shorter changelog; the test kernels named
- Sent under my real name; v1 went out as EMCP333
- Link to v1: https://lore.kernel.org/r/20261122-b4-fajita-battery-energy-v1-1-ce6f0d69947e@enser.io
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
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261122-b4-fajita-battery-energy-4c26ed5e9505

Best regards,
--  
Erik Peterson <emcp@enser.io>


