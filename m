Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778990;
	b=Vw11PV8vPSYjqWlgam/W5NowBVQt2YUIso1yr1YYw5t5D0zZXd1FCm6Hch5pa3JMrr+9
	 0ktwOMjE+nTfeFWaOy9sDpREKxfZuI92SMVuuKl3XB50K78boV5LxleSEneFj1OXG3IT1
	 Wum+yj1i9Vno0+LthHvWlfhJs8UVgbo5T58xM8WuNSQWOzN9edrzWLLUHGnwystiNBgVK
	 gp7LDapxxQEa0VgpUw+SSgzVoyrYUBgvyxm1AW1GAbYABRd+GyR/JkTWPXt/yCgvcES+0
	 2+IqK+uAEfc6c77ntsdsfaYc1Oov+RKrNJcJw92gAqPx28UGZEFf1LEJ95mjVakSUdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
	b=4tCezI5+od99Zi+dOdFNpqg0jby2CUPl4tyaBAxd50WSyYwTOOaYZewtML5CS7XOb2ku
	 u1G5rxwKx/Q/zP0j4Iti1+GUIMbO628kQliaLFLI/9w17GF4HjJLdak3s0L2uzYLG9F5D
	 FaLvOD75AJs9SCDstcvFeQY0Yb+w+JpymwYxzuGSVPvmDdviL9QGZcg8iVQNMS+JhuJF1
	 h4RxbHKxVrzLzfEP1NMLVfgFD6M2SMm44fAnAU5iIPuSOfmJvnNUvlxBkKoEHTeLH05Nx
	 GH5Teef4GCElchaKP6lGx9T+Eg4SWG/PhMh6EWFIWd2be+prPpMaCbdKUn3WqCgylYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2oqdwJC;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7AD606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2oqdwJC
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a36a4e133eso326683241.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778989; x=1798383789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
        b=T2oqdwJCIAXQq+Z2qRqJybfVrhjsHLucSC7XuRNpsSKWDESeYIiZJ9kKBPHDxC0G5g
         No2WRNT94hMasaJnoR95vEyZ7FSwUzQaoNvQANe82swhTG+y1BDcFCclng8peDEP1QF1
         Bcc1QutRmZYE5A87YVrWJ6NgRs3Y3+bXtpmNBgFuj5nw7Nswbw9HGnpOVJpT7UhaVtT5
         DOP04D9mxCvJlnO+F4SIaLpoEOemU2dCqFnVRtrM4/NW5AY5W3DnQzTSGOhScuizXN/9
         W1dbNVt/kS6wPgFtGLaL6oZujo68H4JCxL7cTB47tyvXZVFC5+fhc8Oo30abqgQm+nDo
         OIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778989; x=1798383789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
        b=W/GNWwuWBLQ0Z1e7z7C/hadPf5K7IpMDtN9laJVYFjDziugwpOVgNvm2xgii5oG+VO
         3XxC4aEJXf5lMY1ub23FmVxxbpfkRwTe6HS7b0Nv1pJsz/KViSDxk4FacUlr5/VSL8FZ
         C8UegyavU3qc7476h52s8ptLUNuzcaWJ0+NFKhNNL8YPuTv2lsoV4eEcjvCMXKaGqV5M
         cIJZGKGTqN3Ehv3+S0XKuprKkndmZp+NI5Nym5zwVCZ1S1NGUx4WBmJx1MesvY3C1mtN
         FEG7qZyofJVJ4uUThlNQRUUYpJ93O9gKBKmhPWPPXz3XmO4MzSqXF6QnFmdF5jTm5zag
         aj7w==
X-Forwarded-Encrypted: i=1; AL+hErFnmH0S11cAA2e0X5xAJHP81wauKmePkbDQkThxa2kHbHceaY3NLYMGcF0K+UNfC0DHvr2X1OELNM6hG+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH63PqF2/hN/7rQQOhUxXMhu9NMKEli5qoLbIb/OjrmxjcOgkJZ
	WOoVNgg9Wn2HTJczXMw2FXsZdP12KmXLVr3bYfIFynNPwPncRTI29PAWSj34YLOAXhI=
