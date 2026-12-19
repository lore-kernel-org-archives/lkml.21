Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706212;
	b=Pvf8GAHzrjbuNEY0TMMc0OAEeBTRzu2lNBzumtqfXSsy1K/PcCpu8cq544DzyGEY+xoR
	 JDz6JtbiYYJxP4qWfvCx8V2+1anRapCg7030mzwVFiwm/QZDZQeVAjiMCZz+uaPBvu8QD
	 lmBBEuQZJKO6zEa0vFbSJS9xWBw6bfSHme6HzluJNB3yfMsDY3rihhyWlykdmQILd27FW
	 e1f6Efi6USLgYKT/Kw1ujeIEjrPb7K2h61c64Ivb9DofBnPX+7qZb4dSWrskbA6VWWtST
	 drNRSFsnda0ns9pKQKOSPWsCguWSG9Hj3O7Q5yk9wO6MKYGlosGzY8aHj2+qUbyvkew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
	b=hpKT5iApDhoD2LrKjbnC4Hc19xwybwTVGurUMUJdoXfIRoMcHaDAdbtly+5y2pVXmX1E
	 h8x2CPJ/oJqw656p/2n+mtZg2+oRira8uCuwH+Cuqr4eqLKE6YywmUJWYe8h3y7BFv/kJ
	 Vxf0Nzs9ZKrwmqIyVw9sZoaW+kqEt6VC9s0ktGvY5bfVottBgSGNfd8Cwb7PGcHIdEekf
	 fMya1PBmr6CsrbNs+qqxqrqcJxHfCWYO4Jks9LQpBfRPrEFQ+Xa9UDmkQ8maQZKkv1ydZ
	 zu4Fp2axRqiydxDmiXfVirNaoNStMI0atZ2lSeRQy54W4xVG8/oVisjDP9JzPmgF9hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FC4606A338
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FC4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1396604a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706211; x=1798311011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=oJKD47ICGWWFmRRHZd+idjlnPTO76tzTewVMsAhklK2kOTRdRTPOXbf5P3iJlJxwCx
         suY8FfBfHddaZdYr7+Y17brFkUFECIgpiRy+Y8PTT/1QAjzyBXG4zDqciqUszTk9U/Vr
         xo4jKeUztUSNhWatphPrlT1ajGET0KOR7ISUDtNq9LaK6aVKBuP07n/PSOJi/F29vluN
         5rWS0lXDtQnG0VaOpBwA96slmIra1kAYYR93yQjqAAKW6DnNEsjHfg3lRxkot68UyIkl
         /tBglsgRBtNS9s03BZJ1W8Xb3JMe32E3lftF57VbPETJkFHm0UjUN/7LHNnlzJe1siqI
         R7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706211; x=1798311011;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=EWf2p5dJdLBynrI64rH3AL1/iw9d4cbWlpRzykGU3qo7hJen3giA8F3PnCujH7JLSQ
         i9hh2U/z45vljkqfeYvdX6pF4z3f3ufzGdPyGliie1+/h5TukQgGljClnyNcOS+tFULf
         GEX+frW6uFTO/jUzk3RccL3K4v/sj/cEYV/C/p+Pk0SphGB2zwnOwvRE63n/U7jU8KgB
         iAP/4yBCqF7X3iFBOYTb/koQGDPPz4UtIMJen5IfyoYOycBtnZXCdOSXOZtR0VeoyP41
         9YjlOde4B6exk3OVe5lMdQRsZFdb+h3FZzo6VgFxcxieA5K25me5EsU+7j2VifxlQHJB
         nb4g==
X-Forwarded-Encrypted: i=1; AL+hErF9Zm3OvHblnV0aauNPI7+PAvo7lZJMihA74kqGhVXCKmAdOO7jdDum+snoT1d1UKD9tveVnZNLWvohvP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMLmTdpvNyBtZLmg/ablvksN42BrcKXSzsWz1h69rkkSNa2YXE
	UXlpY2hNs6Sao9NpJSfomRKYfvuvIQU7LI+bX5esGPahY0H2U2McBAPr
X-Gm-Gg: AZFdTZeb2lOZFvV6fTSBcjHtFO/VhG47OjtuTbpfMcC0tmrZUq1h6TMJZm1qFZ09sQf
	SEzVz1uDr9gDaZ6mHlZPZOXQ3T7gARQIx7eLf0vg1hvrEdjUqxm+UcI2YCyt5AUoPT9sB1IicD0
	cGH1FcqK1pjgiwqLIkrLMYfro6SZNUL3WfS+wG8dNP/tlldEbsyTx+b72LaNrShEqVS5BYoKTC1
	Vc//AC2vRkJRqj2dd7KjmJIv6+eSC3AamdCZe7nqF/EWEAdN7GI4yuZWTfa7CjLrCUPBJJa9jsy
	Fdm7ynv6cyTC6txj1wDT+17OGpbTOpFlSjJRbm8eqQjxhzJi1tmACylOeMI2UpXe4k49BEJnK7Q
	VNs2KuiCCh5r4Ou13u+EzYJplClPK9OvYDoSCYsSazJtHWB/M/2rvvogqtcCIQ9EUzEknt+QgHv
	w5oGzsnfw3FUySSYAneeb5jVw0gUtwbZ9i2UxzEpoMZ5hx5ouM9U6SbeiYp8FnU7U59xgt+Z+ff
	bQUuwS4H7lT2i8mI42hvl3rwfNweSSnWS/18hauCLlvO/Pq0DtFFMohxokuexdtBqRa6nxHIPuS
	CF/FIKiR/bEM1HFXc5E/AkPFYSYcVOACY2ADTtoBNl75eXBkRYopYmCgqQt8H46RHjINFKHXBVf
	YDWSGbdI4TLBxjBBsZtfnuwRTdveV
X-Received: by 2002:a17:90b:3c8b:b0:3bb:6668:32cc with SMTP id 98e67ed59e1d1-3bb66683d35mr452856a91.47.1797706211284;
        Sat, 19 Dec 2026 10:50:11 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:10 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Sun, 20 Dec 2026 03:49:49 +0900
Message-Id: <20261219184950.913310-3-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..d62bbbdd8847 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
 			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
 			u32 pairs = params_buf[0];
 
-			/*
-			 * Check config pairs not larger then buffer.
-			 *
-			 * Remove 8 byte header and each pair is 16 bytes.
-			 */
-			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
+			/* Check config pairs not larger then buffer. */
+			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
 				ret = -EINVAL;
 				goto error_return_buffers;
 			}
-- 
2.34.1

