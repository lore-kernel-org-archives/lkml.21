Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200265;
	b=wk/xx6tKRRWfqBBe/NfitIDjEu1AmLNWeYiFALvwFvwWZcNneOTyyCJvu/kJx1tRZb47
	 pSvkD/WaTfujVqgQwuBXU8ieHDZIXsk9VXwAZdooK5FoluGQZeP0/ZwMXGuOuLRAdLdc6
	 g8e4uJFICvyXoOU1s+QfV6RPSgxJt4B9mnWh4hiA2dqiIGqMdj3r118kbNB1xrM/iUA52
	 wH50g9vwnAoBo3X12IGgWxTyYkYj8YwpHF2mF5IlukYpy9ngF1ltDMO9Y596wopHj5WGY
	 Pd7WU8gkiOqU2+2ox2UPM4v9XiDA5tMomewWXSnRUDWwufmWWQGK3iutW5sCgPkaaHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
	b=GP2mnbq6vtX8ZWrjcjZUchoGxbrkzEhuxyZX4nuYLE7dq1JlNvzDBuOh58gE4N/BtACT
	 ZmB0xgbSBWqqf4C/5C2zWLJ5pxMqssxI0x3SniC9tJdSbbOS58wp1H/0bIZmqNlzYkYXa
	 +Sxj2ggYol5kzbRRbFl54+E8E+Hy9RiHbsToIaSNFioi5A3Hdsvz0JBBRQS0n2+v1peIU
	 rArGcjgNE2zALP7NzZ1/gTdsCD3O2wFzsEs7ORBM3xBQTC/89VZ+EAYsjqrHjQe948rEC
	 npPWFQZopXBpO3EZCUUsoUZwGDIorMv8yZvrhtY1KY8QX74ZOmRVx4lvbdYFv3vWTBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7rP+Epp;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CEE606A68E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CEE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7rP+Epp
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso6823846a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200264; x=1796805064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=r7rP+Epp+X//3f7HlnmRib4TPUiJpOtMQHvbSoPZqFrVsmtyp7bRRpplEqNqXArKHh
         DhvRHnFTg8VdjpehAImKjywItH5dCBctzeuiZ6p1PhaPGdmE1IHGrykxmkA7CLBosxFx
         BWHnHOyrzyJTlTFN/Bv2erOiqceVZhaWNhdG6I2WWsCXplyW3i6A3oFCWKVdJKBhwS+R
         lPviE8ml/IJCCN0J+zuDs7eKkjW6LbmEFVEBMoXXrMR7Nar98ZttCVqpjI9+NTOwgjZP
         v/oCyckUtH+iT4xhOezNvaf+irAhn4Q0jzKH95fuKazxYjgq5SstdC4qsGCiono3jgh4
         F83g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200264; x=1796805064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=mI4zoit4lRsHVLK9LrN2K/eZGP2dI2mv1vI4rpQzP5bIFbGBfXm+crZSLWEuqSLiO8
         07vYzVEUnergkz6x1NX6xmQTYldHbjRLyBWrX8R3TMf/zL6T7aDBITQGoQJz405rOTD3
         1aqRAltFzLRTXK3biziYsOjMXokJpkhSa8ZRdb120zLPRAkNPOuaJ/P64T8qlpTZekRo
         zeohdDL0BBIX+c2CHfsPQEirqGCwlF6ZqfmZK3elRDxIy+MFWV5FPqSiZ6fDkGbyp26/
         +qOo2qe21zeJMK3oXRXFeP/NQfAcmopYYTzipXmM8pblkt4196pXvHQLj0TYgZKs0RWd
         9yZA==
X-Forwarded-Encrypted: i=1; AL+hErH1sfNKlzLJRrbiI3Jqyw+Zf8ma7FXcjkyZYII+m51l077X1Xty5QBzBFhDv8z2lNK2YrkR5sZZ9rdszIQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nrnYxbb1i9lev14rMFT10/jTvJJwdBV5qT3F/wMooSop7BRXh
	eFGxONma7gSnXt+xCrUWkIsPyAEEycLcVXzNwE01tzTaDGfW7DoDmZZU
X-Gm-Gg: AZFdTZf3lEwDUHuLCEV8RDb1o/7AF87EsTaCr3gSXlQsJTbAAgQNigbZRcJkJUYuFuR
	T6HPdkDGe0zY2i6aLhxabA3Pd1dooZczixEdFtUih8vrJvl7OKoUQJTpXQtkukrbeDp+bfMRrcw
	hzORudW7nJIGzeMUd4YikKeUy34MqmdUjfaoEI78dN20drbqhhs3NbAphzpnYivlIppecNdpVD0
	wHmG3PDBKz4R4xvKtZYp0lw6JF62ZshupCVPS6PhcXHXMMd9yLlcHIm+ybZ0sQDD4HuHfayv2sw
	4UaNL5hB7DYGDT7eXqBscCzmyc9c5SgVrfXDrNhMQ22TAyMGILccCUu3dMn4Ow23qiHF2DuxCwM
	pv0gt24Pj0GkWrKLHQVfCZFqAe/jLLZI8xqWhPAm2JicFTFSLUJOkilNer3F1dfztCtL3oP0082
	ImghXTfSP8U9rmfU/6R9P5aYkB4f+tr2PYdEIM9onSe7BA2Vrs7KJ4o5gcrwgJAeCMSaQqIsWhl
	WuU8UbTIG9sWf9VnqWwiiUUNo/nxGtdVDSRP5Jm2cMwU1oITEaMFR9t0v1JllZ2Me9+vPVlfcn1
	F2IDXepGXUU6n0uQAcSUNMLBLuWRcsH30HmLTQ==
X-Received: by 2002:a17:90b:390c:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b41c9beafamr37842998a91.66.1796200264254;
        Wed, 02 Dec 2026 00:31:04 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.31.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 3/3] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Wed,  2 Dec 2026 16:30:46 +0800
Message-ID: <20261202083046.13304-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and event mapping initializers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..42f043444c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1613,6 +1616,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "cavium,thunder-pmu",	.data = armv8_cavium_thunder_pmu_init},
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
-- 
2.54.0
