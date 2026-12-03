Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316332;
	b=fzxTG5vVMs9JHa3YC7lql0yHD6LA2ABQxL5ZE+HkLgel8dFcqyDn6WSw1HDSzdQsQfi2
	 sXfxeNYIlV7YjWGlTmj3kZKVkmpTFUeRy38xuN1m2zEWc+TEUNtp2sTfxo4o7nccBuely
	 37FGqkPa/xGzocA5guowUqRMY1gdpwZzjULAa4nD3cmqu4xrkZg+DyozdzsFxiVKKWZnr
	 qMxDqlWhMBs284i4F4NYWNtPufFia4aamXejvJsrQxHG1OJgKPBZ2ytqxz5X3HqOtrfHs
	 uoLyyQKlR+IbE+xBvSlh3glb+wBmkaDP5wdtG7Rniz+9wrFHInfe9RkVe28h2HTeKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
	b=oH/b3ZgsEzsxIerY8XJCEgXd+DkcMNiHcp9pT9bpC1WZqoXUduzaoAx6aUeC80O/Hnge
	 TMBkWHgz/AL9tvmQ2jX7omqsHa63F13JQnbzADjqXGj1CfC/TYTa9MlTepve0TZ91853I
	 yTDiYtiLM/j+IuXZ6siRvX2sHtjpPyRntIPm1ojkXR7625B2ldOTjJMPoacfFvl2lrhb9
	 vbdKUgs4hPrCC4VEOXPpRILUKYXx9b3Xv0AK0IWWuOZXtsat+I2IeEFCxrQ9FM9WTUn3A
	 PbRIbVrWUc0DmNRNleO3juJW7ve60so3NPhuUNHO/DveEB7EwklwizEX6/2Fq5mzAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uV2+cdLz;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2785606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2785606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uV2+cdLz
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38747f42472so1177839eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316331; x=1796921131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
        b=uV2+cdLzeooxOk3i/1AdakW1tV/sIk1G65ZU7u9DJXgbTFIjNy0lZhZH68uKLdLHb1
         SmZuhzzRDQzqPKCev8k2r3G6DbXRK5rP4XjM+01fRMBvej5HkDxZOhjRb3A3OoveNmPm
         wMGXtGJ84AHh3ZGYsinVZ6vQTBtKkZWyzmHljT7TNjQyPiT02+xcEAXvCupQbf6x/MQ/
         +9LLreg/2Kayw7BFqggdG6azDZ9vXq6X+isDfRu52wcmQ8ylx8TzrlyJYB/79Qodksyf
         Y72pGI+vjchxEA9ZD66rflcLrgeveXzjQDFxCENfKinojh/vt6lPpKwBMcdYRccfoh+f
         myUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316331; x=1796921131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
        b=MmupInbEWal1wNVCXlxzqXJPMGwTfQ0yy4QvwuzKoanQwdwYH+DCTWgv7od+m32hfP
         BK+utaMKfRyovTC6cEpj2hcG+pteQsSCy2YLbhJO0W4RP/2eYniX9ksmxazFaP1nhTmb
         soM7GCSUgr83C+IvY7exoHv864ojCS/+XLLWiC9poYuKBvjR3IZ75oMbl4dKzGK/86Ji
         JCdD0IafC17Ss/V1htzRjYvxKMa16uA+xkPKlgKj19wi/P1YU7L6BOX4f0OovNtMEulx
         5OuCo2QJEkMRc7GtSRcr2b1xSlL6kdjO/JN948T23RYAXJugbVM4jstoC/QEoeYeu6s+
         pteQ==
X-Forwarded-Encrypted: i=1; AL+hErE883pc+YwtjD2Q+3WVhqt94mEJb3JMG7/ejSOdKXw/Oqoy8LCQzJ+7LHbOtJJUUU3F8NID4UlTVbJMzD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z87b4SKMnp/1UwY79KK3wxzTzNQmFHV+pLsAmdSNB2BLWDnitGn
	hAyk7ykArBRFCfTznfsyg+wxzwuq40eLdqbTKnT3rIHtfbaouAo798N6ALTlFmF5gF0=
X-Gm-Gg: AZFdTZex2UQkXRavZVkHb47VSw3ngdQl8BPJdu8vl6PIUutRGSDSA8jiYoVeEHfU+QQ
	AJqNBr3WeK9g6S1Dh5nYVQd47QP/nRaO2mDBZg5ozekFz9VJ6tbKFlFd8WJCm6toncjYw3CRcv+
	DydddUMhzFj3S/4DUNWeKTwfpB7lj6SnT/PLfB+90HCwpqtHhbT5hbk9ZtNBT/Yv/IViRrBZprr
	sRXKaB8zy3UAtdplodhTsQYPBAp15gQdlHUhQSInOx16w7vnto8ZorP0EoHcYt2FCKG0f2HQBz8
	IsRvx4wF5cnCgg6BmLPFQMTqzUWhIyVp++4hkk8S5MkW/wRCxj1NKgXcKTpuxfCndNnQXMiaOvu
	Tk4caFzI2fIZQPRO9dXe7+OyUsPMdP8xR63kk2qlr1V6TuX7+d1JbtUKnQPVxR+y/Ghme6SM3D+
	tFcpFk+buqrr+SdcfIDphPHcQhUedMNNiUji8KJGK3s6Z6E9Fzdc0sJx0q0kZQQD64U1N5RF9Ql
	aQRkLn4WvOx5XaWTti50ow9atq/j0I9z895eL8xg8zxbZ9ZN20JAjpz5YzRbPySpWuLErgSDTgP
	ODWsJ8cTeuWhK/VNzLGTbaqX7FizTJggk1T1bOg+yJLs8vsyCL3kGtDM4NO8Uzr2RVkZxdW8khJ
	iT+ofI25oez4Vzbo2OtkRRk1EavJAyB4vaWX49d0=
X-Received: by 2002:a05:693c:42c3:b0:387:492c:9c69 with SMTP id 5a478bee46e88-387492c9f99mr1065166eec.36.1796316330807;
        Thu, 03 Dec 2026 08:45:30 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:30 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	stable@vger.kernel.org,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 2/2] memstick: ms_block: add the missing newline to the parallel switch error
Date: Fri,  4 Dec 2026 00:42:28 +0800
Message-ID: <20261203164240.31581-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
References: <20261203164240.31581-1-hjf3108@gmail.com>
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

Allow printk to finalize the record immediately instead of waiting
for the next message with a newline.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/memstick/core/ms_block.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index d3cae3a40dca2..1ef0811de0d9d 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -778,7 +778,7 @@ static int msb_switch_to_parallel(struct msb_data *msb)
 
 	error = msb_run_state_machine(msb, h_msb_parallel_switch);
 	if (error) {
-		pr_err("Switch to parallel failed");
+		pr_err("Switch to parallel failed\n");
 		msb->regs.param.system &= ~MEMSTICK_SYS_PAM;
 		msb_reset(msb, true);
 		return -EFAULT;
-- 
2.56.1

