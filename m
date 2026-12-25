Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182013;
	b=PYDUDubGOMAGD60Kv+D++EJOnKymddEksOv8eKSdmxaR1qDlBLxFrNI2uer20EVGyK3G
	 PqRDnULc5+AZVT4FtAz1aHzK5ZAapGkTBn9bBpWJrI1Bi4yJ1Ej43IuO66Yf5uWw0ck7O
	 5vPykSSEiUaonaAla9cUsDe156F8koHKmO3fggAl1YEHOCsipi2RXCCHbxbDTAHiXRg1Y
	 JNfVl6eVxljFkEcPyNFm/n6ZE5CetfNI9kkCv6dfnthabbdV2zEgP0UYK+G5zTDgeVv7E
	 HxF0hbIjNcsXR9ozdwm1qEudh46/V334ceooZH2GJ17se7HcciMnQkO6EA5n9Tl7XQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Juuoh+a26EKFISOfQbAsNOsWBxFeoYkEAPzIrK2/Jho=;
	b=AeAKE6QYLC53BQNEka/j5nPwKUU/bRsrah4vJaPkJVi8AiYd5jV/NX/8MI/+MqqFPQxx
	 cDvwnXLJqb4DqCVKl4gjTdWmiIiYSVSv1emV1Ys98/R5kgK2mLCHvdncvbl9Qbnsy+aiI
	 57Lxv3rY9g7nmGWisE1RnINVFKMnqcFomT/5Fe1RHNzK1bN+apuHMghJcJO2pDsjDfmBD
	 SQkkKyLr+JgJl+Sa6t12YwHbZaRjUyJ16XwtXW9w5NnUwHlmps71Ai/Gabugj1fpyd/QV
	 aReDqnXcAAqSKDbkT4Yx7Bd3IpuZ4C/pUMw24fmvtZymU0qsCDup9FqIFNcAIvBBO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhYh1Dmo;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDC9606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhYh1Dmo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3549265eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182007; x=1798786807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Juuoh+a26EKFISOfQbAsNOsWBxFeoYkEAPzIrK2/Jho=;
        b=nhYh1DmoHwICATdJYxKCfgXt4vFjE7GoGaE6n8/oR9ijI4uVGTykhvGcByTwKEkGA5
         bx4atz0LnDOoeprp9ICBW1Uow2a+i9PudnnzJFDngT61nLdl//0EdMBgatSzOr7KzHhB
         PVIMZNeMKJeGhuD5x8vl4o+DreKVT1TIhCyuUhdQKy0zAO78/O2YIdeDMb5nMQ6qlk5x
         ZWDLnKZbs63oT5HE2yDH+e5rAFO3V50UOiul9ScCXVmtSqLF/3W1xhC9q9PWEtLsy2D3
         2OrdftMtMLu7ss3+ZfQ68tHRxNXt3q4lbhr00fkjeHZCB718FECxeuiGlE2RfF1AcJhd
         0fMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182007; x=1798786807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Juuoh+a26EKFISOfQbAsNOsWBxFeoYkEAPzIrK2/Jho=;
        b=vLvE65MrNQGQY491QKx8Xh1e18LMDvyU+gD0S4x5DH/ZzUhKVVTLAgt5rTGsHlg95E
         lTmK6iETp2rsPVsTJx6pMWShhat0eXcSjO2RdEJO8X1Exe3KlKLo2P2tp3VsIPEliRcu
         8HDUAdUoqH1DuWCVyTJUT89FJusybA5sj+tfKkMXLkmK9aQ0SyLbE6xG1erW/VVHTPna
         SCf/alW6TawXtXTvmbqFBoGlPoBXdZO5PcD2F6ehqGt5am0bL3qtDOpbL0ojDqnFX50L
         OIcZf7YzGL/Jy6q/8W7VsfOXvSlknZOfiP7yTrxVcczzeriMrpsGspOuzII5LWpXF0XJ
         ycyQ==
