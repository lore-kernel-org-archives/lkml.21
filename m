Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383721;
	b=b6zWOMFsxns+TAU79kzC1ZgekfYcNjzKVzTG8jBTB/kYqdV57xI7CDdx7uD7R6QHD3W1
	 x2hHtkK/ueYr5H8rnN+DY4K1KE/ltQfrseTjAjfv0F9uGIfDPIUnlWioGq7AhjeYFQJEO
	 C7bI8Ht0OswNGxeIIhqy+RTtL85XqcAuXnTc7N1+ZIr0sZKTQUdPMNvbhAxO1EYo6lGoN
	 W4R/2X79Xu3qDnyw2LKgmyvuF1yDa84tlcDxOBY4lsmJwRdzFjKq5RlS4mEJZTILtAwag
	 QV4QC0FsTYqQm88IA/uEOKINlO7v7h7hdORBJpvF0isX2mR7qI0aPk29LeAULC/BQhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
	b=rYQfXRdb7yNFjVmxpDr5iSRCXpQ2AVmKeP9qPwFVDmWWslQSsbFieNvFxVQhxOg2qG8U
	 2n/QJIQ81tnfQAvbMVEbG6V3umtVxiFCapMNbpwidOaQLfJxRHMcLc7CsGk/jv+6PMUsh
	 ZObhNuj+Dw7Mu2UvZRy0F1u5SvhCBCbZG3616vMn5E9rklVbAuRfWiZ3CNLDcdc09axjT
	 u88TVVW2+lQSw4VXBeDDygyjpicrFtAQhNTm9PW0Ld3Fhs2neidbd8umy6Q3TG6UshPit
	 kWVRFH1wqCaUNZirX5E/Ru5BHLuvEZiLDXDcLyRuSDbOhK+3UvA5T58vSFx6/B3oIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obHvL0Cp;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C43606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obHvL0Cp
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f76f7542edso32690305ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383720; x=1798988520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
        b=obHvL0CpXaDwcJjUNO36pLss45iMeXoVMF9fmRm+QFlFS6QSTm5qDwiRQctwmuQkYn
         cIbz1PexaTU/P9RBakIg60bDqTpk/+Az0PO1BOPXY8PXBXwNNMXpo9FiGc8+PNHHjGkC
         oh7FCJKjLprUkbq5AVlbY6nrtQvCqHLw7DGL97qvc4+3mImjK01ZwQLNqwNC9zIuCzSR
         uj5TLtFNrpxkJsq6rt2MwfQp60L/nu3ZnK3dW+DQOrWz9K0o7m6qWTD0Gay6BhTuL5hb
         7SwvsnOg1VEx0bYsCFPOEU9iPQ2NlWekBREFrKzTqtkweIbANscFfc/F0I1TTej1DO3k
         wBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383720; x=1798988520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
        b=Em9R0A7SApZqYSvAfUVGbEnBV3QLLA6K72C4Bt7OAhK6Mk/jbOVeX6+cp/JLfVzpXY
         zMKQ825UanPT9qnW7XFoDophP5Honeiukzhce9+ISVUhbG93T0QC5H8T61aZFcV/Eumd
         o1tjoAJ8tEG5hf2QZKUr85Tzn2uVxsOHisCmLgsxyNUIsNU5jdM2jhtUHHclfcJ7dxLR
         74MUCr+1oFJJdpz+HRo4Sgv5qGngaOlVti1FVmf5Nk2v0dO6ODtl6HTKteEtxmNjum/h
         zKyWb0iUp4QU5UmkmLG0kSNZwl+DWxdNS0VtTT/PE4St+Izxl8SL86oFt+9NN7jYdWy/
         1K9Q==
X-Forwarded-Encrypted: i=1; AL+hErGAdQMkAQgHek5E/KOKUC0989wcFiwfNc77QSE3O1YY6v+r9Vtg3ghb//rtX3PDWEePC3tJVoeUPphU5zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJXB/wIcfwhGCXOvHCsGtvx6Aqkjoka9uzANudYmq5XRZJU4+C
	QwWG8mknFh/9+eMoYhR/ESrwD+JMBAORpw0uCZ6KI2ITVQonw2BbOPhm
