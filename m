Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772196;
	b=VeH8F/BZCKxcoLo10JUka1zJpZzOet0ml2KvnFd0j0IvUcjk8mddhcvhKr7kvsiTF51V
	 7czIkUfAUHj7PVL8heKxbxZq+BOO9vB21MGGRjK7qidUeesY2ZjStFhW7k1pTxUhJZC2R
	 ZrglYXpGu6l0Nfo7+TAcnq9jz+hejCh3TYHs2ZoqUD1zgVqjR6Igx8f568q5C40pATHyy
	 hI1lBjV4K76tXfqpGGMIRaUnGzLWl1NByiY45840h4B5azBdFdwh+UHqVpkO/QAyZtSqg
	 NES4ueqsa4hLUly+5dPxJ1MoLueWnFNG/v4a4Y70Uh5X2jfoePNC1w5Qs219PVUtd1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=26CnJkn5kaS6J2lnW2jgK94teR0wwLdXctVIqzOY/sWR0iG8YUIV6RCWWWEOB9w5IHBo
	 Y3mqNxe6lL9kQqT9DJr1qzAZlpf6grfxZ91O5KAvhm9GpffbFkgT3qIovRmrV22g/mRmD
	 edttBdRhMxGacwPM3OvOUtpzDcGOmLtFgOHWAb1OyTEkddTkyMpSza57rV8S0Qxa6s2Hp
	 lNyKla3HnMpcL3uqcnZmM1QddgUrLDUwRG7ZKu5s7WXeMGWmP4NuuK8hTcJkcm1MtBQRj
	 FcN2onHVIEarX3BlgKNI1DNW/BjA2gmDmw8s0N03ECPlkFtmZyaLc5vXA2fT0CAvzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E964A606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E964A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd7870927so200805b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772195; x=1797376995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=rWQjxVaD4IB4EJ4k/wYzPq5cQHyW2BMN4anxnEeqM4Q+k42wNSql569g7piccaa3a2
         d1lAtyVzu9hgS5cvCLU9uKb7mFSwZ4Jeqfk/O3Qap1pSNqzInr7sHKrw9sfrcnWH8EK2
         wDEOQ7B/uS7YVVwBNieH7MMRPGwCi1l1Y8zInQq9zN6DQ8nLB6u4KCxh1+9HjLO18w6e
         ZgvJE+djMRjMiV16zr7wab2flNzT3MceeHMRr3yp+vKqwowWmCA19FLvXuZUIbJdnfy/
         h2xATlGctOV4S/tWKY/ba9llPWR1aqpLqeGpv1dpMD1DVxf3pAsazJx9Osve8kjYJM5/
         VdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772195; x=1797376995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=OmjyXjUZ+zNORLXLSDxJPAl8inC70H65Ilb9oL9ueUcNIKZu7fbz8qwUN+Rdwin2Gs
         5x/WxGnNcNtjhfA6ckU5XuRW/AJ+ot4X/Wxt2Gw2yh9x0vfbWS2zxmogmyydmWaiuSX7
         2wjgtPfqu0nQnOZIZhrcEKvEaEB+gATDEMUOGZhCXdvd2hYtcjyV+3VBJIqNPxZoKAog
         vG+6afM5zkBVabkUZAMJBW/0gzadkrBTCIdgL4o8JT7AHgwzSYxWsP55C0cekcv6yw7m
         mH0hbOU5cY0ObqYzmdFgmcfoP5+vmjL0IrQRTioWO5/M8X0CtnR2Njd1aFujdSLc9G7k
         byrg==
X-Gm-Message-State: AB4q+uG1z6e0vSh8riUHLTddylJD4PMRPZLKvCS0BrU5a3VbsXO8bZLr
	RDkhr29uDrm6ZHqAltzIV5Vn27EYpN5qQvCd1oEDqraZ4BN/HC7u1ghN
X-Gm-Gg: AZFdTZdL8IME4VwhRbB4w7v/tFjbhquGxfQIOEvya1Uw1V5Sxox1McOFk7BGivk+HXc
	xWBvVEE6yutCvcfQChFgEXIbD/6iVo2UZXWTgfrgnYKuX8qWfXyDteyPqjJvEMOTC1rcH/fkKuh
	6eJSJ4FAzngmKeGADdY9jocDVpSKthdEci2V3zJ8d2ViTherHlNwEhmjJHHs36WENHiT/dZiPz2
	7ac5TrRDyGNMKavClWYPOugaoOU29+s4+lz9UjsSC5Gz8i834dGcqUuEhZEXBTYlKXPRIZ5j5+Y
	eF4vkzqZPElN0hQhrru9h62tHukQPMQcF5H7aKSgZej+mNok8qbyc6g75Yv0nXMeloCBALuM5NW
	AsBfEDh7UAu1SPO+3qPaB4HH3P7gWI/EuQcHZhhePv+qiXv6JbSlfxHHhKP5ecYR25BRhTQA7Yf
	A/gxK2uhbN5rMx61Cn+PL4iQawYx0jd7G1Y1mVc6OzhDT7mLn3OtPfwreCerXSsYYFtusNm/tMR
	Y4o7cqsCs+Q36XO5ymH638SNDOuiMLNZIpLNtE82JouiZZQVpOzPcGfk2dEXjEiY7V/3+N9mb/e
	a9iN4U2kk0T5S7icbrsCZ1giTH8hl31mHJlwhKefi8n3owqPhjeG2Crc1Vs6pnEwsXuTj+jp0j0
	BNuho9p9x4UGM68aG+gcwJQpQ1gn4L9JG4NrO+DvHBEXSUX0xP8DyrOwCLkRv8NBEuMlPyL3du9
	2URw==
X-Received: by 2002:a05:6a00:4006:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8e4fce7fd80mr1287561b3a.17.1796772195234;
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:14 -0800 (PST)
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
Subject: [PATCH v6 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Tue,  8 Dec 2026 15:23:03 -0800
Message-ID: <20261208232309.156415-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

