Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023703;
	b=Igp0kQmtFQtfKP2KmLYmZaIvLIL9awMzaG8mXEzdQHwa9oPwBShkZIlxw9IhBuz+d2tn
	 hTP7X6nDW+WYOyW5rPRJ8ErHnZJONhQ9U40yR9EsPFKnOVrEzhzRwxg9wPf5yw10Fq127
	 nf07ZyRHWEDs/eX4dZlhiCEqEvZUr022tnl4XkvRiYcG4tDFdmiwDVNCBdOj7UY+0MS5A
	 yahc8i+Stpa1PJh+F9HkBnaeMmlDc8dBCmSniataLiXXc9hu5Rh3s7hLzU4jVlOVGCEAM
	 KSau+G6PMENPxn87Oba88JDVagVVoUU+VMShl2cez9MAlz1NPiCRR0/rd/rS1DG4jtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KOoNcdw9OQzJvM+A7cG0JHSUxBH+vre046FTyCvxbfM=;
	b=EmKVoYNcpsEF8zfxJvZPoOoO56hBr/uhfvKycJMsS4GHKKbI00fJ5YaFrYy+LSO8+QCf
	 BNmKb/14sIOuwJHBXsFGlI4xx1wzlCeowSNfNdf4EORlYITYAEtBc33zOhXNFcAcWwirk
	 EERjxCn3dLpk2+jJ32Ny3DJOsNMC5qYrKo0LeLFcIccBkOyW4kNPf0CqFEvWgxcWeeLgT
	 nTuXkqiycras1bTI1fuLYQn9FvVONEblSlB3+mwFEDrvk2kfF6hs837WjUT3HGQz9g4mu
	 b23DWSMg6jxw8ahoxYEnJ9a5pM8BHCzrpUWnuw7tN9G1NVMqFPTAtnJ9Ny19dwJ/22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LkMAAiFu;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDCE606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LkMAAiFu
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso2548677eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023702; x=1797628502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOoNcdw9OQzJvM+A7cG0JHSUxBH+vre046FTyCvxbfM=;
        b=LkMAAiFumaRwegq/Uw/HbnIsyJJYZMYJY6ZL3xlw6om/hol9QBa2zQ4s8w2skF1MQ9
         II3YpvIbYLqPCKWS4gQRSG8ok/KO35pQHiAFzLx8XjB6CRZFjedB94Pgb06FbHpEMw31
         M0sOEHIXTLUmOyIUNVS5vPT78rMcaL5tX2ti9LOKIaBVpVnklCEQnt8Cn7SJqJLK1Q4o
         EkHpiB4RW6TDTN28X1Pl0scDbs0BAT/adIeu3Wr4qsG/7/rrVGPgRRGz9EBzzDvEE7DC
         xE1M87O9YblT72dhKN1RgVviyQdUloJv18MOgh1CTryhI0WsuBGOINPlRJTmAMiSTZ/W
         ZvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023702; x=1797628502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOoNcdw9OQzJvM+A7cG0JHSUxBH+vre046FTyCvxbfM=;
        b=NDXM7oo/svNmja7zTxbwBu2wvKkiQhINRF/86ZfdDqIls/NZGWTJQp69EDmaMcpcJd
         WA8x/tWXjN1/oRrlkVWTMw66H0uhHxqfXZZ8srDK27Ml/Mdg06CpQ1uqMiCtNTOAkx7c
         3g2pedZNuMlYjZenITY6C8+PMCMiysVtvgukhlbx0AxKV4j26LZWtxJDHjoRG0mEpjEb
         DOhpABrHgnpkYAo2urFfyl6uQFZZPR3MlWSSoWiO8dhWKZUZqt2iuWlS4+X4+8IQOGfh
         BtuSGXfg5mhVaBFawnsJRq8o0cmyrmCmcb1Uh6uXZ5A/7bIlI1cn7OLZ5lX8BPEifjKZ
         3TIg==
X-Forwarded-Encrypted: i=1; AL+hErExQ518RjzkBpJnm4zj3O6Mx3Qs3VzrbskZK/5sfbEmeqQlvNTDgdScIRUNtsH1SW+irlStXUwOhcNKr80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYEhHTDcYJX1r1fo0QcCFhmJmOzVosDBcunNXDEdp0Mm3YOC+
	maiVJpnGzeA2ik4MPhIs7LVDOFclpVncFu5xmW7G9izctrD2iXKTa2jaz108/5gSIic=
X-Gm-Gg: AZFdTZe9VH4AimA5BSI1jSgy3/Vm43a512abojnyqy7w6Yl/czoFDFk8ei2t44okA1e
	nrIfaJkr282jD869crPtPJOAU6yUZZLm1jVW5BRAzABXWrr45P1uZNFyGq+OeyYDO7XPwzOcQgN
	96L1kTILxUCG6cicWJCSnfNuWWsBNu+3YgoI+VHyZIXlnZ523WR3uGvHpW5FmePvWMGmoQQyvoo
	cyo03eDU61GRcQ1QcKe0tkx/pitUjUzdIcFMaKGDEY13jZWnS8kPojO0CPjEUqklnZUpv17NvcH
	xTtCINZtOpF5wXvB0/9U1t8ePNP9NOBDe0jovKZboie1aSB2Ub10feQyZzyL63U6S6UxOzyA3OD
	mT3CuIR6J5BIT9hqdU0ytdWvvaJR34qX+MsbHeKA+uuVq2w7xObcPasetb94W6lwcAaWOSKRykW
	6Nz4JnptSIIfN/4W5il/FMoRUrBnZO7w3fpV7BHj9P3nd5bCvPbUF738+qA2SsORJW1VOhJ5iMy
	N+vhcjCMKKoQPqCYWLlCUUGUCPT/F3zOUwRePnCvkFbdTwsDGNXzMno94GhcMuMleUGCsTIt5Td
	PZb2QjsTgcKIaAuIQVN+ooK6JxdW5rkNpwj0m9WXEQjiJArsyf3lZLSHLXxxXLcFK9QQXVBx3ig
	rikX3L31CPQeuVJIlMA62zWn18Buo0YBppSwYOSCbPGVo/VcTp0VL5tMsR/RSZvkrrvVqiZA=
X-Received: by 2002:a05:7300:818c:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389e36af8c4mr3141094eec.30.1797023702212;
        Fri, 11 Dec 2026 13:15:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f36e2ac1sm1196450eec.1.2026.12.11.13.15.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:15:01 -0800 (PST)
Message-ID: <7a7f3675-6842-4777-8b31-8a5662c617cd@kernel.dk>
Date: Fri, 11 Dec 2026 14:15:01 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] io_uring/cancel: skip SQPOLL in group-exit scan
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
 <20261210160535.54513-3-zhaogongyi@bytedance.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261210160535.54513-3-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 9:05 AM, Zhao Gongyi wrote:
> On group exit, tctx_inflight_exit() calls io_timeouts_armed() for every
> ring the task touched. This takes ->uring_lock and can wait behind a
> busy SQPOLL thread even though that thread owns the ring's requests.
> 
> Skip SQPOLL rings, as io_uring_cancel_generic() already does for tasks
> other than the SQPOLL thread.

This patch looks fine on its own.

-- 
Jens Axboe

