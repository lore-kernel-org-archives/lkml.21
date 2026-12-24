Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119885;
	b=37HVtSsAEMEQGJMzWlNO4XH0bb1BJHacxQAD/gr6Vxj5O8sfoOB6WQyLWJAdyUya4TvG
	 MTPnYaABDYZq7Hqr0vTMcKQxVObiF+bMuwY832wEZdnxH8jgJVqDbKUEnW0YuFctRoRIW
	 IXxPT2FmB4yquSTrRamDFiZsfNoE4rzLWi7Pm3X3gOPzdUIzjkaiaVdNkxGEr7AFsA0MO
	 gKyruOR78alHitb7Kl1Nn4wqmkwyI/xffU+ixAbxqyCj3eb3j95V04m79/tElDALASKh8
	 fACRfDoa6YUjtMij6t7Kk6Qke1R6ox08yystyjB/Mfj1QT0VmvRGMdkikFLCnLd/5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i4iB48qFuUftge5gf/+hqiXgizaYpVce9s21fvoGnEk=;
	b=zTTReh59/b5ieV3zy/FL9PzSbvq/YwTIF6ylXBAxByrIsSUsmNurz+oL+ghx9eaXfDQ7
	 Sd/7KwVlDcG0uxZ2Dj4wpKJGR2xpAMSaUbXmGSWS0prtE5CheCgX98PD/75Mn8NWKBHUz
	 TsGgj3XH1XLZju5LaZv4DNKBCFfaUQg08wjRARg2LUCDbhRvSr4I71Cm/uU7DcFxhdWcj
	 8muBuClJa4DnpZmiGe20g5xu8CQNMjDWTvh5MgU7+zCRSZyyUfrsKw8sdak2iL3wkHYxy
	 oveyjEdNl5f1+PpadT2A6fNFnKgPSs/Tb3V0zs7NvcsL12la1lJHwk/Zs8yZ9tPGJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahR7rBlY;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF41606A324
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF41606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahR7rBlY
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5532291eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119884; x=1798724684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4iB48qFuUftge5gf/+hqiXgizaYpVce9s21fvoGnEk=;
        b=ahR7rBlYOFfeXn32dNMpzHD8YzjYPPMFb1A7qFHvLWrt2r0NRJhcw9mWv7duLxKEKz
         WpKsMVGOiweGMiW+P0l1LAismoaSmQIA26bDlEEuP4x29HEN7zAQcGnqvxXOVufAsrUi
         rM38uaGKms0/YXz5d/Pw8vTtThppfhLbuRacn/tpHRhWesQMpZ5qOOAmV30DWzXfqltH
         LrS7rIXy2s+O4HTS2lsPMLe1hPqN/BwYAcFzLn0GHM3ZmAvrqbCrLl5NYdEm7saOA0PF
         gZlKzrGlR4uWfhWSLzWftjDaUvWuT2cuygpmYlXYW0NuvF13fbcyg3M0YGGxADUBVMwP
         tzaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119884; x=1798724684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4iB48qFuUftge5gf/+hqiXgizaYpVce9s21fvoGnEk=;
        b=GfsGaksTI9piIq0O1Lie+mj3rTMfYYyfVebYr3aNHg/FENkGu3iylj7NhwhAkIjG2Q
         sxq2apsPlqjgV324XwEgjyEjGp6CNEY2004UVLxnsyFmag0crKerjfrXSmZUTotYKqPv
         Na4B1e6vvWxNrLl55WBb3Q9Am/dUkaT1ThIeoC76TiBAsUL6xabC/D2wiXdF3xE8kz25
         B1ieySE6r690p8pmt+Z37BRfBqy8LkhCKs6crL6GEs7VOG95WA5ubPEluA0H5pCFwjh5
         9KDqjh2hTBBsIlHB0L7zR289DfL9HhYPiJn+YktoXtgtBm7VNyOuJ/VT7TC6szuW8omg
         HHjA==