X-Forwarded-Encrypted: i=1; AL+hErGmt7Zs9SJ+PpJFjwVJAu0P5xnVXF9h0nKeCOOFAC7wO9AFSHQMN//nar1itsBdFshNCv/7R7r6WC+ZiTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5mX77JkOwhp68xpCZuLWLEqF6b4z1T/ZIPR2GXNpPI3aYeqii
	9DRQ5tDGqTAdvwU6YUtFpLiWWVqCTGbns9y2F7ujxz+5NEH0GsXyNQuQ
X-Gm-Gg: AZFdTZcv7wSk1xqA8QGERBVESQ6HzbIrSXYP/m1zgBP1P//GSsrP265ZSYLv5r+M3Ug
	LGX47YLUh+yV4Y2baOrVdmHBDfJ6+hBCqHagAJw64x0uruxzftKGW3zgpJJRVNWotSQ3Y/M2zto
	yDM+2bVep87eIwkdv6ELIkXxWmSIqe9OMWGj4rs/nLFdzMn18yZWfRvCMkYUZkPPDZpceLmxAco
	3xl8162N/QlGEc4n65MY8xRmcXCNKlkYZvufAQjoTeOLYnLqnWdCaWdMPtxFdt09kyTSOTG6r4L
	jypGx0eWpY7Z6cdTBz/iWr2fB6kSnFiqK/fB7D+mC4563vxLEgms/K5AgdBhmr7DYP9XPHGIbuZ
	mdGGKODQw5hyvzWa1Ck/X1tZQ6Rjj7o35nkW1P0AjpLtNVFGztrYA9ycJEyuZxJMzTWDsJsFefI
	NREUdxyRuzc3RDj8dqOFUiWu82i7cppn6YkGHP9ZHZKiLRRxSTiLyD08kokc1V7+TOQuPprQi7K
	6A6c1BAfxgUnbhG1CDbiwnqBWZgHhNbn1WROWjYSJWCM/XYfyIxgjwxqHmfQaYF3WhbSKyagb9x
	oxTTy4WQjO0c3MYlpZ1UyeQ0as/ycZbxbbCpYQj4KSlHbw==
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38b182a9d4amr14812874eec.14.1798182007383;
        Thu, 24 Dec 2026 23:00:07 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm57548181eec.10.2026.12.24.23.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:00:07 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: hix5hd2: fix clock disable underflow in remove()
Date: Fri, 25 Dec 2026 14:00:01 +0700
Message-Id: <20261225070001.190721-1-congnt264@gmail.com>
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

hix5hd2_i2c_probe() enables priv->clk with devm_clk_get_enabled(), while
hix5hd2_i2c_runtime_suspend() disables and unprepares the same clock.
hix5hd2_i2c_remove() does not hold a runtime PM reference across adapter
removal and pm_runtime_disable(). If the device runtime-suspends before
pm_runtime_disable() (for example with a zero autosuspend delay), the
devm cleanup disables an already-disabled clock.

Resume the device in remove(), disable autosuspend, delete the adapter,
then disable runtime PM and drop the usage count with
pm_runtime_put_noidle() so the devm cleanup runs with the clock enabled.

Fixes: e1b9f99ff8c4 ("i2c: hix5hd2: add missed clk_disable_unprepare in remove")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/i2c/busses/i2c-hix5hd2.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-hix5hd2.c b/drivers/i2c/busses/i2c-hix5hd2.c
index 95ab910b80c0..73fbab783ba9 100644
--- a/drivers/i2c/busses/i2c-hix5hd2.c
+++ b/drivers/i2c/busses/i2c-hix5hd2.c
@@ -468,9 +468,18 @@ static int hix5hd2_i2c_probe(struct platform_device *pdev)
 static void hix5hd2_i2c_remove(struct platform_device *pdev)
 {
 	struct hix5hd2_i2c_priv *priv = platform_get_drvdata(pdev);
+	int ret;
+
+	ret = pm_runtime_get_sync(priv->dev);
+	if (ret < 0)
+		dev_err(priv->dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_dont_use_autosuspend(priv->dev);
 
 	i2c_del_adapter(&priv->adap);
+
 	pm_runtime_disable(priv->dev);
+	pm_runtime_put_noidle(priv->dev);
 	pm_runtime_set_suspended(priv->dev);
 }
 
-- 
2.25.1

