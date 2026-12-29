Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558946;
	b=VFqJjqIejhzzfHDp0loStI384PPlAwDG0zbvwEfT9qjHQl7BAyBvPuRvvIddavqjIofZ
	 VLK1hZdWi0riaVvjwR6BMo6WVrTZlqq+oYecdU5fYMHbPC47o3Fl9RdDbMZ0L82v5ro+o
	 Du99UgAe1ZjmdhOAI3DSTKzqCnD190znPT+SiKx/szCdfRyA0s54QbTEP8EVByF+XjmnR
	 FZFHs23RadRSFz2omEYuELa00Lu2fsxEQH6HDeXyAPGD/bP25z6wl7a06C+gXJVIFY2wq
	 DsRzXUEppKcr1+rt1+hGjbCjzW4VxaAnHUlh7hm7RF3j1pZYktLtG95XYR/qDyQnT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SV/c9W5a4nMWSKrvsq551nRjQa5J6hgN+BWCBHUDEJY=;
	b=jdJhBk0wUiv2ApQB3p3UlkvZGyDMMYNvBqmIQUGz46LkEbBuU7Mm2EpgDH/C0ws/Sp3k
	 He3hNmScBJKZIL/6sDvwRSh5ob/vsvhvd8gxMCCaqcu/IiJ1PajhkS17lktFbB6ZEGq1w
	 i1gS4sNw+iebU7YrLKw5Qmaq15m1A5LPdKC4QT2l+wx2ssIeh/oahKP3T5fWh8hQ/lZm5
	 4V6osQKHm/e32HaJPIVMjXY2A7Xbb5ejBfdQ+ARqMX2T2rHO7TqOMKh/rF1UEGSvNDVqg
	 +xu413FC1pFH3GEZg2nxj+iBHUDp+0EzkRsSScENav8Dz4YrO/8iv42bERHIzp5fMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fb5gN3Xs;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58B7606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58B7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fb5gN3Xs
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2529776a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558945; x=1799163745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SV/c9W5a4nMWSKrvsq551nRjQa5J6hgN+BWCBHUDEJY=;
        b=Fb5gN3XsPCt+NaLXAnPuSfxQ+4JLOPYXOTYBHUmmvdJRy99rMP0+zWcmcJpSw+9Zna
         w0/8J7e1y1fNuVbzx99sySn/CDIaYDkTQFTq5NuvohSqrz+riaq5FNbhMNKs63eM6eXQ
         QjJABAtrDrHJ7mjL3xEFzGmYXELvSybnG9DVg7RQ57cAExEpTHQSmBQ146obvcbxhrXL
         Kah/o4xoOwOIwS2lk4Mn3DPRjXPXJLqPq4WNCsrhQBfOocLvU6yQSIt8Gy/WzP2XStIE
         z45JiUQWb0QHGjb2MZ9SJQu1HT5aqbHgUoSwKbI81oYKr2NjBofHN1MqXAQURRByxm7X
         fimg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558945; x=1799163745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SV/c9W5a4nMWSKrvsq551nRjQa5J6hgN+BWCBHUDEJY=;
        b=fRTjKl5RfKD2f7iBNfpDtSE9GVCkzavTkH7Pcfnt/dNH+9FmNqHY1U2DSNyZ8xzojg
         e555sXJkpTkgydFffAm5OEFtQaEgezK4JPPkVxtHGnwsqzzKVRsGGWTABhlYp8f/yhAT
         p5Jr0pENQAb/PWclHgIGb59vEivlu6gRJ+JMEPELJjmSKBNvDkiSNmWMwREh4OOT3bjF
         EBToPNUhbhsEA4GY/2WnwRtjq2+WJBjBglAHAh/q7sNTYNRK+4gwTUjbXj3xT1+Ekbfb
         e986IvFqTZLXlBTxbZQUxU+lXIsUWSiSMhp11RPGOmwnnbHu1YDa+a25V19SXKpw70ID
         jxyw==
X-Forwarded-Encrypted: i=1; AL+hErH7cUoWbFxv8mzrj04+b1Eofgn9nqssBgWAQt/5dzmLbQTK9rJpd+sAiBxccZNCbe9SLiWnimuO7STPjuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSYv1k5ITsPgsg4/tHrfDtog7jDuHnwqodPM9lWjIxh68rU4Ms
	CpNT/6xmSLRXe3XEODvj9PxxEn5ySvDE8F4EMC6i73TsrVsdli3hmZZB
