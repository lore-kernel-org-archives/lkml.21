Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982981;
	b=Y3JiN0POZ5XTU6SSD+1u4kjCEebYc78HHtW2nVE7U42bdCdwgzcf2E8nGXW3XC7coiU6
	 R67uODz4Gt9jA4WOsKGhKG/Dqh83yPIXuiMrmiqbE0qkEGhiq22Plk3dSJ6beH/JAjVvH
	 qR/c9x5TVWjqCs3RjYJ2O7rKqiXw8sX837NdlTeOBfrsM8KHI0MPkNR26kenrUe6p6iNu
	 SNYt4JQDyDjcqxj78VJk8EPg+y70OURyOKj5DNeshyBHXx662tiDiA6PzBjg0uhNNtnb3
	 qspdr4ycxVkl12cBYALSeMQ4JUc3H1lIWYl+o88To5PzXg8ovCFrv1bauXb1tilFI6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=91LVZsu7DTNJxHGpOIDnwslfxYW3H2D8RBymh7EgdQk=;
	b=OFYoLHoSzAfqsim1uTFbcINKW37JOnwUUlqFWYh5X4k7+SHPV65lVrF/AKtd/cRLoLDS
	 MjvpA0fwrmPAV2+28hdffR4zJ5iX/9xlcPzF+pLADZyYujuxnB2fjVk2osUSQb2YmhMry
	 2XRaHFPCJihQq3Lw7MP6tu9M0t+QSl2tR5Y+vf9NWkGJv5wSzDE/A7937upcAY9Y77QJw
	 pA4B6TUX+YyrVVn485ce4jTGuQxWdI9skG07ITHAxGdzaz4jEeEzJd5sZlWjGiEKWFFBp
	 ANZr2fjyUft3nRTrmUASixXggQ4xHxMEFY7BJHSkMaLDkNlgm/5EW/r5/5DPduKf+iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XI0aszrF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9A2606A688;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XI0aszrF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982981;
	b=V43UDeiXo5/HUo3cQPlVB+bZyAulYKhPbW3LMrNYiK50aJmR6+S4AqCTeJfR6EA1YfQH
	 fcLQPeQS81lwxw/j4gF6Mgb6OBDVmm7jONmzjo3uHKLz/7GSEizDBqHFjs1Oe6uyjIJZD
	 T26//Y7wZKwfBKybA4GFEPNLJ2P0CpGYcvSCUzQ2CvJmAUn7wAG5TBpoa9RTYIgwX6TKZ
	 q5QSE+Sw0/x+cjOLlmScdxAJgHv9U/HR/ud5FRKcEu182YlEqlJ8NQCE4Bvz1FzNkib9R
	 RPrgL0uSIulG9jyYch6Nx/XMiyrbS9ehz/MLQV/yMJQ3AqiuRM2HS4QdUqqqkyCFz1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=91LVZsu7DTNJxHGpOIDnwslfxYW3H2D8RBymh7EgdQk=;
	b=hCgehc2aCjjwhMhxSkmDBOkuQ3/TClFEJmtaJpA6T28lpV7kvSiequtExbMQ5HvSJW6G
	 BXSCau1mwDe/GEQbHnb/Dtxy5lpavJIeY4V+kLi7tD70S6uh5hQyCgl8tYPkdVWMcAh4P
	 AlyDf+JMCTf173CL9eERFonlUIEQPyv/32JjnSDtLg2bDQXxq0Vdkx2+6OX+g4w/hgeFH
	 c9ypMK0kDT/Ua3qbgjRC7OAjnL/FrJIJx5YT6JSO+qX+tYh0Dprn1EUJQ7WV22jVEm1G9
	 hK6gBdM5kRGxVADvlBOs7u+5mg9URD72avSHWWQodipAAL2RxLqZ/GxQViG1zNHj0EQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BD8A1F000E4;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982981;
	bh=91LVZsu7DTNJxHGpOIDnwslfxYW3H2D8RBymh7EgdQk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XI0aszrFbElVZK598buFfdxqYKBlvawLqv8GLoWOFPrSllYN3PViuj1FuEi4lw4vp
	 freIl6E9JNZo6XnOsixEdVx56eo6iv5jtlp1DJRakFXh/xyiVmb2EUcIZc8+pAsNQa
	 R5E/uN8ypzrfcjrRVRmYGSOs4g1i9XDkPNkuAT4xBD6OidPa4pcj5UHtMBRIEVgNXM
	 49H4wSc1vVfCa2YOqzTqhbQ83Vg89t8VRVHOsG2m5yVnxeQvx172QHOry2Fakp4N4+
	 Rfa154RHLJCbM+B/AT7/fOz1Jdu4tLedqNpiauTNh2m4fkVBYfFvhhDM+iDj/rfjvE
	 E4xY5l/eCBZ5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEA5D56BFB;
	Tue, 22 Dec 2026 23:43:00 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Tue, 22 Dec 2026 23:42:56 +0000
Subject: [PATCH v3 1/4] ARM: dts: qcom: msm8974-hammerhead: Power the IMU
 from lvs1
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
Message-Id: <20261222-b4-hammerhead-imu-mount-matrix-v3-1-46aa9bf73c9d@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982979; l=1356;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=pNjQK7clfKsnS872ubze5piuGfI7Huo0Lt+H9G3Ge2E=;
 b=yaK4lM30o+kzIXVd3ldvq5KcfihyQK43oGr9ys2AKg573Ca4GWEZE/g/rdgSnT8+ZJ2h6KIoi
 WJyrguERavWBbEQnYjwWd2fxV1gzpUhujZ2szCEB029LlADuSbD69+1
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The MPU6515 never probes: it does not acknowledge the WHO_AM_I read and
the probe fails with -ENXIO. The AK8963 and BMP280 behind its I2C gate
are missing as a result.

LG's device tree powers the MPU6515 from pm8941 lvs1 alone, but this node
only names lvs1 as vddio-supply. The driver waits 100 ms for the chip to
power up after enabling vdd, which here is a dummy regulator, and only
3 to 5 ms after enabling vddio. That is too short.

Name lvs1 as vdd-supply too, so that the 100 ms wait covers it.

Fixes: fe8d81fe7d9a ("ARM: dts: qcom: msm8974-hammerhead: add device tree bindings for mpu6515")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
index e34d7b864e30..f26111628c24 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
@@ -208,6 +208,7 @@ mpu6515@68 {
 		compatible = "invensense,mpu6515";
 		reg = <0x68>;
 		interrupts-extended = <&tlmm 73 IRQ_TYPE_EDGE_FALLING>;
+		vdd-supply = <&pm8941_lvs1>;
 		vddio-supply = <&pm8941_lvs1>;
 
 		pinctrl-names = "default";

-- 
2.56.1


