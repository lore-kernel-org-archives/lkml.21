Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075894;
	b=iPCtxJT0nW4Pugq6wJsCOVstakCvTxwh2nfnSOkzFMMt9oE3ZozN0lqzpZPcZsgzEV0q
	 RrflkOjpVdYdLVjL2nSw8K+F3WD81q/XPAYPXN/+Uy/fOE94TDT6BxlHy2fzd/OLr+cAA
	 JYu+bGroaaqNxv6Y3WZILxDuxge64zazQrwePKQBulfohBS4DCrnbeDY9js+eMefmARD6
	 UK49lxDOyge8aaXUuMyzg+jgUklCSafY8S6eYmbO5zHHcy7me5gEAtrorNxk6XXF8zrjl
	 iiPaWm4Q00pq/kLTT/8RtOajdDnHwkt15mEeJATYU04lF8NaruRmjX76RauwCVKqU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
	b=RsOJagX5p+gF78i3DnRrJBjqhlSfk6Rto7H9lH4IKbzpepZpxT8AoCQSG6F0yfNYxszO
	 JADqMki/SbJm7046hP0TB6o1DxmUKXS/PuoABD8jKQVuz527J/rz/Obv3bx4UPtHMMt0t
	 JQzLAdOYOZ2kgnLGbOLsUBmLZ8M/h3EINISma/B/J1U9Bk7El3IBCVcynR55X018h3teT
	 pd70fe/ogJ7wjp8CpMKQTfXrbDpFoIztJUuoFO10QD9Du+/oLQVxaaJdSTcTeyoshL4fQ
	 Vr3OS0pex8ROGco7dXNkWnUies/FWwzV4gNT1oV7JiUtOJcXHmIRulNtxXvSHZLfCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chUEx1nc;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2C1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chUEx1nc
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70bf1671c21so1503958eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=chUEx1ncZYdhJ1vVhgu1fUe/SDmKpIje3dU6Zcp71C5HNeRyaVhJl7YJWpIfXfqzlx
         AU8lc32NgfTkevBqIRdqkU2og44GgGiGKOOkubCSIBdAFS2QMEmz1J94ma1/uD6CFUad
         4KKr67u4oM3hUEyQx35SwLALTFgxXaSoWBj871zyifSzxF5cKlb95XJLXxJWHCP7h4uq
         UqE+ISjtmMD6UYu8jRnVCrhJ7oO76xKFzbGTbWp1AwwolVMA/fxGRDEolK1Wo9YaF3F/
         Kkzpn6PSP1Dd0F3nz3/kQR68PiKi9fcw6COlCE+pQxCYxiPA6YsYRqq2SmXaOG+kadsq
         maCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=qZMBCYI1cGfzXARu3kwdBj64oq0XhjAm7nzkUPoVK0XAXjQN1H4XY8LOW+v1fC2dkE
         8CdMqwiCCmBmUwc/tQTcvS00vOY4CfKDK5J2nBjamz217xvDQK6mWFBuQztfZD8PHCPU
         fu2pmvpuygXhsle4a3UM4W3qk7CXQZSgdy0L0N/Uz1s/HPZDT5J/2a92fIhZ+v/Q1FD3
         S5hZUiLA0gjsM0tkQIJW7y5rhkv9ntcFM90heI7s6YVMDfvncSPTUhN+oNnD6FHCOEaV
         aXqR3lkV0P8souGr+qUQJSXnjWbX/g81qhYkN6P35zme9K2oe7zAlXU/arb4PHZCZMHF
         ARkQ==
X-Forwarded-Encrypted: i=1; AL+hErEgjgzoTDh9qDst8VXVtPsWuqjyojlURsbV8aC5RiIP2u9cybLbW3qnbSbUJ0r8eRnGcRObD6wmrwEVhV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFju9wXgyPL/KT1cbL9D5CSiKDohZCOGgUvn2K7WbD9uYns++Pa
	iQJNfLxJlIkDjZuODD+h6p1CNoZVaSAJo3JMH9zk1iMAbDsjQkI1YdtM
X-Gm-Gg: AZFdTZeDTMcC2w4g3fQn/HPqizHq9KlBa2knpaWtJLxML3bqzwUOEDg3oZofAhK6X2l
	Fgbp2fhmBL/gPnoZvyQwF0M8T4P2ZWsw7qktjagsnW0I6smcUp7A5M6qxJZVBS9pVXVlNK3U2AE
	tX3jiKsCLgN9Ya4ZbVsS3i1Q/k1ChexPRqpl/m4WueBJcT1ZKMRiPOngD/my9LOZqufGUQUybt4
	+gnI+CXhmhe1Ij0IXb0r4HgDRCfinJrCmnmSUpzAtKEakOsDnJZyAYYwaQdw1JJcl9uqYbKfvVe
	bEYyT2dbxLLI6itC3AcdttS19rPIgEoSU6pmt+mXaNaLejLeVAAumIXimxlAmexs0QZxAHjKe/L
	vlk17bCmSVbr6B8gF1kJKtX6YX56bBtp1HZ/1W8hik/HKAIg9YzZjm7nU9UdC/09okm5vluqaYR
	qPfqJt7WFF8LUtB4bS4noj4HgFuj+9RlM9jaFBCs2OrI6EMRVx5qlc6Usshp/NpnM8zPHTEq8dH
	L9+ns2Fw4tPhkMi2IlNrOG/WZW6OCcQZcgu0XpqmFIm6q6Oo87MT7sgQesrwWmTXN0Q90lnVLly
	YtLMlN9UVcdxcmUg2A9o9W+CmzT8STmm7rDoxnbHA0AVifvx7JdU4NLvUqBXUF2VR1hinA+BZs/
	DNa5UuTdn2iX2+SRUcGX/N8MMwFQ8qvAyvc1mpqceZk4Qa2sDB7g7RbEpcgKnniUbtUcn3OGb0q
	9F9if8Xr5mhsoG
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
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
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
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

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1

