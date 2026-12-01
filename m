Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125926;
	b=IbmwH8ZdIvqDWApWAxZIV9qH2RtlCHZ4mLo/czCfGEpZVf3WigTNvj6evoO/HsNHSJSK
	 +ntbKnJ8ZvqnXp157B2IY3hIvyjeeOQDHIpq6GpRKFyIgF7b4Aqfzrbxm5smWkss90EMc
	 kY8KK+Ygq3EPyuLHupaOjSfStHAha9mP9rF7S+dt/QOmP7hdiKoyBMMbx4LiKG63CWhy/
	 wja6sKBzAiFGbrK7OC8FAS1W84NAMgdAbnbC3Vj/qkI5cUeyi05w5rpf8/i40YIUkWJF+
	 Sl5KQJnzLs7Oz2EPGhdou4iKsV6cRyZfqaPeOqzYPaCP2IgW3IRNJXhQ9NU9pHpSm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
	b=uVDqD0WOaDlkvTSH21khBhPp6cYDxii1owRu+gpXdy5IUDP+23HmKjq8wcMJR4KiCfGm
	 jFERolNmo2PtgDJS5CSma3hHbuHl7V/GfrJMYKaRXSXZXOzAuGok/gAniHm+QsaeafjvK
	 3znBk0mbjLJeVEWEL62rzSq0VxmuvceQPuAO44mlQIks2sQ6IxrHXRTbfqV4RQgvoalRT
	 JxRDKFZqK4bQ+4tSHARx2r7kPt2jQB7H0QCgw76M3LRFyluS6lclfkgKhZWKPFGgYPX1N
	 679CJTSvzCYXBstHuOSqAHdR/bLBEOMwtDZlee2vYNxwvF4QktVhAl4fK/lZk7gio+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bq4r41TZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB2B606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB2B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bq4r41TZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so109388815e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125924; x=1796730724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
        b=Bq4r41TZDb5hqj0/0r7RBHwB2AcMUURvI0wh/3hEaHqN4JNaw4XSOoY0WAgPRCntrj
         Y0ycsvDcsS4pK13IeD/k1eoAQ6nPdRzo1Mv9f+AvycL/VvIWF8zbOTgl7v7HLZEuKHIt
         TYoj71GoHFvHvkwBT73cBnUqIYZFAQc/mj8ByMBI2uQxNqXAxUwkU8KkmAZgxgGgaOsK
         D5hl9EEREDvIdju8IgoiDlqi8j+D/SRO8x2VdrvQkvtVpD23/S/RS+ZKOUXwLcbThp/v
         o/udE/Ifb1ajzkyLd894d1wJDgj8FFSFpS/DIW4UhsiqyLhWmMt5wKEOD3VMVrvZ/S56
         dJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125924; x=1796730724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
        b=Gs7f++UzIT+sS20eLnIaV/Yfw+XrkhPAZUYEOCCD6YfdS9jHQFQlgCPAh8tf+L1VqB
         hBQrGfw0+DMhF1Qi/g0u+bMm1kb0eoitQU/rV18vcfUIXt1BNu12SEVF5RqwZDHGsrvv
         sYREZADqwCEXTQg9etktEZrGXpTzXvhnYycA6wf/Nliieay19GtzU+PtYvbe6JfKRoUK
         5jikriGA8k1kUN4qTNn0qV3+v9y/gEt1ybT48MccRvDGXF9FtXOeVnSRkA4++wBNx6zk
         FFuOpFP6iGd0W+HXeSa/dgstOfuI4zsoo8chvR9s38VEaCYi4jZhoU0+6dSBg846Wt7m
         RbVg==
X-Forwarded-Encrypted: i=1; AL+hErFZ5GK9zhPeyWhfRHq02PqSid1z15YmpUDEu0+etSSE0BvWgoiU3WYw8JDIGjdrnsoMsGg+lC+X9UUDm7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RtRHxlYZCL5Qdch2MGPvrO0EYxTm7LupiejZFCU9dgaQhaHSR
	C1BGTewNTfxDfZ34hGj0df9l02XqbLzs00mPGiP7KyRiOi7rPo4rKvqV
