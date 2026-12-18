Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566994;
	b=arCsm/rD/m/pbTy9WRRCq8IPEvvWXPFIuVTlwgw6HWdFHEdgDyBi1KskkkYBSysVWssf
	 Gthnu/T4PFGikQdGJtwHmjZyOE1UtpD4SGubiTVJaR7DjLr+dY4moChg4U5ocJlyuRcip
	 M3wyTEfqXRChz/K/JiiiMhQYhJ5C1fArRAZ+kkoynLwNIUpWCeSKUf09T9fBtTlA5Pq/2
	 h7VkyDaqt+pLD0GpGkN/024WpaVZoHKlcad8BoWFcmsiuD5piTwqeywkR04bw3a6QTWsr
	 cPw7wKLuzhXki1To4t+QuB/Re2nWZlJEUhKwBc/o0dmUEWgPCwstSfP8kaVpBjyyJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
	b=l6J+f+hcP2uYXjWCUJfDvyvSKZd63EPOoYzT7Qf0CcS74AjkZWYyZyqmFcKyqfB2OUVR
	 ruEynGwyrSIi788urgmjlci23s9DirdUCDGkTJauRz9Kz+zPmES4FPQUWHRZpLCcXyO8l
	 OcMoicP7Cnh5mWdyJVtkHBOmz5KFc9aB5MxysFszx+btY0Sh8CQ/kwc8uRbWjXx9gGxyW
	 e7C5+gvqfkLV68zSxkqGVzFJrQgoUSbYDlPH/rjUKfyYpEHDsw1ltOxxOdKjJkc4zp930
	 p/2k6b4kYDZIQI2KBmyqVKrGntH6DvM6ito6SWoFS5aP17fh0zqeFEC/fDgGhvVoVBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlXvQjQC;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BBE606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BBE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlXvQjQC
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8643d4fae53so588337a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566993; x=1798171793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
        b=UlXvQjQCHCw4wIRQrupi6ZEyM/YFIfVzzChY3stjVgtx+MNe7AHvgE2zbxuV1N4pzr
         xINraBbycn8Wq6ylFdW0nfLwTs3xIUXsZuHL09rPX3ci2MgqY93O3CvcrZKn/ri6OT9T
         aklAMM9pWSFD6J0pA2p6RqFNtZ1DuJLt7sud4/z5VEyjT+An4KDwNCd4XM23u+1sWdJG
         65QlPL8IQMu5tEdtoTxojrxOCrkgrdj8Rpn2fMEc9L7cjtrENDnGhtd8TQnwiJfWocZf
         kqmnG5QihRPDI8vdtMfj3Vase4vJdUZUn6oqcisbPETyZXkO1bMZdxWEJEoMY99bR8mw
         fcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566993; x=1798171793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
        b=YUfoVX268IaL0buZ5Hxp0qPfjdNQMLfwlg1tnbDFv1R4NiVrMf/hBmaBJNM0dp8ANh
         A2kTCpIvG0nGm5Sbg/jbm5C4TYeGWFQkPl1qgKVSJa6dmO+hzJMWWWmRtV3uCm2d823d
         rOpbNiGGZvOxXvL6WItLebvXiVVGN7TjsvU+ifJSkmuuXuckpR4xpuRuikWMwhUNwZt5
         1ZV6ES7gexqmj+PkjFtIP5gB97Ta57dFZex2GGJ8Tjc85NVkd4ttFj1TdBh6Or75QIE3
         idJnopsQiN0MJhwVbexvQYLFhcejlLQj8jtRZkCcEYNMY2d2P46Si4UWDwtC8D9chaA2
         TLjA==
X-Forwarded-Encrypted: i=1; AL+hErF7zvOcYRqpdMA0CCEqHNm5nT483JHtUdU5rSuJGaRP19icFWiBDSzLwjf4dAKXMbD7fO3m8bEa+Mdqt0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa3d6nwBE1ka5zYVFEIXh/xb959jAHGAwoK83BGuT1CS3wqLZg
	NsWkdJcspZuLBwWgfpVWXjoEdYnbcnJ+XLMnOLFIwXnkA/n7pbQR2W29
