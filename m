Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408709;
	b=MRrolvtjMFFj1B7yoewCHiASeTSJhjsXUNNGCSDKvuznfCjs2sjEdaZoflqfdmeSnysE
	 w8uo6bd9hNu03kW98XTAb9nurp1dGnMadzKKDq6kuQ4RJaJ/X6dXcmpuhTy0krQ9BXwmq
	 ALqo4eQpLBWoZO475Wct+b2mX65C/xjTqT+jlT9Sl5H2Huj+/r8rncrDP1Qlfsvo/geFi
	 FYthuVqdHXhRt+NAEyEkMy6+LrSbM6PywVu3uXNzPl/u5qRWekj78VMA9zqx+TyeDdjXw
	 ih7ia+NSEs0soKT6DlLbIqdzQRkG3mN70b88t0xX3BN0u0SXMaBs9QwxBr6MfX7Cf1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
	b=HlZ6fBYzOD5yLuBf94vMAINO3eELqGZVqL7+1m969V3A/cVQVMWUFbu1fK+0ecYg5jVs
	 4YrmvrXNdxZPTd9VWcDHUwha1uanLNj9TG8RGJ0IrwVJbcwQfxaZhRL5M2q8qKDwq4Kv6
	 G6ZicNyJaqiWyfPO2sFqJIPB3gIwHDuX9yArhl3MFP9CiTye65VViQUWpYIUZJ2TeECyW
	 4SyZZ/QH6dj7H2gElbKeRGtMaUQdj5hih7vie8l0d6+XmH0JhoT4fUDcxb32Iap/z5v0H
	 XzBNARhQcDooqGooEg2lKqmmycDSupOJcAbq4dkKJ5toUgt6l3M4kNIOuWfN8hr/6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4AoeHOv;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A29C606A691
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A29C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4AoeHOv
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e8cea62795so805202f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=s4AoeHOv1iQWkTpHqejj4IIAgb19U6Kcg8sHDc09RDh2iqosFEJVsRi0OKYBDuwEfU
         +lAyOMt9d0i9jt6HT5GRsl9TZAPlgLfoOJOhBk/ikMyhqwjq12NecB2EmdRJObSZH+3O
         xGZ/QYxWcu56i2zKg+sYXkxEfiE41dqmkghIMJbjjASaGMl3rulJzBW65lUZo647xjR8
         f1L9mNCPS0ULaZqJeYmFpaqxWVMKAZKx/UUJud6u5V9U3sw3c6U2aSwL9nHLJ2WxRPnu
         Kca/MwCaGfhPg/jPTpBiSTncX+96cG/h3VvLV3L8851ixuB+Lmey5DL8VNAQHdbX0OVm
         FRrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=xu7MjEzAj8DDRRrPsSiVJOLsI/EHbPUxX5lJBU4dzPNvHDOp7nTRNUnNJEitRpop/h
         1inpcztzRwQAVYI8M1XVH0PoXaz/L9BiLWBvQRe7+N8ROmnA7xndE1z+eZgUlkNRWh9k
         VLKx3LLWvkAmh77v2OAXIpO/giyXGEx+xxC7++rbIgR3WChxUg6LybrnmrVlfzGqrtIU
         oZy5037un24tz9YnYdjz7U/CfN29U/bys+431XeIxRXyjecxEe23chWmwEcbD1DV6W4O
         kE5sP6Hf3E1UZl9Lt1lEI5yf6QTOHOVg2bsokJDXZQixyzpjqs2U8WQF08hG8AC2jhUE
         OI3w==
X-Gm-Message-State: AB4q+uFc4sRSImEzYKY2i5J/1jDVNtJ2zCSb/P4g/N6emkqh7VXyitMO
	DgFooexFd4qRcGquSV5VWNH4ND4Ai0kS1XEiLfmOY2l2TNmOFb9L5YedaEVE1ISL
X-Gm-Gg: AZFdTZdohANuY/weHbCHZ/0vO66+QfuXiOxMAfK748vySj9UL/WFCY+cmAgLAU15ZNy
	QiWEvO/ax7aOhzS2ox68sFL332EJM/LbQbshHZGDVWZgvUaSUjcsOYOV9+6k8WBZX7lDUJCLvGv
	dQqwsKqrzwO8UlhHtAVHEuPIlwJ1mQv5gj9PmrHZDLt5SyZVfCKjeYqftA3gCjAmCBH/LhH7YNH
	JnVxcUXEYftKr2eID/JYFlfkKWsnl6fmoP120lzSTtZwYXppARRgF4YS8GBWVxC+QEoc7Ez/3NQ
	dw+7nmhyG5CGMZLftKHW6WCbonw6mBMuSNC3BY8JasqTuz4rT0vxgNRD13+LUmVoe6qOQOp89Rp
	rUGQzZnZudNQvSneAjyIAVwe+XaRKhUZiuhuLI9wmUA57oarnbr3udeyjby5XWFRtVNWVvWAkuA
	k9Pp2ZkfvDTZCrx+a0EuaYHyEij/+kerLCQrBlDGT91ElBKBMQaC/jIU7E41pLvu4GGpUOEwBoq
	XqxnCGze6AWh2aNX1eydy3BdYOvE+4kNqAIu6hz628ZA4FPiK75mfzOAp4zJJvWI4cXp3cqagcT
	+c4PAw4Npc96gCCJNr8ScLrB9LAJBpWlAM0e8WMNNpxFOnSePdR4USVcBWzhRQ6b8d3WeeATqNv
	FKDvVc5xnnn6hI6/83KQ4
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr2479194f8f.22.1797408707819;
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 09:11:33 +0100
Message-Id: <20261216081143.2332759-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is set to
match regulator-ramp-delay now that the domain power-cycles the rail
dynamically.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..281d2c08d 100644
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
+				regulator-enable-ramp-delay = <6001>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -852,3 +854,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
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

