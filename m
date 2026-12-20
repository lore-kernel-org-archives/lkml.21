Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763611;
	b=tyylrIQj24e126PxyDdV23Xv2OHby+NKnZntN14KiXPM350GwQ1Iz+18UYmObILT0Qn8
	 vhVSSdaaESWcYpvjlV8MS2aQE/vknGi7eWdf8tpEn/8B9mbAstV3HGyyA9EdBVCbZYncX
	 hbR2H72OcbEmqVzxG0rxG2Axp5B0F9c0AatR3C1jgx+HmzhaEtrVdgPGySPVvm14H32AK
	 ERKxMmfLWyMVGGMQoN8l5LSPPKQmZf/brWRgVe7YJMbr4CZu0D+Fsxk9OkD2o5euUISEg
	 udyDwI12C0+H5ue/odPMR4Thcny7LtpM+2MrSzRfIxpuCdtaYNx6keo9Z0j/50/33cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
	b=v0tKNiUmBZrJoTlH8YAmagy20PeU8cYO9xxR4lNrAoRwP0HwoNhWIiRvHc5ii8r8p+XF
	 wi3ttt4I5UT396hI6rhLRkbMe/WdUneINmM07TvCrYRkzkvPFKnueiFTPlyyamg0yzzWG
	 rqimH1Qmpx6KPHEljnVD1uf4LD6JGuEwvl2MzFSH5j6xaLPRgoWPsJAPMfaEvYZV9DSSu
	 f4HyFs07/A7we+OEfLaAYtpolSeU0JQ4RjV0qDFsM2jh5fTpisaV1sT+R+uc3SUQdVkZw
	 umcnLTLsOtP69e51Z/Rbiq70ryXr5fgRzY6gInOIpwhV41N0qazo2BINl/iry84uGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yyqgaGmO;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47E2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yyqgaGmO
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2398499b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797763609; x=1798368409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
        b=yyqgaGmORyywWLi4RffAqO5h5UTTTP4bgmZVCzOhbbRamgejXuFO+zG2KtRCDqBiJL
         RWwNZM8EDvCgjGTY8iV6DtTn62CmeQx+/x0yLfkFzPZSoN83dNx3x3XWGqRjBi3zu3Pm
         Sy1o78hNWdmnZN50sM5v8PpNIJRS/ey0EQW1HNLza1R9MlAj8EJF7gUrtcQfwuNu70+x
         /GPV627giB4TOw9P/q/2soXyL58vb1JwcAGlP+4vwOkwDmrKp4BT0FyPk6ro4a9tHOpz
         GtDdTDaJWuaxemk1kGeezbSEShkm3VdAZzu5zadsfd2QfB1tVQsWx0uMs0sDIgNYq+18
         jozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763609; x=1798368409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
        b=u4u6Qz9EjhtfKSgTtQu12AAMAmLCmxNWMtRRtGgBbp/E/1CgxpBZN54RfF1MQUEn+U
         uk1s3evuPMluQJ/TjMVrcUqKS9tz0ymkbu2RLAv9Voic+8KGE5gnPBR2SSwa2qojXaIj
         a9IljiOOfGCo9SHC8Sp2nq5oRa/qm7hXdPdpAZj9iyMH824A6UnUyN7PnntXZHKP/keD
         43maCAzT+oxAWCm2MXDRmK4iqkkAWI7P5e31+UPnqWE6iMqOK3F9/GVkKXda6+8JigFC
         I5ry+MAxXI3205K/GRpVkqft+DccorxXhCHD/fPssYg+Pb8epMiOFAgxr2K18fuDf8fM
         u4WQ==
X-Forwarded-Encrypted: i=1; AL+hErFLFAaRDfJbtcba61MGHWLlF68u7XPGP3OnqSZfvqH2XIAYKr9n0XSfHpSTJ6OYm8NPpy0jOLzlVCFbCLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNcgQqdaL8QBpRlD3oSUb+vMe0BEUq1dIluMQhGU1uB5OXQhhE
	xkj1Z3H69BgugBqSq+YOu+r3WjKIliIfsNJwT3NddGytoyrFIeNekKxIMEhh6q4jKF4=
