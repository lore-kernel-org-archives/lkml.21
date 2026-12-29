Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552518;
	b=sZWquIduZl3eIDbPZtXg1yVS+Y+Y4vWWSmXX9D3bt7kv5BjlZNcJKRzpxUEpMNnGh0Uz
	 IiCpFATn3Akz2Uaja2pYP0SN7MNyxj2qAZ0J5QrvdISJLbbUk7lSFb5WkXqErhQ/lCoh9
	 CM16P26nRbbNeCNZo8O5GWXwJJLpLEZW2rol0jXjlKaf1HVmNUIgWKSEjz5j/qMg7SYqb
	 RVuDT4nCT+WeI5KtjFG4Wywom/+yzGSXanbqBYHV8qL0TGKIhu4xdN9Hh3qhkiSnH+hPT
	 Rn7C/OMSvWpg3WhOpYB6OIXnopvQXD5uIBb9jvBHhqYVmJLFZFw4/PnFXDuHwuJ4BVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=oEF+ITNECdP6oxxlTM55WTMHDR4ilaUxae01Zv2LTwo=;
	b=GYHl+YS/CAkw0SLlB1yJjPf7FJ8uVUAAMpEYJXS5xHRfkKprn0sT5Pynhe5BUoYwVDaH
	 yqu91/prU1IackPTNLePLGa0VVf3/KnM572WxBW7enqvxYHbr274+2mz5SGT5JJB4N9wG
	 hLFEkvNvyOeyNcgshuxds0akAtvzxTOpPE0O6/yG805zKVRsRiM/7WF0uNFcDURTCgZ2n
	 Kd5ZB1Anu4t1iJl0PdU/aH0qnGu7K8TYWN4SpNfB7yHbVE69ptbv5n+vJoKMHpZMYaJZ2
	 kMqiTtr2ld/AeqC9Y47r7WNohM/COHiSCT81wF29wPcH7L48Zq8o04ICtjO3Y/escZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JlCzlCdk;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3736606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3736606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JlCzlCdk
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so11751175eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798552517; x=1799157317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEF+ITNECdP6oxxlTM55WTMHDR4ilaUxae01Zv2LTwo=;
        b=JlCzlCdkCZ06llQUMS83ZnBIViOEzMjbU0TqvcjSvvmTSMNa9HgDbFK5ckUsDztgFm
         kDKliVXynfuKhKsC0puB3vP3gGjX/yYnKYyBiMzyJUhl//bpiG9VukzRQJC5wwOYb3cI
         9+Vwyl2DFJqlAdVMiGo400tDkkq3mWB1P+eOSWpg8YJfZMTpmAUl9dBOyhdXIMAycpMl
         ZfkKve4eZ18pveQfd67+Jl+MsZ0zdf60RwyQMTRdhZ8xNMtjjs7pRPN8v9jHCauwo7Jn
         f4ynBn7+29zMmoFTFDVFVMhI4/+ip8o0CE9VT/W6c6tS6QWGGQdH9GvaHM80fLNixV06
         mzIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552517; x=1799157317;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEF+ITNECdP6oxxlTM55WTMHDR4ilaUxae01Zv2LTwo=;
        b=xC22kTUkt8aDVB5XFiO95eK+HS84SgWI2DT6n4s1j46Ql2A0Ei3j9gKmyXejiYI174
         TT0g5JwMMl73HkgMv8kx6tj9TkCjZKwIMEt2QaM/7rXbhUmHbN5rOjfekz7O3sL9wKS6
         QgqcV1gcvUJAYWFRpiwGXag2+4R9IJqGpSRY9Vrq96XccIvXAkBZCba3jeyIeWLcq3Tt
         +fAYBhhbPB+7q5/HEiXiUf70BN1nEBEumSVOELD6Y6L0rcpNFxZJq3tsCHDTJTakw5Ch
         bDtMWRwkLlVXxyZ55ID+Ehw2epX2gRpqWKlQDBcRhNpyTOZNc2c9CqT3P5Q0QAlItln0
         O22Q==
