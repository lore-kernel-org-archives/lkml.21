Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414828;
	b=iG1xy0ziNzUMbYUE4OCyt06CyqwjAHyxDpRB7orP2B3yXk934SUgMi77aoI+5r1X7A8V
	 FP3L/NOeVZeLO+7r6xYVLYxXyS5H0RoFWzK5dP62DSZF3pSIh9Q2GC7x6Z79zlkoUce3m
	 IETFDL9SM2CLeLZKyVSlXgJlYy+Nx5JFpSamKG97nSjnISfcWlEJkl5FrLADmcLTcLNZ3
	 AOhr/zVHMuPs6wmkwJuaC4ixvePaa0hIh/8tPIVIbmqJXBKlYGUu95yeIqHpvjVzVsLhd
	 xJoBBJYO7+Q4vDGNPBunvAxctRdxq/AdkaSo5zCHX1nyp600zBB1IT+Rl/HCS131NFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
	b=0vNKGvQ9fALX5Y466/WUnkn6RKyTtOk5sxsa9Ro4ut7uQnfIzWUrr6bdqfZ8C7TiGWXD
	 3SrfyThqjZ8hiJINEncUKlN6Emb5vJ8dBMAw7/TQm9cxgaNmRQzDUFlwiHIi/xxkmRSst
	 FvDgXhlpeP1kWlipwyiEE3hrp38zj7AG54ywsiQ2DEqXI9Ep9Ih6pLOdRe5T2zEFwH1J9
	 xCml5au3j4EeoOjKSRrnJBbhStAsffx7Dw01EuBRmbnw4BFTAR9twJeFp7bNZpALMKKD1
	 yubyyNsw/rn7TxfDEYBr5k1w10FlEjuuAN78hK3lhVXL1SyLbu1a/v2OXjwCLWznqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ccgQ/3zi";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDC6606A682
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDC6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccgQ/3zi
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so18182405e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414826; x=1798019626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=ccgQ/3ziiy+CiAVlzylshAMVdoTZg/WajA+knopwseen+3Be0Zz0+0m9kyO92bJqHq
         gKDyymyfXAP5cYqocMAAT4ZxmOG2idstnd1SeULWBo1ZjgkAS7Pe5ewVvCgStrvKwSqz
         haMSXGUbL06pt+QWMWhA82yPKSaT2NLO4mk1DUqeiUhBM9OABPhbrdazoIYPbckN/E21
         ih0+Re0twaxquAlDqygij79yUBRWHojKpKgC8FpsJS8X/3U338FvE2t5ZRD3zi1I56Ki
         Qbn1MLI+Rq6mhAUN6kTWsp4MHBq+jGcHi3DRVMx6ell6W9vZkJSIl2zq/FlqwZ1Zs15N
         RZQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414826; x=1798019626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=Gxg3Enu1JtIWl5K105YYkc8kdRLsGn82awNpMlN1JosLT1llF0iZsvkdd5cebjtG2m
         RYzg0zZH5uI1Pq9nMvVo8w9ANxIPt9up8njvC5rNNWEeJxHuTZ0wniV1GOcHxvqPFY/P
         ETD8lY2qJG/W4dg2mynqts2XPmf3Bt+0jIXN5Qdnpv9v116jcSFIzlQ/zArVQfXumk/J
         pa6o405dOMHucwxamLm0+Uy6fNsKu2lcgM00itwoRk8TmJ1RSvNhA45Q6tdZEB4upYSC
         eWfG07JQUtC36Rf+xBT29kHpE7lsu58k/idQPK7OXI46ym0rOljaUytlvOWfv2+ubKf0
         WgDg==
X-Gm-Message-State: AB4q+uH9ctMvCa73Iqic9YpSCxJqicnsR7Fik39sYHQ0Te8m+NoCAb+I
	grz+tLCJOF2NzpwWU7e5QeBfObeJGwkBOoxh9mUJ4032mAGyE0KWJxdmUZ2KD3dB
X-Gm-Gg: AZFdTZdsD/kRQmTgGZApcsmdgsJutKQy5GRJ5P/VcrQRg0lUypjPFxso/u2qkrBBhWQ
	7pKsVsg4QUCEBDjLYnPw3UipGEiYLkDj2abUplhwt8zyH8HluC7ZVJLfcGdy5tuB3ok/Hw1aah5
	TSxKXm1i1yqm6WKD8+/7bSsfeSXRHHZ1ov8+vvwMiuohSMOtadJM/FpdoZn4At08KbGCPMCr3Rq
	o6QXpD+OLucAcap0oNCpwOdSP9GiNtR09bcgQdTWc+QbtIdqjX/w3C1oF7ugQxxbIHl2WGrJ/S6
	xBXwFBFMG3F1hTyldZNy+4Q8EQJlfeDbUZgt2AWrKgnRzgRROOQD/7i/61Ulr6UVzV+iyMq24Vn
	IiJ2z8gkp3p3uPNJfAy2ul8XqiO2nVdu5XbOG253fdM2Gs/POyerNAa6sD5nBZXRMF6N+1wqud/
	7u2MmXAZpd+XmoQuwqzcRfC/iCoScsdue31CQCuZOlTTqdLOYJ6frhbDMYme3KmBB5KzKbxfxLZ
	H+5rsTURVxLQdAGVoHddZANFJrwIv8Et+x6O/hqdwV/QaVKl+yRqvm/eRmeauzih3BB+xSLAvcq
	CTpBKMFM7j2xYrcjV0MGwXLMaUWC4oN4tB1nQK98hvO2oWi+DJJIghNVi4d6ndTyo/RGjIb+xpp
	CgQ9Suqk1THP8f12Sn5Oi
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd93a12160mr28717065e9.9.1797414825956;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 10:53:33 +0100
Message-Id: <20261216095343.2504526-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is an enable
time in microseconds, unlike regulator-ramp-delay which is a slew rate
in uV/us, so set it to 500 us (the RK809 enable ramp time) instead of
copying the 6001 uV/us slew rate, which would add ~6 ms of synchronous
latency on every PD_NPU power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fa745facb 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,10 +383,12 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +622,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +727,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5

