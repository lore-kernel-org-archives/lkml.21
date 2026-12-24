Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125466;
	b=SB5dbZp+LsDPYmfuj9SkE8DLGgx1pyPmA3C3d4QYSDPTR4BItaKrjRJeyjnT0zQkQqYR
	 6RW4y/fVUpMn4QMeY8dCUZWeLWZTGHyjcn8Zvfza1ICEF8edIPh1VxJNu4O0YBCmLfLHi
	 SQA5xTL4OaEHMJPQC7hjHb9hfwOaHB3huF4zGNI1Wp8IA0j5yI5hJcCbhMDtxxjrmPIe/
	 4wrN7aynDOkkCX1yjIyTPutaT8EVZo7sQG9sGuhxqfMFXzcoS0hheIUAum8CH5UBnoI0f
	 /XccdIXjWl4nqoT0YUxDONBEZiTbLsYq6CRNQ1EMgAxpWyLRa6wbecb8yeb3/S+D0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dpfz145/Qbhqy4ypaWuJSSRpElsZbXqnVcAPhhNj3rA=;
	b=R9vgOnXdGydayT8QrGR3Ugnjh/RNECgjREsrHb9PKqGLhNUDQW7bV59Z+7HhVnwp0l41
	 79V4fT/bm9WSQvtkadWrcctslZEJDMvMR4W0VKQ6qM5I1WOt7a2o55ysldR1E/+SZ2Hoy
	 qNzqNmoQzSZSEanXSN+fSxWM9R9YLjTVXIAXbdSoGW/9arOZeC7xdHZpHO7atzdlj3xhJ
	 qnXccjObV20TElMNJ905VvQfTrL6i5moMjaBPLfy8qAedqvQ4c6npSJHljQneb4zNwpfg
	 NWp3fiMa2bs4uw3Rtiyi3kWZklrLktfgMq4aTPMFtpLkBQF8EaeDUf0AEmdfJoxKKEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORpSNIEp;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C5D606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C5D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORpSNIEp
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso1298355a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125466; x=1798730266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpfz145/Qbhqy4ypaWuJSSRpElsZbXqnVcAPhhNj3rA=;
        b=ORpSNIEpMvD7vl18u3B7YLgIoUXgPR5dvM5CzFhMifgxFztA+osC/EgiRFj6Q5Vf0y
         gjeTD62PHwYpUxgwi+ancl033hFTMmPuxVyFTS2cwzrZTxuxqJBZ4jQqyXdwZrSXnKXm
         Yb4XAy9FNYkUXoehsqGjBy9+briad/9xf3mEPipJ5t4G5j2P6qRuyLJGz6it27OjLjAv
         jX/zi+ykS52iZ8OkwBdRNOJAPTmIpYy9RWYGR2VWAQpPcrQwEdHNXBJUHtmAkhA7dBaE
         QF6+0YR+f/mRoApHv49BYEWyyiLVPCKYDYEGUlQl/PcS2B8JKvAGtkzo3FBerxyI9f81
         LMRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125466; x=1798730266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpfz145/Qbhqy4ypaWuJSSRpElsZbXqnVcAPhhNj3rA=;
        b=CQkXjGYUBTXFFyzQzK/TxA+YJIMlpjuudVEILsayVqgDqR4PYUgO8WTgCe3aNd+Y1E
         7PWjQ9T4RKcWy5EB+8NfWncIAYfECrg4Ii6OrO4Qdu/Q3kHd7ccNrQR71EogIPwoZEg9
         nXA5J4rVW3gPfHESvgQ52J9k4JNCYV296eZI18Gk60Eb/JwByjgzoXI1tA3BsVjKuS9x
         JxDIMOZLy3p1SVDSFp7ayviMAGbOhpnwDHantAfPrGxCzgYPzlufJZBUBnx7wjaclktR
         Qj3zKDuj1bwjhxgJxpQL8kDR5IrptFK6n1ko3kTLHB3eB3DsLw24f2Zfa4Q6FYYaHJ9r
         cmzQ==
X-Forwarded-Encrypted: i=1; AL+hErErYTJZe5z4t7rxPFI58TLOr1bkkMe01lKisf4OCz0BQvOGYhgndGcBXNfDyZdQ8oy8oGsV96g3N7YblpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUgixM2o8ZTOjoen847vWEgLSzzoBTzmfqRtsTg1ntByLUScrv
	G0FIrPopbmqQ8AWOXtiAHzfRrVcTKahFsSdUsgnHbCTAyO27Yv0hLMwY
