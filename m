Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152268;
	b=koS7iewxzwezenBCEp2R5bebRuPCBSr2PJbV1JtcO0V4XyURRBWYUoaRiuSjdACWKzg0
	 VpJszsi44ixlbEKvGPgFToG9doU/PRmGNf8aTEHB6xz9ihh85f/wblSCS/Ilpbigm4UBn
	 G70tbDopCro0NvsnOMePflTsD9lobuSwv3DURKuO3SKLyJ7Iv8Cuy0yVpOO+vFDxt7Jyd
	 QvVLKt7MyHrWsjn3g1DPefdNI5OoW4UaQaBxvLMldFPLMl9RtP+CmiJ3zW8SHyJC9ticZ
	 IpiyVRJB1CpxdVYdstT68aDls88fH0RrGrQ/eLrt9IHtii3hVfQfc2tMDwOTVXScX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
	b=YlrOJu8puF2s8U2vw9+ygdoMcqlyJePn8B3JlqAAYtoF62rnMsCkR4MharxGwyBhuXzo
	 psRAJ2b04nxGOetrJStcM3LODOUYPP2clh8wd0lNU4Rvz7rblz8Oogi7C7lJiUuR5J7hR
	 CPy+lIvkQHn8lAwb1ek67wrAbdZLYTXDraCRJoxR6Jwq/T9QkIG+qJY+oKk3qt0rfjNDh
	 Ym2Jr2bjKwT52D1t2hY1TztRs3DHTG1u1M0zKgOd9iKaPJ/6ZPalQab3VnJA6vBk6A+uT
	 cjtOOfqijVRMNUNkD59TuOODQS1tJFZpkgChremzAe8HoJrDkutr7qQbPJE8tT1ggjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0F6xklz;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE62B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE62B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0F6xklz
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f046b0adc0so13646455ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152267; x=1797757067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
        b=I0F6xklz4QtrrHQQSQrVPM8+ptg7dIYBwYTfiRTM2BnlNBkojfpQV6CPwPKr1E5u/a
         1FaGhv2qiOiBW/kFwv1wMPgAXFEc5K9XsXTJCB8hYzPSs7AB6kAsCeSzqL28o7j+T+9p
         QeuOPQjUpSxI41UwXk0tkqxbi2WVDVf1URY57U3Bcvud4E02jukZamib+ht98gkPkc8L
         7byCTDmGmrq0nT6kYMMmOc4jWk029S8DVMdh34tD6CDU6wePyX8Ua4pwpD8G/3rE8269
         5Pn2GHMJ81q3axnerPwva1cg4i+KvrD8sI5n2wESn3MbmbUxloCAWECH/MhepC3tGS27
         tF9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152267; x=1797757067;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
        b=ElQwWmwWqVBqfi32idMv8Kw605zDMXON68iIJSpURBII8SltSuzTMwA7NZA2LwYL+1
         zrtpmJQVAIqBH56lenrK5x4fO2dyByNFk2Em0BK3GE71j4WcTQ7z4Rc5w9Nhb4So9wcF
         YDEfHhz1uFHOsdvwzBPs/7rnqoalbqg9YOFm9xNbChhdJL3NqBjZ0efF5Y5Sj8Y5tkka
         1m/U714ysWstqPpebD/NtCJbD84W9SmxwQSQWA0v8d2qkR/COQUGHmG4nfgwDzvYS3Xu
         5dkctlCl7EAAPPAtWP057Vbixyrxv6iMQN8UH9XiTsmOjl0tTVIxFrjGv7amLn13nppV
         FM+w==
X-Forwarded-Encrypted: i=1; AL+hErHR4UtzdveZ4C/m+gBl63zHjyZbkq3MWNiI4TZ9Fo86Mr/T23zi8guW4BVf6Wc0u+kZk1dc6G1LfLq0Lno=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbwxyuD2wmC4Z6eX6ovXdrpntzg66wWmQZiwvDSWRlmRFJvRV7
	q4iaOM2uNKxAtf86VbuJ3VQCPMA3c/iz6HJgXpO42UyomYQRW0UQsu1N
