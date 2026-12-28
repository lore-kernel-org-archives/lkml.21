Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492725;
	b=QhwU9VkSxzrOQ9sB3Ta3INg5xOOgzSOGAJLkh3DnJE13+cNpqVbNAwoJ7qiqd4gLUiza
	 mV0KaYLtcZKIcqvuknVMMear6HLV9+Lc/ZywCt8+8x5VcCALIujRbStZzpur4zv0tRTdx
	 S8HbuX9B2WonLZYSGYbpeyiS9IGTtvhh6bWxX5OlMv974s/e5TeUwZkUngibP8lyTNRp0
	 QL5cTX4wnEb+DuKkuIynopP5eVcEsUJ062F+sYA8oYx5FZRIL3Z+pzropVEatG00ZZniW
	 3gXUNIIeRp7btgimeI9S2O5QsRqVG3lJxEH8Zj50LrC6F3k5nuaryQ5Ule9ZTjTaDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PG8CWquQ553qy7jldR8NVqmGnrYr09R1rgn3VekYQNQ=;
	b=2AnNF3Fhwa/PwfJyKl2ryiAkp2Qsn6qL69K/GSFCqzAWLoO3I5fI4NSI3HSkt0aDsNv2
	 TyR3Xog9lBXA13+7xLNZyCpakBFfUebDnb0qGsd1Qxsfne9IEZ2EmAB9xrNEC0qnVj/Sg
	 CqvTh1aag7igpZbW6qvjP6ozQ9ljbSi3sRqsQRh5+uALDFThk/NNNwocC2b0XmEhww9rV
	 Es4RNg1csGzNi4jdEYIvkTptz6wBmdWSvOzNsx31T9Pt/0uLEIiXRMjObVbv9pOWk4q7Y
	 8bZw5clX2tiwNgm5FjWRzkqDGXW6IUbPQEorUcN+Yy0IIfiTxgxGxvL4w6bY389boWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tL1T4q5E;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55322606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55322606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tL1T4q5E
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bf3caf1d6bso767665e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492724; x=1799097524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PG8CWquQ553qy7jldR8NVqmGnrYr09R1rgn3VekYQNQ=;
        b=tL1T4q5EGXyphCBajAca9dAZm7QeyYmNRelqZwX+cF+GvFlEsftdJfitQMI6gpMjMK
         YcgK2fYtlsDiMURx4Nyrw+HMYkP1sWBIJp1Yd/BjhtIm+up1V/BnzVt3qTgzUCOmpZyj
         yKtzdFcpEqpihFZ8muhZVB+hbwy3SayVW0y4ny2uFEF5U4SxKyzVtvhH9KirYRW/xrxD
         MM+MHjPyxzbcMaMPU3RVosqUr05wVY+WUSQ96EnMdW+x7tbbZ1NGCffQl7Okv7nSThK0
         VOJ+dCbz1eUo4vXAGWo9xnuPwX33kFBT9KLJKZzU8XANztCTAxdPe/qIcOYCMoGUuEr5
         7AuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492724; x=1799097524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PG8CWquQ553qy7jldR8NVqmGnrYr09R1rgn3VekYQNQ=;
        b=TsbrC71T71logUbLrkCVTwSt82MiuSgTGiwYJvwKirvEYzuLBKo3cBhE+6j3G/gue1
         ZLP1W4jW40Hq0AiFUQZuKwY/vlP613vFLrZN8BUF+XU+pqSr58fvImuoj/VA+URzRYCq
         H4A+ipn2+bBBaY8tvqM+U1uhhSoOWPBewnT3tf5C6vLqGl2qXmT5gfYQ60Pcp747mG3L
         J7J/V2MnIvKllHN9dJrAktylutkk6LHc9m4tagtxP93Y6E3wbgCBE9tuOJHyVRVk5iwA
         vy6r+KixJfZeEunPjhGwyQKHJ7flLKIN2lkxTyoM7cmEnQ6F4jflxsFUSNkLejT9IUFc
         oKMQ==
