Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591340;
	b=aXehVt8m0YhdfHawAi1m/jCpa74/vOM54VfAiALgxV1i4G15ukZVq/Yrsrkd1bLLXPvk
	 coKBkJ5cz2TI+K/ib3A/OiuHKNWkPPYRKx5JKtli55GeOEFnd24i9bItaa7h375jm7M2Z
	 cKOqBgQo6/k9oEnd8FFxSroJKaoi4M3VUG4zFFTPKbaMtIhhl5de40hMsqOzBBfGGpA66
	 Q3w7v0w+zDKf/VBMRC3cKGOHdBXC8Qi0k8olPANTIIHK8q3Grj2bVIUc3ai4storcwlfr
	 UcQcyrlg/BisJh+7PyPLtcx9EBJrvOjiSr1JO1EnOLHPesRL0L7cySbgReXZCOCM3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591340;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sp2WC0MmcufZEHunp48TxwaWPjuFcEkgsv3ZUJfIWN8=;
	b=TOizagAzGosAWF8X2JRU2/UVDSCtumUfVMGvHGreVSEXcEs7/Str4zouy1JZsoSzp+CH
	 yYeTd2I6q7EH2knizGME73Va4jEAk+w/VU9AfRUcns0ZBMyaeXkNDacRQUju9J0e7X3U6
	 NJ5Z9X7jq3BWDu2+mr1CRf8g/wUJG9s4hl8Jon30UiI+hrajks0JIUyihi49XMMVU0sA2
	 e1iGjnakcXJj6VecUu1I5g4j60bNRylkxFoJVYi0fLEFYk6GXzAHMdH+KbASjSJtdry+H
	 MvQ2SIU6/hkfv2lGyEDel/N+40/+3wXiJs2SdqKp7rOcRO97MEB5cQJlF3km0j1u7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FXHsVwyC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5E20606A32F;
	Fri, 18 Dec 2026 10:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FXHsVwyC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 913F31A00;
	Fri, 18 Dec 2026 02:55:36 -0800 (PST)
Received: from e123648.arm.com (unknown [10.57.1.203])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9D6BF3F86F;
	Fri, 18 Dec 2026 02:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591339; bh=homJk+ODD5Wa7PlJQzPDTXLCsefkZcoRFel1U4vrMAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FXHsVwyCZqFz0g/84qD6wWPcijzFPoi5EWh62+1nGt71npdapMzLqNqiJoLyxxFtN
	 YR0rSj3+s1FhwmnbUj5kPt+AYKmEwpCkpqyt5nG+DcHZvUuLuAlb5+uGSchBrO1p5b
	 2yMqsAdSQg//8X5FqDlbCALMuXn+Throsdg7N3PU=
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
Subject: [PATCH 2/2] arm64: dts: rockchip: Update RK3588 CPU dynamic power coefficients
Date: Fri, 18 Dec 2026 10:55:18 +0000
Message-Id: <20261218105518.767161-2-lukasz.luba@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218105518.767161-1-lukasz.luba@arm.com>
References: <20261218105518.767161-1-lukasz.luba@arm.com>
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

With the revised CPU capacities, the energy model assigns a lower
cost to the lowest Cortex-A76 OPP than to the lowest Cortex-A55 OPP.
As a result, even a light periodic task spends most of its runtime
on the Cortex-A76 CPUs.

Estimate the coefficients from two sweeps of the 19 CPU OPPs across
the three frequency domains. Pin one busy rt-app worker to one CPU
per domain in turn. At each fixed OPP, subtract idle board input
power from active input power. Fit P = C * V^2 * f by least squares
through the origin, pooling the two Cortex-A76 domains.

The fitted values are 150.2 for the Cortex-A55 and 576.2 for the
Cortex-A76. Round these to 150 and 576 respectively. The input
power measurements include shared platform and regulator losses,
so the coefficients are estimates for this workload.

Compare predicted power at the nominal OPP voltages and frequencies
with measured power above idle. Average the two sweeps at each OPP
and give each domain and frequency pair equal weight. This gives
5 points for the Cortex-A55 and 14 for the two Cortex-A76 domains.

The root mean square error (RMSE) is computed on the data used for
the ordinary least squares (OLS) fit. NRMSE is RMSE divided by the
mean measured power above idle for each CPU type, expressed as a
percentage.

  CPU type     Model       Coefficient   RMSE (mW)   NRMSE
  Cortex-A55   original            228       79.84   57.42%
  Cortex-A55   OLS              150.19        4.36    3.14%
  Cortex-A55   proposed            150        4.37    3.14%
  Cortex-A76   original            416      251.25   30.99%
  Cortex-A76   OLS              576.20       39.65    4.89%
  Cortex-A76   proposed            576       39.65    4.89%

