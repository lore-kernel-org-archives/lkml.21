Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839374;
	b=WLmPOarRopWIj8m7Licxy5PLh+BzuMKNpJxZr9dZEGlpX381SOH7nad6UCNVb2o2yIY+
	 vXlH/HpN4+l53sc1Ld4KTZKPc1dIo7KBOZ0lDHreil2EQZu/Zw/INkY0YyZhTXy/IGS5M
	 knJfGIB4u2v/e0MsLcpqZA+4dmPUcniLh0wflQJOkIV4rEw6B+Tq4PptR07AMJDUNl6lY
	 GdLRjzT+7RKin93+bKM5eBR4Wntln95HMw880J32GAbiu5/AShj0+MociLKrp+6gOC1vM
	 tl0HtPtrkvifDvRslPaNTuuA0kCC8TOhx+l7rYLCL07ZzFdeYOob6tUgxXOnIuF1pqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839374;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UT+Tzody1h8OT0w0v0iDMaDeoVJjqsE6BHB7oCmfKxo=;
	b=VbX5niF4UT2DlvV3mmyjmjpqm9rBUCtr91qKIWnwfhgXv98pmJQDKZ1d2yWhcAI7KNNG
	 Px9xAT+fDsleQINmwzJJ/05YF9Bk1xmFnSXNFnTUxWEiuMCrsI+9fHmWIOaz/K3pJCOXX
	 UrxGg7fV3iU1OR7Ajr5x5gE9MKkQt3W9gFHx6fD0/M3ePuIzi1N4NZPKb02s3m20DRprv
	 AC2+loxcjO5JLfz5LFyfFE1LU98Lydllvec7lr/aLYT+DaNriMWpd6YaEYYtq9+5AfKOQ
	 wXMcS8J0kf4oLx+PzuG6FvcB5CCnb6Nr1mM7Ct8xgZpOi44ACRCBe0oh3WoSzQFgDTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTbFzacX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C861606A684;
	Mon, 21 Dec 2026 07:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTbFzacX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839373;
	b=SsfozseHdGvCo6Jndpwv2aB0a3K+Q4nZPUBMkNsyVyQeezn1EMqynyRGU1piKG5060zB
	 o2daX2I5HezmeQ2UjUlG3LMyBikHh2HP+25yKtY3eN17NYxPlaorsO2du3jS/rl0t8a/e
	 FMVtd1yrgbh9/Za+oKx2fcbJleLOP/b1Eu/OGl50kNPPoH/Gh2WtfctmR6oB58+vBUSe6
	 27U2VUnRIj/Xof1F8dqQHktN2OK+7R/UaN+FSsphGclplPB4AbxdlRKOPW8Yp3hKxzX+o
	 FeMhOXg7TQEXjoCK+UvQVHRY8gDxxUNniVZWFywF2A5c4FG4PN3Y3A1/k0GuV8G57ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UT+Tzody1h8OT0w0v0iDMaDeoVJjqsE6BHB7oCmfKxo=;
	b=AxVUDoS8hdyMybLJpjbUHXqLjKnFxwkAAKPKyeQXMPE2t2kHrjRVBALTTJy95+1VNdoA
	 R1dGr1F2A9ndm3YmGnOJdSXr8Et12jOBtqO0ojK3SltF/4OPGnlFkZu+kgz2BppnssaVp
	 TPmzAf04GC1S/x7qLRGznTPUZoAHwpJieJoMuo3+5jd/JH24dm73BjH+Kst2q9tlL+ZG4
	 Uy63uA2vlapjkr2fpQsIodEJOypDLs/SuAr5Q9qjfIECcshyztGTVmArjnHVa3rk9nhCU
	 JQiROX7ZkKE/NrbSsE7XLeOizyMPaCr3wS9djBrQ3uhaMSzz9y7CzBw3H/LplD2ZDJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 292851F000DE;
	Mon, 21 Dec 2026 07:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839373;
	bh=UT+Tzody1h8OT0w0v0iDMaDeoVJjqsE6BHB7oCmfKxo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZTbFzacXUoms2qpCEyAIrhNZCTBTEdIYE2uo/RBVOhHx5ffnMBzVJh5Uieow49aWh
	 3JVx1W2zwqY4Er8LDD8qll5HbbtT4W1uV+0XlmLq+O4XstpiVN+yDwusUTOWBcA9fd
	 qhVt25exOc7A5O0sFtKMlm0QSsLqwKt8md5oe/X3UDs+hxIhQchGLmiljPR0UzZ9+3
	 SQmDt3iKbUWOsUhgizZVjJ4uN/2QloL5LGwQJuCVWCljAPymWUz96AGi8XPZA4hCko
	 4zAoO/CqpQSKDtXXBRtfckSIzErK2GsnmjJzeXEWxIsSclZ1FUoPQ+iU3e8lLFEOSj
	 15IIgwYRrK/dA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B226855FFC;
	Mon, 21 Dec 2026 07:49:32 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:49:29 +0000