X-Gm-Gg: AZFdTZdJL6r77ADNytv3fxuWu84BzVvBMpQ4cwez1ORqGOXotGjWWpLEnwy4Gwew579
	6uKXJMmMBGSJAQkH2Y4ZDv7hZXTCu9Jcyi4OyjcvFQriIXO/jLttjXVOM0po5SbD3dk7G5h0+rN
	Oj10KaLxhsQQEI7pzEg/Ee4HrruZozQRH9o+HAnzoK9fzpbAJxyh7Kbhv8ooCkUggqamzUmy7oD
	mw2Czzwtjrx+c0jea+nB1+UPOUeZ/JIUWU+3rlhD4zIyU/6i+mlpQA7ImTDFvebphQsiwAmhBxG
	5fYscu0aWINe0yVhC4FR7we0plNX9g6TradHHx4EedvsRb/I6eKVhjmllngYj1AwFxGyDIMFKat
	Oyh7pjpYJxKdiJZ1XwG01Ryfun91bvx26etDti0SE7pRNZqqtEmWM0bN6USi4+3L40PdQTCDD98
	raV+FK/YEPEui5eCbe/+yJ9DrmbyTnyZw58zqiFhc8YdHiHV+q3p7mlofwG9X0qt+H1h0Jt/OFY
	ua0Dv0sq3TyaV7xNSbQaBQbLHdwRZ9kk2MBhnLQqXUbEEXNy+bBConN2kEsZV90+M+Y52dfV4Ye
	zO9fc+QHJN/DWTEHndtb/GsJI9ingEa+Q0a/xjvvJXgzBaYT5OVQgOEbyprf8teuem+rW1JcDML
	f27mNADet5XNHRs530Ola33wp
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr449581555e9.9.1796125924177;
        Tue, 01 Dec 2026 03:52:04 -0800 (PST)
Received: from windows (mm-184-41-213-37.mogilev.dynamic.pppoe.byfly.by. [37.213.41.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72731185f8f.20.2026.12.01.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:52:03 -0800 (PST)
From: Gleb Titov <dexield.community@gmail.com>
To: gregkh@linuxfoundation.org
Cc: dan.carpenter@linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	ac100@lists.launchpad.net,
	dexield.community@gmail.com
Subject: [PATCH v2] staging: nvec: use dev_err_probe() for reset control error
Date: Tue,  1 Dec 2026 14:51:57 +0300
Message-ID: <20261201115158.1271-1-dexield.community@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261130193540.1510-1-dexield.community@gmail.com>
References: <20261130193540.1510-1-dexield.community@gmail.com>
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

Simplify error handling in tegra_nvec_probe() by using dev_err_probe()
instead of dev_err() when failing to get the reset control. This makes
the code cleaner and properly handles deferred probe errors.

Signed-off-by: Gleb Titov <dexield.community@gmail.com>
---
v2: Add commit message description.

 drivers/staging/nvec/nvec.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/nvec/nvec.c b/drivers/staging/nvec/nvec.c
index b4ad6cb27..7f3b39e7a 100644
--- a/drivers/staging/nvec/nvec.c
+++ b/drivers/staging/nvec/nvec.c
@@ -823,10 +823,9 @@ static int tegra_nvec_probe(struct platform_device *pdev)
 				     "failed to get controller clock\n");
 
 	nvec->rst = devm_reset_control_get_exclusive(dev, "i2c");
-	if (IS_ERR(nvec->rst)) {
-		dev_err(dev, "failed to get controller reset\n");
-		return PTR_ERR(nvec->rst);
-	}
+	if (IS_ERR(nvec->rst))
+		return dev_err_probe(dev, PTR_ERR(nvec->rst),
+				     "failed to get controller reset\n");
 
 	nvec->base = base;
 	nvec->i2c_clk = i2c_clk;
-- 
2.56.0.windows.4

