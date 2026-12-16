Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408713;
	b=2LYMh3QY1PuYbjEyBWH+kteAzVYr3D0gEPs4EJLsJRhGR3xKSo8pQGT2wEk6oWtT0ND6
	 h0v8259cGvkZq6Mq3odeqPH+KIdkkI+IZNeb/n1GLiPFIhwfOnsvrJL/D5Ql0GzX4qWnG
	 sSXsVGfb4MzFNNgkVezI0t6Y3b3TxnhRXabszmgrMFzal2cNPwM3bt2zxlJ6q5mHi++Ys
	 uWO8PGo2mbGY/Ipev/0jhemK9xiRdKYPmHhcPACz04e4ifovy6Z6pTC7TiM3JhUw9BtUl
	 8wgSZQIkhordVeywIGEoUbgr+9JI2NDK85rsGGl3UfSO1Ox8VW+m2XT88nhSWIZoJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
	b=bV3UHZkrJKou/yyAynG6m7wQKuS3mINnwS5d/1KRNiEW2nI6tDkCSyNYGzHoU2nBjzKy
	 VRhSxHqZMdqA9Oz7me6l91hCZh4Uf1wYT7MCmWUFWiLLj50eTmToMMmbfvuhzqWqIFISk
	 jxaGwSkbYQwGBO0na4B8HAbHLEMvfomF3Hqb+d1Px9ASimmHpuPbDHZIJvJB7u+BJ6fsc
	 T72c7Vmt7saVLBscPTjIi1IlKilUyr/v7IqXv6x8XSWu+09Ny77JfjMv9BDHmgsGUjCWT
	 yoD95n6kczbv6Dfl7O/oeZ5UOGqm7mFCtWTefxd4Ayi3Tme82wu6it4nqINcLVwE4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSMphxzD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F28606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F28606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSMphxzD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1070550f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408711; x=1798013511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=XSMphxzDwLi5OG1J777SI6VFDBPwwWv/N6YGoegsR45lnROSPoXnkKo8J2W1n1jztJ
         oCNwbPgtosrc47ZSnonQhoRv5u/f8tPpH0Hn91bE4PYiD8tzpenR56Pz7OHhzgjEUcgN
         kH3/HabQ/YaiE3E6TM1K39qZMlCsoLhc/b6GB8ZG8tiYRdOqh10b5qgtQdSAGjxL+WBL
         +YZTL/fzCPefoI+T6jnHwPtis+AmTn2+pcZ8Tcf930viwxuWyt83BEbv2mVRvxp7o6bf
         MMXUobl3x7CKLmhxCEvfArBxB+SKmXBPM/teyZpiyy66n09DYtZKswpZ0HMDkTheV8Dv
         gqPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408711; x=1798013511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=PD4ql13JfQRmkOeilaM+JyRU8lkARZPf6j3Bd9nWgDxtDmFRS4sBDIzBPQhSGgWBIG
         XE3K2AO+MW2WzZsS/OS4dH0eF5LwXNJs+qWjA3y79kz+y49OHFljPrwkltMEPQ2rg7BT
         ThnYquh+NwYwqPTTcZI4lHv8sX0uoWEcW4UZVQ7nLp23V8I4QyXsRXLFIW0pzQBXGQ7U
         8itMlA79YOyFLNB3FY/AqGmTsK4+rC15iZp42scROUg7+M5NJYg1sxlzgV71zrhUXyZM
         xqIyq8HKnjSJhIiUzkHH3fjlr6O4GhgOKrHOCsZEGBG6YQz9PxSmI5tx7NgJsjH6pGE6
         t1fg==
X-Gm-Message-State: AB4q+uF+rb4rtXAj9Y3x2pKnam2ZWtD/EYutBy2A6c/bi8G4yDdNPuAq
	ow8Mha0gaVkT3qc4ahFKQ5/zQOVBQGXMZSwAZZbPA++X1VAEQo1RuhkhjhA4Py1N
X-Gm-Gg: AZFdTZfvy2aswtckEU5WPpxE4zq/mByUY7ninW4/Yv4x9DZY6aNAoTETlcp+Dt+cRMO
	z5Pfd2OckKWzdcUzQoVu1cmn+sfS3Q7yGDNGHhunP0U3pZNYaa72PqbIaLG1+AANd4hjhuG/wb3
	O8L5VAjBSIwmFhHXky2UNie1wvEm22erRsNVSZ3EvtuEyEo0Cl9AGcRIb73bAofo2pH3Fznd4vN
	F9Woz4YmubGrF5HMbYonN3gthnnKBw+4nKqfr+e6aHLzq6pcryDP0EjkKLtNwsSbzszLwtOiNyy
	z22ylDDnC5jAbgFHQYUiZl+/M+3auhRAO2DI9ljdKNyiYNYpLgCih7VbV7lGjgp1DdrcTVf0CdN
	aZhbVHgzFWnbtIf/HAZG5XgZIrjKSfxJXWFWWrEt8WZeaP6a/gI1tviKGIMHwjkuQSOxr8YF9WC
	utPvorPeuw3GyfP3N71DFLrSLZz0g8y32jwoGp5uqdb5u1PSu0qkQ5PErO0XdySUVMKjk6BEec0
	pM2RRQHbsd3iwzaZbOWT2vOkkji0/hAHc74c8P2c5wYFi2IJltZZrKVcZC2w9NuzSCOVMYQbyaf
	7xh3MHQd129S3xgTngze9sXyRNGdPJRWCALyCFdI5oGrfhFDrMjyyqAR0BC6eHDBUJi1RxIJM6D
	Nhy7l3+5beYX7raVjg8g4
X-Received: by 2002:a5d:5d81:0:b0:4dd:cb63:db6b with SMTP id ffacd0b85a97d-4ea7f94e40dmr2828026f8f.42.1797408711070;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:50 -0800 (PST)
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
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 09:11:37 +0100
Message-Id: <20261216081143.2332759-9-midgy971@gmail.com>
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

