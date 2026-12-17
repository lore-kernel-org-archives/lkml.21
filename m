Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542378;
	b=dJBl9GxOECddpSbzJWZjvnlIVg4Pp9UVnXB6Z6DbTvtn4Nkv+C636CS60lOyA2qz6iBg
	 ZSInyos8IeNLJyNiKN4MIr7imLtm8FXVoBvbaRWeXOwzz+aVF9ui+/1u+VyAt6ltIVJ8M
	 VzS1BOg2SWDY6uSWVScOgkd77yTPkfqwhk65+iONP7akWnGVrWE7K9kEWvqOoJbA2Gx/1
	 AukTA7So83AqqLrEZdl6buMlktDEO3N5/T7nwDG0iyYXxIiRh+BuxZhShChus0SdGj1TX
	 fPiZreSWEp4Q8qV8TP6XDAYmAsPEu6dq0EuHRl6HzrBTZmYAsXZOAxcTxKaf/Ca3mBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
	b=IQLouAr5kfUzJvoIJR/dHwporSzIJilFQ7vVMHCmFxraDXm2QMHYrLshU1b1DAFvsxQ6
	 cdr4hNSUqBzP8HpKflbmaoXoXRGAGjhxFaTbrWz4XaQSbhYPQyPeWegNPHqrPsC8JJgga
	 S/9klu92kO8LVh4lw8leC11CaZk6iyAHwsoaK9tpoEV+F/g6nNOEZmxParztV4EGU9Ayw
	 Whe+MrSwLcdUotuK6oKXr8AYUXd0/ztEhPyAj1iGEvF0dJ91f5H89oxMX0snxlGuJbqNM
	 k/0lZe1jE/mEayWtkiS5r02qLMxpYO9srcfXTgH1luMpxGuuPMtkOuu15hr6A7Sgutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAAB606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAAB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1880384eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542378; x=1798147178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=kJJSITgbXiO08bm/3kHjWgrV4Y1o4Y6BMFPXR9NsE0mSfPMchvCGjjJghbrdhV/2g6
         7Jt4GoqJfC1ssLQEXqC/7qD9JSB86KZLRnFsVosPkQR8Xg0pGVhXc5DBGGp7L5G9daXE
         yT+DgIoAozJ1EJOsrcfopeChjJt0oantcv7c5mmdnXP03nDA6NiJ4KpMwhOoclBiFi9m
         LbC3939yyIdcjOXQy79ctMWJGaxHzwToC+oo4XU7RIe4peupcj62HIXcx4Rc75+p8x83
         jDsPML8yltg1rKq9ykUNs3gKoR3uVHbr2C/ccmwaVgNA+ageOYWHeLfMRWHZuWGj2Y33
         D7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542378; x=1798147178;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=2iFEASz//+A0L7zzVWseJoCpUZL2pnXNeEhrJFvBtWm/bxSxWj/jajtIt96it7+Sk9
         N72CglH/SGC0C0JMfRcec7XnGL/zeLAV07efYfc0cotrO1CeRKWHrJ2SRB+KISbgGWtB
         kJHePYdwt4FzuVpJoyWDmi2cluOwVjPcm3rRXn3E8fgnCfp0JDzv+lV+xEEfs3kjVufF
         gJXVulDixjCJE9hGZKQToKsxrUCUwRrkLBpZXL7f1yV+YqUeeAtm28cMnTzEdlgbE6tf
         oseSThqi3XtXXHd54R5LJ390UzOXpMf4ttjxvA1SoCDR5/pSJeB4Yacj5KVq2DBnM4MH
         OFoQ==
X-Forwarded-Encrypted: i=1; AL+hErFxd7Lfu3SsXAZQgzn6kJ3L9dUm8wQaZm11kgNF3A60wVxuY3a58lpBBZBnVyVPXi1U9ourhSM+aZ6ZKoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKsEqBkXtQI76QyUelOvPuT/utKFu9QkP9AEL29BWhtbtJ1IAX
	IxPF+kgWnJ4Sjzh6S+y0y9HffizNXeVZbwojf1f8FOykQ7oIxKZGmnnMN3sjMEyPRf0=
X-Gm-Gg: AZFdTZdMWRdSMfbSqQvNxmLErFpl0Do6AQqMze2BN/biyWAatHgM/zWfebe4JSkWmwY
	wyH/Cb3kliInOIcqq2xpYOgJ/BrZZjV+sB6WMvocpFZ2WwohpboUPsDzqbLKCtK1claHynoH+Xi
	FJT5yu5aPEXgY2Tuj5MxDlW1AjmBH7bMt/Culav8ACTLePzZHTT7IqiWCOxqICUtz7e5TG4nnS/
	nAWzg46S7pmBKOWPc78zCaU2vvosg0Y/ADNH8QOls2z4wvB96mGCBV3wLiJx3TYOvx5sxgNcF6i
	1li4uLryshrKElDRwjYpMq8EEiTgdQ4IXDMtGRudd3/bQdjYnjIaZuVq95sT2Lma8PZjrDhv+xX
	c5JkPUueirEjpPixsMzOqYaspDWitRr4XuNeSj8Z3r+rlnxeez83eH2Hm+jxhmvXVVInjUE76Mn
	jqOlokt4tupV1H6vXaFldZzq5xvTPBPWTir44tbaDsl3TKR7oE//h9MRnqwQGEv0Lc6s/84xETL
	FUlAWq9TRsjdubuRvSSQPxKJnYMVWEMXFeZ2+wex+yZm+SM086xMiVexQIyHmdUFUhURs+iScSr
	e5wLlmKRkL7bcPMPvoNrvVI+yuZoUuAQXB494oA6YBkfCzirEfhcqKLxG8DJa1MAPFWVywmREvj
	ZBWrjn6+AH27NVBLfDbA2/tNNADTKN6FwRHvlvbZkCN0g6HFThxhwOI5Sk+TXwNhsRdqgOQ==
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr4233780eec.20.1797542377686;
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm20701871eec.15.2026.12.17.13.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Lucas Jacques <contact@lucasjacques.com>
Cc: tj@kernel.org, josef@bacik.io, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261217121929.33229-1-contact@lucasjacques.com>
References: <20261217121929.33229-1-contact@lucasjacques.com>
Subject: Re: [PATCH] blk-throttle: read jiffies once in throtl_trim_slice()
Message-Id: <179754237685.554856.5103037915867137627.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:36 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 17 Dec 2026 13:19:29 +0100, Lucas Jacques wrote:
> throtl_trim_slice() reads jiffies twice: once to set slice_end and once
> to compute how far slice_start advances. If the CPU stalls between the
> two reads, slice_start can pass slice_end, and the next trim of that
> group hits:
> 
>   BUG_ON(time_before(tg->slice_end[rw], tg->slice_start[rw]));
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] blk-throttle: read jiffies once in throtl_trim_slice()
      commit: ef4a3c414cce816f38bc35d047ac435772217198

Best regards,
-- 
Jens Axboe



