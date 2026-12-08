Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755396;
	b=VWNEVUcNvOl+NHkuQ6xuWDnYBUDsAoexUisEkjVUESz9iMjVxA4gmiI6/uPs4CBplqCc
	 ab0fD4gnhyKJRCbqryC9+S83o20Y8/sNVmMtcPPQ76I38ewdgvEb8Jey2YnGzjW/ICidt
	 AdasCSiSY3wwe9yR1q1nqmwtksx8O/gpsG3JCw8c6fmen/yw8Blr+rFCEHmT0o/JSZFx+
	 F6hh90TKxcZWJUM5r1Ay1PIEgMJCrNiroI8dsrGMWaioTQtqZXYmYrZSyZ5U9S5QKOy+Q
	 KsQpTXA9GpopAsEFxwNTowT5OhjAyNRyJjRFsoltVjfDDM2NZYdxuF6pSR2li/pwVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
	b=q9ccgTdbNQc7VY6YS5jXoHVeSjY139Qlu70QHcCrMWEVAFPqh1X+0NOS12FiIKZdpYFQ
	 I/ktIJ5l030GFxnoQYSouAJHeH0hr6i/HWT8qQS+2AFhTJ1TNyHWo3rAdRgEB/o2DIeaT
	 2jfcFJVjSvwvfd6GMGm9z53wijFEhtWnUR0lGFs36rVFqWwRhUUojQw3BABTZKZikzNJt
	 ot+BsX5dky0mMC2zUfJMxW8lpTtYqekc6tm3TaEgUenSCoPO9cd6bS4NJ+gB5lvPTyyjM
	 RfDLL+0yXDrGhlb1G0GqV7ytx4jH+ibjJ43xS7U+E+vUq3UlUYcu25mE81u6SOoHMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54061606A6A0
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54061606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso189192f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755395; x=1797360195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=S9NXOXDWjBUR5mwSvpAS5IYWmsk4gWzwRQI7DJjw3oUFSRL5HWpDfPQaRGM+FHDK0x
         9e4bFhzqZeaZv8Er2WAGUEN0rlHekiQnP9Z8XJLnSHo+HKO6kf8lpV7TG4wqfM825n6K
         SzZeZrUS8DeXalC5LsCC4FYkEDtFw3irDlKl2Lxq8clEUiwz1Ny1/BznIpUGLTKlsQh5
         MgVf6+gPZq9xsH9BH8qgjW/fhXFisLliuoTDItV29Ul7HYFMbDBB8ZwnDOooAIv/jTK1
         LC85g368pK8MtJj3Ak0uNhgD1e54kqKkWQRzpXFXx5a7srrHYItukT8xW2XwuKa84nX3
         Y+lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755395; x=1797360195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=JNUZCv7k79ia5IEQmL9vgRk6I8Qz3v/WCxpwKPc3DL9FCcrJS0fKe4UKdoIah8Cyh2
         7+SQFD4OmMc9YApDwjV3W/mk7pzDGY7Ch8BGXkMveqO99CRygTG3OcYz80StAIQX/Xw1
         ROaPTtbTC+M1RwcpPiBVaLPMn5bzRKPbWNuXHgjmjbulazho3hnIhlfUW81LAclSqfu1
         /oTMkQBZIjkwZ97a6grxqq2S4wfdyPkO2H6cA8Jx41YUsXKxF1iXiDBxrkxF3QMVGGUv
         yi2RWNxFCZibrUmcCJsYnScAzukaHVrcSRAosnS1Lzt16orBoVajcCsm4xFZy7pIg+94
         u2ew==
X-Forwarded-Encrypted: i=1; AL+hErFUbYApDxTrKnsyfBCdJFwbaHjUKHVQsWx8hgMWr9PMNdBcbr4kQRa3nK8X08Nh/SeUwgY0zh5/RtXJ+Q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX2T+NbXCkOzlqaxXE1U6YpLQ8NVl943/RfdG1AVMT/l9Emtzh
	5JYdPTbXabnqUwFiWQaUARms0QTH8ANcszu0R41MzjtybTcRWQdJaW02
X-Gm-Gg: AZFdTZcJ6Vq9y8AWd2BVqpyZiumafMeG8GAdhI5pQywz+gBUL0lLBYe/PJVgJkN9Tcn
	rb8/O/2iy5+IKKuXX/W2JJuXoxUA9hCTvm1p3ptxt/gBqmbLSAztyHqTHb7Fm0CJC+uajADe5/F
	WcZ3VQiRABsMGDlEAwmjhsUhDgjXzFNNs5jbUDUtn6InbY6Yxm72V8i9ENc4mc9s5CXrQX/9RZw
	//929GeCPlepMcHSklmYrMmMF/Vh+wkP6/pL4RWZblNaR7SP9AnT4V7FoQols43vFoUh55n1rD5
	h1AMGaRyBdk82hr3+Oh8GrzrN0QswaPh4AxnHtC2KfG/OeW7V8P7ZT0qujKNr+aeaBjefLSqIrX
	EFLAsVAJFP0YV2a2RV1riZc2EwE9cSDet73VbSmn2Z5r14KXePEyMKK+B3HzXbnIjDzoyd7AcFk
	Vu2Fs/Qq6VGn7chxk4XCbdT9R8YBGaHvv/nQl0sli+DQZhEksABnNd6iEeFz1iL3+/0hlEbqPrs
	4qxYVBD8RlwMyieYLb8wp87AXmKljRM92OAuWZbJDBkCZ7yIu1B19fJnv5npFQcroTzCNBrEnDn
	sAhm05RIdh7IsWjKIRo01kI5F/EHf/ks1SFGqGoMBlXNpNDUcYUc+5/pGPoGh529s5RDaPDgH/B
	66+2sIYO0KqN6G3Yks/P/OCsljJJTEjFckv0GvBk+sNw=
X-Received: by 2002:a05:6000:1a86:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e04940bbd1mr406369f8f.31.1796755394655;
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/7] media: iris: do not wait for the interrupt thread with core->lock held
Date: Tue,  8 Dec 2026 18:42:49 +0000
Message-ID: <20261208184253.3579777-4-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_core_deinit() takes core->lock and calls iris_vpu_power_off(), which
ends in disable_irq(). The threaded handler, iris_hfi_isr_handler(), takes
core->lock as well, so if an interrupt is being handled at that moment
disable_irq() waits for the thread and the thread waits for the lock.

Seen on a Surface Pro 11 (X1E80100) unloading the module after a session
had been left in the error state, with the firmware still raising session
errors:

  rmmod:        __synchronize_irq <- disable_irq <- iris_vpu_power_off <-
                iris_core_deinit <- iris_remove
  irq/236-iris: iris_hfi_isr_handler (mutex_lock)

rmmod never returns and, as core->lock stays held, every later open of the
video devices blocks in an uninterruptible sleep.

Wait for the handler before taking the lock.

With this change the same sequence (session left in error, then rmmod)
unloads the module three times out of three.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff..f026ad4e71c1 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -17,6 +17,13 @@ void iris_core_deinit(struct iris_core *core)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 
+	/*
+	 * The threaded interrupt handler takes core->lock. Let it finish before
+	 * the lock is taken: iris_vpu_power_off() waits for it in disable_irq()
+	 * and would wait forever with the lock held.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_DEINIT) {
 		iris_fw_unload(core);
@@ -29,6 +36,8 @@ void iris_core_deinit(struct iris_core *core)
 	}
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
-- 
2.43.0

