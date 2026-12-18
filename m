Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591338;
	b=xHcQwLR2xgz4WHY7GAovJPquFkJfqGL/f3Q17YLmCKhBJXy2vw6waBIX40s38L5hfQAR
	 3NHnky7DaW05uKEK6UL3iJrg7X1ZYzeBd6PUenAxA81q3STiMkAGh0tHD/KPeMqLSxR6l
	 uIA6CflSET183MDMJa9Y176eawJcyrrxTq6R8TMtmoaI6mf5KmHfXxqFMSnJba15WP9t0
	 XfOOMR1tI0qkpH3xwpBDZNWyGfv8zVPfm0P7SVVbz3VQTb2QQpPyMgp0dkKRifgH6Gri7
	 v/SJKkxxIBcnzoVk9ISaZ2aO5FIyD+7KyQb9zPCWd4JHahPdPsrEngNrV5dcfoTbULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591338;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k/89aZZtC2MJbjcYeUJTYmb3EOA1FgoX1qNT0oLFu30=;
	b=eNGxUZhPmbFAdA5cDLHa5lHjqshfcI426P8miUY5aqvV2z4mxPhqX3ecPK24zqyudmJJ
	 OmejUwZ2kggDbAryWeRJdJ9C2IBPQqi/CWFUtDCiLgCgVvFly3vZ2xyNORW9soXB0ypMq
	 DO8cnXfPxlXwIE7LFvFLJhF2cZYZFu862Beu8rvwlhND032b3u1SV5iN03MIJhucXYDqn
	 Gq5ook2WZHy6iQDyihFK3R8Cbf7cJgDXLVAoKAVuxwF1OHuBsk7MneySK+uoZRCg7U14E
	 wHwYiap534w1hcnbqdiZCME/fPg0L+pdR1i/GznYI5YHhprsP9B89bVgtIMCHKfbLww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ifzcXWXf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3CE3606A338;
	Fri, 18 Dec 2026 10:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CE3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ifzcXWXf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8AF901476;
	Fri, 18 Dec 2026 02:55:34 -0800 (PST)
Received: from e123648.arm.com (unknown [10.57.1.203])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 96FBC3F86F;
	Fri, 18 Dec 2026 02:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591337; bh=i00C46A21kIh28Ukrd90uY0dxiLCyqEy6EMTxEeuDzg=;
	h=From:To:Cc:Subject:Date:From;
	b=ifzcXWXflSv3EmAZxMCmxL2U8Ns+hN/YGQfoEZoA1Re3a3hFDCwoCZTg/GawWdh8b
	 7KhfOn9hJQchO5T6csgG2x95ZaBPK3XDfy+/ZSdPKT6YnnajJJMJKujT44Ubnqnva0
	 YDQXY30oXVDBtg3yD0OSQEyF+bxcy/zt+QFsQrUY=
From: Lukasz Luba <lukasz.luba@arm.com>
To: linux-kernel@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Lukasz Luba <lukasz.luba@arm.com>
Subject: [PATCH 1/2] arm64: dts: rockchip: Adjust RK3588 Cortex-A55 CPU capacity
Date: Fri, 18 Dec 2026 10:55:17 +0000
Message-Id: <20261218105518.767161-1-lukasz.luba@arm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The RK3588 describes the Cortex-A55 and Cortex-A76 CPUs with relative
capacities of 530 and 1024. With maximum frequencies of 1.8 GHz and
2.4 GHz, Linux reports capacities of 397 and 1024 on a ROCK 5B+.

At their highest requested OPPs, the Cortex-A55 completed about
9.60 million rt-app loops per second and the Cortex-A76 about
33.0 million. This gives a relative throughput of 298 on a scale
of 1024. Account for the nominal maximum frequency ratio when
converting that result to capacity-dmips-mhz.

  298 * 2400 / 1800 = 397.3

Use 398 for all four Cortex-A55 CPUs so that integer normalization
yields 298. Leave the Cortex-A76 reference value unchanged.

Pin the same periodic rt-app workload to each CPU type in turn.
The table shows mean PELT util_avg over three runs per CPU type
before and after changing the Cortex-A55 capacity.

  CPU type       Before    After
  Cortex-A55       31.3     21.9
  Cortex-A76       21.3     21.3

The new capacity estimate derives more accurate utilization when
the task migrates to different micro-archictecture CPU.

Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index dd1c2a79fb0a..bf43018c738e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -94,7 +94,7 @@ cpu_l0: cpu@0 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
@@ -113,7 +113,7 @@ cpu_l1: cpu@100 {
 			compatible = "arm,cortex-a55";
 			reg = <0x100>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
@@ -132,7 +132,7 @@ cpu_l2: cpu@200 {
 			compatible = "arm,cortex-a55";
 			reg = <0x200>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
@@ -151,7 +151,7 @@ cpu_l3: cpu@300 {
 			compatible = "arm,cortex-a55";
 			reg = <0x300>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
-- 
2.34.1

