Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777602;
	b=oQ2O6kjunaYJn1XLmvJp1uB7TBIeWPDefqIEb5zw8onzUTrHvYU2iVCTrAApRFtaHIej
	 kZ2mlb7VoDo0ueD1Q7yWZNNfmreK6dSHcH6Wkq2ie8Hhqj8e+ONGP1NvKrliRNaxMhvwR
	 fpm2RUohn7ZHgSgPuksYc1xJ2j+wwl5B2rstCBLf4rVYWMhpXJa1GhQUe9wOw1K4K6Xci
	 n1u5R156oqK1X73ytS+2W9jeCgEQn7u/vXQzd6KsRB5sFc4XD2IgS9Mj9MwOqGQ0p8ElK
	 KqEmIG2boySUB0xBabDQtoUIrXWn93TWij3UDGPqDLl5aSprxQvAuXjRW8Gsg2hqkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
	b=UiUqHLuZr3bCV4vdXAhN65TYGjzu9Z/i27zfNhZlsKM95lnJL+XcW4f/4cUUoyWV0Im1
	 /U9mTaJAU4VQJmSgPZBpVfwEcznN9BOzYm6GrK+9TYI6vRntge1hU1KkpKkCvcEX8DOBU
	 mnE7thw5M/2uXqv/sgbd68fW5gClP/D7jU/Q3IMEiPNavi5Y2GyGmw2cEV083u1O9csEg
	 mcsrz9pehd0dX/hxa/PQjt0W5BsvORd6xr0HyGZz6qV+G/QFAZ8MGbWb4DTyrC5b2Bmzu
	 07Fl0xzxuwz5MakTl5p7HoCXDn/A1lK29h3P2tyQPpvQB9dHyaDakHjQPAcwQY7HMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSJJgir8;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC357606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC357606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSJJgir8
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so943068e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777601; x=1798382401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
        b=oSJJgir8+CKany8eIkV2e3MP987Mc18hLGZxRaCPR1HH+nuPeosigJ/lRjpXonBrsD
         /fvHl+lijD5rsdNGrlfICCwP4Lr1rBp41ffqmEvJr4+wqSll+Ojjjx68iFFHQ7PnJZtg
         Ma92JOy10ZYEkUBFkZ0+c4LFn1TtOYDGymOttpUd2jMoOsIVE7Jac9cd2o/Pm7nIKD0C
         nSM3mR5atn3Fo9M/RAxf5vZcP8QxNqSp9FwPxCfnoYkGbO9WhTfeVem61VYWteRax0gD
         WB5oYP2sjb1MnJJBCLbb7GjSvo1XBrX9RG1R2L/LS+15yDmoDBKWh4WLnkl77R2w06bK
         +k+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777601; x=1798382401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
        b=n9HCoZhY3g5zV0f0irHN9qlS9CKk/MUUbk6b68VMpACGlzw3krAYrf9PHrRb8HUAvH
         1Cg8SfAIzJEfpZ11CUcNxSN457NJZQcIEK7UM8RQG7h5cU6R1jWcYb3Ap8CBnCTIVDhh
         D9r2dHAmkfeVCIrsxeHkDhG7uIDCVmtOAAzlC4JGX3bz9tHauuOWIV9uv//4yrNd3ykT
         cBmfiJXXmisiRLG0vvvmhccfb0gNhYuwfA814G8mHNPficS1sVtMq5UUjrYLRSkaFXrc
         lAyuo1cE/sFFt0XAYoUeZKe+GPXf/6x+N7flKXEly52+P6Lzl3XgROA7eR6g7hS6OXM5
         KefQ==
X-Forwarded-Encrypted: i=1; AL+hErGXq8qe3L2mTHDO5c7LKRL9KEYBoHkQLO5324Cda2RCZJAafTvVNCNfC8+nT793QOZToe/eBcvDsGDdTkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb2LIUHyrgHk66W8Syz0CgfuwjnK0RTUn+ZXicPNL48HV1C10s
	Yrb68PoU87LazmZbyESVEkpFaE+o81lKXRLeDYZmWU0DkxF3EYe4Vo2j
X-Gm-Gg: AZFdTZdrZbUjJOB2UpWwH0u1dHMYvLdRen/QrZ4lEIMF02hoN07rmPpRN0Gzdgtc6hX
	tFWYDm9tfeomWBvxA+vT2zgR441s9CYmNbubCv9YqUronyb7oykWsOTWrpyaQVko3qRLXc9xIYK
	V6iC2/ULwDAY53CC4WYKhiDZkw8qNzaCjqa7grT4ZoJRDPwU5gs/rSWVMBldJvX5vsPu73h14Tp
	O8w10uB6KFZzHI9Q6AIS747K/tJP//EsUg8OAuCrosKbxx9k5hZecLK8FQJf0X7qxYVQszmXi28
	A46SK7lzWezT89OC/YK7Op6YK4hJRzrkqmk8TH5GCArsqHd1rNrYlQb8Rs7wN/vgCduE/ZRiwDG
	VbQFpgkE7aXNeF6k9bU3IxuNKI9rJ/qBkXyeoMfbpbpv7r8UubN4EuoPkClxxVZAoS2m98BDB//
	ci8PcguzTMWkRiLm/BEXevjJK7N4zGqMRJ98uZeECPuSXmOWxSS8/VTjJtMUwpyug8P7ROfYXYH
	N8J8RLEkHsbQmeVB9y3vN2W1iwNmk4VdTvnuW2dAHEFJeXdLSK36tcuXYxI2U6DMCFnt6P1aMNF
	VheYl05WAnegDIxJHEbgmOWCEteSwA61Om0aAPyi4VDojtrWT29o5WB9belJboVqiSu05zJ0UKf
	Q3/OVgmxWeuYD796BLKT8C3uiLR9dPILeu8cJMykdmfN6zed3hxOZvPAmEre+zl9CQLMhvqrnp5
	YyvIMcPSJ6cIIaP0znGBJjaPFBGqCIQY3Spdu2ngG8EKM=
X-Received: by 2002:a05:6122:f1b:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f1d886e3e5mr1123440e0c.2.1797777600628;
        Sun, 20 Dec 2026 06:40:00 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:00 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 5/6] ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
Date: Sun, 20 Dec 2026 14:39:25 +0000
Message-ID: <20261220143926.15706-6-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx_src_init(), if of_iomap() fails and returns NULL,
WARN_ON(!src_base) only logs a warning and execution continues directly
into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
dereference.

Return early when of_iomap() fails, matching imx7_src_init().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/src.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
index e49525276..f8897f2d5 100644
--- a/arch/arm/mach-imx/src.c
+++ b/arch/arm/mach-imx/src.c
@@ -172,7 +172,8 @@ void __init imx_src_init(void)
 		return;
 	src_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!src_base);
+	if (WARN_ON(!src_base))
+		return;
 
 	/*
 	 * force warm reset sources to generate cold reset
-- 
2.43.0

