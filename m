Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331423;
	b=M3IMkM4WrWiZ8wXLbsXSE0ukrava0ofgGoqnAqlreOIy1u//SpVignVC7dEVPtQOFwFh
	 mAJuGB4+k15PzEsmUbbTsO1NgAQaIDpJxl60zzQwMuVBJ/kTZWMyrMsR8kLqI7Psv0Y3H
	 SHRD7GvkUGkySJ7cmzK6dRjPaWWd+R4gVOP6oPNuPy6cO2zyBi/WpxhzFuXMYqy1yZTcz
	 wjuuDBcpUxAGmIe4K8GJj/EU52cqpIKoDF23rRV57FQtI2H3HxuAiF9JJCUBatb+z9GFZ
	 1Ipo68GvRvD2/UVXyqtDpHSICfdS19T5Ebjc7SAZXwbvIT1Ycsy7GVa6dHwMWudsbsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
	b=rKvt5nb+CuHzI9LaDmvm884znyzQ652pM4QxYKlBeRB4qFyMXcJLWtE9j6NSNcESQBOj
	 +cq2e/+s3JLuP0GpNVWJa70XUHAmFHdti+6CfOfz7pt2LxsCW5bocRpVARvH2i2hatXzy
	 O1WTHCK8UYYP8d6SiTUGyCPuCtT7/vhSKK6/CdIf05dcPBbIJWa0P1KxqUGfm1Krgn+9d
	 hqt5yb1tB+fYslA0rwGl4CaciOHkE6UgqznarurAiCejBDVICGCj5Std0lA47cARGF4rg
	 yVYmC2Ss5umqZ6yjMsYCdhCA4c6TlGxzZ5x1LpwPm51uh4IZSSBvoZ9LcD6PtQgjXDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skADmZ1B;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2D1606A6BD
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2D1606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skADmZ1B
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so426133f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331420; x=1797936220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=skADmZ1BJd10SjJtPU667VQ6L6y99hzM5JgCJZcjUg5wIryo69sPnWk5icTELuIX0A
         HHHCBTMjtiZm0sAbzHALPJQSrS3mdR2Sc8+3a/Jv6jIjWca/Z6Ih+ID1j0CBunoBDXH/
         jWsC8Ox01dnLPHf3pXRfGVDjVN2tDT7jX/F35BFCdFA8zz5hFcBSviM9YTAF/X7pdaeo
         TE6SPBIioLOQaMgwGzf389CKxHrBVubrvA3wz7agbo/W1Mx7zI0AveqbnvLCf7CMx/1O
         w4+yDH1/XbmNTSSFlc7dVi8J4UwmyG0XVRxC5UXKylRCbVnllViU8ZrWEu0GByP1QcCQ
         llYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331420; x=1797936220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=yGqwQqCvPzJKerZEdoyYhmMihXP0mTOJaZURlTXMykiFa9yBaQteIeS2rJBslRRQuk
         12SGa+eoyVtxStAGTQCk9jJIZakyoLYWAwi+rRoTFHycA0+Efgnysf+duvKsMg1tOVf3
         J6nMrpVxj/vpSL+kbhLL4LZW4A8OUvmVf8vJ5b69khT7ZnO6BeocCdnJg2x55TF1HFOL
         KuGut6cf48wiEy054KdcDKaaqg01uOkpAf9w86RJjSkAXMvspDtzgrXmdDVQYnntzOVH
         j1VIV+0eyzP0VmdVgMgzjOn8xot5oYZ/IW9aeAWJwSvEO6Gl93HM/tvVx2NFAg3g1HWQ
         RRUg==
X-Gm-Message-State: AB4q+uGIGe+joZyzFUpAam1U7FfB0T4au5azFr77ui60tQhlYykXKmaZ
	Hzb7WIqrKNrhHadJvO3E1MWcnIHCQBh4JKkQwDpc+EJA3ZsCKBDn9jXDBUYVKNgQ
X-Gm-Gg: AZFdTZeBBU2LBRS7BV5We357aKVRiHxYVFXnpo1A3Kf98TVl48p4/LUBhCcj8afpNh4
	xC+ahZC8PoAyymyFEX1Ai/H6iwNZxtKPInE9JW32bGIDZu3l0odUpQjr354WO//CxG4awt3urNu
	+K+N1a2ymr6gIEgxhyu1yWm/EdAleorivN3cpPpZwM/cLNQi/MjwF8D6cILr6GaavSJxAExbct9
	YM72Mz5bQCRUxp+5B0RWfc3l1NQtI+qp5rvPzFzWmVxm3pN3eTxoigOWnpHrL7keSaZSXXqGy/1
	tAW2+c1go/mt6Z7QYgK6QEvO3p9Fx2v/UHkuFK0CZoaHUogcqsrmQr19z85VFbE6qgEb5pTJn6u
	zXelgj6RrVc92pfF9unB6Rdp6GprXBK8g87v8mLovs54E21kepzD5NUcm3fvy25768DQ+J3m7H7
	c0aM+X/UXLJaBovYvXhMEdcDuGEv65lsr5ReIX0VWfb6Fn7tGZpu5DBJGnuDB9Pjb1hjMMrlnRx
	M8H0HzJaP8GvFOdayRDc9cxYKpd6cMGNARbGT0LvHxALdTgDvvInC4ocLf9zBoUFWpMF98xJITd
	8BoZvahfs6QDUyfsLKt13rk17UjW9pr/WOjzlc6MBgQl5N3AnuTlgUrnImhsN+OgwpRCXpYkDAo
	=
X-Received: by 2002:adf:e003:0:10b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e924d46cc8mr2167528f8f.13.1797331420024;
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
Date: Tue, 15 Dec 2026 11:43:25 +0100
Message-Id: <20261215104332.1959585-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 NPU

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the driver.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fe5350f2f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,8 +383,9 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
 
@@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5

