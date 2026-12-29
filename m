Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526703;
	b=hUo657D9lNHBnR0gQ4+HIkwFpiESHmYvXtDaoTZekhmJ9YRumuNyQEATaKFRqy3+lpyL
	 cSUpuB6y0nCC5lwpZBj79g1nTaRJdqqlkzEy1UX2c60Q3qJdcjtiVUzrmqa2K3VFdBmov
	 Xxy9tJ+6P61JKH12CMbiBViBXndZTwCPcRwU4qZEvAuGP3kJ+EC/chnI3eWFZTqz1xyue
	 65z6DM++ZAlUNIGcNIR1b8Ru1qoNFOsuxoIUfXgX02+i9SqdxirXP6wJwUCTobs3NLxSj
	 vV7gUYSUp3SfIgMtp76k2zs7YzzcpbE6oT/Gdf6+9EddJ1+cV6V/1ZH8H4845Q5vH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCTTIqfLRNUL7zKB7kBY4Yi+0VHG9oPy9bwpMjrp5aY=;
	b=pOONiqrTf7vEIL2CRe8prMejInFc6BLSiMeWnLq1aQ/CcC++LQKb6H4xFjCSeoNP6XWR
	 mEoXXSpgGsDcAYIiN+exrxleNxQTvwN0FPFrt+hXPhZ+gbLnUMZijPuN3Qtft5TDou6hn
	 ZohtrAVhBIodlAlZsVTEd1wM4BJFIKHMIlnWzF8+UmzLtKBS7fKB7qniBbVkJVr3igDuY
	 g4vTQ+fKpLI9kdzJbDLp1fdFAitq5W9orU9sFCNh4hf/LYp+XUOXbjaV09bePn8T5tUD8
	 lYVMHCEQtmbYRn9yBjOWDDc+6rK9aHQQ71HOaPdlgddMz88iak+6eDCSNBdRA0XaZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8ZUXRfH;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAA9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8ZUXRfH
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2054407a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526702; x=1799131502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCTTIqfLRNUL7zKB7kBY4Yi+0VHG9oPy9bwpMjrp5aY=;
        b=b8ZUXRfH5PEzFb3NRzG11CTeVGOoJtYZ3jdPJU+f6QVdH/1odqWz1R5ODinREjdWCP
         C5YaM25ybNYHHDi+jwq/37aq/XBefK6LrXUf2tqR4ZJiFVmB44D0akswMw+RkScGKFg3
         AEaua41B8k5t8BKUGyKT9O8UwIQ2zx/NVtpjsR02FqTQEQbylfQqT/X/UrXO0JsPIgNN
         lrvX4jITlalQvx37TDOvDdla1HBABQBE6zW1b/qLlMZ5cPZQYTj7cX24BT0BA1MGXEw/
         lDeKWAmLhRoPHmDD5jlORyEY1ZosM2ynj0ZyHvy6bwZs4n2lFQ5Bv6VoMX7MJghWRF7H
         lj4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526702; x=1799131502;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCTTIqfLRNUL7zKB7kBY4Yi+0VHG9oPy9bwpMjrp5aY=;
        b=Rni4EQXh0U5Rw7B/47ya0CSb+LPl0q3dBwHlLEOrFh8XpzJZAMZn+O/4ZbdzwpfUNI
         UfZoGNwB0+Gctl5lx5hMVjWHhlzL7FMWVvtu61PUpeCqJI5SHSpGbmwv3+OF8K2FgP2s
         us6mjR/cQ+AKl6/TbKZ8ckKVy/8jaIFArCJoGWxhftKW7vZz9jfqgAEzNOW0ROrhyzNM
         L9ekRwijh3v7AhhTO7MtvCJ01nJaCfJviw7nwl1PkwKbvmP7coIx+6cbwptpmlaOOg84
         EtHrGLdcxDuZDbi3pWSmdNPBjecTyGFV6jQ93y+zTwkBajo1gM0D5B2m/adj7CC3Jged
         /b7g==