X-Gm-Gg: AZFdTZdzwc6JvU0blRywRm56IiXBPJcvg5vaQv9DAkfBUcHlRDojab+r5TdySdx8Lye
	PmLpMQ50D9LLF025M6tscXxT5tAhzc1QxNA/cl2hwtzXgvV/TrmXY0egJSzjlktgLzsMLfvA1lu
	B2s3GE4OwVq27nuVKHEVDvTEp0vSsZbxWTMHwzKJlVFu1SGLgecFkrgbrQLCmW6VJFtLvbbBea5
	qlZXJKISfUL0NuD8ujpnEIL/0Yoc9eG/RXcEoVbUTuNhdHmPyGEDctMsXTZz3BCbxV95mqeNNQG
	b5sIxGh+sgfXnunL6nvC1cHEWLIHHBPVNRTmDg7pbWTNWvbnQZMcFrz187H0a+cxDmGR7/CX6jY
	fjHmwQLQPRgzK9hMikMjwbHtzQqcCkUAaV1LqSXtNhpdp6g2OSgp/ICA+2I8/u/Yhekza22s3Vm
	jnIzvNnsdXo5v19g6yUYrHcyW2zZVlpbew1mXa5IjJaxGmpSGapDkskMR/m8EEhAFVFVBVKEIbL
	DMnJgGbN/MbAB9cxSwwOJM//R9eKT6J0fqvck0AZI/w7P1XLq34HmwMrapkH9oKhCsLvfLijNCy
	DCfGWVXp/TzNguW5Cokk2pm6iZyHczQabj5rPD+E2xQFGvirt5lFVuKixIhf3WtRNnoUBHfaes0
	bP/cNUiQr8oikRSUYYtuykKoPn9c9LnYQ8PQ=
X-Received: by 2002:a17:90b:39b0:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3b9ba831b22mr2768948a91.22.1797763609198;
        Sun, 20 Dec 2026 02:46:49 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bad5sm2897962b3a.33.2026.12.20.02.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:46:48 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: npcm7xx: clear pending GPIO events during init
Date: Sun, 20 Dec 2026 10:46:47 +0000
Message-ID: <20261220104647.883975-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

A GPIO bank may retain pending event status and event enables across
warm resets or when the bootloader does not clear the GPIO event
registers. If probe leaves that state in place, the chained IRQ
handler can see spurious events as soon as the irqchip is registered.

Mirror commit cd39cce4cfd4 ("pinctrl: npcm8xx: clear pending GPIO
events during init") by disabling event generation and clearing EVST
for each NPCM7xx GPIO bank before registering it with gpiolib so the
driver starts from a known state.

Fixes: 3b588e43ee5c ("pinctrl: nuvoton: add NPCM7xx pinctrl and GPIO driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c b/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
index c5bdc8faa865c..15d6606afe732 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
@@ -1860,6 +1860,10 @@ static int npcm7xx_gpio_of(struct npcm7xx_pinctrl *pctrl)
 			dev_err(dev, "No IRQ for GPIO bank %u\n", id);
 			return -EINVAL;
 		}
+
+		iowrite32(0, pctrl->gpio_bank[id].base + NPCM7XX_GP_N_EVEN);
+		iowrite32(0xffffffff, pctrl->gpio_bank[id].base + NPCM7XX_GP_N_EVST);
+
 		pctrl->gpio_bank[id].irq = ret;
 		pctrl->gpio_bank[id].irqbase = id * NPCM7XX_GPIO_PER_BANK;
 		pctrl->gpio_bank[id].pinctrl_id = args.args[0];
-- 
2.98.0.rc2.307.g244b56dba8-goog

