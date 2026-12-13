Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123621;
	b=fbPdOeOP4W+Lb9YqilNP8ui/becvPsHUwjgSvqalISzZBCA6AfeWaZ55rIivU6blcg5b
	 X+aPCrmrt1wZ/qSIoedYpPmWNrZ4YfIMaIRKJRpP9CPZqdqaLhb73VDQlG9b+u5Cj/SdP
	 uQ3nmtYQaZZqFPlp93b3cZqIsUWuS5URNaLV471AOcY24bPqu8FE6V71IB2cSXITSYuFO
	 6OEZVlRUdZnlWmJrDHNV9Eu77hDflVuqJEBK/Xn09gDcbdwnHVAndsHrAdwTGNkJy5AyX
	 0gQrR/dFj1tv7SgUifyuMpEn0Lz/Kv1An4URPusGsRgJ1yPRfWK9TNwEu5/ojyragJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uH5HiBeZo2SKR+rQ4UFnt5loJLVraLYvDH4TdcGE6cY=;
	b=RUlM8ZT0RcMFa2ZJbXUPusS0clO1jcKqTxj+1D6M6dmZ0shhla/Bd1myW68iui5fha0M
	 bUuvh5QP1CZNKg79S5YdYSqDs713ifCfKA+hOB6JRmlCgGF3TrJ+PorU4/9E/A/h1DHQA
	 t7smSkGE6Cwe4DxJGbg7Koqw1jlxrleLfPpFCZGlMGxUh2AhDk/XXt2JxaW9Z3+lNmY2W
	 j4PZF1BMpBcW39bzUVJrIgC3BVCjBa1I+eAlHCv9wR/NSgww718LRfjpNvkfSd+MclieD
	 WuPxy+JZX+tJAFWeJv75AtJadLf4xLii02c64tARSiFRb40JS0OHoPsZWkSjbax/n2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yGkarUd;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D422606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D422606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yGkarUd
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1621609eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123620; x=1797728420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH5HiBeZo2SKR+rQ4UFnt5loJLVraLYvDH4TdcGE6cY=;
        b=0yGkarUdxBsu6cK6/iskh/Kp0Kw1zR/DBagpu35jfcThQ/nRDGA4xF1fVa5dlGi5Iq
         v9DAEtKX+pHw/MSN+uF0jyylJCtMlgs8ke+nZky1b/6DUE2YKg2zva4/oeQtpEqo9Gt/
         Nrl/D59zhw8MHcy9ahpAPNhNUDBHOUgYMxVmi7XWe9cGh7dexTkZu5tuNQKYJ2RCmB/a
         MldOGLB6Yd+5NxRRGxyAaKnkDx73RrcXBP+tW+x2h1/YXmjZR6+PvXmeBSlJJ6fxvNlr
         8MJh1+5RhHH7riaF6ez2WI1NelwTre7prBaAPQ/XZjjXjDqWq75grfUgDSvkjayyxYWs
         8Ajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123620; x=1797728420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH5HiBeZo2SKR+rQ4UFnt5loJLVraLYvDH4TdcGE6cY=;
        b=WPcjiKfkJ5DbyywmkbYQAaT7Gpdj7g98pWuryZ/VhgNiJ8m2/qHUMIlWBXVo+Sn/eI
         pTHSpckWd3exTdx7sSnR+vvPEq61juCGlVPf8uroSESxLTMOtMeuEv/rdFfx8anI6ur1
         ebxZoyJsSguQi64vZPbP0fzU1feYxj/VamjlEpGRHxIkZ7LJY4yqmxsnXw1n7F+q2Zrf
         zNsOr4NU4uMKanQblEeJ4elPdmA3ozAJ47Pdh7zm2y7Ue9Hx/Yi82lu8i8EXwbmMvWZf
         ra8oHdyx90xjbBQK6rmG/XQQKw0ojAPE3vQ/z6xNM8l2TaKVPdoCrjI0fZx1eKX7G1jN
         BpbA==
