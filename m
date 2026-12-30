Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669858;
	b=I4PoGFSWJ0q33d69y3HQvT4FM3/2mcysSJdubE+Vm0n60ohUv0Wik5OY67SNZXctBkL4
	 8PeAu5isU4H50AQOfdsk+5sJBVhH7/RUkSBr7fsNzruqOEgpGUpOPk+SBt1MDpYijZnnM
	 xc97qtPdrN9u/quL5Y5DHlzvIlEzHApSV62UR7m2DrUDw7HhxILrnlRMWVGJcSbE88xOw
	 65uBspXChjMG5fWKGBFsEI1wysQtUX5pDy8ijhVgO2jLsxk2unXaLtVIljPT3fJF83NRZ
	 f7FlzIRJj5CaXlEtVE6WowLawCOzdna5hbgUIZWUbNM3MBiFxcxr32MkC19pi1sRtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
	b=dS+fsoZO7gcO25gUF25EG8us5COarTYrhAaHe21VeLs3VK6WCmPIVwAnuat4tVMgCYQp
	 Z0brmW5dLpL0PtieMQvCwdtWgT8QyXb1sA5HZGnTnc94CZ6WWZsCogPZJF0piXKPSdXIA
	 WoxN2iVbepEZlwe55b+ySgCE3es1Xe2tsjLGOmNyu9kKz9OXK7+j+NWEMPygsZ9aGwwaI
	 34IWscoch5gahRwlZPl8xqvk26/Zg/SnB10LiF7hGbSzvi4QZAM0BvnZBsBdDD3BrkXMH
	 RG8wn51BsaE2nj8ptH5wquwcWVn6k2dwG1HQFsehkR4AHDzg+Mh+PW7sUcdKAjy62oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TDkwD4yG;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90BA606A6A2
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90BA606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TDkwD4yG
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2572488f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669856; x=1799274656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=TDkwD4yGV3vCij/HmZDnaQ/v1xJFppewUJ0EifaTtCoOliuspmFekV5CdzGpeBYb76
         JSXnNRW9l1zB9DYc0C50CxmHG1Q3iY2yGtAbpFRcS4x/BJDRJY1HNopZAFOgqeBcsiE0
         CQ9je8+4vadjRl51mrmsPU1ly6CquPIPY0w4zsmvg5vAkQLMNTwA02E816jFa+jc6fu1
         dZod/Ed5lbrqtVm3FhEX3HHnsKr4g/HxfYPrFP4+3FpKeMQUs1cnh3OdnrIC6SLNvgYg
         A4C6CbcLRMOa8r92m0Q4XPA9R7/IbYSHh2W9vG0FyOO3UFg/6uQx6XcPfrgQ5pIjfcdW
         9fkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669856; x=1799274656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=M9DaDeHWiXpT+I98Pc6uDcNFGtutahl90N3XHjGrXtXxXLJy8tJPD4ti0xnJYeVeJw
         aU47pzp6lugQobNyh3VbMeNzIB1iMG8WTjoeaAUn/KZM1fprcPHdW/Iohd1pxBMj07Lt
         O9oUBf7nINBTo32YRDTdpF8AgvGd2mg2RSe5IRHnwaTGNaJB8dR+L1EZpMM5mJ96/fZM
         x0mMSsxXM1W9HBghNla/TjlPamR73ZTVDElgsO0XviQ1XlXfWucUR/a4RcRWCvkG2iMf
         lyCsUhGZXre5enFZFvoCuZcDAZPi/F3RrEkbEn3s6xzk9L880agoCgkQvr5VccfmgRwO
         d/5A==
X-Forwarded-Encrypted: i=1; AL+hErFxPvDpTTqNx2UnUGy6/sfHodY4sYN6b7a83M+f9Xib8cFzWPhnK38I64AEquVGjXFBrVXLCL+nOZfQCpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYeDa3+XsFP8mP0RtuAFDsyu5NL3e3CB1Oyhz7geQQn7hQAZ50
	z0ZhPxNTfgfXJoS9pVNNqphP2hfts/9+LbeAUQBjeAuYLV2Yu+y1jQULyo186NxzftM=