X-Forwarded-Encrypted: i=1; AL+hErG1pzcpPPnc3t7X2tlDA4wCdlpBFS20JB6fRBA19l+BM138IuDdYzAYYV6dpn8ZEflswRr+PqW5gIHLibg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFsEQAikkyRsQQr7sfwQm4Lcj5DeRF98/21XeOPmucL+bW5IVF
	1PNqOUdg3mhiSxVCRk/2mFXa3BAtMnzmGPX+FaT9ZXif26NkjMM4/vHjBuYUQ6s4Z25jH22zCJz
	KD58ucZs=
X-Gm-Gg: AZFdTZfADf3PdNm0j+3GdE2FIlNwv3xbbDEghBm98JdxY1HKqfdyCW7sMsTehtKG3ya
	Oif7KomUYTCi0gpORsLzEv2+UCHH4AWkvSr6kjle0GvUStsY29QpKzQOWtL5QOcNRoDL8s6nCBf
	aPMCQw4wsDJ6KCwMKV6HATS3T5D9m67oupQ+OqdBNFUB8XdUha+1sX2ZYlSlZwQXbDtFPR2B8qw
	2H3CoOvnvoUyLLXzjUuO4H4pD/FsxLj7yQdjfX9I+x5uSDhBC2RsfvWOlHm2+bNR5r4TvhGFPue
	jKPWdu7kV3XDnMKBZB7Kq1Z0WuO6FSCHRZ26jT6cPeQh5n/p7irqwXCR4XFQ37qNhkK/NC/rAgi
	y4VZwVfas2jLZzSSNfoI5O/SsuC72ZtgKrWUwTCIlbWZP+1crWOSwzVkxarvBaMsxGOg0y6ytdQ
	9Ln4/Pet7AFCJRsAj0ubvbK4DVhLoWnyMQn7KlMvxJFGGWJBY9BEt9VMYzuM+GSXb3/L60FNwt/
	2CNsc6FE3CnSBynsWEC0fUBtFupbjyBmKE3v683IKRVKu9ajAAILFrTldrvjGlJTrKkmc+fWcdt
	QVyVZAwrdWGU19DnRBL/Ld7lVth4GmWTzii9dORAYOdLxpOJ4xBsmpGCt9dKq6bIIb4NRZU2raf
	FWc7zZ1ijm/87tMqmDSjb9xqf6cAbjOJ93DcqVh2BrPNOZlUE6F3ySG/qKLHUK3fc1IBFc1t4
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr35972218eec.16.1798552516748;
        Tue, 29 Dec 2026 05:55:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm117339370eec.24.2026.12.29.05.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:55:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Sasha Levin <sashal@kernel.org>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227140054.3384824-1-sashal@kernel.org>
References: <20261227140054.3384824-1-sashal@kernel.org>
Subject: Re: [PATCH] null_blk: don't sleep in ->poll
Message-Id: <179855251592.254584.15675315826199400325.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:55:15 -0700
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

On Sun, 27 Dec 2026 09:00:54 -0500, Sasha Levin wrote:
> A polled write to a memory backed null_blk device can sleep in an RCU
> read-side critical section:
> 
>   BUG: sleeping function called from invalid context at include/linux/sched/mm.h:295
>   RCU nest depth: 1, expected: 0
>   Call Trace:
>    __kmalloc_cache_noprof+0x95/0x4d0
>    null_insert_page+0xe9/0x450 [null_blk]
>    null_handle_memory_backed+0x4d1/0xb50 [null_blk]
>    null_poll+0x417/0x7f0 [null_blk]
>    blk_mq_poll+0x20b/0x330
>    bio_poll+0x1fe/0x380
>    iocb_bio_iopoll+0xbb/0x130
>    io_do_iopoll+0x1aa/0xa40
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: don't sleep in ->poll
      commit: 158927c93eea98e604ffdccc5907b90f42b13f6d

Best regards,
-- 
Jens Axboe



