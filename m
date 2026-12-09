Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786533;
	b=U1hucsHBfMOnTegE76HgYpmrEgVba4LopC9AlCZtlr+MqFvXlPZiaUzdIXDxctimb8q5
	 M842Es+tewqpl6acKxbtxeQBW7XHxZAq/ucFAyax2keOe+fQ3LeLS9eUBUHyxDHRtQb+i
	 D9326K76X1Hn9octiyVLvNeMmkNfHFn4KQuToW0+TJgHZRQZCHA5c2ANUL6Vaq7S0zhSE
	 IFtvqz/vj1z2rgKwa97KNeAdoQ3ZiPlezI9juXC65ZOUFR5B3CtMCSQ0bR6ecBmBk44bi
	 C/YSM5dIp7Fp+uIzhvo4FztqF9j4PQf15Fkmqm8g/fAg+mXSoZoPDBC6bUNUkeg2ung==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=5Fj8e7ISzJPb36W/8glr4ITW6ZgyLuCIzrLj1FTqgmk=;
	b=QQ6iREmNi61r0wIaGKOYy9X/z3tZsi7/sTsmzTiyPViZCAsCuk3bbn4Y/f8tlQl1wWml
	 B7Mj4Wx0hXKcd+hXvcPiFBvmTsV4hHbUgSNFibuSK462M2Cx+vrLVyDtmzrvCz7Z5I0LW
	 3In2cB6jrrq6Dr/izbPsNJZhTxe/NaflgHe6qOXw1VWnCdqOa44wUPLX37uUDdLhafxjc
	 zHN1dDdSzuLpaGizk0G1G5x3lUTpsGM9fy5NoZ0HBGkBRlHBKNt+ERvH51baED9w6S1as
	 ncug6Fon8uhoZnHG1FvterUz5JDdN+a0YcUbS6DIqMMovjOpqJISUTCm1Df/wjoRhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jrfKis+G;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56976606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56976606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jrfKis+G
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1030056eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786532; x=1797391332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Fj8e7ISzJPb36W/8glr4ITW6ZgyLuCIzrLj1FTqgmk=;
        b=jrfKis+G9czYbjuGtwX7SJraBLRE4Xrp5nPkjgJbzunoHcAzbMZ1RRF7zFPyQfD1R5
         1oEP30OeZmG1xZk0JSO8kRif3H7wBKE5m0rYHmhY+GtO1INvBl1kIK9sXmlZSefuuHhO
         VAyRfl0mz8excAGdXZpRwdv4vUM8aYE40ItlcXmIyxbXBmkkd+fG4a5tqa4tMwbdOdEY
         XGVzUgI5QS+zKeP6Z3hkxn4UKJz2gWqi0WwYvUNyFRC+lNkQDWJsrApxrYNovePhlW6E
         vWRGAbIHbbsVcluaZ4SigcYr4lx6QQft9xEmAwsOEGSys0AVw1sYpzlvWV0yhrVySP/B
         LK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786532; x=1797391332;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Fj8e7ISzJPb36W/8glr4ITW6ZgyLuCIzrLj1FTqgmk=;
        b=fFgiL62Q/R/gh/QW6XLf4tWipLliAlkJoiXvEF9c7pYeEFIQhpAM2BmAq3TaXKsLNu
         rwpEPYiPPUlZeZxbSUWP9BqLruD8sz1cWFZHrPwDiwMzk6UOZ7YEc2aViaD7X7YiqAmt
         xxdrI1lNRihCqwXA0ImqeftlO0jG72OhgwMAdmoqTN2J/qYmjJBuoqaufPQCZfO5nyYF
         Yn+ZkR8sR1lGCMJzYATtHhXLmEZGZfsY8x2bYY+JP+6WN5TioyEtk+a4w3jBjqNfVs0G
         iiZdmNX8dz1fNQmrC04zdJHWeehs+wzxvRpNVv+wwCQuYBDI5Yrgx6k+SEXbPZWrdrt6
         v5EQ==
