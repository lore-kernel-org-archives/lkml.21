Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844543;
	b=aNywpc3Pdk3SpMhKrWiTSdVUVkwkxfobwqvBrGcKyYyWkgsJKPfH5+2l8zd9K77OCc0D
	 puvQa7RWbkbuCQToz0rIwruIJTFrIzb4DPRkUvkllpUglE+ix8bYGGq6KT7GksDPBA75x
	 YcJiqwNMKOU+cmiFG6CErIuW/X6B9zz355suobdjVWXB42wlqyOose4JoM0C22Z3HcXfE
	 nhOYC4BPktifJGtZ7UQf0lvimRfxYTX+NVkfrhusn7HG2ek/WGgAkGt7iXUMox+kpwdm6
	 YgbrJv9HWllDRUuqJQGzup51QnbyleC5N99WmVDKnuorKFUr9WJy+jamNXDoosnTPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=crz1JypC/MJEFecJPx1cY4+1CU8aULLnhgR3bL2Mhk39h9YQOhynX7PCOJ4q+2r9BPi4
	 gwkYBVaRP2eqTrWBJ1v4yVJSb+geJfHxdovPVknDk75dS/3hUNpKE/HZ8sqmTJSR8tG4o
	 +9/x0Ie24l5eBpsjRBUVbaYo+LajQh2zFDYWM41eG3aoSzcwN1Z7Ql+NGBsf0uJoEwAUV
	 Cwn8PweW07CzvYreYAtcs4p0RH8k0ptStP/nIwB5E+bdqpAqKNJnXV4pnIHP3b0mQF3aO
	 7MDA4eqxdR9Q+y9EkZCJSXsh1b6UXRNDz/M9g4edXv14qeKu5eIYK6FUKM9U1IOd3OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxLXRpp0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B61E606A687
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B61E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxLXRpp0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce145bd7so461546f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844542; x=1798449342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=pxLXRpp0Xno4HYfwApaspIOR5T9X9UbJUwfw7kpIA89/swCc+x7KLNbDuyekWTH2GD
         fdI5sAjQvUADi5WAAaH7c3hhyyhV7zwJ8pXA27JPalNtn7DRFPT746j+zgHkhHy3FgMB
         hRPKyu4TRD8oWumDyDosxEdYjzNriORh4tiGs0zOBH4qnQkijMgr6HA8hphdu6I3ApS/
         4U/e4mge9lIZ+YPe9Tf0CHnodAS4YNR217K9a/c3HPBNBqc8BhjbvbB+nZCKKEwnPxg2
         ddKAesRt1Z60vBIF/J1lnj+MhWw1rUb/lKsjFg5r2DK7WSZY+zrCfuEQYtRw/z065p5n
         u0mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844542; x=1798449342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=0DIJIKxy3WxmdVaUqnlMDKrz2E10RMKH5qHjlne1dVbAgLBLp271LwqfEpSGwl2EnE
         LTihUP8m0qN61XpOHH562hIuM8KzGKql5FHriWZpFHgR7xYkzG160FxLAaQXyrkhEJJO
         02QtL0jwKs5QnkHWu3FscEqMc4leJV9rOqn59cMcVxWdonT5vK1739Ke0la9badO7TWN
         BkOx2YSAdgNjTY7Tv51kEezhiyAKfDoLSAV+3DdwJbpXPLedSfK0T//reoF30mGBsaf+
         smrrX20kprrbhI4D/mgekXBTnI3iv0Gi3QHM5DZkXGQ8xZif23B2+w1cqy/nu/QIqPG8
         MySQ==
X-Gm-Message-State: AB4q+uGceGokANCvH4wA14v8NvbbyXcp4SX+QTfisERRDqJB2thPthtA
	i9c+YpDFfDjv2vdcjHND9OBwikmptlReXF5sSHBAAnXaSF9AxI24wumd5JPZIlzq
X-Gm-Gg: AZFdTZdC03TPPjZXlqfaeKkPZmkoxRMdS5LW5J+/qNDWCI0lhq96P6ygnSOAC7dFX8D
	USsaMvdFGCk3/RZ4n9xwHRyb7iXq06VkI+tYYk4AB7Ggy0y0eGb6IcP3Mc2dwSlHDyXiFvEun28
	InfVxzT9f0SgfUg4PRCoWOkaYdaKWaXN9RFLAa2vLmDrDF7ApvAHdpO6Q9/x4D71gg2uKjPujOb
	cy4TS2DGmNuxFPgCfHn3sYxux8H7YwtPi6pBklbYbFfpxLkmq8OAZTkVVbiwmsU2XuGwD5lXXuH
	xLtTrIDVMjfHKJqZv03LgS+ENki0sA1hwe2hLWyriOcSCAUmVeXF6E8r9vqdE2S1ICUa8lk9ZbD
	Q1wedQLGtQdbcUpCZmvCfyVtKbhedZj5SErniu6jeiDn4/5It/Cz/A/mHO295UPOGzGqT7edx+s
	NlQuo+7O+2q4xkaNqaxGoKBVhSjdAc6OAAtDb2jJR0bpRcPXBl7/mdnr3/K9voQTLHC+yscj82P
	3whV2EUXlUJWD3V4ILe8Hx9vJBgQ4V0w9tqwz41cZdllPxO4+CLjFA/LbvQbgwty9L5CHP76lwR
	zuP21MJSbhjXN63r1XiK3Bon/X3sb0eu8EzibAnPxS1DRd4hzo0uJRx20YusKzM7KOjGA8LZceH
	Lz3dvBjWOXo+y8CG33J5L
X-Received: by 2002:a05:6000:2dc5:b0:4ef:d91d:1d15 with SMTP id ffacd0b85a97d-4efd91d1de5mr2995638f8f.55.1797844541626;
        Mon, 21 Dec 2026 01:15:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:41 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 10:15:32 +0100
Message-Id: <20261221091538.17135-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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