X-Gm-Gg: AZFdTZd26ybqB+6+27qLe/+jbE0MCJIw+jPyKyf7yua2EwXpe1vEBUEt0v4bp9NJ82h
	wKaYNYWdDvA5O13YRCfqI3L46OK9FWEE3251U0IlfFZU+kcjFf61kXEfRycluER/1Yqf8FpWl1p
	4u28nQb/kE+zYwpE3A24HP+k+SvqhSLVCd4oFRar2V7wyu79dlhvnRt3gai/DGcIxJEESO9PoLD
	mXjejibhIyrK1fviTmcaIyiLoSX4vd2wkrFAnkwum2XRyqWEPw7ZLSJUY3ymQDKDy+7r0oa77uF
	wxOeZO8rnrYnI2OJF0QzIiY6fkEhOdUBH84mx83nhDAmMa3ru3v+vHU0C8z/8bDqok79pWeRjp0
	QrmBLYjwcrBW37edgUc8WxJPdwqTo1i3ToiMUeeoGFKHszl3sp8CWLDsBGn/W/qIBxX6QD6GKze
	jMyLsyExOL+jmWQOFnooqwA0/PHJo8pRXbhJmcrOMXh+bfLGQJgjxzLQsU47ZShhx+/a0X15+Vn
	J6izqbfM2aPW6Y7Hfg13Yt6/uh/yCrj5YXjYgFv8A64t8fkaSIOJs2IQ6qIzUpb8CfOa2+z35uG
	eexyyj05E7NGAndUOqIS3lK7+D2X3mjJqghIISPds75PafM1KZuSUiXs+FeXsfh5IaZxB9iQUb/
	RCY46FbCVG6F9DVMUAC9kVsjunrI+B/LUk+GhE8qsA5IKcM3a
X-Received: by 2002:a17:90b:4b85:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3bbbb7bcb26mr7209403a91.52.1798125465657;
        Thu, 24 Dec 2026 07:17:45 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm26350179a91.10.2026.12.24.07.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:17:45 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Paul Cercueil <paul@crapouillou.net>,
	Zhou Yanjie <zhouyanjie@wanyeetech.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH] clocksource/drivers/ingenic-sysost: Check of_irq_get() for errors
Date: Thu, 24 Dec 2026 20:46:50 +0530
Message-ID: <20261224151737.33927-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

of_irq_get() function returns 0 or a negative error code on failure. 
The result is kept in an unsigned int and only checked for 0, so on a negative
error the driver calls request_irq() with a bogus irq number and the
real error is lost.

Hence, to fix this, we make timer_virq signed and handle both cases.

Fixes: 5ecafc120bbe ("clocksource/drivers/ingenic: Add support for the Ingenic X1000 OST.")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/clocksource/ingenic-sysost.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/ingenic-sysost.c b/drivers/clocksource/ingenic-sysost.c
index 026615bbe..24f5e5755 100644
--- a/drivers/clocksource/ingenic-sysost.c
+++ b/drivers/clocksource/ingenic-sysost.c
@@ -318,9 +318,9 @@ static struct clk * __init ingenic_ost_get_clock(struct device_node *np, int id)
 static int __init ingenic_ost_percpu_timer_init(struct device_node *np,
 					 struct ingenic_ost *ost)
 {
-	unsigned int timer_virq, channel = OST_CLK_PERCPU_TIMER;
+	unsigned int channel = OST_CLK_PERCPU_TIMER;
 	unsigned long rate;
-	int err;
+	int timer_virq, err;
 
 	ost->percpu_timer_clk = ingenic_ost_get_clock(np, channel);
 	if (IS_ERR(ost->percpu_timer_clk))
@@ -337,8 +337,8 @@ static int __init ingenic_ost_percpu_timer_init(struct device_node *np,
 	}
 
 	timer_virq = of_irq_get(np, 0);
-	if (!timer_virq) {
-		err = -EINVAL;
+	if (timer_virq <= 0) {
+		err = timer_virq ?: -EINVAL;
 		goto err_clk_disable;
 	}
 

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.46.0

