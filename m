Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212408;
	b=QmQEW3LaoMnZYvLNFNzVhVKZaj8YQWwQY22d1geamuGKzWV2NvqnJxbsxrl0vciBVyZs
	 A5Sju6ou9cv/CHmA6lakHJkLeDWzhX2zBHVTvj1XzG+LP4dH0PG+hO3b7BVQJo1lf6Rc/
	 YxIJrfTUArDDbQlaKQw1iA0/TtDdl3efTvHE31rZIyuXwYCIt+MuvMdiZVVlzz1jFiAcq
	 7RKtO8mtAyIrR/K3rYaTOhrD77DAnyGFgi37edz96e6YP29P8K36OQX4VLD5fOMVvi+zy
	 muWKsiDvvb1X+xzEZgXggdfcKZe5fSjKgL3pUDuqtxvmS4u3dZNuLOOtioaFe4oKdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212408;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=;
	b=jsBHILjHHNgQ4TNn+mnDhwR93t3p2TgX4eV8eOwDo2HuEYbpZDHa/k8DO0lgkgpiTBqs
	 JmsDWe9YjNIADFuQ89b4jBjlAHcwv5S2/WCIlCtMM+vhkBZgIwGIN3r7geAdo1X3k2ZnU
	 oH03p1rB26bRaP1kbm/45XObddWJufb5Ii1GCORWL0LG7x2c4lAsnyZZwvjpDb09N8Xxt
	 LGyJzC9Ghx68WKCebJvDPNZsBfGKU+uu1XrwO+a8CKpfj8bcvA0pvbC8bwGyrHZeZ9Khs
	 X904AsCK/KGNzigVcTfBuRTAh4hKdJfN/8+/AueQc/Nh8LyxyR2xwfvHSyzEfnH9ZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B250E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B250E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9919680f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:53:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212406; x=1796817206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=;
        b=NlROum3qraVV0W324bymGaaL8f0MNYSbm0nN9g0AUwVzEY00lvRar6mxUgHpywuZ8e
         z0Ei7lhOs0M3iBuez3uHgTiKcz3j8Ro+cmIjhZxjT8posgKvHJD5R4TVWro6yHwZXX4l
         kmZ7CiU9mfpqLOV+ZIzqKAotKTAy5xZJt2+FPV99xW5mkFq6+lyozHTtPTSInzVUSwbP
         w4FkggCMZ7SXzmEnIxBFY5bWEYCrDGrc2fvzV6E616ZLWWTUpN8tvRYW9R/flHfZPr6p
         WQYwwpXrkOAcoGRnzCI0xRQ+s2MUx4tx6lELfDTCRt28GzAU12vHxzGqMyAACWN7JhuM
         wpMw==
X-Forwarded-Encrypted: i=1; AL+hErFD8XvG06J9oEGiruuSAWYYn0kfGZYC/fXmizJrZK/NmHWWsDnW+JPaeFfoYRI4Ocv4VOp8gTOOHs2jAAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6dyZWeSPaBXtCNXS7XlblAp9L2pUK0lqpJtKwh5li5obUFToL
	F8EL3ZPo279ZZx09H1L9Yob15txHLkTFvoCNoR5QomF7vo9b32VDbhEI
X-Gm-Gg: AZFdTZeeQwVJP6YCokcSsaNKDxXxEeNZ/uGtoZy8axzP2QKcwRFyqb/Eg7HNdqaMjmE
	ruBuJYisOeyALIhEEeic7Zcad2FRPnriS8CjP9qlN2p4zMym7VjM6iIUfX6YLIhmDQ+Ba3kndEg
	bVK3VrP4XUAwF/VNQ6G2Ae5M4fCSZ0wKc2bnjDVx87SHGa7DFVLm08lVKmo7wgdBS5meVOM+0dY
	zb3OsUqHIW8w+MOVFG1OIXc9lRAd7CHwXPwcMyzbp3OV+fWUqPriON0RopuJEf48RDcU9Ih/ZF/
	xLdPO9hYcnqgmkq7ZjnFL2tNB3ZMBaPxAIXNRhW4m3fG2KCNr7/jkfD6+e3Ac1P6x42vZPUlXB2
	Wt40+V+cRhz0QorGY3ioKnsm2xfHSNdrgh1x4L5utlssjmkh936LaylV/89jlsAPqI5tX8jV6Tl
	tPx4YBUXB0pKlhrvuWzDx+KMcb5DArT80azVkhMvdu3MRmuhKklv9wRv5HbY5euQS3KvF/nB7+i
	IVxZ+L3Wattn0HsWjEMSvkSEkqzP1aVsh6j7iR1u1Ewh5vJcDER0jHJSLxPrCcwa/YQLvZ5CZXO
	e/KLVjqce58C7RJgKy/OgPvBUos/Mh7kCKkSbiK13PVlQlp2nwJngD7M+ZOyF9zuZ3xol+gEUQd
	ePwP0OHToJA5I2D8cZSuBxat3
X-Received: by 2002:a05:6000:4908:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4be43dbd129mr32046920f8f.36.1796212405877;
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm81810046f8f.39.2026.12.02.03.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
Date: Wed,  2 Dec 2026 11:53:24 +0000
Message-ID: <20261202115324.269132-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

On T7 boards the always-on PWM outputs set the supply voltages: on the
Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
GPU and the NPU.

When the PWM driver is a module, these clocks are still unclaimed when
the kernel switches off unused clocks at boot. Each PWM output then
freezes high or low and its supply jumps to its lowest or highest
voltage. About one cold boot in three hangs or corrupts memory.

Keep these clocks running at boot, as the S4 driver already does for
its PWM clocks.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@amlogic.com/
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..2876d9a5499c 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
 
 static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 
@@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,		SYS_CLK_EN0_REG2, 31,	0);
 static T7_SYS_PCLK(sys_ts_nna,		SYS_CLK_EN0_REG3, 0,	0);
 static T7_SYS_PCLK(sys_ts_vpu,		SYS_CLK_EN0_REG3, 1,	0);
 static T7_SYS_PCLK(sys_ts_hevc,		SYS_CLK_EN0_REG3, 2,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	0);
-static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	0);
-static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	0);
+static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	CLK_IGNORE_UNUSED);
 static T7_SYS_PCLK(sys_pwm_ab,		SYS_CLK_EN0_REG3, 7,	0);
 static T7_SYS_PCLK(sys_pwm_cd,		SYS_CLK_EN0_REG3, 8,	0);
 static T7_SYS_PCLK(sys_pwm_ef,		SYS_CLK_EN0_REG3, 9,	0);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.1