X-Gm-Gg: AZFdTZd8+/7uEe4XLKifDNDeYeOFw3nTffjbO7Jwgb5Um+xIorncNduOxtf2J3DR1W+
	hLV2otpO5xxHgmO4n6lzIeu9N4KRn09l9Oi/p5OcUQYk/CPc0UFVEUU1GMf2SNmXoEKEQHSupB2
	KKOoLvkbdwjioLfA0X/oVlP1B2pHLI0WtBJytCVqkXw6lgaeL0fGV1fFoRYx4elyofGAfi21sdq
	rKRfF7xDSfipVHCpM1XGtUqzDSPBMLkmT00RZerlSV8NZbj24c0El27OdSviXYPkI7rFz7cLU95
	vXi0dXDs8B5Ezjm3CP0NHObbZBDdTnPWl96sVuDvK98QtBS3yr/Ivk2eizM+4nVBpUX/mLpwspr
	uf28H0zK7RASHvpjoFc35Tb8YHMMCiF27MNJAYXk/z6QWzSgeb2ybsGiHgRSSOhizrOHxZ5uEUD
	TcMN5gELaXhUpBbEZX9cwv/CnKGgXVHpm2tTzVaT4eLJ0XD15xGKyfwAqDiWg9OOtg4xR252tCk
	Ya08LZHFJIv5z2h7d8s5yDZAyjkJLTjEkKFDQbDSjBtaioClC5CrO9zDQX6ygU1ePgiZiuAHqzC
	yBPv5enBNBoqrdiwlqv6ub8m5CY2mm+E9Ca2Z809rPXaJQ==
X-Received: by 2002:a17:903:19e5:b0:2f7:273a:1420 with SMTP id d9443c01a7336-2f772382427mr158774975ad.51.1798383720112;
        Sun, 27 Dec 2026 07:02:00 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm164838415ad.67.2026.12.27.07.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:01:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Shuai Xue <xueshuai@linux.alibaba.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Hongbo Yao <yaohongbo@linux.alibaba.com>,
	Neng Chen <nengchen@linux.alibaba.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: alibaba_uncore_drw: Fix shared IRQ use-after-free on error and remove
Date: Sun, 27 Dec 2026 22:01:51 +0700
Message-Id: <20261227150151.783506-1-congnt264@gmail.com>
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

__ali_drw_pmu_init_irq() allocates a reference-counted struct
ali_drw_pmu_irq shared across PMU instances, but registers the shared
interrupt with devm_request_irq() tied to the first platform device and
never calls free_irq() before kfree(irq):

- If irq_set_affinity_hint() or cpuhp_state_add_instance_nocalls() fails,
  the error path jumps to out_free and frees irq while the shared IRQ
  handler is still registered (and leaves the affinity hint set on cpuhp
  failure).
- On device removal, ali_drw_pmu_uninit_irq() calls kfree(irq) before
  devres releases the IRQ, leaving ali_drw_pmu_isr() with a dangling
  dev_id pointer. If multiple PMUs share the same IRQ, unbinding the
  first device also frees the IRQ while remaining PMUs still rely on it,
  and list_del_rcu() is not followed by synchronize_rcu() before the
  PMU is torn down.
- irq->irq_num is assigned after cpuhp_state_add_instance_nocalls(),
  exposing a zero irq_num if ali_drw_pmu_offline_cpu() runs concurrently,
  and ali_drw_pmu_uninit_irq() clears the affinity hint before removing
  the cpuhp instance.

Switch to explicit request_irq()/free_irq() tied to irq->refcount using
the static driver name, initialize irq->irq_num before requesting the
IRQ, unwind the affinity hint and IRQ on init error paths, remove the
cpuhp instance before clearing the affinity hint and freeing the IRQ on
teardown, and call synchronize_rcu() after list_del_rcu() when other
PMUs still hold a reference.

