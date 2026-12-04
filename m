Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346004;
	b=wFqBRIxlkqbBdp/06xUmRVgxE44EYE9hwjjazaGbSjFFIj/GQohkfW1mSAJM+lFFZeSL
	 vafd5+c/BeRzLj0J1u9rlmHQjVK7Pr+4nrv+qo7gGRieszuE+MVrJwTlH5Cm975z9+A9Q
	 OwmZIIIVdfiY9Un3iCP9ljbwkGCuJQICBwhZt/jK09KKnV+aMCeups/n47dNFWbgje8As
	 7sucDHOOT/GSkjbc2dqLmqLZac8IWoFmMEdc6iNWle/lz5IIDoEQ1TH1I1wh3/zgz610T
	 cTHtzRblkgl0b144SaHD7XAtniWgyYJO9sdgfgXfj4epqj5Si/9eQFTmoyC/cJINV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
	b=oxSrKx9x5j9Vd2x3vzXDKLIZVkC5GVVi2QZ5YvYl6E7D6/8UKSHvxrTEplfwncOmxjZM
	 FZK5tiumrBeB4K8p0qSZGBFe2bEqnG/aN34pEo+aXS6fqms82mHiTRUK/qviQYU5c6Wdo
	 LLBCimNbR/oYZuyh7KwG4TvfTEAgGde+sd58806QTfWNj2gvUjP4hT0w9+PvJdMLjSHl/
	 o5LB/ItChU5n2xz3DxLEmikC+JtwljpevyLrtW9q73PaLpnJJRJT4vmVCbXrfDRm+15K+
	 OwbK/7c/lKc+HE8jD3UiJUoLpHKELau3fvuFUJGHsNX3lXYmVef2W6MKSo7T+CFWuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zzoEIa/S";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26733606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26733606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzoEIa/S
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce12248de51so176924a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346003; x=1796950803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=zzoEIa/S/I9gPUrz2mzmw1YI2vZBi4p+ZdiidJxL7XEkRvJovKrCOjj6Ws/SyClbHT
         I4lkjv2UxaQ7zpqfAOi+399ZbxiaXk+17ITi/r/2SeLRcbXkt6LTqoGgjK+bN+ximNsz
         N5gBEktPerppysiQCo4B/ffQKIB+Lgf6wWqb9ygXCOUdESDf1Hr2BhYT6Ktla8qe9FQ7
         7IGqL5MGzTlsKWn7W9Ce9glAko3EBTw+lFdj9esIL7pOMhcHOv9nde9gek6R8xdOvnLJ
         8GULoY+HDttbqYmRluF+EB5NUuScw36e6S24sisw+yDR3Ga4X+roZMP4k+HleH1T3tW9
         OAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346003; x=1796950803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=D8l2XL+3c0blSe38D9xrE0ih/ZUGKabd1jEZekKGZkpkdBLI2nYL2qMrNHIQw7hnJx
         oceOBSCNpng86t7+EFFwpiMb2AHGQAYavcy+8VnaGc2b6dPAEn1FLdMaALnzikaN0Zmd
         Myxnaa4MQyV4BeqmNprqXMfIQ5aOYBNR5QeWN6IqfyWsYvjsrkCoueeOU8o5005aB/H9
         wHtwqSz+6VywK0YIcGVKSfD5h6BR28Ol0y4NKWZl/wt1XpCWTkX1UuktF5x734wckdf4
         MXiJHVAAfZIhCqA5qsMrv9BciqHzNs3w62LOzaOTyH8+ryHRY5VnIv6pAAF+Y/5Db4KI
         euGA==
X-Forwarded-Encrypted: i=1; AL+hErHLSqhq6ahkKn8H9/q/h09mjAZvaQctlgwZc93Dswc26BmqEEE3rgRWGj+0PO0jymKaiINxklDClWLDMNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OZYwMDRJgMSOwGBoBPxF5CcrBcbg5e5cteS41c0G0EFcALpmi
	fO64VSEC0l2mTjk7+7VOAXeGwXjw//ZBiEOjlht1mqI+xbzG/Ygfa1xz
X-Gm-Gg: AZFdTZeZVKI1QTBxCHmql841FO8aX8mp+D2N3C2Gznj/SA1JCeJ4Rcf91M30hBNW0jv
	wvZUY2Zm5sxKiyobobCzQleDPsycem+p3O6+tAXprcL13yyP4E3UBiw3bLI//A37YGjplijVV2R
	qpEFEFtoavcIVtEWA6bPtYuZXk2vGg/F8MH+gWQlfjW+GHn23Qn1I7aPorPVd1quzi4F4IFURYS
	vvL1B3ShUtndwUaWlxxfNedy5Lom2Y4MWIfeVt+T0A6G1oT1h5m98kED1cFtXqa4um8zbUF+ENN
	pYRlKnqk9i27jSlrEBuPceMn5iB7AhYQrHGpZX32Fzu2QmnSN/W937Wt/ciDu9BoWXO3z0jl+JX
	guzOkbW8G+tvl8d287gsyuj97ZzXwL9m2Hps5AYHlmbbGGXm1qh6KmxFq76L/yi3SWEgPmQqtDz
	hWB1HxyLUS7oCsKM2+4e8akALeDFd3M38S4Q2zE9FmwYOCSF/j++24rce4Vsl90cQbnaUPmu2AK
	EX+wPxoc9WjIJGx2pFv37mfKOlpRAI56cPXcQVZKMPpR4gH0ftubBoeEJnwhAaVa51DFaOXPDnw
	eBqk+7anPKunRScYTpqQS9Hj4nMu9Q58BBlpCQ==
X-Received: by 2002:a17:902:f549:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f1ba22372bmr2668695ad.58.1796346003399;
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Fri,  4 Dec 2026 08:59:02 +0800
Message-ID: <20261204005905.29740-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..b19dccb1a9 100644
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
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3