X-Forwarded-Encrypted: i=1; AL+hErFxY2cw+JiTWBPO6yxH2jVpy+EKSvPU5M9WGE9w77ua5BfyMbVec+O0GufsrrYcbiducE+/2AGAYwZIxC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYKWVvWkllr/KXES5QdtUeEBnCMw9J2ChV8pIUFUqg7ao/wiaK
	Dp/TAcfO/dT0P/liqnPztfl5aeHh7cdOYmE5b+sqT/J7T9rBmkFF5zi6PmQROVwjakI=
X-Gm-Gg: AZFdTZewWbVqxTUQ8XBoW8ZTnwTNepw/XdzkxN2J2JPnpy/ijkICO0BPmJqmgfuTXyp
	horxZAC4obqSIAHhQERjpYc+Tl+Yf41x2/Ebvd0TdqDyvytXRIBGwsD9e1WZSmQJLoeBmaJSn70
	KpMHUkW2uzDhKThOe1kS/TnWNyq1PWfcJyQcZxuMto1e/XAkU9AIeDrcMI21jQE+JE6b3PIzIlf
	wDxT+rMnSunq6bsVBfU6IzenakITEX6o1ig+ACOj+6agKE5MedCCjMOoLMLCj/Xj49/DA/GM5FM
	5PxuZw9ut2I3UAYjS7weF18diolOwWI+n8IG89VpYqzs6bGwej4YDpXfVI93RvByE/UTYA+YkFE
	/F8uGkdDuxN1oG2Xc1AdbkZdemtp+tJc3nGMCVuDAFH7dy5HNXX75Qj/aIWs9DERZEuukrOCvEY
	f40VOowYhKjLkC9Xxx7/XRuRcpee0Izh91ggwopTRLWM+BAT9b8JRfgC6VwENrqXzMpeipJcThd
	p9mboGC+s9G+fcK4TfbJ7x0Q5uBGI2uuWIsaASqYpy8HvmONUEv5snaEQUu7/5Z5ywHE3M6e8Uu
	lRpxuw8Z8qrWyw5/m5P0xgVG8/Z3sp2QX83bQI0elWOrncTA1ExUMsnJDJSAVrn590W7qruw2EF
	48ugZOSof/i8j5SvLbYqv6JuvBKuQmqzG0tcws98qNMukNvWA
X-Received: by 2002:a05:693c:40d9:b0:387:4867:8052 with SMTP id 5a478bee46e88-389bc104d05mr1589675eec.0.1796786532427;
        Tue, 08 Dec 2026 19:22:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Zhenwen Liang <zhenwenliang@google.com>
Cc: Christoph Hellwig <hch@lst.de>, Hou Tao <houtao@huaweicloud.com>, 
 Peter Zijlstra <peterz@infradead.org>, 
 "Paul E . McKenney" <paulmck@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261202162405.2044419-1-zhenwenliang@google.com>
References: <20261202162405.2044419-1-zhenwenliang@google.com>
Subject: Re: [PATCH] block: order the bi_status load after the waiter check
 in __blkdev_direct_IO()
Message-Id: <179678653160.15559.15521219466980636125.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:11 -0700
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


On Wed, 02 Dec 2026 16:24:05 +0000, Zhenwen Liang wrote:
> In the synchronous path, __blkdev_direct_IO() checks dio->waiter and,
> once it is NULL, reads dio->bio.bi_status. When the waiter is already
> NULL on the first check, so that the task never sleeps, only a control
> dependency separates the two loads, and that does not order loads. On
> weakly ordered CPUs the submitter can then see the waiter cleared but a
> stale bi_status of 0 and report success for a failed I/O. The completion
> side already orders its bi_status store before clearing the waiter
> through the fully ordered atomic_dec_and_test().
> 
> [...]

Applied, thanks!

[1/1] block: order the bi_status load after the waiter check in __blkdev_direct_IO()
      commit: c29303629f1c8c09de962b383a14edb81d621fc7

Best regards,
-- 
Jens Axboe



