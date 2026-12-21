Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860668;
	b=gYBKZ1nHXA6xoxN/Jx04LPwtBl0e1+GTfy1YF2JaZ2aPc9k0jcz95tQ3Zu2q90YdrWuu
	 J2N8cCa/wWT2KbrcRhHyaCrvCYrPKDpp+qKJ+Ie7Ck7rQH9gXesgCjGnbcLS3q+jTjoWP
	 WP505hYVjmLFO70G1NIC3vqd7vu/OtKXH7BrUAJfZ9M1vTrJVFJO99Nt4YLb2Y0pnWWeA
	 eFJE987NxfHf3g5kIBELTH+mGXNeSE8SWvcNQ4YeSZQHNUNQ82bsglphVypkW8x+xEqvE
	 8KyObPfDALZ1IsIIBaq1/jnLMIIcoSlcMhA5LppnWz+/F8Ry5gaDG435Gg0RS4HPTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
	b=bAsv6Ej+heAc9bmjDymkUJMryk7AQTrw/D2jIvBQMGY57GHHRFH7DvSsSaIoNrt8aXmT
	 eTmgrgkNhlvNQb23QzIFXuG69XRcXWaf/VrV4pFJCi/3kZfIRSHMzoy/D2ezmdCVistoz
	 05ZT7Xke1u0vO/bqkcB6HgfT0Y9XbqTNV2pA9a6sIRDdQnGORvpIcnWMov7P3UyAebVVa
	 6MlcaON2m/xZyUCJjahWfX/I1diga8p0Au4Iwh4SRPlN2ElR+jaXfFDCKlw2CshcgbWIc
	 Dr32MuhOkDPBQdovdE/BZLx7CpF3WNNrNGMfpQ806i8kow+bYD+D/O9qUgY9oY6akgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+jJ9ijF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BB9606A688
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BB9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+jJ9ijF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982603eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860667; x=1798465467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=V+jJ9ijFzLxEIuvnZy6eM/KWefuXUP/QC/I2gQoZV98iegp3GbiBFflKzWucs8vlVQ
         urMGXgSB6UfBR89e8GesF6L6tJJPAezUyxcXl4KG5G57WZNHL5hrv7ehkbhj2Ed9BaYe
         wcGx8r8lJXW8wx+RE9BVNq+7CqgnfssCz390oaqrqP48wnNTWG4mhfrHzq62e+MibF9x
         MHlKMknUWOh7UZJqATybFCs9azahlf9YB3zRLJqWBXl2kU85l02nW2wpfpJ2Xjac8TWB
         1GuRXGv/XE0MLBPYWWzO4KN/gQwfuX/9phSy1rV28zRSQv2NSN6XAevYOLnj+p6hxQer
         xZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860667; x=1798465467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=nJz4oaboosea1GAEujOZniKrK4mI77HfwdWECdO31/ti32Qh5zmhqHCIKoAU5SXc7j
         hafWSn0dP9pHK/g6z+G57IESacZX7Z85URkmwxXwAn01J36y3seSyiipUxjGXbtg3Wjd
         +3Xcb57FHkDmkZWh4yMB/Z5JgbuYmHn95Anol2BN40Q1taFEPf8dSzqcDkr/9EikW4Xy
         fqe4Xp2QVxY5cMUnlo4aezzqYwV7PY0lLtfxFaF022HPG1/Ed4Q7kurHc2Z7ZYXZGmty
         OTeFRFvy+GlfvW8MN522XoJO0U1qAThOjnVK2Yb1jaN17LFGl0CUDHizhZzJpZtKJbBy
         j3iw==
X-Forwarded-Encrypted: i=1; AL+hErG045LFYk+SIdZgBdcy53BKo5qbDTQtOb6yr7NxD8HkjzdQO2A1N0Xvme1e6mkHpM6vk3pL640DL4N1t4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0gfdhTrAAn0v1Ppt7k7VttTj4kw6enMSBD07Zmbw0MOWWllMr
	tCkuTCejI3Fp2I/IQlAFyLH4H0LhhU1ePNTgtmRHpDu3Wpfc/OX1iMrb
X-Gm-Gg: AZFdTZftQU5drbf5khzdzsYm6F1hI2U8ossx1TQMZow9p3QlsHnteRDCu1TkX5XRQdO
	SIaVh3yazb0FTgunIQr0Y1MtZYLj2wcDcTT7dRqrjqOj9gbRdvWRqdOCnToXjQiZvdd6/TXP0X6
	d1NLoQX0SaI6Py+0unMXLB4cWZwc8IOL/PwYQdJG1dmsVNZpV3Ks4EC9Q9MK231gZxL9BKN9Qy+
	pbbOVRlg5LMPJiAdmjponELDQAkGMK5B6XpFXzdvVrT1iDM0iokDK7Kkhb/90W8cgS51owugY3/
	VHuqWbzh3h6UHwj3aFmQ7R3vNMf1YFTTGLlSmdkCuasnjpPOyIfIzRyqsQmhYf873G0rgkQOaXA
	6+VpQNJ8O31iMk6mRLA1fvi1lSCAC7jEs4aZVFQDxNKvaNRo4iUCQSsQnQmtsB5WMz5Uh2Z4qgk
	LCASW62UwicuS3YdOHjxSQ+40cPFfIzuYFR6cTx8wfdb7DFpSAS0GlR38fD7VZ0WvDkOHyZ3lJ8
	VESYP6K+fPys/uDXZBPweZ22DU0ejWcpJRIbyXoH+tTlaDiV14TVZaChWKyHJtPoGZyquz/PYR+
	Wp1sxkbOMdqnPO6GaX6x1KDRbvk8xNL+ktHfGShfP4KxaUxGnc/F9iVvyuQy+EkUNEuVM0QkHwM
	6fBoDctL2
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr2446539eec.17.1797860667314;
        Mon, 21 Dec 2026 05:44:27 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:26 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 01/18] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Mon, 21 Dec 2026 22:43:45 +0900
Message-ID: <20261221134402.3672780-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.1

