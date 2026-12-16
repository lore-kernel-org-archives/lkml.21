Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414830;
	b=YJXOOq9ZZs3nzWvUSw8kn8EsojistZ3RdmvrekaFO/BxCDVRVFw01S0Id9D3kH5s81CM
	 tgLfHlZt4af2jiMpGHN0gTn7nfTLqnSF7+v6zfQuwqGbykqX9wtrB24ZSR7c5q4ep633P
	 6VRcT2ppLAgY4nmjpqyyU/5N37B8F3qRjcXRWApQD2x0Vrotu1LlmRVMVzlnn/D/hZ9DC
	 BNC8ZktvoYOpy4VwEU0iiImTRRIXZNJMmf0CQIwRsu+MxtxooPZvDb07qQtbrKg0y8Bc0
	 QNREhUwiTHXhFnynEFdg6Q2iqSZaB4Mwk2IYYbUrtBq7W0UD8dlUn55sgVnXPD9GsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=xVAnEXV+IDgnPLdX+5clvh2DVcVyx5uD0Z5f/tdyTlaaYKXrpnp+/6BKdSoRMFpgTYOO
	 Lg2JOQAghWQHNtZH0EnCVpl5idrpPCgLT4R5jNeD9GN7WPNzgW+RAEKRtU+h0itreWToe
	 nl9Mu/uidnRMudzsQ06XVy3iQvTFCTDSmcH9kQkng886y8OuLtFvBrOuwuVENgb+yRL9n
	 b0NKaG4zQkCFHdRF90h8STLr6ZV3AFl1YAgQZOyGothzM1bqATUnTI1+e9P8BYYSv3W9H
	 RM3ZX+LCsS2Es9i2jVaRPmY9KDmjGeWWq5fUiIEWd9Pr8ch8IMBD8NnjmbkuN1ndw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxsSAHnu;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B96A606A690
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B96A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxsSAHnu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so17580915e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=GxsSAHnutaqJwNVmSaqFC7o606HbHYrGQC1svgAMZ9kwz3AESDDsAUiMqHUFVMehEy
         AVrRbi9YWsTIJxKgdkvM/DcPS7JeepP6dbTdbMnJdmaBqYPc9347/RpSBQV2RJ0XySF9
         PyHY+iH/isFhAZ5bpnPuMnS1ekebhktuPNb5OoLHvwI3CWY0pLsE8iGUJNvFpx1pyqrV
         e04+5kO4eQQSzAuTxonTcRS6GkEJyDqaG5tKJYXbPRRSiUPo5KVQJt4omQ6fZAiT+3zb
         Zhakz2An8E/ZpVfJVNGLIQZ9oaeQsREWGK1DwAeL4cNJOsC++O203uBajbs4/ZtRc03k
         r8eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=p3IEJh8QKz/ku/JJqEWNwa7p6kzC2RxsOiAiSVCHnJtaMbTOXkayrNrTKgFpc7UaIv
         tn7BTBf1pTJ+83OnrizBx0Nv3sNb1bjMAfR255YkYPeJ32wHLOmLKEan6HZT6n05ERRW
         04iYG2QpY+qGDIPq/Z5SspTP7nvpDCAHfj8rBunwY9FD63bJRVzfWM3wzIZAGB6n2rcJ
         nGSYFcupWzpb8CbtMCmZFUfpiST++gQButA3g1R46M7Ypl5Axo1rBNUj+H6zvTtO+WZI
         U28RWgemtVTUeiS60GFFjWTJxl+4uXqwHU6qkrvpCAjRzA6o2VxnwWEbMUzfdOkiECcB
         5QaA==
X-Gm-Message-State: AB4q+uG7+0oPm68vQQWMhn4bnZx7ZHlcogxyOqwjaMiNfbyW5hidtvj6
	5osmim9ID9SaD6XtALaF0ZveKkt7L14oGF7K8CbQh1UjS2BQ4qhKvOaxZ0e5x92k
X-Gm-Gg: AZFdTZeNsj8VnWU6bZQn9s6jWIcRYdAKo6OVJpMI69vunwA3CB1qlDOHGnJjon71Kn2
	/PAvAiNmXIlNr5xkMNL5rX6JAg1d2maevAVKl0KsOIg7IRXh6QVyGCvYj/Wb4Pnyfi4ez+cq4a8
	hnlndZdKOzkY6EUFSWjJ3BYuo3Z5LphFmmcMWnOf5Ye1vE44DrKsHAoQWdM5Ck2tsTA0g6J2EA9
	JD1J0PBwz+E8rzV26Izgw0HlXFGYGrhbc0N8RuZjqaidFfYYYZjaWd2pHJC1CURL9DxTtnauNxh
	lK/+2nHeHFlwrJ6Em9/T9PgEXFV153wyzx9PVnmprck4C+4NIpHdu7WS4etMXrZpjkEHPtZAeaN
	UQjmMlDNHzktDITW5Ga3cHDdfL9d5vOJFm7FNbW3ieKMVWdRXR35OuzYr38UFoW94iagSu3m8jO
	SqItb0GrRSOlCf1BbtTBtXC8jvicMHzdUslZlAuOHd7XeMUThzKEHv2R7fGcqRAWIbdOdY4NA0w
	YQnvb/cL9I6AZTbSMczlCpgmevsFWbkDeRK7rDd9s6hPJpAt9PRfXT4Q6RgeWKufz2XMEQU6ABc
	4au2YtBzcm3cHgGJ+emYILljM33rdr8RBN279eITC3VQTSkl+IxRH7b71p1wq0RjIupf53K/mvX
	xovHM7Wac/6yUzsh+pp2f7w==
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd936cfba0mr26651075e9.34.1797414828630;
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 10:53:37 +0100
Message-Id: <20261216095343.2504526-8-midgy971@gmail.com>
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

