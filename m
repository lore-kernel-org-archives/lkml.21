Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982981;
	b=ydy3uA6Kxqsh6ivmcqTuD0VvPZrfcYttBw6hHQWobUPFZUqf3oKeLBS7rjb5upQ+Q659
	 ijL+5IUIY+1O0e/7cLuYfwAPY4iQ+mMJOnnQdLHrygJEXDv3M8uStAxtI6KJ1p/arERdb
	 lHtoJThuJjQ0FKH9b8+FSlFingfvAf/3igm3JdD1yaqCfVsSr31ib4yWfvz/i2BN5RjNf
	 u+nN1R4cPSqz9BMBmwemeANJIPtv3ufaMKSjjml4gqdzdoY/Dw2k0F2C75IQNdVZ8MzmO
	 ThzTsidNLaBtLDhoqvp9IS4si3olVh73dHgSloKVjAALM8Qtc1VOn0N+y58PC5iCECw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982981;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=q5u7Aa4BUfp3KCBC6DlNBb2AS5w3y5E1A14xYAaG0bw=;
	b=Ax112qND3LJySLtuj29iDdVgw02QEZMPlbpv9yyB50/NgOWosAsJI7EdLlcXa0U0VKTp
	 VS3p0VHsIFwEw3usAGKPaYmjlM8BMYY0s2FdjmmDiS9U7mOkXjEgJRB2Wdv0hPFfUU3Fz
	 WTiiqT72d3FurN+pg0x5+ddntyzp5rUpRoI85u5K+ccdwNqJ0cinYOEjFMvZ6Y+bMB9CH
	 7yYaUSeq9uP7kVEQbviMKspOM1v7CEPdy7IBOa+/qjryP6h+t0iXmCuVy9CH1erAVMAOK
	 FktPuaMpjXmbDyZkfsev+nekZRz0tMnZFX2K9tB83FxLywlC8tckMg2DCMHNalkxZSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+RNg3P8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D25C606A337;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+RNg3P8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982980;
	b=y77ltX1jzsjTzUuNsSrltrvEV8Pm0Rek7bC8oKT8tBqPM6yfka45vUc8dkgQsb61wrkr
	 /gEeKvbXo7P+kW1GTAtm1DaSycDmlr8CN9EjbMgsg6/Y8CbT3gV4ts6e1Nr6n5sdNxsPh
	 1ThgUANebKI6nuePpEs4VdqotVYYxDi/4BE+23aPfAWTEHE6RNPXm6QvwVPjwRAYX+ncI
	 LsB9xxtFv2hj7Eq8ad1r8TKhBew+hSc1RpQkr5rkvviNouzfawwe/vkaKRp7ONH3D33HB
	 uEJgIymmdT7Qgei284+7Q9I1tpDe+kaVAunwonraQBt+ggXN1DkZp7DZ7U7norhySTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982980;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=q5u7Aa4BUfp3KCBC6DlNBb2AS5w3y5E1A14xYAaG0bw=;
	b=noB+DOo5cggF481JVSe3M5iwimYN3cTVdt3mqNuxlUc02N3PnBw2/Gp4rjagurWe6FrS
	 Xy0e1drrSWXcRJdUTjEE6HWzQ7PRpq8lBmlVFl6pmvypi3phwkx4A978RGfjly2h1ShYu
	 J0OIDdoZX9Q/EfonE5rZySofQJiVQXKCaMAMA4ZMRz0CoeuWu4TwYWQsqM0aQ22fZxTxg
	 /UUrr5K6ekzOBMhH+0JOJot2ybpSpAKq1c3mrN3z2exeC5OyvYkkiKzcRGzIxGkF/sn3c
	 EaICOcFDvoG4xIQN2ga9PhsFx56xNEZZ//i+r027D3BTV7HOM4InEazDSvrIcREXnHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E2DF1F000DB;
	Tue, 22 Dec 2026 23:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982980;
	bh=q5u7Aa4BUfp3KCBC6DlNBb2AS5w3y5E1A14xYAaG0bw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e+RNg3P8o6+b3I1hMpvlfq24xwH6uUS7I4SzwD/Le4xvCB+p99HFbrXs5XIt3whsR
	 Y7+x9X4YN2LP41KrZYg+/ZHX0kQtb7VCua66cyg/GROHuw2QpBQdcp2hdTwHQBioUq
	 3tr4aZpx4LF1QgYoATRXCD8biebTldCcBxV5RyyyqS1l3cnmTTEwcvej+zQWFpunTj
	 sswkm9xkTslsAQRGM5FxNC2iiJ2Do3LAme0yA4Sz/QbrrNKAYdyYGnZoD629jgb4wG
	 H1TUjsIYAkTEdGAl/DIAqsO/3DIN5gaK0jhsk21wAMdRptdeazvaJp1qgBvP8U9Pwn
	 OUBJx2O8CVgUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B410A56C02;
	Tue, 22 Dec 2026 23:42:59 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH v3 0/4] ARM: dts: qcom: msm8974-hammerhead: Fix IMU,
 battery status and Wi-Fi