X-Forwarded-Encrypted: i=1; AL+hErGu0Xb717ZowsgdeNdASXXdrRoztdHmnevIf9RPY1e4JDQ0AaJG3RAPMuMyglRKleXRpE1ZTqcCNa7e6Zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEVA6GUff99QpyNVjqKOduUb+wBbMr0qxhFdtLobvkdsMy5aOt
	OsZH5goX2YSqaQYZ2wuyLvCAIoLKSstxBy4qt6MRxtxHw3MIS9/0DSlI
X-Gm-Gg: AZFdTZdG1inzch0Qnk/VmTmT6GcF3PntRC1otsnFlI8kd3tuA3E4F5736jLqIZVGRxW
	dMpBuSiUWPygtJyht2WPKd8fcjnhN470gUXFYms9WvszXYP09uFXtM12vq1v0eon1j6sWkwVqRa
	fii2eCVcfVK20uU/CWlGUAfQkGbTSTr1eUJvyIyF4fXITpXOCRqiPxlfKyAVzoX31IX63AcBnKY
	Ug7x8qCmd4zZY7/mAQO+mW/IoyyUVyvEIBP5Yjo9WasEX50209OH79f/d0ZpOeTHevF6+OCDaf+
	wGn9t5M0Dpz1wldKxbzhap4dSNXCpLEZeg48Zbd6ABHm+Um02NIfQZ5MHVEGhYwDYsPVnmtyauu
	wBPJWRlF+hVcQO6LvFSya7Eoqia7TMPF6p2g4R3HYv8lBkabrGg1rnOakioctUEqT6E+NsqR1t5
	feFtKsHD8ZTXSB+9R0ztMMCRuMe5bfv1F1F+fg6t1NmfzxP1b7aPRs5bqk/W2p6QDkhH01MFeJt
	71CnAdHt55e5jdV/GPIjlR5XzMtXGD1vYD/u+oLLe/Xc/WhlFu+8snNJ6bJvj0MNLLueQN3fz2t
	LrAKuasVs2b8s+Ogicw6MSATo6W7bWyXpKjw1f9FwUyfQg==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr12673894eec.5.1798119884434;
        Thu, 24 Dec 2026 05:44:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm16529303eec.23.2026.12.24.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:44:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Nikita Travkin <nikita@trvn.ru>,
	linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: clk: disable the clock when applying a new state fails
Date: Thu, 24 Dec 2026 20:44:38 +0700
Message-Id: <20261224134438.1409347-1-congnt264@gmail.com>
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

pwm_clk_apply() enables the clock when the PWM transitions from disabled
to enabled and sets pcchip->clk_enabled. It then calls clk_set_rate()
and clk_set_duty_cycle(), returning their error without disabling the
clock.

When .apply() fails the PWM core does not update pwm->state, so the PWM
is still tracked as disabled while the clock remains enabled. A later
successful apply enables the clock a second time, and disabling the PWM
only drops one enable count.

Disable the clock on these error paths if this call was the one that
enabled it.

Fixes: 901f8f5404f1 ("pwm: Add clock based PWM output driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/pwm/pwm-clk.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/pwm-clk.c b/drivers/pwm/pwm-clk.c
index 1907f2f10e5c..66e9b9fa8479 100644
--- a/drivers/pwm/pwm-clk.c
+++ b/drivers/pwm/pwm-clk.c
@@ -69,12 +69,24 @@ static int pwm_clk_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	rate = DIV64_U64_ROUND_UP(NSEC_PER_SEC, period);
 	ret = clk_set_rate(pcchip->clk, rate);
 	if (ret)
-		return ret;
+		goto err_disable;
 
 	if (state->polarity == PWM_POLARITY_INVERSED)
 		duty_cycle = period - duty_cycle;
 
-	return clk_set_duty_cycle(pcchip->clk, duty_cycle, period);
+	ret = clk_set_duty_cycle(pcchip->clk, duty_cycle, period);
+	if (ret)
+		goto err_disable;
+
+	return 0;
+
+err_disable:
+	if (!pwm->state.enabled) {
+		clk_disable(pcchip->clk);
+		pcchip->clk_enabled = false;
+	}
+
+	return ret;
 }
 
 static const struct pwm_ops pwm_clk_ops = {
-- 
2.25.1

