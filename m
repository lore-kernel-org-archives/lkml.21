Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755398;
	b=u6MGnwU80/jXxScsPRUyPliHes3p221o7x/2irXwTAHvrtdc9d1x9nFbne/J84TNWq+O
	 l8+HJjYyPZZHPZTbuvcPW2lmkeZSIhk0TfiKY9GrD1ele30FVj9ix8pM8EiQo47aobdft
	 1VQGfOTIORnXqx41pIqJ3ZwjZ4mRGN4io+/88zkWFtPcTvhpVSsiIDMMM0URmhEI0Arxt
	 hd1g8U5pnYOCZS6NsDc6JnMS/zfNmcuPLG5oIOS/W5vHvnlpPvfLzd2S16qQoeOYgWcwB
	 2ek4LA7x0F5plPXci6T2Ps8jw9196nvvYvdlVZA66iXzHqzXj2cDhAY57Exqr26KaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
	b=w7kkwqcCloJ55//GQbhRQN1qhnMQ0rb4igGC6ko81k3g+UwHcDGTz3jyB5qQ7Hu+zMGe
	 jA77dUvg9vyAfokM3mRH4HWcV+yg5pv3OHBr/3txEDividdt0qNYrffUekic2Uk3XPvyQ
	 0PPamyOj3Qw6LAADUxdXPOHMP8czIDz31U59RzHzqmEHaojCyMZo94cLK+21DaEVH0qvW
	 MHXGjg/dbGfmxSjEjXm+HKq61Le4qSEJ9dPLhh6uZafgmAKXj/E82C/y8ujkTv+DvJU0F
	 j6dhNAVBxb9Wq2kFzqQSU+hY+SF9cPtm8j8RgsBANB+VKDC0HLwIGjwnSKULybzFeKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE1A606A6A7
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE1A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so134588f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755396; x=1797360196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=vMXrNVKsg4uARo57FxOJa5t0h29VzZaYh+FN+zFMSPljxkNFA5fskjzsgxAnI+Kn/b
         UxqrBKxsIqDLOjnxXV/Hcnqi7Qknw4c2UDqwp7xrwZgqqRmvxwJ6YcotMOwoFrw/pglQ
         wNhAnqu0ODz8Jta2zPgU8/tRTPVb6nkJ4YHA8ivwGB0fXfhMeehUgzoxtb6FQkBd1QdX
         I3kSXG+J39k1BBbsVSb21fvDkLIUYcKOqJcslo269Nslrv04UelbFOJiObTIeEUfnVS1
         8F+YdwqdLuSyPQDDZCLUclMS6uYw0HydipZDw/SIINIpiPc9R3CF5yzjkQz9yfTCarzt
         NlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755396; x=1797360196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=csAT8kzaEfEOHP/XI1dKatntMwRmXKDyyaR7X//nDaBCnO3PKTcjsb9XBTompm8QuR
         Q9KXWyNwluanCNe86FrEQfY9MXBI+Pfb/8Sg0JKPlDQ/29SUdPL77yOTufpBjYOgW7sg
         t9l0huq+EV2jgbzoKU7ebY8TgReLrX29KwcCSHPf8UhbofTodoNWqmf0abTcr6eCUkMu
         XPAFee8dgjt4ZqnMqEpZqJO8fy5pzKICJqQ1POvgnwFiHN8eX0cgf074KtGx9BaIhd+U
         iR4hKuRosJDl5xqXqKaKQ1SFKjBvWs7xErnU6H0U1nntVYYAu1zRNK7FTnoxh0ENrAqJ
         0kOA==
X-Forwarded-Encrypted: i=1; AL+hErFsDLzQK7LFFIwjcmh9hLZh7JITON9JN5dtKaKKjyhl9vyULOxrvynBSD38/jo5vV32BM6sii2YwamrDo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0GDuW80SLGBtK5bk3zXpzUhLEr0vT+mA4srCCThqerXZK4ksk
	tA2J627kvX6YXlO2a4xGFEahnsq15IWHU+DSeiNmIPgpOkkxf9YnRkQ6YofntrMl
X-Gm-Gg: AZFdTZeLITB9J2eOPFp/pOBfoLV+/DPsJ+aFc0kdNnYUF9BPL1iUQhQAsmYhX1Zy20q
	+g5ASZlYVyBBX1ahioYWJdxkdyhuyTDpHJGfJmWJQiLQ+4UKg0NPQYn1OhDUuEAi/atVF5JZCPF
	tzwjP7IVFYkBM8VvXU3tv/ULKTF79CLX1uX6nnboeAtqlnzR9GaNannpbfXeIZ4kD6+dCBX+5f9
	8hUEWzDsG04vTzwh2XujOLMnjdW+/jKXF+o4YVwiLP9m/0kv74+O/jbuGzWMtAlbCome6YXSZQL
	ai8tRfMs+LsI8YfT1rwn4EXC7er6J5dRXqQMgvmXqhFOYd/xKZ3elvuPKgq36RPkRcJ2iFkApmz
	Z48JcgVu7NWV6q6VsRG80SfJOrSfJelILUfEnza46o69nYivT9XbKj68GQ2krHihv4EJ1JWqWhM
	2zyfNyUb41U/Dfe+DMheIM7etMuYyC4V2TOdt88vmOjUcCHdiXFxtsHpHH3JdLp3nHcN7VrBZ7T
	Ry7yp6MQIzcjhmERWciS0Gy2Ce0y6mABjC/OdXIcogtaxWzPQrC7wk+X9OCn9ntSHe15yZ6u589
	1H3SJPOh/EzFZtQMLKXrdCqKDXgpqq+MakKbtIhzEONU4hfEGb5uCGYqMvisFS6sGom5Ey7YWlR
	dGL7hu4Y5kETLRWWSUoSKS8807baHT9I+lC0rPES5Dkc=
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr396176f8f.33.1796755396524;
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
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
Subject: [PATCH 4/7] media: iris: do not wait for the interrupt thread with core->lock held in runtime suspend
Date: Tue,  8 Dec 2026 18:42:50 +0000
Message-ID: <20261208184253.3579777-5-ramonjesusmiranda@gmail.com>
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

iris_pm_suspend() takes core->lock and calls iris_hfi_pm_suspend(), which
powers the VPU off through iris_vpu_power_off() and its disable_irq(). The
threaded handler, iris_hfi_isr_handler(), takes core->lock too, so an
interrupt handled while the device autosuspends deadlocks the same way as
iris_core_deinit() did on module removal.

Wait for the handler before taking the lock, as in iris_core_deinit().
The irq disable depth is unchanged: iris_vpu_power_off() still leaves the
interrupt disabled until iris_vpu_power_on() enables it again.

Not reproduced: found by reading the code after the same deadlock was hit
in iris_core_deinit(). Tested only that runtime suspend and resume still
work (see the cover letter).

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 41dec90f3e2b..4176adbe22ae 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -398,6 +398,13 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 
 	core = dev_get_drvdata(dev);
 
+	/*
+	 * As in iris_core_deinit(): iris_hfi_pm_suspend() powers the VPU off
+	 * and waits for the threaded interrupt handler in disable_irq(). The
+	 * handler takes core->lock, so let it finish before taking the lock.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_INIT)
 		goto exit;
@@ -408,6 +415,8 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 exit:
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	return ret;
 }
 
-- 
2.43.0

