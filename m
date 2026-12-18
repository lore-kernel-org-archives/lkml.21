Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566992;
	b=jn1OpQ6WLO4hO+Sfhbf/g8V+VcslFCCzG0zUpDRXug7jF6rz+1oN3Ohp1Zcvx9oi4K0D
	 jAUy+Et4yK8wsXHCArnDnREjmn8iCpo7k7TQfAA6G0dmEdR04NMJmdbYLZBB0OXQwDszu
	 3CU83xdqSx3qt6vpHA+0yBHKwXZU48F0hDdYewY/H7fhMJYEAvSg6Sdmkev0gkIClu5hB
	 bzo/GiLmV7K3GorIskKntAezI7LbKysONlUbByqvo7R4G3vpnJzpZ7wUCtMxRUczRdQr+
	 KMOQgGAAaJ1tnZt9DE9DfFDOOaLGYTARw5HuJJwgiSiDMYCYuoEsSwDHJ53/sZK3zZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
	b=RA5x/0EzjR7AUZ1jxrtuG5aIEtr59AYf8BPsiyWcnx/umfNdm05Wq6GfDPGstB5IC9Uz
	 lXg/XnEtErzcAH1RXcIt8WyCSjzYbBQqxeBmQ3OKGprkDUOo6OPt9IonQvuwgPVLqPWi3
	 Dnwj0Zg51QdDKHGnjG2MXw3Zpu/pxHqkTP67qPrv+pkq67+9dZmP+Qrmh2ug+KVU1TMR6
	 /V4C54nFf3UcQaDlLxzS/a2zIOdHXApcqtqJCv01T7UzNrACqrn+drywhmTctJB9wr4IO
	 M9C1Cc+lqa316Mfh4FSxLDzRjmD9U69aZbZAhay68UcBO/WsXY3nJo2+G7vkUwC9nUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25E7jw4;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CD1606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CD1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25E7jw4
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-85a5455bd3cso850427a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566991; x=1798171791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
        b=T25E7jw453B6gdT9NDFv7jHAuNT8cGugehoLZ8oKC60Oi3Da5TyGOB8ZvmRKy/Y5kh
         LVXi792MAdFzSYXfeStw+yDM7SIhP3lu9AOUQg02tgHhxWloUNeCfBef5MM2uoZoO6uh
         i7MSZoyERWvTbRAxcyYKhr+W5GktinErO8U2a+R0lKs5q3tn4tEcQ7iwwzKUtwO0AXLm
         eocFlBaisBy/FH6Y4Jp5Y/Ui/M4nf/mn4qRwRhCMAyRNUzasjSxdB5WDMJ3IHA1vkVvN
         ROWgysIA6atuPTyrHQyAMzBi63st/NT0+04yGcl2+nL5+tYMEE4wY9V0AOglW0OkT0k4
         cM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566991; x=1798171791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
        b=P+hbjcx2Og/U7uxAZ/e+gGqTUQ6GxDD6vpB/9lKhO6tBxxEeeoq6Exe40SKerydcu8
         9uFj79gdYKogmklFUuIfQTyQq/kJ2zOOXjft5/IyrmotdTsQG15xDIw5St60glbzULjA
         sBi7rzZls8jvtXfvf8JokHqhzc1qVNXdq4QKuiW2yJMOziG0j3YhYy0/gLmjIANpiS1h
         rjOo4zvKyZP7E8ZoNvGQELWEcI10TdEN8bbmaQbjXie+lc2BOchJCZNqb4jby85WhLEJ
         8YZUkK90GeOuu6IPojq9SBNJoDoShD6hvu2X9jL7AHIRlNPcRlnCKO+BvC5cJhdL2u+6
         BVVA==
X-Forwarded-Encrypted: i=1; AL+hErEFhU3PjoZxxMcsW6i1AmfJhjJArXcQTo4HNSe/S8loWCF42Hc6sYmkl4IeLWd1YdnJ9Vubf8bpsrbZMr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVSGORYM38EMbiiJHmICN7mnNhPmuaO6mQ1C3lLeRT7rRIDhEn
	NyTmV4HpPJ//YcRyDisNzROKLXcPgbFN3Md1sfbQ83ybcK8hpL2/z7sn