X-Gm-Gg: AZFdTZdnnsPHNBYZ3cYEdQk2IN6ah8+Xgg1fQmHZmd95WFiBMAGtUSkHg1TEUecc4Ml
	kHdjB4/mcfTd8zsSLzu13SbcMXL96G+FbsHVJm2gqchC2fgV0KUGKmea32waWWgE3zn2r/gYP68
	9E3ZerovvkHQVyg2cqYU+S6t3xotSME99mHE5KQ6iBOgEDh6t0q+KKcbVItk4DKDG/Q/CXpl2Ox
	DSVzZOKYeXyHZGUI4igE92C26wSxv3x/pFg+saYjSu5z+YZQZvcCCTk2HWpIKapQeCFHm7s2k+F
	Fk5BjhJrFOTXOtiN6ECyEmPAsoSyoy8sCYe4MIH2sWf8mC2KDklIxfy3dH18MKMjtr0EIJk75YX
	+mgTix5UOjZgjtJNBjItyH4GI8f84NmAlGTVExIhiqsd64gFPz7LUbybrmR2TKdnYVInWUBpT+q
	uBjbInNTOReRz3Hm/IGwX2sWIAMQfpwYXjyqYv2o77Dx3kMzMPcovSTBhckDqJFDtdLVdpRH6uA
	GDcfLm59tKrcMhSu1Ao3V1axMt4llemt0ZS8TT7R3vBntze35go7DjAfCTIQ783oxgEpspzTgwc
	Clktiw2vl4PPILmwsth4Gi5XMoZKX1k2LAD9pYyTcR9FIt3XYQDPjWGhNf+4gQbsjxOObt+gLsH
	7pEZ2ne+lUce2R1kgGG97gbeOrw8mTG5q6H0NsRe8KMWgLwNiMhKQvBMhbMJ/7qVgnlXVF4JLPT
	8iqITD+m3FxZvvUfc+BwPk3p6eGtuO2Pe2maNX7VA16fg=
X-Received: by 2002:a05:6122:f1b:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f1d8975a75mr1403212e0c.14.1797778988998;
        Sun, 20 Dec 2026 07:03:08 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:08 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 2/6] ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
Date: Sun, 20 Dec 2026 15:01:06 +0000
Message-ID: <20261220150110.17055-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx5_pm_common_init(), if any of the ioremap() calls for ccm_base,
cortex_base, or gpc_base fails, WARN_ON() only logs a warning and
execution continues into mx5_cpu_lp_set(), which immediately dereferences
all three pointers via imx_readl(). In addition, arm_pm_idle was already
assigned and gpc_dvfs_clk was left enabled.

Return -ENOMEM if any mapping fails after unmapping any successful
mappings and disabling/putting gpc_dvfs_clk, and defer assigning
arm_pm_idle until after the mappings succeed. Also call clk_put() if
clk_prepare_enable() fails.

Fixes: 36b66c3fc20a ("ARM: imx5: use dynamic mapping for Cortex and GPC block")
Fixes: 565fa91f2365 ("ARM: imx: clean and consolidate imx5 suspend and idle code")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tags.

 arch/arm/mach-imx/pm-imx5.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm/mach-imx/pm-imx5.c b/arch/arm/mach-imx/pm-imx5.c
index 6f0de45b7..8f4dd82b9 100644
--- a/arch/arm/mach-imx/pm-imx5.c
+++ b/arch/arm/mach-imx/pm-imx5.c
@@ -381,15 +381,27 @@ static int __init imx5_pm_common_init(const struct imx5_pm_data *data)
 		return PTR_ERR(gpc_dvfs_clk);
 
 	ret = clk_prepare_enable(gpc_dvfs_clk);
-	if (ret)
+	if (ret) {
+		clk_put(gpc_dvfs_clk);
 		return ret;
-
-	arm_pm_idle = imx5_pm_idle;
+	}
 
 	ccm_base = ioremap(data->ccm_addr, SZ_16K);
 	cortex_base = ioremap(data->cortex_addr, SZ_16K);
 	gpc_base = ioremap(data->gpc_addr, SZ_16K);
-	WARN_ON(!ccm_base || !cortex_base || !gpc_base);
+	if (WARN_ON(!ccm_base || !cortex_base || !gpc_base)) {
+		iounmap(gpc_base);
+		iounmap(cortex_base);
+		iounmap(ccm_base);
+		gpc_base = NULL;
+		cortex_base = NULL;
+		ccm_base = NULL;
+		clk_disable_unprepare(gpc_dvfs_clk);
+		clk_put(gpc_dvfs_clk);
+		return -ENOMEM;
+	}
+
+	arm_pm_idle = imx5_pm_idle;
 
 	/* Set the registers to the default cpu idle state. */
 	mx5_cpu_lp_set(IMX5_DEFAULT_CPU_IDLE_STATE);
-- 
2.43.0
