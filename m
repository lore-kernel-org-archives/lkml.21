Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683365;
	b=JzMSyhy13CitMsai8V2mSNQ3lyc60zz+eO5WZ2yhbM4zRySVx9cyH0xheoc8PcDuAFLt
	 nQKEh5XG3dV9r0UbryIGO4nKagXChRg/JgBIkP/T92AnppBsgRJBsmEyupRmAfAyhWPpY
	 2XV4jIbAjo/yHUvEMg7EoNjDyqe+wfz3yWQpf2/0IlKU69H86wNZAJnGwOz3uRPLLdkj2
	 AxwcemTAuF4mcFUdYBxYlG4gNaLQ9WkS1CU+846HbxwFoe5DNngFQb0EN9Qi/ZZJo+zjc
	 yFojB6zHwD+LO38PyWnbk/3QxpvE6ApY0UMYHGCBtMuPZjiIjJ/IW+yxxeuxB7bAO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
	b=qIyFU1cpgJFj18S/YcS3XCALhDaXP5zO3SpwzPbJxqdKJiz74Z1slLVqQZvUHwjRrM9x
	 Smh8Twv2teCXxv57mu0WBOSqfBx3FuNt/q5wD2xkh56TietAhEhniAXegzYEC4qp2KwZV
	 r+HwmCe9OJbu38BwEMHkL4OKfBl5o4XfJbHSrkOzdb6QhsOYkhCOklZi5RZWOkXjs1oAP
	 IHy0L0H0tG7r9/1lN3ynIp1c8Rh5N5pQdcnup3K5bOtDYEKIHzBCATjQamBlJQ0q5pZiP
	 A92ZJqZm/yXUfZnyLl5uliLRP9J+VXabCKu+sdh+3PJCfUsszcrN9Dc9yCQGWIuEwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B644606A6A2
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B644606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5602618c178so91913721cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683364; x=1799288164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=FHcVT5lpu4NSAVicPH/JhxIgZtmEOtufFgfy5E0/8iGfMyl4vRBB+9I/VmJ0bvtyVh
         q4MysOQDM7/E00kWaerXrevg9/HcpcuEM7jgtR+dWgKFhwSOhb5VPbsNtSoxrZGtmj+d
         AbA6XDjtR7rC45dTlhEaKFOx76/oS7IQO2wZ8dCsRP/DCfLSQWFKFHt6rhUnVd/9fOQB
         opoQYqpHHSU/YabZ0GJSoSXfBTvkUVKZRW/IIytoaRdvJ6Y4UKYa6i8DCyj7M6thfs7S
         BkOTZsu8ERAMDMUz97J2y0DjDpfGJOXEme6/368kHObcpsoJiTAw7EpRtwOoNSh003wb
         vrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683364; x=1799288164;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=FsaCtdufcFyxeH8Bca/DuKZv/FTF6k3hKYP9ODQHEoxmkD9I2ZZY1hDz9yIWqrX6jA
         rlWiXglFcYFBqzrEdSEkVb/VzgxcZPwhNpVG+pMvm9BOBVsHuRsU8NPctGtYIqU2mk+k
         YqhGSrQNw6qVIyizQ0T6XjubHVziTgupZMsi+U+5nHua7wXoqb+dXZZl19rPjH/ln/2W
         VIYaCEDweKRDPgh1JQBxEAvC/slYBANWLhcddvnxbMEh23LfkAZLkzGRSytIbtJjnXs9
         1uUpVRi48QggKQOUqJUhT8fNGHRY1uMx4dFa0m9S/bhLoxCTKVoBRVwYu/jgA+If8MyS
         5c8Q==
X-Forwarded-Encrypted: i=1; AL+hErHCeVwqrJyvspHMrpospy1AHUC1T9oUdIoCTqMa5ke7vRinwppgQzNzSKYyVh03+PQaD5ILmQZAFX+bf+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYqRYBi10FXYQjQpTv4yZfMhtApTnk9WUu5TStcUCgjvNa/aqD
	p6i8AM34Lo+w9LDyQ30h3mwfAViiYusIDY0W0e8zwSngCgp8QcGKHGrI
X-Gm-Gg: AZFdTZcB0IEY8xssZDXTmZh7B2U3P/NfDiOy3cjWlSd212aoaqmHurMVqlDRIczsmu6
	AEWMuvbq3Ncrza6xGOYy0fK+2f1f2K56IjL0xLBNQgAq91hgbMGs6hhCOqs3/IWfiXuw9v5gLWp
	Jsm+p624qykalpGIreb7bCAvkHJgYrShiPt+FPLS+eVRXMe+c8lIXr5DOBIzQ32YBgu7MJnIWCD
	08w9zyeuQHsX5rsiYB/Y7djlY2fmVp3MmovpCZUHpSV7A/qzszyFh9sWdNBP074a6t4C99wTc5V
	gw9nTTR3N6eLmb4CE6l35phIfdSZAlFp9ZZdHcSJHcGZeQ505aNUvok2Gv4FZGIYjGIDBHtTDMR
	8pI70bzgNvop5PMCQyforBZtdjxXQmDgp+7pLdiuPaf1GPq1sZiD+P7sDny3hxnEqzSI89mrToP
	6rbvIe028aGA9sA90p+6BmebheYJacBqaiZvJzwbE1nxBMxH96vsoakHHliN2i+jpBPbFcKLrVE
	L4pbJpswr4osbSf1+7WZ8uSWsAFmOi7XUc8fn5KdNC0Ky/KHlz6rePh+tmpzHA1rmd1hnbsUUx4
	CGA5NUCUgmhKG+WHJCMj84qFiTKdVr2F/+TClEOFtYrEnwUtRm1fQ4iMd3f5Z9GE7Vc7+ITsQQP
	V2ekb/gepI2sxyOgn7Ckf/rGlRf1B/DZxHJWD/87wvEa9ixNQEVUoSNJEkz8l
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr488047151cf.23.1798683364047;
        Wed, 30 Dec 2026 18:16:04 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:03 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] MAINTAINERS: Add an entry for the Exynos modem power sequencing driver
Date: Wed, 30 Dec 2026 21:15:50 -0500
Message-ID: <20261231021553.365721-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an entry for the power sequencing driver of the Exynos Modems 5300 and
5400, and for the bindings of the modem PMU and the S5910 clock buffer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..ea193d22d96b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25323,6 +25323,16 @@ F:	Documentation/devicetree/bindings/mailbox/google,gs101-mbox.yaml
 F:	drivers/mailbox/exynos-mailbox.c
 F:	include/linux/mailbox/exynos-message.h
 
+SAMSUNG EXYNOS MODEM POWER SEQUENCING DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-pm@vger.kernel.org
+L:	linux-samsung-soc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/samsung,s5910.yaml
+F:	Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
+F:	drivers/power/sequencing/pwrseq-samsung-s5300.c
+
 SAMSUNG EXYNOS TRUE RANDOM NUMBER GENERATOR (TRNG) DRIVER
 M:	Łukasz Stelmach <l.stelmach@samsung.com>
 L:	linux-samsung-soc@vger.kernel.org
-- 
2.98.0