X-Gm-Gg: AZFdTZfhpphuwU1DqTcEvxgLJ8WTJ+6pEK2oJqySAs8PJr8LVYVc07k+4rSonrLCCgP
	lRZEMQnw56B9RX71icW9sF7GFKf9/wFRxjh9aRlXosHKsuxZYd7j0ktbdGCEN1vJ9y/0G+DayJK
	jIgvD5FbHZ760IZyUR7ZjGnDcwT5u2QmbiPqvpfqAPPPlzkbHXNHtSrT1rGJmifJiEFw3rGR0Xz
	08CvjKF401WY8FL8qzt/Gd3W/xSaQe24X0VEJZ7P2Du9lMVcdyo0vizv1rPc6rqeBZQWA2pj3b2
	vpNCzGAyrmXJN86KPIEd8idXQgfKR1TVfuthLCL4N1h441KpPA/Fj9f1/NRf9JS/uWruQuOZTSg
	bRl42TnguC8jX55oAaBsYr68GdDvfm0gAiFY48OQ37Byvj48nKKAr2utewOQxY9jIY+hLqW9MfK
	cnE02DUg1UjhTxea8yFe0RVOg8Dj+G+OuDw9EhVYkFg/GpZS8gepWFxlARHOImY7PoLfAHybfEE
	iaeUL0sFnYy9AzPf9MBd2jm2eeILT6ZVj7DF0Z76Y5gC3p0dodpQ/EJt5zE54ItTO2PS1X7GdCj
	BN7ZytEJrANia/1yaCr4sP3sk/i+QsN+zBVknSk=
X-Received: by 2002:a17:90b:33ca:b0:3b8:a67d:914f with SMTP id 98e67ed59e1d1-3b8e06e5662mr2751828a91.43.1797152267063;
        Sun, 13 Dec 2026 00:57:47 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm10932676a91.7.2026.12.13.00.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:57:46 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, haoranwangsec@gmail.com
Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
Date: Sun, 13 Dec 2026 16:57:43 +0800
Message-ID: <179715226392.23336.3706446720418829392@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Wang Haoran <haoranwangsec@gmail.com>
Date: Sun, 13 Dec 2026 16:50:31 +0800
Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed

rcar_thermal_probe() returns success even when no sensor was probed,
leaving common->head empty. suspend and resume then call
list_first_entry() on the empty list, which returns a wild pointer into
struct rcar_thermal_common rather than NULL and crashes on every
suspend/resume cycle for a malformed DT node with no MEM resource.

Fail probe with -ENODEV when common->head is empty, and count the
sensors with list_count_nodes() instead of the loop variable.

This was found by static analysis and is compile-tested only.

Fixes: 1969d9dc2079e ("thermal: rcar_thermal: add r8a77995 support")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115018.3227372-1-lixicaicai@gmail.com
v2: completely rework the fix per Niklas Söderlund's review: fail probe
with -ENODEV when no sensors are probed instead of guarding
suspend/resume.
v3: check common->head with list_empty() and count the sensors with
list_count_nodes() instead of the loop variable.
v4: move the list_empty() check before the ENR register write, so the
registers are not poked when there are no sensors (Lukasz Luba).

 drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..23d3d96c87eb 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -514,10 +514,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 			enr_bits |= 3 << (i * 8);
 	}
 
+	if (list_empty(&common->head)) {
+		dev_err(dev, "no thermal sensor probed\n");
+		ret = -ENODEV;
+		goto error_unregister;
+	}
+
 	if (common->base && enr_bits)
 		rcar_thermal_common_write(common, ENR, enr_bits);
 
-	dev_info(dev, "%d sensor probed\n", i);
+	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));
 
 	return 0;
 