X-Forwarded-Encrypted: i=1; AL+hErE27Q63PeuGqe1bpyXRRm/3/I+jjpYwYLTMFqYlEuos1zh2ivQxip6Uesd3KfCShmbRKLzuGsSyRBrR1tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOMQQg91jmhgu477J94nS/WTAiHCT2t03oxf72PCYjdJ/yqNwj
	I3ygjarm7my7XsNMVGCHnsiphXCnvZ6quAoKQSXFHKKe29OCuc0du8ZQ
X-Gm-Gg: AZFdTZfwvCrBDE+XIEB1cyMFEXvhQXA+0VVOs/ejjk3/wgd+rfCpJ52mngnDFEL5EqB
	Ap05JPrtdUQyqNTQcIHQ6v+AQENU+hfxk52y02wuziH/U1NKI0k8KNnTerkFGOwVsOunD1fJAtW
	ITow+wiSxloc4s2ECVqVRw3hBiWe2ihqWNwHCJud2meeOcbhPfBHP+LlnPF1XQCqWm4uOFXQ37o
	wOSbWHOWP/Gew8GWKNysaWi5gyyIp39fnjiKozg7v2ijuccn3WiiZ1DoQkJF9HP9oBzUga5JVrU
	LJZr7WhOMUAMlf6JzDZNW4eSJpnWZwqgzNFLgQky67+HTnweT2YbVmOPbcNn477XdIComeOgN0f
	8d8mBY2AKRfc866+Imjn4ra4caybYG3gw8nHlM3UG63BsKi2PO14SDCdNVEP1zvT1o8oBjeqHRk
	LPNgL6lgVBcbkDsb7/ndTWxvXc2GAs7Mv0pnTShJbQeSuS8QSSoqurERJ4q7GlXBcfonVI3iET+
	cpM1fcRLlPrmvwXMFR53ZHqGwd/+XEECn5PNui8kEquPtYWaE8cJKCtpzUhNUvl6spuRUk8Co7g
	Ngo3LvwtIwJ+EIH9Kpoaqb9p5z4pdselDiQ7yiz1ypFVWFamH3QjW3cYGI/lm9ytg7dwnJ9WhkQ
	zavgsdQpTHPLU/2tHGSkuBBkJcYjR6/2d0z8VIUvF6XHWGT+QBsYrYeI=
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bdcf8c1d01mr333882925e9.16.1798492723455;
        Mon, 28 Dec 2026 13:18:43 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm527650735e9.13.2026.12.28.13.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:41 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH] rtc: hym8563: report the alarm to the RTC core
Date: Mon, 28 Dec 2026 23:18:38 +0200
Message-ID: <20261228211838.468045-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The interrupt handler clears the alarm flag but never calls
rtc_update_irq(). The alarm can wake the system, but the RTC core does not
hear about it: a program that waits for the alarm on /dev/rtcN blocks
forever, and other timers in the core's queue are not handled either.

Report the alarm when the alarm flag is set.

Tested on an Orange Pi 4 Pro: poll() on the RTC device returned nothing at
the alarm time before, and returns the alarm event now.

Found and fixed with an AI coding assistant (Claude).

Fixes: dcaf03849352 ("rtc: add hym8563 rtc-driver")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 drivers/rtc/rtc-hym8563.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/rtc/rtc-hym8563.c b/drivers/rtc/rtc-hym8563.c
index 62726eaf57c1..485206f1d6f8 100644
--- a/drivers/rtc/rtc-hym8563.c
+++ b/drivers/rtc/rtc-hym8563.c
@@ -428,6 +428,9 @@ static irqreturn_t hym8563_irq(int irq, void *dev_id)
 		return IRQ_HANDLED;
 	}
 
+	if (data & HYM8563_CTL2_AF)
+		rtc_update_irq(hym8563->rtc, 1, RTC_IRQF | RTC_AF);
+
 	data &= ~HYM8563_CTL2_AF;
 
 	ret = i2c_smbus_write_byte_data(client, HYM8563_CTL2, data);

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1

