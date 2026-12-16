Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417180;
	b=WbkvCLmNN8hzrQv2Vn5BLAxIz8vlCHOvK0wGQDY4vbyidRg5d95fNm+AwfUWhP0PzwPq
	 2k3t+4IYjbHsJkjdk2dMf7S9t6aUSfMHq/no/o3nKRm6aMGQKqlzzrHR3gcYRZ5BYn+Cw
	 1HZU/3cBFsABbhNfQI9Z4p3isi5dNgElBsS0eHEhqa6T+VdE1EMcKT9vPsLrfmGNffy+n
	 YePQwyFXJLPlER2eHr4VIQ8rp6+dRwhKb0r2uwqWf2y273O02GwlbLVvkLffS57cKoMS3
	 oIBIxYmsSJp1YvxWtiBxMMSXfxVHHDIgN3tWWIlKXD7wgLjVxE0yEr3m1V60H8nNBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
	b=kQwygKyN5K/RPr3ltNPnYcuYV5du77VGF6Yb+KvH7GsGLAcrvbvrWw2/GeaC3vEM0aMA
	 F07LRWveP7j4FWNz1RZGf55/c86CjW7cuyCUEbSmZn3pW7BPPybVeeskMp3032nEK9IxL
	 rKYoiNJWLgp+8EuZfcL+frZKCgV+l7iY3un31G2D7valg7Ru46jvm8vNHhCr3+7Z52MRr
	 nM+ONib3GWaJ5SHBzPIJUezy6SHRz/Mh88QAvoLSpyAnssM++x5SzJTgv3e3u44ceXPsS
	 k452Wpt5ceDi9eTf2ZR5oYxCmI7Eud3d9oX0PGC78C3hscY8NB6tFCg/kso0UeordWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="sDMy16/n";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA02606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA02606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sDMy16/n
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2266701a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417178; x=1798021978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=sDMy16/ngZVcB+rpPLvtn7i8zxQYQ6byOaWtXoSHqcHlEfZN5cYoYaO7RDZtSIhitE
         7QXUEprSf3Cbkz2vvYqQUsjewQ7PJbBFREyfI6RnXS6kX6MVG3KqRjAnzxDKB9zMwYZx
         j4COUiY1BsGR0GdpIPNAi/eVhE0NZPLuN/81U9fl5Ut8wgfkByjkhvvrokVjFB1HQKf7
         U4PqYzK4bm4smvtIqdBQhv5ZihTlUys7aP4JzNH4OC+Q/n6FbdFS46217re3oIozDnxi
         XJKGtOI9MR4wrM1kKuhAWWztWGG00ohTE4mDOlBlNpvA3qyoL7ktP/XKeqmI+AnXpKTR
         nZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417178; x=1798021978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=n1RYoNOP+Aonut7J4APxz5sGyKy/blXK02i0MaLb69hNPnbMYlmoedQt+CKiSgV3zV
         SRunnWD3KvSimMzn+pHBLGExR10pUlC4STq06E8t36ap5FwFXz9UIYMPp9lRnvr07riY
         pGIDw9xYWRmx7R1+e7H7XuG0zJtL2HTxmp6XOHf18QgIt7odB1PVAqSLtVFcBL2tb580
         YhSG3MABWghZ+ohklSKPdfvqtAlf84cfK2KL3D3uR+JzbHVwM0OkwVj7rcMW8PaznFKf
         ALu0JrSXM1+WCXfphRxg6XzXpNkrKmHeIyHmggP3bV6we5re1KQFGWKCJ63B4FJwKNCh
         QOpw==
X-Forwarded-Encrypted: i=1; AL+hErGJywfkGM29mns8PDIS2V1mL8PuAuFUpK/lZKabONkZQQ52mF80gWNFGpmxM8MEvSOnKJpUd7A7MayzMmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XOlJ3pPXR+uZqPCd/tQdbPX6rHHsHk+6Fh2qXblfyfwW7qkh
	h6cuLn/r/EPkCn9ebjAfd25cQgYFiRfTd36W9nTFLIwtubK9hiYA1Y+AoJxdAU5IVrM=
X-Gm-Gg: AZFdTZfOmQPPbCzROwTKCPkoh2U+/AcewJ+lK0v/v/eT2rCJixGDEjSgYhllusQkZ5k
	2aXDaQdCt2qgHzu+28r1RoVxcMJHLQJ+glmePeKgG1oSOCifim6BjwAaR7sOVl1IBkFyZUK5ZDA
	e7hzq8BETZTm3lqalvcjMNz0RVx/jT4byq02JqpViftCMJe1bHJvR7puA+Hq6shI8enUo9+j4wA
	VIiyQUPOxIpbmiS2ntI1lReDv9lYYT1KeOCebY/YH8k5U1TC8x+/3fMxs9iMyPELQ3i3kZhJwEI
	FbkCDvK89sIHU9yQfBiG8dQqDUPYh1vWdV2TNtTutYQoR4QYgAH9ZCIzKGVBNU9Z3Q+dTMQYSPK
	oWMMmqK6XcMA2HK5kndDgAscqEW172SuJ4fPMfpQEwbQqSbgZyQ7OtT/sm/cHk1x7nb4qiUoaAQ
	C38v9OG9jtloAlwoE0ozWBXX98oyvFi2lBGTeKhpbdz83HRnYAWEzOIHGKsX0gT4QiMh/3TUiBp
	Iz0zNF3A9xZxhWr1JI6YaWn5svP5ykVu+EedgIb7A9lI5Ds4ccxhopuF/2jymx/56qOS0b+BRg8
	cAyJO4ssT/lYbiSeQ+HmvUoN4NorlsRaNXzZPQ==
X-Received: by 2002:a05:6402:4594:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6c96048dfbcmr1151011a12.8.1797417177669;
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Wed, 16 Dec 2026 13:32:43 +0300
Message-ID: <20261216103243.345527-4-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

Both SC8180X DSI PHYs are v4.0, as described in the downstream
SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
MateBook E Go LTE this leaves the panel displaying noise even though
both DSI hosts bind and the CRTC is active.

Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
for both PHYs. The SM8150 v4.0 settings restore readable output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Put the SC8180X compatible first on both PHYs, as suggested by
    Krzysztof Kozlowski.

The visual comparison used a local board DT on v7.4-rc3 with the
SM8150 compatible alone. A probe-time PLL warning remained.

With both local PHY compatible overrides removed, the only changes
from the previously booted gaokun2 tree were the two compatible
properties. Both PHYs remained enabled.

An arm64 QEMU test on linux-qclaptops b46f2b89ca3d unflattened the
DTBs as detached trees and used the registered msm_dsi_phy driver's
match table. For each PHY, of_device_get_match_data() returned the
same configuration pointer for v3 and the previously booted DTB.
The old generic compatible selected v4.1. The SC8180X string alone
did not match. This did not exercise PHY probe, PLL lock or scanout.
The v3 pair has not been tested on the tablet.

An OpenAI coding assistant compared the sources and test records,
prepared this patch and message, and ran the host and QEMU checks.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index bbdca7d0..1b8e2417 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,8 @@ opp-358000000 {
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3254,8 @@ mdss_dsi1_out: endpoint {
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