Fixes: cf7b61073e45 ("drivers/perf: add DDR Sub-System Driveway PMU driver for Yitian 710 SoC")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/perf/alibaba_uncore_drw_pmu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/alibaba_uncore_drw_pmu.c b/drivers/perf/alibaba_uncore_drw_pmu.c
index fc934bccf4a6..0a41646c928e 100644
--- a/drivers/perf/alibaba_uncore_drw_pmu.c
+++ b/drivers/perf/alibaba_uncore_drw_pmu.c
@@ -419,8 +419,7 @@ static irqreturn_t ali_drw_pmu_isr(int irq_num, void *data)
 	return ret;
 }
 
-static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
-						      *pdev, int irq_num)
+static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(int irq_num)
 {
 	int ret;
 	struct ali_drw_pmu_irq *irq;
@@ -439,6 +438,7 @@ static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
 
 	/* Pick one CPU to be the preferred one to use */
 	irq->cpu = smp_processor_id();
+	irq->irq_num = irq_num;
 	refcount_set(&irq->refcount, 1);
 
 	/*
@@ -447,25 +447,28 @@ static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
 	 * successfully, add IRQF_SHARED flag. Howerer, PMU interrupt should not
 	 * share with other component.
 	 */
-	ret = devm_request_irq(&pdev->dev, irq_num, ali_drw_pmu_isr,
-			       IRQF_SHARED, dev_name(&pdev->dev), irq);
+	ret = request_irq(irq_num, ali_drw_pmu_isr, IRQF_SHARED,
+			  ALI_DRW_DRVNAME, irq);
 	if (ret < 0)
 		goto out_free;
 
 	ret = irq_set_affinity_hint(irq_num, cpumask_of(irq->cpu));
 	if (ret)
-		goto out_free;
+		goto out_free_irq;
 
 	ret = cpuhp_state_add_instance_nocalls(ali_drw_cpuhp_state_num,
 					     &irq->node);
 	if (ret)
-		goto out_free;
+		goto out_clear_affinity;
 
-	irq->irq_num = irq_num;
 	list_add(&irq->irqs_node, &ali_drw_pmu_irqs);
 
 	return irq;
 
+out_clear_affinity:
+	WARN_ON(irq_set_affinity_hint(irq_num, NULL));
+out_free_irq:
+	free_irq(irq_num, irq);
 out_free:
 	kfree(irq);
 	return ERR_PTR(ret);
@@ -483,7 +486,7 @@ static int ali_drw_pmu_init_irq(struct ali_drw_pmu *drw_pmu,
 		return irq_num;
 
 	mutex_lock(&ali_drw_pmu_irqs_lock);
-	irq = __ali_drw_pmu_init_irq(pdev, irq_num);
+	irq = __ali_drw_pmu_init_irq(irq_num);
 	mutex_unlock(&ali_drw_pmu_irqs_lock);
 
 	if (IS_ERR(irq))
@@ -507,15 +510,17 @@ static void ali_drw_pmu_uninit_irq(struct ali_drw_pmu *drw_pmu)
 
 	if (!refcount_dec_and_test(&irq->refcount)) {
 		mutex_unlock(&ali_drw_pmu_irqs_lock);
+		synchronize_rcu();
 		return;
 	}
 
 	list_del(&irq->irqs_node);
 	mutex_unlock(&ali_drw_pmu_irqs_lock);
 
-	WARN_ON(irq_set_affinity_hint(irq->irq_num, NULL));
 	cpuhp_state_remove_instance_nocalls(ali_drw_cpuhp_state_num,
 					    &irq->node);
+	WARN_ON(irq_set_affinity_hint(irq->irq_num, NULL));
+	free_irq(irq->irq_num, irq);
 	kfree(irq);
 }
 
-- 
2.25.1