X-Gm-Gg: AZFdTZeJjXEcSpXs6HHpXmqlCN4sV7RGjr3GS9FjVqSF3hQROL+ma78Y+0pIDe4rz5M
	YVgQRI9dl2NmtcQGkC/e84Qw4TOIG7hE388VOfiX+SZzqjOjK9ROStt39J4T/xGzaHq+NqFZoOx
	8L0tG9Kwe9iIFWeHqLTMShbJnHRDyraMGFslHBX9cNiEoAu6QWuEwTxyxASVS+9qxmoWW+xkLAH
	V2VaRZY5PPeO16YUjSRCqyOTGmwgojYQmD4dEL3jfvSa3YV/9epPwPyZWp8fsXY4B9rD0CFMhJm
	h/EzOI+Vt0jV2mpu69xGrAWD+r/wx60spofoLCeSQgsZ9r61v9He/Hr+pe2HwgwzTP1xkSavlaU
	enrSAIS22EJNIDj5ejQbQ0nTZuMkga+y5xhRavIXAb6iKL/fni/Da1qOeBvoZYQX78V0zFB4+9F
	R5xsqVIAFtAwgNQ5axvxrjyheS6G6hiJ0UB5UtT9bkpDjv0GdxkMp7+Kur5JqN48FMPgozXqbZ1
	zupvTwHRjvz/bd806mEYqdFtIe+g6pGyYYw0QN8eVf4xlMtyEYyxj80XLfuQOKlQ8+98TnVsAAQ
	XZHM7vVhe8ehNv2F/f6/btrDE/YdJ+bJsX7XPldu6o9RBz4D0sZd92O7+o+Qzd8y2OPX63JrO0d
	p31wmQdVIR2mebJw=
X-Received: by 2002:a5d:5d09:0:b0:4f1:4ed1:2626 with SMTP id ffacd0b85a97d-4f14ed127b2mr32328429f8f.55.1798669856185;
        Wed, 30 Dec 2026 14:30:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm63163757f8f.31.2026.12.30.14.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:55 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:37 +0100
Subject: [PATCH v2 02/15] clk: report a rate of 0 when a clock cannot be
 resumed
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-2-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1607; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=cWnp36sdgoBK+X0ImJMFPXbUX7CUrS8VXpnW3k/M6hg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ37WZdDl72jIOB+5XpZMma5y+E5zVcDtlkxTm3p
 TKf+YtfRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyoJHhr3hinf06r/nrVnMv
 5QpsV72r6tU3/UYd7wobnqsbXnV8EWRkOOS4buXNFTd8rBbGWbyZMvv0rm+HBE7dOP787+/ZMez
 XctkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

If clk_recalc() cannot resume the device of a clock, it returns the rate of
the parent. This is just a guess, likely to be wrong, and it silently
ignores the problem.

Return 0 instead, to report that the rate is unknown. recalc_rate() already
has to do so when a driver cannot figure out the rate, and the clk core
does the same for a clock whose parent is not known yet.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278496@kernel.org
Cc: <stable+noautosel@kernel.org> # unlikely error path, clk_get_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9ed58c088d02..6f6ef93a6339 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1979,12 +1979,18 @@ EXPORT_SYMBOL_GPL(clk_get_accuracy);
 static unsigned long clk_recalc(struct clk_core *core,
 				unsigned long parent_rate)
 {
-	unsigned long rate = parent_rate;
+	unsigned long rate;
+
+	if (!core->ops->recalc_rate)
+		return parent_rate;
+
+	/* The rate is unknown if the clock cannot be read */
+	if (clk_pm_runtime_get(core))
+		return 0;
+
+	rate = core->ops->recalc_rate(core->hw, parent_rate);
+	clk_pm_runtime_put(core);
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
-	}
 	return rate;
 }
 

-- 
2.53.0