Subject: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Fix the IMU mount
 matrix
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
Message-Id: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PTQ6CMBCFr2K6dtQW+dGV9zAspjDYMWkxbSEYw
 t2l6AFcfpOX772ZRSDPFMR1NwtPIwfu3QpqvxONQfcg4HZloU6qkFIp0GcwaC15Q9gC2wFsP7g
 IFqPnCTKNWKmsLPMcxSp5eep42gru9ZfDoJ/UxGRNCY2BQHt0jUmnhEdHU4Rf5SmFDIfY+/c2c
 5RJ9veiUYKEDrMqL2RLlwZv5NanD9yLelmWD4K5adYCAQAA
X-Change-ID: 20261122-b4-hammerhead-imu-mount-matrix-3baa8237755a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Luca Weiss <luca@lucaweiss.eu>, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839372; l=2627;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=hOmBDpp+C8M7wx9L/fmETpLY+agkJVS1khF5ozF1Yq0=;
 b=Q0+WZjfi83dj6vwR2E3jT7LCBYGMAh5qcl80CXj6lKfW9rVEXO9fH1m8IAkAidv9tM8NO0ty+
 QXBYmCdnv8OB/vgEPVssMfAT4tXaDDViMOyCGi5fan3TOfYXnEmgYao
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The MPU6515 mount matrix is the negative of the axis mapping in LG's
hammerhead device tree:

	axis_map_x = <1>; axis_map_y = <0>; axis_map_z = <2>;
	negate_x = <0>;   negate_y = <0>;   negate_z = <1>;

that is x = y_raw, y = x_raw, z = -z_raw, while the current matrix
gives x = -y_raw, y = -x_raw, z = z_raw. With every axis inverted, a
phone lying face up reads -1 g on z, and one held upright in portrait
reads -1 g on y, so userspace rotates the screen to 180 degrees when
the phone is held normally.

The current matrix also has determinant -1, a reflection, which no
physical mounting can produce. The vendor mapping is a rotation and
gives +1 g out of the screen when lying face up, as
Documentation/devicetree/bindings/iio/mount-matrix.txt expects.

Tested on a Nexus 5 running a 6.16-based kernel with only the matrix
changed in its DTB. With the matrix applied, the accelerometer reads
+9.7 m/s^2 on y held upright, +9.7 and -9.7 on x held sideways, and
+9.4 to +10.0 on z lying face up, and the screen is rotated correctly
in each case. With the old matrix, portrait is shown upside down.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Fixes: 73c9729f0fb5 ("ARM: dts: qcom: msm8974-hammerhead: add mount matrix for IMU")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Changes in v2:
- Changelog only: the readings are with the matrix applied; no distro or daemon names
- Sent under my real name; v1 went out as EMCP333 (Bjorn, Konrad)
- Link to v1: https://lore.kernel.org/r/20261122-b4-hammerhead-imu-mount-matrix-v1-1-fa38561de9ca@enser.io
---
 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
index e34d7b864e30..9128c6612527 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
@@ -213,9 +213,9 @@ mpu6515@68 {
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

---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261122-b4-hammerhead-imu-mount-matrix-3baa8237755a

Best regards,
--  
Erik Peterson <emcp@enser.io>


