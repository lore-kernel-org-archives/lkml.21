Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902002;
	b=HladHDRFmapdQ6P8o9e0NMCepWZ7P/6iOaax44ESelXTSz5lIxBkq1F/n0knE5UPNx87
	 AmdlDZEmaOC4Xa1aEjPNWmhAMXW2aoiEDs/Hn9bOP2V46h9M7q+BtT3VjbTn1AQro7WnH
	 tbClOQ0JUAccnGvbJCa8Nk7VvyCWAy3ybkKVLvEPBvrtwn9zw+RDmveetrKhgj7ijJ3Pz
	 fW9+YRv2Y9/z7l94ri101Hi5r/LlgXlH20RShwo1MZB1vK9o/6mh3kUX8ePdRwXKMDW7C
	 +Sd9AKmlMsll4yInO7KdkxCpWGRaQmPh2y+9HKZfazmn57epP9JxV3MncTjkBIGvSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
	b=dt38b9mFZB/5Gte2jQ+l1T++0MMbKNGqneqXHjQhm5d8Sv5adY207Lk++Ahs4ytHZYLy
	 ++fvQkAgVZUP4POULoWp/o6zAl9auVucMxK2vjs2QRkv5SqHg+6fqyqcskdhfdnM4ekkq
	 xsJbR1qXQdFDHXgqIN4hMXQwzZK+eY/hI6sIv56XZDwVFfUu7mhk+3T710DeFh+cFiRC5
	 5frW6FBGiYAThEqU2e3sS9F2xbGQTC4HTD+fQA8qXJ9RUvYtcT9soyPdXIc9MM3ACkqW7
	 Zfmx9k24jDADhtcAcEqrobUM2usAMqMiIr+hEqBHJ/K1PE6BMGXc3rX5pAxpQp2aRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=my6l1pQi;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097AB60A2616
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097AB60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=my6l1pQi
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso679697eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902000; x=1797506800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=my6l1pQi6kkJpz6F74HN30J1DMpTR4RDi9Zy+7Oekxe6NhOuPtkxIX3RyGOzNAR7pH
         UEinKkt51EtlrlwONUK9Chd+sd4b/mtoptQaW/sV9XOQORpx98YXXYpgLQqoCEPsqDpZ
         edt4JgR020YJDcL+UCRiFuVBI2h0FB6JyilWjalyjbZc1LcplKiCJIboa/vZxs3ig7b5
         vRcHQuMzQ7NxWt8rSGghgDNzl1bQEg4zFXCZ1WG9/pVPOEYvPO+PEttIxzUJQWHoiqIt
         owcnCiD3rs51g1Mkvp+Z+owDGUJ7p4z4/KOQEFW0Bup1X989pWwAPBhrFFWmsMT2Jx4v
         J7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902000; x=1797506800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=vYsHRHy6HSj8Q2/9jn9UNu7Oe5PiJCFVdCZtRGM1gU8d8x62Sn91sbgmGnOoI6LkcO
         V4gSVpkYV4I89F+BCzqBXo8zcbEzrXf/RWZHbo1azm5T8EtENLSwV3vSPhpzcZT5P3LB
         LitGvyBXWg1nkPzdJKws5NnRM2FtR9w/R9iowZRobmZpLUMSfmVfptAbLcwKJcewtCRG
         TCmx9SlMJB8meSw692nZMz65l4LmszsjLdhHnIp6zsUArOMxAXdijNdmJbVhASXXQdVC
         12+6bRMgDwJpwDN86XhAIGuzdBmSuJUauuvNRiDsSwYsy2AGZEtmMRwd92nCiIrUxmhY
         /E7Q==
X-Forwarded-Encrypted: i=1; AL+hErFku4FQ5dBGG1qFfR2iSPYw4ewr7FKMC9zk0S59y+++v8xLCqC7QXz0hC859z6UgiFDwbNIZNQeXRg4GRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI9pSehX+HNpwx6wgm0R6Tr/GQazTYarkw5xrIQTf2QeciZiLk
	4f47o3rUDf12zjKN2jOSZFM3E5p6EeggcyIDvmzKnQ00rW7Z6lcxcKrf
X-Gm-Gg: AZFdTZfVJqT5HCQxzU1XwvmIxpWJ9hlEp+uA3oRvaZ3mWGjDa2WVQBcFn1G+wICWPdG
	w38W5OOjBNL3sjSBH8/NRGTeO4X/VoUFcXCHHhQ56vIacXma4mQiVbrFYURxMaxIWBds27WYK3l
	psfOLGpGhCdpw6j/lCaIfRBwVoK5pbXDtoYMb6Cy6vWEy3JWKDfVXUuVLfIaJaIc/zs5UfIbVsL
	2TxtyOs2TLXtLRj5ci3iWdpDBQ0beQY0KACsmlSYdBICU6rj8KzsyIw6chcr9dGWi7+y+lPpMZL
	vqe7NYS82itsX68BJ+ye3HRq02s73BaY+plrcqTp6B8Ov68t9QRn/1tok0/oBRC+tTRM16rxHTT
	9IQC6gNwLXaJ/JmhoXlMB5Ql8foGKhMXa0iziHfnjvfaZYoLgqMHlsbAf4Yj/XTwpmT1LlflNxT
	4nPdEHWpzE3GZsCGJTD9BLmkWthpUFrnzAkmAZvWdH3aCfXPn3WUB3W1eWSQbmIrSYIJn5ylqY8
	hM3TwbwPUFfEzEusvZSw6kePnFL9evuRaUoBhCpLpzfiKhKEUG7wXhGPM4wcAy3cIpVljFpMLkx
	19MRDtkPTKy4crtkKdMWpmi/YlLiuyTvYaBCzBby5z8ILjl7RQFSCrEf4i+NCqhvVpSolmNuHdN
	9A3DHfDvrqRbU/r2ZA4d3d3WMkZY6dO3cZrcor1wBdrGEMaKcikN+7e+vSG06oHHZCFArvA==
X-Received: by 2002:a05:7301:5510:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389bc362599mr4911165eec.6.1796901999933;
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Thu, 10 Dec 2026 08:25:57 -0300
Message-ID: <20261210112557.36960-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0

