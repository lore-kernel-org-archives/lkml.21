Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933834;
	b=fjajNrheGWqViNGYm5HoUxk+ba/M+x/EMfXAKiyvGBrsFztlkhSAFuJ7htkbuHezMY8l
	 709yReHUG0WPgbHRynjfxiJspRyRdsz9UuCsM2stOt6CDICAiqC0uXEpXCIoG1VkkG0DN
	 8jrc0bMMWDbVMsgXKu5p5SCToihhpXEhLYqVI41OZjyvFyxPxDJ91i90eyoCZookdxBWl
	 z4DE60gcqS3QIyauiyjirXFnjZtwXvGlvLovZPovmyyK456AI8sYeP/3rUzr9yOHn3ky4
	 X/CF0bO039ChVfQJJcNCNCo2/wwz7Z0mptOmLeot/LO1mtTu2sO9HkEQd3XY3wiKGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=KpOn6k3+ovtl23H8tIY2FmUaUjzlgrmw6S2rdjx3oCtGn++WCVBiSJGLPu6Qjr9LTaZV
	 GaM66yqREUiWcMqfrec9pkyvHHscx7zHzSs/Ss82V1/G6vFBKn2CzhQoLq6sUXcHen+t+
	 TOThCeSIx484XCgCyaAqf9dKtiUBE+zV427Ai1GzDAVvlsOAhA6KVtgHjwCj5w9l6Mj9K
	 cOd4Ff6OzqQVnFfztSgXnVAjC6HvrBLu7yXzKcORoJueySJQ5IMWsKMmG0UlDYFesKn9P
	 pCnERCrQKk5q8JC3VWgsARjP+APU4PRyQ4KX/JvXYe3M1I5Bn4dOhtYWIqDWg9ssPnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107F7606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107F7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso511893c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933833; x=1797538633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=DurqvLNVrcHzjg8gCXbjeZn6w6jgyrml9YtYs/BLMUklLdDRn7CmG1bcP2+Nx1rlNT
         pyK075Fd/DZFIS6Z5PTTNEue9lq0qDSIzM0xQr6Qv3Z+JQTTg0Qigf5BTArCSoYje9Pc
         OGaanLCs/dwYZL0fzqMJ163ng6QDGE7yeEZtb16fH2eOAClBfDvU+Yjhf/VfLrNIwew7
         l9W1oBrXs8sd2UQ8jiK2p3BOHBymB9h1V4MMj14PrTgJRvWek5RzJFhl6DZnrNUpF6ja
         7tTpNUlwfX5bQOTRGI/6XbnO/LJWkW23M+tqW2Td3mCHU6ogzc/7QgVFJtLuSk8Y9YUn
         69LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933833; x=1797538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=viNIb0aJL6MhL5al8Zx8kyduJa5PwmV8Gd6FhQN5PKr3ZsvWt3KpoOz1yhk4mUMf6Y
         apjiv0M5CJTLG09MTrQdubt7mHvPck2ZX2JJ7k2qNgH/kgsvx0K8l88Aw+P4tlwuKzEs
         DnHdb4RLu5eDjGz4zyqCVN+gUUeA9HoYC1abC4SGEgTUtCBSD+8Od1H1VYB7TKxL8Z+A
         BF1p4vsOKv5bzOsppPeb34CjNPKStSdspTUHVIrqzb7sB31m2uUF1pU8/FB+vLeJsV9f
         7jJjieH9nu3BaQ7n7BwLeeK8+xvMdPpECQyyNVv2I90ZJHh0bVi84K62o7mRrQuksUU7
         ZAWg==
X-Gm-Message-State: APuU4Z+KRx7zRsbGe7QkEEzX7Y/zspe4igWMP3L27BMT/hYFDRkE05cQ
	xbxzHEQxoL4cFlRCJFzmayE5pp1fzKrniTC1s3c9ta5qx7rvk/8mBYj2
X-Gm-Gg: AZFdTZdCBbnQvGsmrzkas13OywXcIOAk9lj9+LItxzdORyZt1qaeA6vTdqAHVuUnFtY
	+1B8S8QKuyV24sp+yLwgIx8FwO8QzeTjhOnjtZyOEnuF8W4N2SINzL3PYECjM2JT7q1H7TwGF1h
	f5EmIfKBXfwunULqVSH2Z9NjktF8/asmevO/6U4PNauorFitMc5+j/zIpuRR3zraRGLy7DKPa6S
	RDbuLl8YIiGrGcRWHRr1ADwUuwI3+yU1GM/Bis1ZEXH3hwxRHYYkFellNaJ+Pb8yulbGqDImgRK
	up/OWNkI8t1NLaBAx4OHzvDNmkjc2UKQcZC7yLicBehP+PnpzIu0t7wA0kOJ7RovUskIuER+rR9
	nTV0xCLx0Xe1GZVzutrJTiPK1Oizge9s0nOnONZR35gX4SL1XtnikfarC0PaKT+0pxAoJ9U7zvT
	Empyk+0Pk1OAFLKaBLo/5E1eMVkbgPA4JduNYqqKFyTzy4NKrqaBes4us3HvSlSCvszRz6Zh7ZP
	Ok/FsPtkkjY8DE4y3uAg1N59m7APjeiBwR0zi3kqWZOdBcKsAUEqOf4u4/zfdmTrlfYjFHJpPWu
	cNtx5CDllWqtsqmjtZx5QVO2NLw2mk3hvqQrCOcXMxwEX3/jOP8L8g5A28m5YwDAfaoOnGMODGP
	y2LxzKCVL6qhNYko9g82ANdEzntwQuLJzjJe+3UJwrKyyNEkYp9FSLFnWDwCY11HYSFTdsIg55W
	lri1Y=
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr597555c88.1.1796933833107;
        Thu, 10 Dec 2026 12:17:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v7 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Thu, 10 Dec 2026 12:16:42 -0800
Message-ID: <20261210201648.76083-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