X-Forwarded-Encrypted: i=1; AL+hErHFC11uwIAwFuo+z+okPvy+DWFumC52xCFIibgOnno9kfahdoIKQD6JTa63lDx56gOphJPn9PUKPVBZmqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOeXlY6c9qZcuv4GBSLTV7FHxoEnil19fwaGZghvxbDA6cyO8H
	UGNuIcl4qbL3IatxEOUD/A27TXikyoGkgOIbossboNW2w5s34f5FAmrW
X-Gm-Gg: AZFdTZfvOP2QcN6mas6USTAgZjnQ2LysON+2dOCx3oDkPJ+F8/AMW2SCWccELUrhVau
	dE+rJQ+tU1/sgaUw7/z8OfHRf+xfmb/nj6U1bTYxz6kFVYiLqL7d+5QAcsDZGx/oPMQZzMT+e1r
	RnGCSSOCc6w5Z5QxvzOJJFZOrMvjN69UiSHXo0cINjXSSx4bn5I4s821NpezjCfMe2sIyIwo789
	qZHgj2hO46oCRD/aHpJfBuYW9ffCKsjVqYMWnVrPEBBX7v6xvTRhKLMlw0tYJX8iUGSfUrwsXF/
	Ld8xCQPlrrOcVCABZ+7mPWZFZokDZNLV0DZ2RmA+NQ1WDbk4RD8gaF5R3rRQbbK4k8/384nw0wc
	CjQ9S5FrUUb/xgISwfuHmH54kUrQH4PQDtEfzwFENJm5Bl3zxjfZaEHHml5aAtWo4bLCi/W1izp
	Rgub03uRgHkCHfXbR13degpqEv51lY4QuPrLvhXurG2IZn1KVn3bPYsXeImeiimyRXSKnrgST02
	NCGjuID1yF1i3j+aYJbKZXUZ5amPhOq885bb9C7QUf9RdJaJOYSsUjDZEn9XC4jnnuN7A4FQD6D
	rT8K4TwuvT95ehkLFOWgOOSGcLAaf2QBG49peT5dfvubqQ==
X-Received: by 2002:a17:90b:48d0:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3bbbb45726bmr15335418a91.36.1798526702382;
        Mon, 28 Dec 2026 22:45:02 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm2257839a91.7.2026.12.28.22.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:45:01 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] intel_th: Free IRQs before removing subdevices and on alloc error
Date: Tue, 29 Dec 2026 13:44:54 +0700
Message-Id: <20261229064455.430223-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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
Changes in v2:
- Remove unused err_chrdev label reported by kernel test robot.
---
 drivers/hwtracing/intel_th/core.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/hwtracing/intel_th/core.c b/drivers/hwtracing/intel_th/core.c
index 56acf31546da..7441a3d9698c 100644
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
@@ -940,7 +940,12 @@ intel_th_alloc(struct device *dev, const struct intel_th_drvdata *drvdata,
 
 	return th;
 
-err_chrdev:
+err_irq:
+	while (--r >= 0) {
+		if ((devres[r].flags & IORESOURCE_TYPE_BITS) == IORESOURCE_IRQ)
+			devm_free_irq(dev, devres[r].start, th);
+	}
+
 	__unregister_chrdev(th->major, 0, TH_POSSIBLE_OUTPUTS,
 			    "intel_th/output");
 
@@ -960,6 +965,9 @@ void intel_th_free(struct intel_th *th)
 
 	intel_th_request_hub_module_flush(th);
 
+	for (i = 0; i < th->num_irqs; i++)
+		devm_free_irq(th->dev, th->irq + i, th);
+
 	intel_th_device_remove(th->hub);
 	for (i = 0; i < th->num_thdevs; i++) {
 		if (th->thdev[i] != th->hub)
@@ -969,9 +977,6 @@ void intel_th_free(struct intel_th *th)
 
 	th->num_thdevs = 0;
 
-	for (i = 0; i < th->num_irqs; i++)
-		devm_free_irq(th->dev, th->irq + i, th);
-
 	pm_runtime_get_sync(th->dev);
 	pm_runtime_forbid(th->dev);
 
-- 
2.25.1