Tests on a ROCK 5B+ used an power meter and a single unpinned
SCHED_OTHER rt-app task with EAS enabled and the schedutil governor.
Both configurations used CPU capacities of 298 for the Cortex-A55 and
1024 for the Cortex-A76.

The requested duty cycle is the configured run time divided by the period.
Calibration was fixed at 137 ns.

Each entry averages 10 six-second runs using the middle five
seconds of each run. The order of duty cycles varied across rounds.
Each configuration ran in a separate boot. The idle baseline was
the median of ten idle windows after excluding the initial window
on each boot.

The table shows mean board power above idle for the original
coefficients (228/416) and the proposed coefficients (150/576).

  Duty cycle   Current (mW)    New (mW)     Saving
         10%           26.1        10.0      61.7%
         20%           46.8        19.0      59.4%
         30%           67.7        41.7      38.4%
         40%           89.5        89.9      -0.4%
         50%          107.0       108.6      -1.5%
         60%          121.9       122.7      -0.7%
         80%          104.4       107.2      -2.7%

At 10-30% requested duty cycle, mean power above idle falls from
46.9 mW to 23.6 mW, a reduction of 49.7%.

Use the following rt-app configuration for a 20% duty cycle.
For the other duty cycles, set "run" to 1010 times the requested
percentage in microseconds.

  {
    "global": {
      "duration": 6, "calibration": 137,
      "default_policy": "SCHED_OTHER",
      "logdir": ".", "log_basename": "smoke"
    },
    "tasks": {
      "worker": {
        "loop": -1, "run": 20200,
        "timer": { "ref": "unique", "period": 101000 }
      }
    }
  }

Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index bf43018c738e..a8eb28fabfaa 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -104,7 +104,7 @@ cpu_l0: cpu@0 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <128>;
 			next-level-cache = <&l2_cache_l0>;
-			dynamic-power-coefficient = <228>;
+			dynamic-power-coefficient = <150>;
 			#cooling-cells = <2>;
 		};
 
@@ -123,7 +123,7 @@ cpu_l1: cpu@100 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <128>;
 			next-level-cache = <&l2_cache_l1>;
-			dynamic-power-coefficient = <228>;
+			dynamic-power-coefficient = <150>;
 			#cooling-cells = <2>;
 		};
 
@@ -142,7 +142,7 @@ cpu_l2: cpu@200 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <128>;
 			next-level-cache = <&l2_cache_l2>;
-			dynamic-power-coefficient = <228>;
+			dynamic-power-coefficient = <150>;
 			#cooling-cells = <2>;
 		};
 
@@ -161,7 +161,7 @@ cpu_l3: cpu@300 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <128>;
 			next-level-cache = <&l2_cache_l3>;
-			dynamic-power-coefficient = <228>;
+			dynamic-power-coefficient = <150>;
 			#cooling-cells = <2>;
 		};
 
@@ -180,7 +180,7 @@ cpu_b0: cpu@400 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <256>;
 			next-level-cache = <&l2_cache_b0>;
-			dynamic-power-coefficient = <416>;
+			dynamic-power-coefficient = <576>;
 			#cooling-cells = <2>;
 		};
 
@@ -199,7 +199,7 @@ cpu_b1: cpu@500 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <256>;
 			next-level-cache = <&l2_cache_b1>;
-			dynamic-power-coefficient = <416>;
+			dynamic-power-coefficient = <576>;
 			#cooling-cells = <2>;
 		};
 
@@ -218,7 +218,7 @@ cpu_b2: cpu@600 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <256>;
 			next-level-cache = <&l2_cache_b2>;
-			dynamic-power-coefficient = <416>;
+			dynamic-power-coefficient = <576>;
 			#cooling-cells = <2>;
 		};
 
@@ -237,7 +237,7 @@ cpu_b3: cpu@700 {
 			d-cache-line-size = <64>;
 			d-cache-sets = <256>;
 			next-level-cache = <&l2_cache_b3>;
-			dynamic-power-coefficient = <416>;
+			dynamic-power-coefficient = <576>;
 			#cooling-cells = <2>;
 		};
 
-- 
2.34.1