Date: Tue, 22 Dec 2026 23:42:55 +0000
Message-Id: <20261222-b4-hammerhead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQU7DMBBFr1J5zdB63KSBFfdALMbJpB4kO8h2o
 qAqd8cOC9i1yzf6ev/PTSWOwkm9Hm4q8iJJplDAPB1U7yhcGWQorPCErdaIYM/gyHuOjmkA8TP
 4aQ4ZPOUoKxhL1KG5XJqGVJF8RR5l3QveP345zfaT+1ytNWEpMdhIoXf1VPEYeM2wVyLqGnKS8
 hS/95mLrrKHFy0aNIxkuqbVA7/09MahPP0sk6qDFvyzlbK7Niw20xKb7nTuRsR/tm3bfgCTHGN
 UUAEAAA==
X-Change-ID: 20261122-b4-hammerhead-imu-mount-matrix-3baa8237755a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <masneyb@onstation.org>, 
 Luca Weiss <luca@lucaweiss.eu>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982979; l=2215;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=8bE1vqnDVQ5d8jhjpjF+lcMylHxn0jItsFG11WNVILU=;
 b=EsZJRcZSIKUPqV8wfj5hMlY+Bi5cl2Cgs6BqtygYr0vQ/9tFc/cujgbX7ZQImAenl7g83CAOp
 BivyN8EiBo+CFEs06a6p5xXthGKVF9tm1+rMA1J0XcI8pF7B8KweBoH
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

Four fixes for the LG Nexus 5: the IMU probes and has the
right orientation, the battery status follows the charger, and Wi-Fi
survives system suspend.

Tested on a Nexus 5 (D820) with next-20261221. 1/4 was tested with only
device tree changes on top. The other results are from a kernel that also
had the pending MSM8974 IOMMU series [1], which the display needs, and
fixes for other Nexus 5 problems that I will send separately.

      without                        with
1/4   probe fails with -ENXIO        MPU6515, AK8963, BMP280 register
2/4   lying on its left side,        same pose, x = +9.0 m/s^2; upright,
      x = -9.0 m/s^2                 y = +9.8; face up, z = +9.4
3/4   battery Unknown while the      battery Full, as the charger
      charger is Charging
4/4   no Wi-Fi after the first       Wi-Fi works after 10 of 10 short
      s2idle                         s2idle cycles (1 to 6 s)

dtbs_check reports no new warnings for this board.

[1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

---
Changes in v3:
- Tested on linux-next instead of a 6.16-based kernel (Krzysztof)
- Sent as one series instead of separate patches (Krzysztof)
- Moved the test notes out of the commit messages (Konrad)
- New patch 1/4: the IMU did not probe on linux-next without it
- New patch 4/4
- Link to v2: https://lore.kernel.org/r/20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io
- Link to v2: https://lore.kernel.org/r/20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io

---
Erik Peterson (4):
      ARM: dts: qcom: msm8974-hammerhead: Power the IMU from lvs1
      ARM: dts: qcom: msm8974-hammerhead: Fix the IMU mount matrix
      ARM: dts: qcom: msm8974-hammerhead: Link the fuel gauge to its charger
      ARM: dts: qcom: msm8974-hammerhead: Keep the Wi-Fi card powered in suspend

 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261122-b4-hammerhead-imu-mount-matrix-3baa8237755a

Best regards,
--  
Erik Peterson <emcp@enser.io>