X-Gm-Gg: AZFdTZdw/azc6dK16uXSvi4W0kT4h6amf2r8PumCMclaC6sUMezYShku5nED9AIN3Ei
	RjuC5gWz9LBkUwGTLkfmsaOTReVy7pfdwPbNskQI1dSPZq10/73Ml9YJ8yr8OIHZ6rAfJegHT9l
	Ox5UmHJF0O2TRm5kTxuSf8tEpPpC/wWp9KbEAWTancKpLPAwRfYtEslS3sEg8rnWknRjFE9BpUz
	2/e5dyG7i9nPAhgFyvtra6XOSOa4ZzfPnNNdrlGmDy28xP3zOjukIyB8i+nG5MX2A5sXLCSLLTF
	qhZ2ZZnHyaDZn5nQ/aAJe4e7kq7mUCQz/QcUBgerBE7dCKmJguUQk4Ptx+xBnTn6qYtlf9yW0zB
	WHsnKZPQPiCznfo8hUTrUidOuC24+8h4Xb2wPPU5FT1K6oGrDyde0MRpsF1W3DV3CkyfhYCUZF0
	1XWTD8kx8Zwvs9EOyq0nbF9dZ/X7Q/xXpKxN62sNfAi+wzRuI9OwQoOcYIu2n4c2/LcbAz1wWaq
	EhuWOjFfOQTpWqw44KTYU13D2DO2I7XilZnLajfHmdUFCHwVDgqdQ8fp62B0QievNoNnMD56Izj
	m9uJp4tKTsywyMB4m/AELrITADdem+kNc2L8nVXjrvliwUuPZ8JiKmfX0TfuKEd1qTmrzFePHBn
	HN2d21XkXRsICckwtICu8fWHsZYA9snSp5ZX3BfhZdXl9fo1oxrxwAbP24TRyjzoLc7pXnlWJIp
	gwK/WOU3LHqiz3
X-Received: by 2002:a05:6808:5086:b0:4d6:90f3:74b2 with SMTP id 5614622812f47-5827223adaemr2759915b6e.50.1797566993310;
        Thu, 17 Dec 2026 20:09:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:52 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 3/7] clk: ti: omap3: Put the clocks used for the boot rate message
Date: Fri, 18 Dec 2026 04:09:21 +0000
Message-ID: <20261218040941.1617552-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap3xxx_dt_clk_init() looks up osc_sys_ck (twice), core_ck and arm_fck
with clk_get_sys() only to print their rates, and never puts them. Each
lookup allocates a consumer handle, so every OMAP3 boot leaves four of
them behind, still listed as consumers in debugfs clk_summary.

Look each clock up once and put it after the rates are printed.

Fixes: aafd900cab87 ("CLK: TI: add omap3 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-3xxx.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/ti/clk-3xxx.c b/drivers/clk/ti/clk-3xxx.c
index ae943ea63c6c..4fddec153f53 100644
--- a/drivers/clk/ti/clk-3xxx.c
+++ b/drivers/clk/ti/clk-3xxx.c
@@ -299,6 +299,8 @@ void __init omap3_clk_lock_dpll5(void)
 
 static int __init omap3xxx_dt_clk_init(int soc_type)
 {
+	struct clk *osc_sys_ck, *core_ck, *arm_fck;
+
 	if (soc_type == OMAP3_SOC_AM35XX || soc_type == OMAP3_SOC_OMAP3630 ||
 	    soc_type == OMAP3_SOC_OMAP3430_ES1 ||
 	    soc_type == OMAP3_SOC_OMAP3430_ES2_PLUS)
@@ -325,11 +327,19 @@ static int __init omap3xxx_dt_clk_init(int soc_type)
 	omap2_clk_enable_init_clocks(enable_init_clks,
 				     ARRAY_SIZE(enable_init_clks));
 
+	osc_sys_ck = clk_get_sys(NULL, "osc_sys_ck");
+	core_ck = clk_get_sys(NULL, "core_ck");
+	arm_fck = clk_get_sys(NULL, "arm_fck");
+
 	pr_info("Clocking rate (Crystal/Core/MPU): %ld.%01ld/%ld/%ld MHz\n",
-		(clk_get_rate(clk_get_sys(NULL, "osc_sys_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "osc_sys_ck")) / 100000) % 10,
-		(clk_get_rate(clk_get_sys(NULL, "core_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "arm_fck")) / 1000000));
+		(clk_get_rate(osc_sys_ck) / 1000000),
+		(clk_get_rate(osc_sys_ck) / 100000) % 10,
+		(clk_get_rate(core_ck) / 1000000),
+		(clk_get_rate(arm_fck) / 1000000));
+
+	clk_put(arm_fck);
+	clk_put(core_ck);
+	clk_put(osc_sys_ck);
 
 	if (soc_type != OMAP3_SOC_OMAP3430_ES1)
 		omap3_clk_lock_dpll5();
-- 
2.56.1

