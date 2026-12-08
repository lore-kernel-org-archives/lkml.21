Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690272;
	b=1wvTxuTHd8EvDMXKeOWPwrB0Sr3UcwOU/L+z0I7WgTNC3TfGRchrvvzO3bIk5vB6wJfK
	 eRZ4kDTyYJF+S6/YPjaFdpPBS0q8dxSjSv73wL7OvZEhd1PN0YId/H6slkoPN9XcBPC4e
	 ZLTuBvrVnAIVYpXEEo85xNU5CU1ALhzvl3Qpfqc4myT/dseCf4P0JRJe9hkO5UZ1wSo8n
	 tGpLo2EHE+Oev5i/mkdjBKwAWYnxwcO8NLnfjv0ij+l04CqZKYfuoek/VmYuAagRUdSck
	 jGcFRa1TaCbtm84dKKSG9qnvWhPJzBOOjGwReyWPsuo6ChNL+oK4cNbdD5q/w5jXucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Sfazze4bewQeHa9PHjjLEkpdzx1UGDVZ+BYQqfm9Rw=;
	b=X7Emh8IkCkEgzf3jZcBpy8c4eUxHi0YWrvora9dvgvVrFYB4gLndQ0R1Ou1NSItbXI6G
	 skO745C+1BoK8BjjOBXllOEGSY/A5f3M3PENw6RAVwt8yJS7sMmm5450AKteV0CD9U6zD
	 7uM8vmvoLjK/sJJGTHF1ZL1DSab8HBI57YYz6b6zCtIt6PfPh3wdd0Xdo8KmAAjpRFz4L
	 fryhhkWMXapeXeEyLYGq2zxY1dfMXwg8GoiiR32vBAg3hFN/GOiiDCcdlPZPQx4g6wDw3
	 w6QN5j+tueJ9jXVxcSpMhffAmHf+YacFrtE3Ah1ujpbRM9N02fLrGlNdaTB2MSXoaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSBddSYU;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D97606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSBddSYU
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2412402a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690271; x=1797295071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Sfazze4bewQeHa9PHjjLEkpdzx1UGDVZ+BYQqfm9Rw=;
        b=QSBddSYU//oQNKWbXVoiI498fc7j9l9u9Mx2y0BjiW8MhQvTeOT2lOo9mzx9raGuyd
         Av0LTzBHXxlelLxBmW3u7cGiFgLKtSJe6r+P9aodA6jxMXsc8fYuU79DAaAVeapu6e5A
         M1WU1nrgV1lHA1H3svhR917olpdEXvqwoJXIYAKgnvUXBGe86hYHayGCtMM5MjZ4q12O
         aqmr2kHmLvhA7FgOnyLrKNu10zLku/8lP43wTHY9s7dD0r+tn/6uC5DDqs58HVlvYi5z
         RoznvrlShsJQGNOtuCTwbXiEor7fkDy6F4DPTL+NQPAUCbv+2IyFY298y3ueiLAxtafI
         OATA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690271; x=1797295071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Sfazze4bewQeHa9PHjjLEkpdzx1UGDVZ+BYQqfm9Rw=;
        b=lkgUzLYW1W0hiZHpGKxGYX55snxCCePcX2+5ILXs/iqiWsm1QkbXdynrjWTj5YFI7c
         hyDOn9r6BkuOr+mhiC9n3FjBIEkO7sr3dNjPKNq8Jcw+tgFAyIBj/xMDL9VHllY5TRyn
         M65UEvCsDWAUdDzoYwC1eanlrn/dMdXiTHEycOqPl8+XtGRNZ1KvfBsurqOgkFK05NMt
         hXdxy9fe/EblTRAp5KtjxrFCRJhSZ/ymc51UGAxYPKo1cxxn9ZUc82syZVZRZX9fzJQq
         A8QO7Vgpz0lYvexXbxzUnoG9BoL2/NOgSdXTiAh2fdEtJLzUa3OwcZZGkuaD2EF0n8NH
         8u1Q==
X-Forwarded-Encrypted: i=1; AL+hErHiodC9zpViofxG5eLN4Ss7DO4Pf+wDt/iXB2HdIuI82GCD9JI9Sm3S7DWOQ1nY4ugj9QaCjSV1r2S9jA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz3gzfpD3Tev43KhUyH9Z6cwWAqkoUUQ8AEWzUErS7Y5oW/bCk
	arjFfh+QAzYE3eJv2XaZ9LxzMUiAu3GYxpK72UVMexVtSwQbHaDlTUBU
