Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555048;
	b=kpDzkwTxY6Eg6JvcCdDqRuTnEHhCWNP5ivMJrVvIs4qvBw8dWqT95Y7O9sHzoVdgczhz
	 IbDAolhdkba1FUHFJLfzLwwVUUiiGjAZl8pJ0RNhH13oUEXRtVrHod6+QhxswyqjzgXVo
	 DwKuHdD64yEOyiEqsC9lSgQAMKzA9LD8sIEBqJ0D9hJ1cnvT9txs3oeb6YOoqqvEnnlLG
	 4Z7qSTE2zxM79NcXg1pJR78tpX2PIBVPyiKv3PEnPfSFGWbIR5XRuj6fmkF5AHQcF+8jf
	 t46MoBAkbZPvil/K2uqzAPX72GiDm2pIEXTSlUhQhjVrflhLknVzI7JPq/tBgB5bR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
	b=NYWB6uzSMYglij1j4vo3ex/P5APylrzLIz4lN9VMLNLzjgndGLM76t4CmKFdMF/fFSqi
	 rZu6MaIOLJwYySOyarrnf2Q2KxZTypoRLDPHYkBddq4n7TmE/+kmlG38cHEbtxKbK4xXP
	 oWAnvBb0RkWAG/6KSnXK/SU2TWfRc+U+9VzWfDvJT/fnGW5ub5/PLxDU5cjNijCi9Q9Eb
	 H7IrXIiYy57xoikqr6hAmpigotyIIZu22d88gpobZG6uhVk5qcss8+Jl6SWaeysVj3BIu
	 3PZnODUG99qYsT/36npHJDNNwbYx3tuwlJEgjG0frpEEOWNHjFDBhd8S8ie60BDtGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04AD606A329
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04AD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1838748c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555047; x=1798159847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=D6Qv0ZtWJMR2DmJBiUs3SyEvMeXM5YWJJoJpAAj/teCXJFTTLPm14ioueI042NxQX0
         suVSIWQC4CDZxxK/5mR2X8epu3x1YdOU3o/erNTBZ+SRdesAJjnij4Q1FOguvjjFi4BX
         5l/b7PUcd9nzF+kt+hk0VShChO8UnIvPyq5kqVJAQ/YN1UzxgI4+TA1XDoEtbaTISyTc
         X6xnxSWmOqGFwVr1bPvlJMCgHXRxUhuFAyaZE5/MsMATf0McHfysY+gRcuo97lKYg41e
         RuJnGAvqxqD7B0E8RoqlxoaRxH/SkU6HR6roo1NHG5P5do73COzLBC0CgOrr1Z5SiF7+
         YKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555047; x=1798159847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=NUUpT0X90brnHeBqSdv1BApGUnC9Ji2NZoEa7azZIEJsSH2yXr3m1jVvPbIj4eIOL1
         PnOjXAg7SBwnXLamAV3VnKNyAW/NpZ267BhGdwJMhVukIUa3jppOjxbvAeMlHfh6cby7
         iDRpver3OcqKT/v+Z+AvsNsHyqm3jy/ttDWJC04VY//6WPN7n9JRJVtQpJgPUEKVsU6f
         kyd/yyviMk6G+fM9i5Yhm05ylFjFJuGhxKWhulEwW10OqmSgGGKU5I0xQI07deJbZ2IW
         u150/mL/hij8+jNxry0P+nBf6T34VedFPtHIb2PbUo5gajY2uYMg/z8b8npbfT6DfrXp
         UHEQ==
X-Forwarded-Encrypted: i=1; AL+hErHGlm9TMieK3K21EmGb+i1wSs/w5QObAtU5x3CnHBkkzpjKDdOqedNyiFhJ72o5St+N7/HuMAIuQmziJG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4ik8fretRatGkV9HZUp5TjAqsSHf0ttwf6pMY5wAqnw4kI4YO
	BvdaKi5EtCnyYaHrh8vow8F/AMTBRClIbojvCe4Y1zv+JKPcc/ThwAwD
X-Gm-Gg: AZFdTZd6e4coS91EcGDM24PKod69EnS4yQCIq9eDmq0YjZ65k8lm4PcS0xGCTBngl2m
	kxBzF50zzXgsFZXzsSbYoNkRb64PMob58Y9UnQDU3AVK+0IEo4isc7v3jBGDv1lRqEdDLDIOsN5
	kQsN6B02QmSeRUjChydSyRuEyoPcCuKwhXRvWdmw1YmM/JIao7zglaZB1eeq/O8RDMB5ysmNCB7
	QJo3VCspCDHBS+x8dPYedWZPH7ONyb1YcqU4vZTORYPrFv6Q17uxwoRAAdZOJ9COTdbwwqG0z8Q
	W/2x18UP8CrbhpIqSMiij0K+tR2gVyK2wXFHtSg4fiS0k4qxqwoEkb1TTkoZVravSsahJ1/HEi6
	xFZwHiuQU4ajVtfYtVLXHE3BEvVBjtXW++GNlddhvbsIqioYaFhadboWO+wR0mqDVdPCRVC4vGq
	j6YkmbkGQmC/kuZyhNH/Ga/aY/DDyfyB1+PK5rGdG7hJz2sjf94voiojOSEAAQb2YtZle3IV173
	bBUuvdPNxbqDAgKomot4Fv/uJ8XeUYj7TcYwu7f8QhAOqXjn2Ht4EylTJxK1U76A5H5fqfxJnMS
	IHSSg9Jt7Phmo/tfl4vz+pz+pLRlg17pTzm7EvbEtLSewuV1ZAQ7XdeRe/x3G+nge6XoCtES+HM
	3aa9oHQ2/4r/NViTCvPgG4x+c2VhftAjRRUu/
X-Received: by 2002:a05:701a:cbd2:10b0:1b5:1005:682b with SMTP id a92af1059eb24-1be9793839fmr371009c88.7.1797555046948;
        Thu, 17 Dec 2026 16:50:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:45 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Fri, 18 Dec 2026 09:49:13 +0900
Message-Id: <20261218004914.72493-3-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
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

