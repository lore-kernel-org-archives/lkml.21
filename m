Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947086;
	b=ArOstc2C/2nZzc6LqUn62VmGdxZMASyNh/Dim9qnKekQFrXWkvebjZonHsCL80Pq5KRV
	 v2RYJqd+0ev+1Y7K5uS3V4i0zmTQIWo33yT3znSn2iz2wSiurFM1MC3bcrtCkOS5vI+EQ
	 jSKOxyP0AqetvNcQcIW4CjZHWP8SUNYgMsgRcK/jHqkK5rGrXc0smhcSyJinWWFRsgpTj
	 NCP5MApGh6xeY86oY/Bf6qgtmdNb2Q5Qc79K0Y0RmW87E8M9dYzx4EirFQP2AmiFrMQqc
	 zRkyVkHR3Spb4C7X2tUCCFZqdFLx9wcBXj3T1FIW2qVnwFcW7h890eY9Du0NTGWw64w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
	b=xBke3/e41u6xUx0GXm3j+/+i7+Bek2gh1Gtv8kk/5S2pC93PgXChnRIbsncEcy+b7jJY
	 eTGPs6cswaffuhx5YR6MdsLVtmg4++EgLPLjB00MBJKyEgBWQ/JXyvnl2eKp2g1wKtm29
	 LhZzPKfVGAxsDZ9HUyQku0F8CDeSyqNc60S7Q2nl5VhwG1s85x1ZaUNdHlXXM7w/M5e02
	 i5xL2E7mfeWaepXoUuaWpAgjLRvF7AiSS0OMWrH5eSwWQ3Ge7Hw/BPDv6vSxpn0VXi3NZ
	 edtldjyAQYGG+O0m6+P3/vUGBVCXEsHtep3zyCtZ6Hblpu2nE4MvBw1GAzd8pfSoP1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdfGEMNU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F77360A2627
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F77360A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdfGEMNU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so5123045e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=qdfGEMNUtY153hYcM4Nxe7AuXT55Ta21QsGbTSJsGhfxBnyzqX9dTpyOHFUNQaR4Gz
         iXUxz9iC5qrTEVe/CU4J2oiSUD3TtySvzzSSLD/Ua5HLgzqY9JhnRiDu6UGFP0HfeSHI
         MQnKSFHeUM3oXC2YCQMNCMry1aBuqgWcOX+AgEY+/056QNJ/sU+wshgWdQWjhsx/FBbW
         0b1AfA5O0mxRVSaUVLAosWy5N9SCkIg3lDA1RwpcGwZYMLtXgM5O7HCkmZcepl9zn99S
         7sMFMrwnR9yauKp1ws7oBfOQNqkDtUmVSO6UlvdEAtgi6G6hfM0H+A6ibNC5bmEWaQaC
         l6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=rFE0rIzNvaTO+rUPuAS0czyRl153ecPAvCPcANjPkDySWozVxwqVNczHg74an1oT43
         wzwJF7733yUu2OTm33ariM2KBJVIX2B+bzBG4J0p7MBKDTjWmsA9agItHhQdAxSCVPci
         0y1Jm1GgpHlxbo2bFz+/ViBDED2NPpuJmRQTvvtQJGMHQQoj1srzWO1Hlc75eF6jGXDM
         7Ubb3XiyNMG/X3PGZeexwDLx69HjEC00BhGRmdhu2ECZf/D0tV3Rtxpzph50E4oVLu0E
         kLCn6Bu7Kt7c5oVuYNKS9F8APvK3JOBlJ8bUZ6UuTFytwO94F1QH6nGMRnaDKoNlVKe3
         SDew==
X-Gm-Message-State: AB4q+uGnSJ41ghI9J0yKCGJvMHMUF+1L905NRSZwz6q6TrKVROYr6YYA
	d6GHTOglL9wk0WvAIzJ8weQaeu2pMm4LWvS6mAj0ThblOh9kSkCJ2ZOnHM1hNk5d
X-Gm-Gg: AZFdTZfUUWxvfZs0p1OrUZLGzmgG2ED5AqFuhMAh1nh4ucY335Juz0Es/qksOFmTW6A
	dC2ScffgjXrRhQAyIb2qvorC7PTzg+C/qHiYkDiqi3nopR/Rm0lSEvomCvqouhEt9P+/Di4dqzP
	0f+62zmoCCVy0iUjUVOIT9DYHVZZZ44LwbUrZo+h0Vk+r2be2tX5ovyFCY0ESb7SOzJWX1ZK2N1
	V1eO0WbxLgAujX+i6VanJQX9PqAPbZHgIBizvFKRylYntmiNZfGicYpdgGHcjtTOcmqgBIfyAPd
	rgbewxlem0BeHqhdoGUc9XmpnNSdYGbUeRFVn7Y7U+ZvH6xW+WPsagHy7j7JtsROJWMXlYh1UGV
	e2K6WyaibDa5lEAkJbxtr1YJ1JZ97apGpnssZKySa7ssQiOaR0Dme+RcrAlksmLAugbF/PlcJ7J
	4g/Z6oguGKy0RE7rGP0t4iuPqJ1LOTABs+dCud4OZciehZCrDNB/N+QSMAjMTOmhRx+frM6AY7g
	pczDgi48+g78BWNVxJw0sCz4/1a8a73qmoaqsB6gnAcjNJzDSF/opaWMQ3xqxUzcJNEPRK5y6M5
	0EVODRAdv08TG82dh5aVLTXrVjHlyW0aNAtZLk8m/Gqo7hIc1XBH4botUdlpVVOKMG90oT/orr4
	E6N7iDw5nIFrz0vnluoz5
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr41700385e9.10.1797947084702;
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:44:38 +0100
Message-Id: <20261222134443.120120-1-midgy971@gmail.com>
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

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined series per Krzysztof
Kozlowski's review: the driver series ("[PATCH v13 00/08] RK3568 NPU
support for the rocket accelerator (driver series)", sent separately
to dri-devel) does not depend on these patches.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 02/05: assigned-clocks on the NPU node now lists only the CRU
  CLK_NPU.  The PVTPLL compute clock is SCMI/TF-A managed and must only
  be programmed while PD_NPU is powered on, but platform_probe() runs
  of_clk_set_defaults() before the PM domain is attached; the rocket
  driver now sets the 200 MHz rate in its runtime resume callback
  (driver series 03/08).
- 04/05 + 05/05: the NPU MMU node now lists "rockchip,iommu" as a
  fallback compatible (also allowed by the binding), so rknn_mmu_0
  stays bound to the generic v1 ops even if only this DT series is
  applied without the driver's rockchip,rk3568-npu-iommu match entry.
- All other content identical to v12.

Note: 05/05 still benefits from the driver series landing 08/08 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change) for the below-4-GiB page tables; with the fallback the node
binds to plain v1 ops without it.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

-- 
2.39.5

