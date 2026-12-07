Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676144;
	b=MNxhskbyR7+Z5laPsbSfjOXB5nnDSd7JZqKqq7kqFw9o8r98mlyX6nI0oqhhngg2koeM
	 hIPRSxz6wwq7OqgxK+1ZeMJTxLQI+66qnjWPdC5cCzayG4wNIriEWz8xkEhlnxkjuELJa
	 HuCYDOqdFIwhIizMpBkVMIgNKclrhg+J2FzTpkm2hhilcIDFf1keffmEh+W8kOd55AzWf
	 s38KjFH4pAzouTcVAUKYav6mybCxTXa2LRCyul4FF3qX9jD6Pp2coIk5rjpaMTNzIqPjN
	 W1P6YTsO+J9gv4m8Er4gMOLB3iaVayGTtV+h8Ksv0jjNl+eq03NRefi39ofT4IpMfKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=aHMQcth5zd1QO2C/4wW2kaHYxSj0oTsDMRTKNm16UkSkGf5YOQhO/g5OGhekMnDMqj68
	 cmqarOs63T56uZtTANvcLHV9wOflLs8q3ZLBADTY/Cg2ka6Qu+bq5zWGakS8V/QxDuw3l
	 u+cJyMRrr/kIvQ6b4v8x0dcVi7QPWPK8LMl/RZLTKg8sVAIo3msdBkVTu5SoslPNkQS08
	 +tRyGI8saGxHY4f4zohTWRXYgW0KBvy5p9ZRem6hZSytU53OHX7LO6OQntHqUB7uxdUsM
	 KkyL7Z9lFw8LrwsmK+H9A27jOu0lP94BiXhXlSEna/BR3jkUp5SShNFhuA81uOhk0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D17606A6A2
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D17606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so23856825ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676134; x=1797280934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=NTaxkCVLrzadKEUWISss48ZVFpKs7TPxlP+R/XlsmEu22UIXkKIWETQm/GdzWw9YQy
         vVXPoE9+LMHSNiNhKQJRn8qhXdWuCBYN2M9i3bV5DZ0bLcwkwqy8P7u4nff6tB7KxdoF
         sEPN33dxZhg35Doao0aoOUTdWlkZPb2IGZprAlvEE7YC8gWr5MC0Hw4r6sLGQZ3dNWSG
         Dkdr2bdDYViPHzxN0bDWWQ7cSQlpP9WJ3ALUEWJgoR/7qGUDyYiDpSKYwa1li6nIVNwZ
         QYc40TCHVGDvKPhytWa+VXiCV4ZHw7WhS8NhlKLyXV7RiI7BA/yvgZHJb9FuedzbgxNU
         ZvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676134; x=1797280934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=qgzu6sBTy0oIcCnifGbId+OcBh7ckUSRoJDqjo4x4KKqEuq8uxt/zBWg5947FPnreM
         Frs2VinheJ+VwlIiBNKzF7O+RrCsMNo5j9LVQXp1mJa+RsA0jI6LRmEgXuN0uCD5gAA2
         q2TCtFTGKDhgZpUSEsU9xP9AF2D05IWv+xrpMgYjCKWdCnxC2UAcAKdeniVT8M9h7KrU
         ICuCA2DUsA01bU1TWFQjs+pUNkNHUd6DHqTA5jry55+aL3SRAE0m5TjHR+7wg1QeNtfG
         PkF+XerbY3LE9LZRjnNMpqqvV2OAirDp0e7FEbvqjb8MeedEZgxPNqzR8TPFPj0pgO4N
         Dn8g==
X-Gm-Message-State: AB4q+uE2ZrCjWs2bQ5onhRQaJMzkVBLQP7stJNHKTs7bhMInh6JYITsD
	90QPfWnltSK1zkGpzinJh4YxS10YzeQdVFn7v5n9B7TyxbZ+hHp9+mKU
X-Gm-Gg: AZFdTZd5MLnkxcD4tPbIHU9V4erIF1qojrf2lEhXLO29aISZDRuzg2KyVWvcgUWi8Qs
	SV/JO5ZB2fCnm9Oc7erExJPNrwLeycY7TwvZ8AwUU8JLOvkWPnrz2HBIgYBF8HRu9TbnQFmOsEa
	dfTaPEsK+F7h2sHwvG34t188iUZKE8AoxMsLJ/TN4inobCT/nvFNrRAk4Q+lJBibo29qEv0GIxh
	0v4waG+j1Wc9HrFczo8WEYP47MBvduLxo6AIAA6cVGysgSVfsxUcSX57ZV57wFAw6fIuzRJu0Jp
	Xr/2rgZDXK+TjqGLUyWiuRBfDKUZbZeJcfy49fDDehGVaur4idEwltuMTnbDLht7Lt6YO0vX9Gu
	j2255wbdSubKehLg8u3XO7xEqdLn3zHsBZM3U1FRfphCNedYnBcS9kfmXukFELMbMjHmIBK+sGg
	cMzVJHPfpHL0tHHrsFd535tU7UzkApwKi4kUDm9SYzz++hUYMeP0+shzTM23xliJgwHyWjhLI3J
	92GXjSgZRjTRmcT5aEQeV4Hrht+uifUOeCACSz1m5y+PuV+KEk2K66b0wDCfXysYB3GZlUeeT6I
	yrqtjKpCpdyzp+SH2KFnzuyEA7ohtTppI58tUT0IyHpD9heVQ3QKPvnFdJIyPyfGjlV2C+znfQ+
	GRkooGJpL62RKqVKqPsg7WkJHDccSR2TRLbIZVjpVJY8i3+WX9U1i9SrybNEBJh82O3AQxkXcQE
	UQww==
X-Received: by 2002:a17:902:f706:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f1ba181c8emr100612935ad.56.1796676133378;
        Mon, 07 Dec 2026 12:42:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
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
Subject: [PATCH v5 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Mon,  7 Dec 2026 12:42:01 -0800
Message-ID: <20261207204207.55818-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

