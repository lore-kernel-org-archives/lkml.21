Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116040;
	b=EKDW1JwFjQkGsYHs79LBPOvUABOVu1If5T4ld85SVkcbaHrDdG1vWxMJ+gH7OH4HR6WK
	 5Bv83fnPtHhLa0qsh4NfDFtm2PquXAjTxA49z7vxlzsCUqCB8Bf9n6En9b6pqo9NaeggG
	 IJ9qyAGjg1pUcilFwTMwkVpvU5YwMzaTgRAzq7RX4xP+49Nh9bykujhMWPBLtWDoh7mQ6
	 ikUH3gU9dGIOQlUGQoYJDdIehuU80Bax8Qlp++8UbHMgZT6C5ViY5k7KVub682wNHrkma
	 5FSRWpGhkBhplbrYhWw1CdlePOMj2UDVYERrGydmO8YSI/ltDucjbYy0S2Nuid7oQSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
	b=pw0IfxKbBUjP+4Lqsbsu99i9Dl2vYsIC1kVHIYl/Dj6L87v9QzF6YuwbAtN03MWx1Loj
	 06eWoDWQ95FPft4H6xpTDR+V/IM9N2vuc3nEUVv11AWdOQ3zJlHBzoKeOqkq8nQNMpFsY
	 bWYv1ZRwDaFbSDAz59o5yvFGIJ94XDL3QBxJ+p82w2qv7mMHj6JeRfa8wsSTzqQCIulJr
	 cUBsi0AXAPZ0zYMAXgGNX0+p2g1TroT8m+drD6wMQn+HOIAJBLBv2Sluh9AY0yDDwFTem
	 7rbeiTQtNrZ0pjM97eRUf+apqxbkheZVNSZO5x3MuFAkEaWjpJZ3SaFI+jHaZUE61qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="JPfrisi/";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B76606A686
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B76606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JPfrisi/
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7369971a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116039; x=1796720839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
        b=JPfrisi/USbOYTF0t8CyE+mYJnDyKfgs3JTO1DiHUypCcovcET7LwN6xN+KiTW10+i
         uEOGKAMtT3Jb8q8oXhBKs06EdmjsZgsEOO8nE0Lw0CH6okq7OtVMdXMzJW21oY3WU0n6
         BQplLlxs/7ROBZ0qNcl+YqnMjDkzWKj4d8D6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116039; x=1796720839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
        b=tQOKMHpr6YC3q4XTbk/+urNKYBbuD1G5wR80tqjOUD4KGeuzB8xpLN3yGqEGiyeRL1
         9RzhvYW56bLqEEJZp4TD+IIv6gHVcBQ5MIpnDo4Dthqn3Pecc7X0Cy5dXQp66Xxma2ls
         SB5HwXRZ7Kd4UQdAn0VC/z6795zRO0uwnRpnwF7uotIfGak78dnBxhT1YtOHOZxB5qo9
         O1x1QQ3LUtL49+33Jutivd9cwrRE95uim3q5THp7BtRQH3Uci/TrCeTQ1n+bCnmA2LhL
         tR8ynbt8ztVb6xbcyZ4SpN9dxdHMjzD8Yz0A7vsxJJAlp4W67bQWhTfFw7O6jnvNF00t
         uNUw==
X-Forwarded-Encrypted: i=1; AL+hErFG0/23uPk1RLYXg22ps9ITAW7N0toQmJTZu4mlf6YmnCzW+yurFX9C1sC4J533GBsi6tjWyZ41yiO9s9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3bIdH/X42oVayKperTaUXfxyh20a4xdhaOZZ8n41TlVuHGmC6
	zxzItySIrIolU6W0S8jfkk0lR5B1NBr+UOKPVHVtORigqMzyaWTpu6EhT59TcDP8pQ==
X-Gm-Gg: AZFdTZejTvhBVw0uqS3lvCWbKdQ/Gtlb3v/NPgRGRf8zg7We8uMjprGe6ePDPPIelIU
	qHOUC9ihk5Fl4fPqTY9h/SI1+zAQMbhZpSQmbguXX1GmENnLUt4x1umoruYEwiEZBoB9zs1plxf
	GYalYsHnTK/HYMH/Poz0E33j6FQmHC/aakxxr9qYQhN1h/lND48b8Z7tJuux36Zw7Es8eTjUaEb
	5je9CXdCjVGe3fa4QNRtOzhwKaN/QA85Aj7KICrIme/Knhgu1ieKig55Ojnd/AEbSgeFccJX04W
	JcsP18hBrd4KXxSasgaVoQ4Eoq4Lpl4m3TkMBIhR9HibM0oIzggE9EnxPujTXXXs5H1GZOg0haR
	U13KU+NjG4p+rAK62MKB5SMu7xtiZAbcuRbUdnCFwtRtVNoRsEYnsVrEfnLKTQqsg2aNlEiVTSl
	bCIuo54UuMP7IPd0xCwtMB0U9ilfZzEelSPT/fo3YdEojD64aqArXKOaCK3Fw8nIhb9nSkFZs4k
	sLV6eZlEAdg1jFs2LDNgDJeouAlD5iPXqI4tF70YB2N8daakUw3NM/fhINQwkZSOqiLtGvedj5l
	AOeXtVrjX7irODI0e9+r643V/Jhm/DawOiPEQEcglIlUExHnHPrFsZCGaYC08/1OfpgyQIffWzu
	0GtQ2BxiM6f06cZKJWw==
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b41cafd797mr36845809a91.43.1796116039637;
        Tue, 01 Dec 2026 01:07:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:19 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 3/7] zram: defer wb_ctl allocation in writeback_store()
Date: Tue,  1 Dec 2026 18:06:36 +0900
Message-ID: <20261201090703.1040645-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

Defer wb_ctl allocation until writeback_store() has parsed and
validated its parameters.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ca12c1918aec..76778089b376 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1277,8 +1277,8 @@ static ssize_t writeback_store(struct device *dev,
 	struct zram *zram = dev_to_zram(dev);
 	unsigned long nr_pages;
 	unsigned long lo = 0, hi;
-	struct zram_pp_ctl *pp_ctl = NULL;
-	struct zram_wb_ctl *wb_ctl = NULL;
+	struct zram_pp_ctl *pp_ctl;
+	struct zram_wb_ctl *wb_ctl;
 	char *kbuf __free(kfree) = NULL;
 	char *args, *param, *val;
 	ssize_t ret = len;
@@ -1302,12 +1302,6 @@ static ssize_t writeback_store(struct device *dev,
 	if (!pp_ctl)
 		return -ENOMEM;
 
-	wb_ctl = init_wb_ctl(zram);
-	if (!wb_ctl) {
-		ret = -ENOMEM;
-		goto out;
-	}
-
 	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
@@ -1370,13 +1364,19 @@ static ssize_t writeback_store(struct device *dev,
 		}
 	}
 
+	wb_ctl = init_wb_ctl(zram);
+	if (!wb_ctl) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
 	err = zram_writeback_slots(zram, pp_ctl, wb_ctl);
 	if (err)
 		ret = err;
+	release_wb_ctl(wb_ctl);
 
 out:
 	release_pp_ctl(zram, pp_ctl);
-	release_wb_ctl(wb_ctl);
 
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog

