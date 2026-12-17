Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466662;
	b=vW/Fzy0Ad1son+RHrGOscu9u0kmqAX57jOnTk94G0Of/mncaIeRqkykLr22wJmCmphB1
	 +46jb96UpL+pBZcgi9I93hW/Lj8LdrBAgBgp3YRhLlGvU5R32cFQnnpItDcT1t0X5/Uox
	 xFiQNnGbabG7NQj6CU1KRVL/pV7/NCtm5TmUKXh4m1tA2ijqjzeWhP829Yt1jYkO4Mry0
	 Nb5IWeJK3OwbOpFFMV4Z0Y0ugkKC5JYmJMw+fcqrjm57rHuGYjFM4vO6ZTJjWrEIPm294
	 WqWOxWI+UQ0LmJe+uP0VKVy8pyzw1h95SEbbR+SebxYBxhz8RU+EzPQXgPv+/kN6ybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=3NipDOfyiKxVe4yW/zjxHgVwFrWrffQfeoVzwNy895JE1SOXb2g51tnb2JjKHoXfwx6q
	 7XX11gOpuxHVBWEkxkVQUXDnlpqVxS0budN2eEZ6HHGtC4W8a1vKpZb0QWNSm7j9IvG7n
	 df+stmrLfbRkH61C569SwsVKWP5igmVPfhTM5IM0lWtl5n2Oeo6daP4DdZpBbjxVR4RO8
	 e72R8lRRtBezGUe6LVXKYJvOSjSi+BG/A2UXW3zOGW5+gcS85Sqg04sa0RuIRznAKL11n
	 swGlyV/k1AofriJj98+i5wjG/bAN8Zv6kDqLcG3SgGWaVH6Xy1Qa3Q7RN1Wa0GA5EzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5fQXjma;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFA9606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFA9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5fQXjma
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so672f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466660; x=1798071460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=L5fQXjma6Yl8nbUa/BeGrAqi2YycE5Zw6Q2Fw/RTDdiWELzQwS/ssug5welLlwKhBl
         EKnrHaYO9o4FHrUZiwN3U7r+uFrCYy9SNWU/LJKbVAci5BQoCFVu+dxqsjGwwKBhb+nt
         CgfL+c1IOim1gv7nx9LJN00FYqLr7ITH2EtcwqADUQzlWFN6YOPN6KHPsj5JA36DXfvH
         IYcoraUyqTsdzgl7Un5kvEP5sDwG85jLSOFg6xt+5EUdYiulIaKBvV1rkaVjY4In/PGh
         v3i+9np57PG1Io2vT233tDE84HiBHqxR8gZUKpx2DPyglQ+CUyn5R1BbqvaPuPRIIeoU
         R2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466660; x=1798071460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=kdIr9xmUo9YHO337VXbeEXKYDCISdZPN8CpaqhYYb25yU/PDPG53imcP+hX36JmCDf
         Ijsg8WwiOj1bv27ozCpMaKcQ3db75ufygbDDCl41VbaugHvGfp4aXqe1HxCUNJTUnxv7
         HZ8b47AiaP/ocRAsLpxVMTYdh7i2suVB93LoH24Q4iKH7mRCWbo2en834GvGNUuCDCNu
         lSMJEPQtAqJXEMiA8a5rC7OHNskveRCtWyBAyr+chChkaJB4WlrPgYvL7X9AQfMIfARo
         OhRsyUofTJtGvyU8zAx8N8EgKPI4FKlfjAUXCCOt8l5dgyRu/0KM/y2r8Ie8IgI3vwnU
         kq/A==
X-Gm-Message-State: AB4q+uHivpRCGhhEy2d3FvNh7pjV2Fk8HP6pAXB+uxsCmfFG9q5etHjq
	0tYRRGjmJQBKfkUgVD8u4b+brTVHKf0m9CoB7JClimxyY8JzpXvMIDdx6ix2GuPj
X-Gm-Gg: AZFdTZfKm7iqI0MvLRn36F8CijekDIHuknL/IuzZOOqkkzqghzdEgfG0qLT4ieUhSAX
	IYvUSQEOPC+Ygz+jd+NY06Ae7RK8jGJ+EPRpHmGqXycp1SUXcOc9waPhSCRv/Vm7xuFQViyR73z
	QX2n+mGTUqZv0sYn8a8f0sL/KdbNVn9pEvpyZ4kvOaut/lMb9Lu+LCylop11/nQy5/eYgpG4nsG
	OR0+PmVtDTmMFW1LcSaDS2oofImMr/BWzLNUQgO0zGXnpyB/wnRyrrqawFk7iZLo89+9Id1RQb3
	kTqjBFmPGB0W2ETnAXeZ4b4VSZ3N6XqKT9dcC3vXKlN04tVfjAtlOHWRc9BzogY7BGk4LaSyCTW
	PbD/UdEb1RormTK57LLC9ee2BqK8WIGvrnhQ0nvtRmErXHEhnYmcVfnhevKcKIHx05+RfKO1/A6
	RMA9mjT+A2kgOg1z7akjuaIYjg+JFrf2FWq2iWhhXiE04H0CQfbMj1WifNbb00iwR/SvD8Y8Ecz
	7KUUE1fqdkZslF5ECBtrj9OFncpHxTv/O0gqNsr9o/lXmHxtxWqdCBW19hsDjeqNED00ccA6y2V
	Cq8UE3pWn3wsO1GZfK8YIYyhw90DHEWE4EURudwKXasb2R2t6lyGWqFuOADIp2BrEF70IWGn+OA
	sGophogDXfJRwp1iBA0TV//FE
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id ffacd0b85a97d-4ec1d891d4dmr149606f8f.14.1797466660282;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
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
Subject: [PATCH v8 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Thu, 17 Dec 2026 01:17:25 +0100
Message-Id: <20261217001735.3242899-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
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

