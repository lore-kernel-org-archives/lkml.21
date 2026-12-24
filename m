Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075885;
	b=2EfheqW4FcVx+LIOzMTsJsNZrIO+T6RAzM5NCdxFNNOtaI/A/IQwDL/fEvGWhu+HXilX
	 B1N6UojG/XHTGNy1ZJ0nzjFwcdzuyG/SoSB/MvEHK7nkVY3ef0jbipbmWx/EqdRXbiWNI
	 GW+qWrVgrSDHhgr0WDGu5r4l4snf/VzTWIhyUCgO1bO3xm36SfrYSDtrV5GgvT6nWWe1K
	 Mr7XqSDZ2APOVXTBcmXcJnFuc0IdY0+nxhMoV3LseKbW1TI4lV7GVT+NJI19edznGVCe0
	 Q2GvbuiuBPexLNOny/rz9G0Ckj7YtxfivlGk7hdanxx+IWUye/CIUxDvIkt6rVKrvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
	b=gLShU/EkCz9/1EKyxT8wo4FD3lLR0eSVQx7PzfWkRc6Gp36yTGjMCDf/Oh3jD54TpPiz
	 SdvbT16uWYy2U4qxH/Q/MgliZQ902/Ky9JCHJNtseBcxyVMevOX82/7U7M8aUEouh2c1c
	 0pXk9jW0m9VY0/9mwVyWYShKqeJNARJK+WzNFX5QIvFII9UKHUQWv/rduvuutfWr/y/km
	 RfGJdBnhAgGgyakmDuEx2RDf4uXWDFUdJ5B1xjPPWe8K/mGPW7fuuS2SHt/lYSOsojNfD
	 iJxFIpqgZM2hUXSBtY54Z5aXlLVf+gDIZZ2iaIVqV+o0/+D66Z71gLd0iUP3l/PqTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBqdCc0U;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85082606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85082606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBqdCc0U
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8665653f0b6so1579709a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075884; x=1798680684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=dBqdCc0Uc53K8qNZCTWabi9UDCm3EHC4Ih9TGpb+U5YtqwpxYYjEkt215VGQWeWB9m
         dKtadaIgKUCSIL8thr0DP2F2iYUqndNHTfN5aNZ4RxkIW8K438m+csW2GnIrBCqjtWRp
         m50Ofi7GOpEAiAwC9P2Fsikm5DJH90dN93F8Ue4PUWmfoIQTUSQ8IyDMnMBe4nyf6f1S
         FMOvItRARfYamgBnAW0We/6r0MO5Q4glp8zwDHTb2Yjy3rjB9vqLSoqiH9zvJeW74gDW
         9YNsNt+fM7O3NgoSDG1sVVlJA0AUW4i2aVCNmVmY/ku9yK71JYrSsOs77MKOSvouIRy+
         KLXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075884; x=1798680684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=zD91soP9OdcKQ9E8Mo2X+0aRtFPFY8aAUi6yvdnONtXOLnOEq2Bm0LpSnW2+z3oofq
         eKY4n9v52uRNL0UNTXPUOWKF4UiyNareSwqNw5UB7YLsadA+oaHk4xq8sjiDlOyzx709
         saNwK45Qm3H8ZUVeTsGf/1n4zs5Poa6q6bPGwqBAFVMmeVAZVzo0aO8fBBTrSmreJ/3x
         u5Nv5bOF3GLmoTtiZsB+hg90lgefazRPU8EI+bBRalEiYnSyQUO097ifo8nIbn+IdXDx
         GIns5UMCvD/DjqRJzLyC9jfvjT0L/R0O5ZjzNhu/jQIu4UDQqHlTpSuIbGEVBGU750w4
         FwCw==
X-Forwarded-Encrypted: i=1; AL+hErGk6Nh0DaMuTuygKWNkYB5maGgr8oqsVSuXn75r5A+0bIf8UyYacZjtqB3LTm6mzazffIRFA1J4utKDtMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6JZkK5qOf2a6By15Nz7N91Y1E0vfKo6a67EMjmkWNpXU71mib
	fuqKC8lyVA/g4rynA038RTt4nbI7bZGHzAc48CNuIAreyOH6zfr56ImA
X-Gm-Gg: AZFdTZePJ6wHTLpEwKwzoP7dpm8Sy6P6xVbdxmTY9BVra1k6mFv8TqaJZbwlk3IFPcc
	DIoeQaIjGgYyzT5VTHDB+q1f9HcBQos8rOI8HJfe1bM3rftJr31iLSpvPGIYuuElIUFcoKrOC/w
	73mbVRdcAsDZmDtsxFfVpWg7eGds7z8kukramdIRcPCCYU2kypPIx1KDaq1yd0Y1KMLHax0JyMH
	RhkbgSnd0uWMdTBk+NGHICOeItpf3dN6yUE8ALN7ef7ySS+oNQNXTSHkLYtj7wFJ6tZmLHQOrUh
	e8ZnTF341uLp03iLF/vu7cdESrIY5BrXvFynocWVnlmewBnB3q4k7A+RGR6mAhZ8gDhmSpABWVV
	/mfwxgji4Hy3ie8i9rUZFQUgRdyT0Ldf9rmd60fdlYGLVqthlFaOrfZXYBMipDl4ghWDAz+hEyf
	4fDKjf5p44Ny5d6UkGVt6uhrGm0ig1OC4YNUI9yYQ5DB34odnw8GhsrkVa/GC5oWrwfxL2QExGk
	aptft8BWQhd5ldZxME1GYXBwWLhhxZ+LrSEbvsXm3vl7zuOYKlXfikPCzNsVTLR47M0ZiLoVeZ5
	bAtw1s16U0m8pG3te8pLpnxVDgh1nJoAJNqRp1Sl1F0MR3lRGr68rRvrEReq5vlA7cKbohptPtv
	A9o3p+fjvQAFwpb6RIF5ztlDvMxqgmQqHMfMt3vUIgdIY8iS1PHz1AOlPCLQVSgR2poJcbHksah
	Vy0lxgwqV+ExHJg1qnE+KK0414cQJAGTWirg==
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr6925871a34.4.1798075884536;
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:21 +0000
Message-ID: <20261224013057.3518964-19-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

The error path of orion_timer_init() disables the clock but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_unprepare() on error path")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-orion.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-orion.c b/drivers/clocksource/timer-orion.c
index 61f1e27fc41e..c66968d8f145 100644
--- a/drivers/clocksource/timer-orion.c
+++ b/drivers/clocksource/timer-orion.c
@@ -133,7 +133,7 @@ static int __init orion_timer_init(struct device_node *np)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Failed to prepare clock\n");
-		return ret;
+		goto out_put_clk;
 	}
 
 	/* we are only interested in timer1 irq */
@@ -184,6 +184,8 @@ static int __init orion_timer_init(struct device_node *np)
 
 out_unprep_clk:
 	clk_disable_unprepare(clk);
+out_put_clk:
+	clk_put(clk);
 	return ret;
 }
 TIMER_OF_DECLARE(orion_timer, "marvell,orion-timer", orion_timer_init);
-- 
2.56.1

