Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631638;
	b=HdoQ25J0J2voLu0e4WR/nZQ/mW2V8dlMolu80QCAHi2447KGHek8/tsbPaz1S4mztvhK
	 zMUpOIijngXZ7Nfg/xltej5FPgaMUOwbI6Je1aRRRxRaJ7VhcCBiEvt7CtwKc7AsNXUw7
	 +3njaV6eVVOYVfDZgf/h/fSiq1CoOj8N3g7KdLSDhkK3zWpbkQXsmaoxWUPDGOyOPNH2j
	 GQQajnbf63/tgjJuC7XKkjvkTdreWs3L9WBVSyWHMGliVFykEkwQCGiv4sTJlzROekgHF
	 rPqjKtjtwudws0R2YsZyxiEcJrGl30eiH9+ZJrPy3OPqs2kZW+/xnkAnc/U0kawJxpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
	b=FLdu5BzOmEV2kdcsEn+qtSvr0Fz2Vjrevh5L2r5CnimCNklJ8iIYRip1IH6tlTrbPXjT
	 ROCCXS5KxOFkaOGes3332zxx4Ioy3iDX8C+T++f5sda+oibzHYes37+nPfC7ovqJe2+Gy
	 68IB+FGOO4GjoVJssVRaz4egdk5bzHgLVjSZLMpBJqLbD/7ftOJBQLtzcK3nKEQ27++//
	 NpGc2wi7m8EGoUmcN3l9VjLjR/1rUHxHZRt6i79Py6VWjwfVaEUEBWE3YfGZrtwbU3eqO
	 2Eu/Y/xEzHsrY8vg3vYMvVlKhEfrQQPxZS3cCFdNo6pezZEq/iYLziqUIVVlE30QIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkteQkj;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA7A606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkteQkj
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2e9ae391a05so19722275ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631637; x=1797236437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
        b=qlkteQkj39ZDOBPuMLyJmU3HrQ0uzsDNwN3wh8auCoD/oAJohG/WdxSiRGWZOVdsYv
         2jzM74ATCasc1iwugPvmv7BFJVpmPtPRJQjN9f7wiS/QQWFy5PtF0+60S9Mey+yN/eIn
         OoUdaXbmPK7Vfrz1auZkFSlYQalarguE7N97qeI2uNL8NNo09rdTiVy7zhN333Q6LNhr
         9T0AihdVy7rrZ220cP2dEh/XDlTzjONw6lCxFliqQlB5kS6OKfnAvrBuBCsJP11TuuGP
         PzA16/LwZUsbkZzJqaZXW7uryNJYysSgPuLVrDXpMowRebzxKZaNlllzzcovw04or3Yq
         GhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631637; x=1797236437;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
        b=pYM4kEDiRr1g+sBfuqcDQf1OsITxG/9enNRF+CR7TQXlgawMKFGKcrtFbcWYC94H/x
         UU6uVBGC72fDXsbQpHBRy62PcWKepHicdup3BFPfFvwhaG3vM01i3PqeVq9ExKyDxxS3
         pPekvcEo6qQ4F6zbY6wn0HdF3oJUcCcgfadAPmTAV9o/N5cWVawEJYmZemrZ6u47NB5+
         1RiinvkNIxrIAHSuJFCpn5kqz9yrcRvU+Ad9xRAONdBunb4oHk4dlwU3OsfAlpr1osPb
         h1z12O6oUDzH0GQi0VXcns2BDwudYqR0etIf5RPlKjaEE+X3GjanTldxQOe5CnlikbSo
         B9zw==
X-Forwarded-Encrypted: i=1; AL+hErFqP0Qp1V7FCzkf9ONIPvbqZBJ/p3tFv5bpmt1t9YDuVkNNpmNfE5C3m4SbXWB2vwv5VHQZIweKY4RNU8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNvOtWhrGaTW6HGs/ddMyOWvfktV4gHhLZQfD9S0bCUygNJVy2
	ciPQoHJozwj0WA5uBN83vwZZV9PLWboB48DXF6diuNy10QwzX1rFoBzG
X-Gm-Gg: AZFdTZe65fqeGHXsIvFowefCp058KfHLy/fb8yNSCdVaJZ0AIEMwpSp5OqBUi1+qs3d
	u0PXCjQfw1qD1EuMaKv6rCzLz7kkXspaQ3nsb1y6kLneFS2Dr1XrT6zpbxZJOjDDWYbyZyBZA/r
	6fhG3Sfch4fP4dpA+t1zcXAlCYoBsuh/TS1R2PwawwDMmFNEgH6MjHScJKc0OcjM4uglPdYJemU
	Q1J04VE4y9W6IJIy4Uqz1CkNMMaU6X77r2EO/076m09OgTcdgHpRBflb4zegji3enBxDbrkI8AK
	A2RAvZsZojEmm4TWn5jquEGAQ8S7zRxaysf3apWdoPoH40xGzgPZoCxpo1Sunuvt4N5IZVi4RR7
	q6HdyUvPrau5ZjIba1yYkr7foA6WGGCFb8z+dxW8W8jUheiDEni8I7w5X/5forOg7wGUQ6S03Vi
	Mgux7UXqJurW1GJ6rNygu5pau5IV5drHL7kADyrULFBLu5S1k4b0ld3s3B4kc4RzaO4r1vLQEBi
	HQGOXfkj9tm6mxJ+efKTIhdnFNVDpdwG9DjjWf+cdaiJJUN5An5yJlMdw4XWvconYFfwJ1e4ej0
	B3UEKJzPA3OkCv/6JsUpoXtxOy5rcV7siXMq+Q==
X-Received: by 2002:a17:902:e80d:b0:2e2:d3ef:125 with SMTP id d9443c01a7336-2f1ba05c5cbmr68484005ad.5.1796631636894;
        Mon, 07 Dec 2026 00:20:36 -0800 (PST)
Received: from rcar_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm46004395ad.48.2026.12.07.00.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:20:36 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
Date: Mon, 07 Dec 2026 16:20:27 +0800
Message-ID: <179663162752.24100.13035726939700918674@gmail.com>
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

 drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..d0695325703f 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -517,7 +517,13 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 	if (common->base && enr_bits)
 		rcar_thermal_common_write(common, ENR, enr_bits);

-	dev_info(dev, "%d sensor probed\n", i);
+	if (list_empty(&common->head)) {
+		dev_err(dev, "no thermal sensor probed\n");
+		ret = -ENODEV;
+		goto error_unregister;
+	}
+
+	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));

 	return 0;