X-Gm-Gg: AZFdTZcm2MCmb7CBRYNRsPp1LuGpVK+9k/ig7X7ooJoJ5G+PuVZVAAUKNIrUbOIPhrn
	mX/JFZsl4HBhnuCd+GIaLiPQQOJohBt5WS1kmpEWWpGu577p2wnLYUE4s7pzqazpF7ixv2Bq9SM
	SCxbwYcO6NMTQ/HHS8HCdQl6xAJb0gAO3iulYJmxftNjhVMZ1lIqorYG1K+RKHRU2ahee2Rp4vO
	/hRFOKQ1g0QA7+rrb2GpMykiCtlXZF2woZtqpXmps2t2CEHU4/Es0DmaoMmlRxaugdnAEF3e7Yx
	fizRjgBIsHsjn/PWX8RhCfNkizttKb20GolJ1YDq6KajCPWroeyTJEvi0zfxgzyHy4yCznduBXd
	RlKHm56QMenXhPRyGtWT0Ntlr2W5JF2Nl0GjNwi63s2U4jnOQHMLg1DFCVKkRLutYudEzVwo2/P
	nDYuwMwGkFR4q+pMsM8AZEQsWxTwfwXkVZ6680xQFjVhVzmRgjLyVrTKRobY3yfNR3TgB9wxXkH
	suFa4hRUWCcuUuCA3ghJH2+ak4pXeCS4NsJbPQTDTHZIohAqKyUDLQnAQfJ4qNtn4ZY7dCQ0ASH
	R8V/qY8Rjf1JRj1F9zA2E07E3sjtf8oaowhOTVtED9157A==
X-Received: by 2002:a17:90b:4a8e:b0:3bc:2c13:6574 with SMTP id 98e67ed59e1d1-3bc2c136dc7mr10740396a91.48.1798558944950;
        Tue, 29 Dec 2026 07:42:24 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm32390110a91.6.2026.12.29.07.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:42:24 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] intel_th: Free IRQs before removing subdevices and on alloc error
Date: Tue, 29 Dec 2026 22:42:14 +0700
Message-Id: <20261229154215.1603201-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229154215.1603201-1-congnt264@gmail.com>
References: <20261229154215.1603201-1-congnt264@gmail.com>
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

intel_th_irq() is registered with IRQF_SHARED and iterates over
th->thdev[0..th->num_thdevs - 1], dereferencing th->thdev[i]->type
without NULL checks:

- In intel_th_free(), intel_th_device_remove() removes and frees all
  subdevices and clears th->thdev[i] = NULL before devm_free_irq() is
  called, allowing a concurrent shared IRQ to dereference a freed or
  NULL th->thdev[i].
- In intel_th_alloc(), if a subsequent devm_request_irq() fails, the
  error path calls kfree(th) without freeing previously requested IRQs,
  leaving intel_th_irq() registered with a freed dev_id pointer.

Free the IRQs before removing subdevices in intel_th_free(), and unwind
already-requested IRQs on failure in intel_th_alloc().

Fixes: ab832e38e4f0 ("intel_th: Fix freeing IRQs")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v3:
- Use while (r--) and resource_type() in err_irq, and add comments
  explaining why devm_free_irq() is called explicitly (Andy Shevchenko).

Changes in v2:
- Remove unused err_chrdev label reported by kernel test robot.
---
 drivers/hwtracing/intel_th/core.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/hwtracing/intel_th/core.c b/drivers/hwtracing/intel_th/core.c
index 56acf31546da..35632c3868e1 100644
--- a/drivers/hwtracing/intel_th/core.c
+++ b/drivers/hwtracing/intel_th/core.c
@@ -911,7 +911,7 @@ intel_th_alloc(struct device *dev, const struct intel_th_drvdata *drvdata,
 					       intel_th_irq, IRQF_SHARED,
 					       dev_name(dev), th);
 			if (err)
-				goto err_chrdev;
+				goto err_irq;
 
 			if (th->irq == -1)
 				th->irq = devres[r].start;
@@ -940,7 +940,13 @@ intel_th_alloc(struct device *dev, const struct intel_th_drvdata *drvdata,
 
 	return th;
 
-err_chrdev:
+err_irq:
+	/* Release IRQs before kfree(th) so intel_th_irq() cannot UAF th */
+	while (r--) {
+		if (resource_type(&devres[r]) == IORESOURCE_IRQ)
+			devm_free_irq(dev, devres[r].start, th);
+	}
+
 	__unregister_chrdev(th->major, 0, TH_POSSIBLE_OUTPUTS,
 			    "intel_th/output");
 
@@ -960,6 +966,10 @@ void intel_th_free(struct intel_th *th)
 
 	intel_th_request_hub_module_flush(th);
 
+	/* Free IRQs before removing subdevices so intel_th_irq() cannot use thdev[] */
+	for (i = 0; i < th->num_irqs; i++)
+		devm_free_irq(th->dev, th->irq + i, th);
+
 	intel_th_device_remove(th->hub);
 	for (i = 0; i < th->num_thdevs; i++) {
 		if (th->thdev[i] != th->hub)
@@ -969,9 +979,6 @@ void intel_th_free(struct intel_th *th)
 
 	th->num_thdevs = 0;
 
-	for (i = 0; i < th->num_irqs; i++)
-		devm_free_irq(th->dev, th->irq + i, th);
-
 	pm_runtime_get_sync(th->dev);
 	pm_runtime_forbid(th->dev);
 
-- 
2.25.1

