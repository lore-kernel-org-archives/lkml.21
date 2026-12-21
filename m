Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854228;
	b=Pn/gNR4O8qvgeHYFMZTgD+PQZECuOd9ZpYQYEAj2Y0AMZF/qP/p2y0JzAaUQcyTZrv/v
	 /kPCBQBRiAYaKuMUDeLRHiklF8CE+aXXoYqIcabPoD7x2SQhvvCX1q9HCqVmhYvzPD8Jf
	 x8fD/H+BlIUu1WaCtHKzgUPXRdiX6oS0L5u5D5DGDPbPbT+zcFiiWx2FFnXkdPIaTODzz
	 Szd32QFGQtNKHAoKVEU8DjeVXTpxzcRFmxxHzOC0cwRRxx5965h3I/A9x7cnpSkeZWumR
	 RJ10hQZXRO1xC1LSTPufCW6s4tGY94aa8yF5qEIsnGtr0APBsKg5Fe63So4gtcLjiRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=O2PYgFVHr1HlUmxPl3g8berkkDx5pgShoZb7+gt22CUSGRnDr2sgcSRvrQNiAbzwYA00
	 6j/aCvnB3ux5+kEOutfK5OmlKuefr1NHZhOc1R4bBtCaXXXXMSAofu+miY/R/KzTnnHFC
	 uGCdA03FVLB347YI5J3KWm/8ZbcTqBpyO1NlKOTOOhVwt4mvH6vAynbcfBtOrSZL7smyt
	 0bHFuqFXrarvRjVPRSleEvmd3XR9YkmQclH3K8lIN7QwzKG2yfAf0/aXbRA+ETcufjbfC
	 2zm6AZhrmsXPuH5PYJxLeJkLs+BAG8mGciDrDOBPHSRFrTpyJkS6PQKKK8+UEpLkZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ttz8Adtz;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13E0606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13E0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ttz8Adtz
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so122887f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854226; x=1798459026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=Ttz8Adtz3yt09eNw7VqEC0ClxKGBDcydOzyaVfyL/J8/mV3j9hthzBu0igJjv5/kyn
         YeisOnbk9OawOgGGY1nBMQmScwHPrpnR5y6S/gBZ94GJn0c0CVqXzo9T/YMre2e8yQda
         F+WIpnNy6/Jmz0sn6jI+XuFjI/UFzwDZllvid029KZltjfVd741/svv6uB+cKSpIT6/U
         uUfiBUe9a4r3jQGyODaxfyirHnnuS8e24B+kaA0dvgppHHNPoVBnoiDqkxLSAIIqkUMx
         IuJi4YyMEaH7rmgssf7lKXQdI2p+OsoyUvZ17+gL4eZt8zPDSX+14589T7vomsswrXVi
         46lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854226; x=1798459026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=lVmMaCcoVgjLvOat+q8gxqH4b2AifQfx6sRonREvinD+xSmk4+fnY6EuUkb/kNSGRq
         2ReSXZVQMc1YKXjAo1iUz1W6DqEPMfZssAFqjrKAbWk2+2CI3/TmqI+uxpbfbZDnMDAK
         zbx7qeZGXwYbB9aThmznakLCivAGeDUQrZ+X++HMD1xXXjCzdGF8up7A+bmjQ3HBbGxE
         WvNaH2ZLI6VlcbjJ9xdlpG4d65g5+MtRYHC3xzJDtymrGzEF4LqRA/Byoe17LcE99X/n
         tPWj+BlXtm/tqjuDOFssxWxJQ+mAaVeoi4ipxwImAJF9KxDreNEqg7Y/YACoK3oAIGTn
         VivQ==
X-Gm-Message-State: AB4q+uErxLHLB6U7ddK0u/oD6P8tq7Fx3vivr2GDMl3dtj+1ujbjtbTh
	K3OXgug195W9CwVfoc7MFB6fem7IhYO5g3cWsdE+cbP+XDKyABQokjXC84U4gPE1
X-Gm-Gg: AZFdTZe6zIcFyRJ/eqkaqgYGIx/bDmOm4qePepvM3T5PfECVp9QTcE3/f31n5jeVJXJ
	YlgH/W7Oyr1x32AYHDTQt9iUrnRDNI7mDbeuY9c17aLxU06/s50AzOTGEI5oj7Sw7NGZ+vxw3cL
	3F6Q5hj8tLxkWA4oL8BHf8Ebfvw33mVeskWZ3gffba6aqjUnUGLC8beTlBScuPOgCU9R7kk05YA
	/l4FjJ9wXIi4eihEae7WRuzirp5UHV/DHoKjCRPktJIfgGVU37cErijZbNZ0lDhEaKVuEdhiMY8
	HRWMtDtOkVMPIR6g5iE4mt0Wep7+kBjjiaaai4A0tL1eAHNdkQ3kPIX0cXZO6BAo1IdkGgVJDIj
	L93NBXXbH4cf1V6aiRx7U+ZiYG3tQwyeziVxyWXvCDIkAiqTaa9+gqokP/zV5f60Yg1nPyqGx0i
	8FGV/12jumUrESAVRwQhcER37qIBMp5tEE31+luOkmSQF37y/x50ha5unSsGLOStWwmVGK9kkFt
	zIvqqpN4X47O24SOBNZEfdZNPsh6LmVpcH5kQCMCtEFQkZTlsPBl+BMxSgKoc/RW8v8O2zeXltu
	A2+pZ6WSjOFe47xJsNWmqlZ6P/5DOzS0iI6T/3Y3hBOfcAeWFYENmKUM83FbLP1EOz0PMA/OGP2
	eRBJBm3GZsg0ctjyYGiCD
X-Received: by 2002:a05:600c:1d2a:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdb253d906mr121073775e9.8.1797854225833;
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 12:56:56 +0100
Message-Id: <20261221115702.99742-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

