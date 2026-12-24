Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075884;
	b=XAg1KCxPpGfrT8b3Z4YoAyakNuuGSVQP9Zxw6H1yWyf4w24vdLuqhv42ExpO2kFcq+kg
	 QEZxialWegdSMoi64EG1VqWiiSMoYALd/EM0NCdcLdp9yiJ4b3duJ2BDu5kb5iM6mWfFF
	 eovWVy4mexKehM5z6Ffh5l9QOSKsgQcJ2SA+a7MIwhE+HumP8z/mvOlE1AcYK6hFrTg3/
	 c0ITooJG/4ziPAE2HUoHvUTLGMj4mmkMI4cF4JTV8GE+KYQMgF4S+pfbv0zx4xO2wAThF
	 WR7VxC8DgwWTzD/b8eswQntXLaXnD9LitR4ukv3ft0gwfvQF3mAD7D/tot2++pdmcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
	b=Ddg8sXUa1/Zo2NaYQVCjuTTyMEs5g9a30DzRY0s9OFxsb8yPTeFyYx1W5Mgb3ZK13zPf
	 Zrhdz5KGWYZbCRSPaunLDO+FSlxHHrVtEFcFfKiE9LgobwIEgSdewl7vIHZ99LofJ39Rc
	 uxlnhi04fceRgo1dESXxY1yWJIKj2euLxWPkSVJhV2apMT1rk6NQuTr4uFNTVIOVv4s6U
	 8TMphFx+LMs9W7BCZ8LpGEmzJ1AhiY8Lzf4KCzzV6b1IeD+sxCmbiormNHIf9zHOYNxNC
	 nDPv4X4GZmGbxvn9uTIh+HBJu0bglMNn1nmwSe5PZFKXHjjYw0t8VVwoCrJidxKFkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0LmnbzR;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2545606A680
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2545606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0LmnbzR
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8665b74fb4fso1389002a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=H0LmnbzRalQLD00Cal0o22CMgVoiC23tWbtuC5xpub2T2YeKtVSoe+ogHIC7CRxKB9
         SMk8oOEbIVLDfynUU7L4m/0PGWG/bOoST5BlexI1EAdTthfynYrfhtkz5rL5CECXtBFc
         azThgj4TOqYSYFqbTygkKpD43Q+tYyf2LnYkqQTRZdhta56SPCGjatVwkB6QeOTDtyME
         jyXAQhZ+foTw7sL+01a5ZSj7YPR2GG8Gei/z0vB9vIs38ur8fRXpUJMmtmWgFD2bQcui
         wlXmXf5a24xyjI5fohjTYOhlpxHE103wNEKuPKLHtHecuwqOx27svBkfEgaePFb43NtF
         xGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=EiKzJsxme3E8FdykpydSiuJE8uA5VNr+hfjLuCtsuJfmZnYSHXqDtrvmc3aNfkwIfq
         QKLiaO9MzRywFdGO9fne9BPKzz0v7V1JRDhVUWjVXVxVRn4mS91ho8AQbO3djBo2CNPh
         v/Un8HH6ZMdycmr2pE0iiINRL+jWYiH5wVlCsnqi2b5hZkHy2Id9CzpaYA4xlinpM7Z1
         jKrtZZiJqyzLfD9mqUTpxmPHR343/GuYzINnfD4wHCUYzskpcHDPqN1FCYX+6sI0G+fq
         1GhQdbOP2lqE5tvZfZt44KXuzsOvGBQRT3PWHwLfD9uBHLk6KLAtUNMkmS7YXsZzyZ+M
         j41g==
X-Forwarded-Encrypted: i=1; AL+hErEUZDqhnHBf97UBwsMw1Nd1XsHeH/6LLrK2ayfF/5utmbQdQUxpGJMj32d4X2ZK/S6YToT+6G7r2BkfsbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiygKhjcPgtOoYtV+B99ianzdmYgXPOxGKMfilQH2pXaKGfK+o
	28FhzC4BoHwkPmUNxWM3bzqLFVcTw3BC6pddiyL0AGb2+Dy5N2LLv+Za
X-Gm-Gg: AZFdTZct9JGSUQK46yQ25uZmh5RsquSJTWxF9bEH67VeMtVlmnh2mnEkv+c4Zu16zkD
	ZxsxA+Wul2yTJ9FJzSUSoTP9lmbLO9NbmougHOT+fZGFaoQXLJLyEPHol2L2d332RKHGIA1/jqX
	AscqGXSKRnohyoTJhv+4URvHQZqklNyF71JSnt4Aan7ZG3DG6t8k4ApFWClsvPfCryoWMWh8/QG
	bH3ZssSJQ7BntjZJrfhsii0juJGxBfOfQIu8U+L57Dwmn9kKuD75KKLm9D7ZOxivvRb9U/TfKxU
	ZmSyo3XSJ8J2i50A7vEVwTPkcbK9M6Se32Gt7y5kXr8Bnvyz4YtNOZJVQ1p7wtJ1S0O4BQdk7Dk
	i6fMT5YSEGTw0rq687YXOyMr7yX87WOX3cn4oEVbv+6eDnjGVh7Hrsgqf5e4vbliwOhb+z3v9nP
	zOSTmcu4ibBpt97/A+LdR5yQyRevoCxNtqgjRCgYBNmAca2LXbHnE2A7FPrJELTGsTtW4NBfnAV
	89jSVlk+dSrC21XaVipACy0+QsTDcj5Y4F1XGtSL8KStauRC+eFjV2yzKBVcrqUzbYeqqy2EV7j
	Dx49JFq8Tc0fjzRxHy0iyGgPS2h0HNjzsdQv/zrnTVPw6vXO8zk9eIZFDVTlP8MaYeDXMG43BoV
	GvTR+yxObBJYYf59UDj94nT9VZsd8dJhINksYwnmaezHqBIf5GsXMgX3AXecFD/zqQy2dVA24V3
	3shMdiG5x2VOKl8A==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1