X-Gm-Gg: AZFdTZeQGQCAAg/0VPWTSebYXtNYRD6e9hCoFt+GaTZ3cxSJOFzSnp0qIcd7RWusLvM
	8KqblUYDVApmssd85sGuKFu+INFC/EUI7yPa2LTveDAP/feFhFoQfntviA1nYf1wGQ9rVcc1j93
	KsaTQ127jhgxsgbQ627q9c+aFZvsRjkl2lzbiB1/hq/IjumupHCHa6nD7VZji6oHf/zRPq9qULn
	hjAalueOaXNpmfJ1wrLcFcPbeRRb1OfcB18b5WEt/Yrso3Q1EBsWcdjJtTQLlw83WKauMh1D0/x
	Qr94kqaMEC/UWg+KuCgpenzUiIk6YOe4B+YbKv3zwbTEqCkqADWasUaNEVw8nFpra58GZLDm516
	0pQb0bKQwU6TO/8G/PtjHjjUzhUwqjX6RQMGDUsyLb3jx90R5b01i7T3bv9ycx2BYGjGS/DpPlA
	dMTBNzqkKKgLqvRpCli8yj6l0VW5PGmwB2ut+OOyFNCF1iBc3t49brmOeP19SB7vc6cNaOKd2ke
	nMaEwuQ3lqRIeQBpFo+T1VzBcoadZ89QrhQyrpqFX33AE1e7wY7YqCArQucYon8y2ujlH9Gy+et
	UomnLMgAbxYzjGvgR8Wx9GHsmlXIM/wMTcJOAU8Gv6iTLFAJlhdpG0AKFLxvRCNkckutkA==
X-Received: by 2002:a17:90b:2f0d:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b5e0653882mr10867229a91.13.1796690271521;
        Mon, 07 Dec 2026 16:37:51 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e402ca3679sm66583b3a.30.2026.12.07.16.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:51 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: qcom_spmi: Initialise OCP work before requesting its IRQ
Date: Tue,  8 Dec 2026 08:37:12 +0800
Message-ID: <20261208003712.568282-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The OCP interrupt handler queues ocp_work, but the IRQ is requested
before the work is initialised. An interrupt in between queues an
uninitialised work. On detach it is the other way round: devres
releases in reverse order, so the work is cancelled while the IRQ is
still live, and a late interrupt can queue the work again to run after
vreg has been freed.

Initialise the work before requesting the IRQ.

Fixes: e92a4047419c ("regulator: Add QCOM SPMI regulator driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Found while proposing a devm-helpers change; Hans de Goede pointed out
that setting up the source before the work is a driver bug and asked
for the drivers to be fixed [1].

Tested: built with allmodconfig W=1 for x86_64 and ARM, no new
warnings. Not tested on hardware; I do not have a board with this PMIC.

[1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/regulator/qcom_spmi-regulator.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
index 5624a93f0..1bc40f3f2 100644
--- a/drivers/regulator/qcom_spmi-regulator.c
+++ b/drivers/regulator/qcom_spmi-regulator.c
@@ -2006,6 +2006,11 @@ static int spmi_regulator_of_parse(struct device_node *node,
 		vreg->ocp_irq = 0;
 
 	if (vreg->ocp_irq) {
+		ret = devm_delayed_work_autocancel(dev, &vreg->ocp_work,
+						   spmi_regulator_vs_ocp_work);
+		if (ret)
+			return ret;
+
 		ret = devm_request_irq(dev, vreg->ocp_irq,
 			spmi_regulator_vs_ocp_isr, IRQF_TRIGGER_RISING, "ocp",
 			vreg);
@@ -2014,11 +2019,6 @@ static int spmi_regulator_of_parse(struct device_node *node,
 				vreg->ocp_irq, ret);
 			return ret;
 		}
-
-		ret = devm_delayed_work_autocancel(dev, &vreg->ocp_work,
-						   spmi_regulator_vs_ocp_work);
-		if (ret)
-			return ret;
 	}
 
 	return 0;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