X-Forwarded-Encrypted: i=1; AL+hErHpyDAqc8fbcc/TIlKI2GW9S3wQx7ycIgJjnU3fLpp/E7PkVSiIL+5B5+JmfPlBVF/ZHATQVviUj5BYMXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hSxFTPxlKBpaefKS8Y5BNHttKWw687FX4YdmJ3IQFVruWUI2G
	ExoDZkGfaKUbqLarQa1f20ugASPF+vOnskxUhHZWOWHyr+K7m8804/v8EWpKnQ==
X-Gm-Gg: AZFdTZfaM5SuoHQprG+zcSBjkk0u1vc/5q0dpmEPlBEkqAM7HnyopiRwRB+tvIflZ2z
	kMp3hyh78z3h5ybilKIT1I93gNfrrYxCVa0yjCRNQ5VsbZSH4fXhAFj0Z8k7l3Cj5R8Hf8+TmA2
	c5AyzcV/pOr1/TmJ7Jy2y4/nNbD1aTZbumc1WO2LKx8iIYJ4WTcjSDGOnaeiO1Mb0jVsSc1CbUi
	Lbr9E41VEOagBTjrx2T49r4pp4cnGgw4o1pgvphAtjrf04u8VpOcETWfXwzTcCstJr4AbuywtjO
	l1SrvY7+cfmVKYqJy/lbHpAmfxPFrfYuLrX8A5jrkh22scGkvO+CeBnx4jJNMIPlJ9tHKvu/66g
	g2aSY6sVMDOa1B02GbtUWOohcuepAXAIFMgYyYV1ecIzRtM+gq2wawiEB7MnqhfXZdrPfTQyz0h
	+jDhu/z3G3mDp9Z4LVtRzZFET53MehqfzSUgAOHTLaawDlfzBLnCF0JM3m/T/dx0p38zrXkgxT9
	noepkUTcL45L0tyQwSW5qrUbXXR3ZMrJi8WYs9DQdPYSBs2o5/sd8yhqI7PI7hpZ8oPu1tAgWQ/
	TuXUrImqdcUsv2kC5Z6vhgn60BrvOaQo1PJrrQwRiRVwHYIAh8yGZMX3eXS5IpvIq2YRGUln56N
	IgaHeScaq7POc5/ejOSLES5ytyMecQG/xvlu7So6oXh3yR78Wv0I1vgQUb/yzdJ3jvHg=
X-Received: by 2002:a05:6820:1396:b0:71a:f794:49c2 with SMTP id 006d021491bc7-71c5fbb4fe7mr2719120eaf.55.1797123620263;
        Sat, 12 Dec 2026 17:00:20 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm2393871a34.4.2026.12.12.17.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:00:19 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] clocksource/drivers/cadence-ttc: Unregister clk notifier on request_irq() failure
Date: Sun, 13 Dec 2026 00:59:25 +0000
Message-ID: <20261213010008.1256808-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213010008.1256808-4-oss.patchbox@gmail.com>
References: <20261213010008.1256808-4-oss.patchbox@gmail.com>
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

ttc_setup_clockevent() registers a clock rate change notifier that is
embedded in ttcce, but frees ttcce without unregistering it when
request_irq() fails. The freed notifier block stays on the clock's
notifier chain, and the next rate change of that clock calls into freed
memory.

Unregister the notifier on that error path.

Fixes: c5263bb8b794 ("arm: zynq: Move timer to clocksource interface")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..7353b8372619 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -465,13 +465,15 @@ static int __init ttc_setup_clockevent(struct clk *clk,
 	err = request_irq(irq, ttc_clock_event_interrupt,
 			  IRQF_TIMER, ttcce->ce.name, ttcce);
 	if (err)
-		goto out_clk_unprepare;
+		goto out_notifier_unregister;
 
 	clockevents_config_and_register(&ttcce->ce,
 			ttcce->ttc.freq / PRESCALE, 1, 0xfffe);
 
 	return 0;
 
+out_notifier_unregister:
+	clk_notifier_unregister(ttcce->ttc.clk, &ttcce->ttc.clk_rate_change_nb);
 out_clk_unprepare:
 	clk_disable_unprepare(ttcce->ttc.clk);
 out_kfree:
-- 
2.56.1