X-Gm-Gg: AZFdTZePGbAYJMjDXl0i+JMk2WD+IybEYajyh3LI9mWt2MryAiAWkljHrKMWUyO6Aqq
	n4PvCRAjMAPh4TQlU1nB2s2BvPHhgwiRdkqZx0OlURNpmohIUzwyHkhpFCy9BWlb1A36CaYVwHV
	zCKdKPdeqxdmVnJzWu+5/lC6gtJ0Pksnq7841YtwgP9qpnhwE5ZvTmRjZCJX52753yaB0QMMenQ
	jlk51K3u2KDS6mCAcfY/XaxhO364+Kei72LhlFwtMPbMgZEW1GZZqzIhUS+AJOwwVoDSbCKb3ZS
	8vOR+6aLW2Jyh7kCEmZDTo6hXkuXlyutfhX/+2wrluQQws1FLjuklQ1Uoepcw2+YfevybDvfY+v
	8za0QPQTy/VOrk5UKj6S3vkRE/V0ka0zb6XoOEoUNQvp+JifJHZWJyAbqe+dQPzTW6iFU27Ctae
	gFodKcvBZN12V1blgLrUV/P2eFU0VLfqqY6Hvh3IsZm8wVkvS045r4vxdLVdT0fPcU0zfGYLji5
	+kQEHH2h0dWz+4KwzimCJNCS2eZZYvvwocA0/ohPorizS7Ee+IPUe7GxXniRLA7kOQwhaynGOFI
	HKcki4F3kF5WnAxEL2SWY84+mUGBpbkvIZ8q+lZAJsxH9PphMU5S0d8X/UzDT9p+hl0c65IxbVH
	sbOHMiKtzr953E09Hyn+yg2l0kT5Bt0QpsdBFc3sTcQjiHjNupE6s/R2grj8PlWe7jCEf2AQgQU
	aWBxwLnf0DiM6l
X-Received: by 2002:a05:6808:2204:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-5827266c07bmr3095695b6e.14.1797566990685;
        Thu, 17 Dec 2026 20:09:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 2/7] clk: ti: am33xx: Put the clocks used to fix up timer and WDT parents
Date: Fri, 18 Dec 2026 04:09:20 +0000
Message-ID: <20261218040941.1617552-3-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

am33xx_dt_clk_init() looks up five clocks with clk_get_sys() to move
timer3, timer6 and WDT1 to other parents, and never puts them. Each
lookup allocates a consumer handle, so every AM33xx boot leaves five of
them behind, still listed as consumers in debugfs clk_summary.

Put each clock once it has been used.

Fixes: 45622e2162b6 ("CLK: TI: add am33xx clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-33xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/ti/clk-33xx.c b/drivers/clk/ti/clk-33xx.c
index 9269e6a0db6a..9a8e4de0c683 100644
--- a/drivers/clk/ti/clk-33xx.c
+++ b/drivers/clk/ti/clk-33xx.c
@@ -294,9 +294,12 @@ int __init am33xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "sys_clkin_ck");
 	clk2 = clk_get_sys(NULL, "timer3_fck");
 	clk_set_parent(clk2, clk1);
+	clk_put(clk2);
 
 	clk2 = clk_get_sys(NULL, "timer6_fck");
 	clk_set_parent(clk2, clk1);
+	clk_put(clk2);
+	clk_put(clk1);
 	/*
 	 * The On-Chip 32K RC Osc clock is not an accurate clock-source as per
 	 * the design/spec, so as a result, for example, timer which supposed
@@ -307,6 +310,8 @@ int __init am33xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "wdt1_fck");
 	clk2 = clk_get_sys(NULL, "clkdiv32k_ick");
 	clk_set_parent(clk1, clk2);
+	clk_put(clk2);
+	clk_put(clk1);
 
 	return 0;
 }
-- 
2.56.1

