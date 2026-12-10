Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912504;
	b=EKldIF7PxC+7bQ9YkYMRvFor1nC7uFnMQ+ttLKXFlKY+6HPPM9eOvRA5pgaG+64faKWf
	 szZTqsTqyB3GYCYECmkQpMRphd+wlCE7h9RHrgvTvhg9zaUPHyZKER73OKmrgRwuVpxjf
	 7FPeIiGzp7aIYlxv6GDoNDMTWZnZZjf8Pbs7ZK0Vy3EOzrDWlWffF5vSoczLH5Jo65bYX
	 unpvr+2eCKr919D16t9mOaQw96UinpJP7JENNc2JOCRzYu0XENnaDfOEiCcD62/UoqIqj
	 I2Gml2vIhSyCLbvFDOQLD/6S0B/sjiW2XwP31KuC2DEi7s7BwDwVAQSFHXhXClxdgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
	b=rL++y8wYkjF47npWpVB9doS4GcqLJt3XSGyL8H1PWG2a3KjOOje6sFCj14qddsGWEhf9
	 0XqDqVWIAYv1RaS1FoZyvZnmMUXUbGqjuvJsUN+kaBpiOrACTDfaDc6/R2hfB1/kvNchP
	 VaPhm5TH9PX7AyLBHqg3yXgxOaT+xiEIKGDpVsI2zcThrqozRQ0acfDW3F2o59v62W/vG
	 htjIfTLuq83YrBbk4jfM0piy45JiRI69OwyzvjPMwJGkx1yAlRj0kmMuo/hSF49kkpNr8
	 t6Xr5LXrErzMeOIqdyMTIbJNW6Pnzcxhq8ttycUoCvNAYkJaQ9P+qghdEv7C+u1NRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SDLyQB0A;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D198606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D198606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SDLyQB0A
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so4299721eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796912503; x=1797517303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
        b=SDLyQB0AZl8NhqEVydNWjgwhQ/74Grn52PLjwrw9F1Au+i+bIK0KEKSJ6Xf1aRMiFA
         dJc6hah+7XWWZ+S6OQZSUVlIHbx1tTqgZJPfoTG/QJtGZHbEO5Z8rz+t6o2ZJ7PKnkR7
         TFmb5u7DbSxztT1fGC/j28qj9qJ9BB9OnwjrUM/A7VdCbtzTxmo4fl1wQRm7p3q1ehXs
         MoGGcmCX4QDfCYHzJkS6cqiVLVrRx1tswKvq1d+KG6AOgu7nycdtdVHNeHBaR28IrN2R
         KIdANYr2bE55fRPJVFH6dONC5sMF33+3HcFprqt0froPCO0eTxLPAGcmuihCovzy5izP
         y27Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912503; x=1797517303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
        b=mwKJa1o+JWh+zWbPHD9EKYelcfftKbdlIXT90qLpfqHelAdoEWlYyDnMBW+JKnotyY
         iiuH2mLscpYbmVyMhNbMXf1G/95fC5H/iy9RMSPNFKiP3U2aF5v0nkZEXyCjVNJTkI5y
         KslSITH1r+fhn7BfexNnSWqljV3JkAmBEp6GO6N4LzjDcrHIp7P0yKh5hO02ozn+4kwa
         s/4Rlg3yF49S+B5B+yClEeKyWJETQqsQfO6ZiMoUEg4aWcO53lT19Jg6bati1hVI7ZJf
         gcrU5Z1Sou52oZHo/c7o9EW5h6mb/fEvVmGtNlOM4bW80wlI11L6kAdEIvpdEOH4SIv2
         BF6A==
X-Forwarded-Encrypted: i=1; AL+hErFLr0Kz6XN9ECGfN23BC78Ym0b/HAWcQfEm8sdC/3U4FdKQimFSSpz5rJyim/3L9E/8Fg0H0HYCwQUf50c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUICcJVPBLj9GwwECeD0Oe0Kh3kq2yA10K5cY/2/snEx/tWK3w
	SaiyIrf1+FJrj63qKv12BiJOky2W28ZnrvFFBYu0gyYP83JNA4NGkyn0IN76SZ0Ed+BX7lveQAW
	9g5aS/P0=
X-Gm-Gg: AZFdTZcnfU04+EiNZ1/Te/Gdj+3ctPCnMSz0asM1OfQDHifOAsg605x+Oh7XAwvpNjj
	fn8+D2ROPuhDmI34dDD/eocV2YV/baSAcE7oXKVIxjrsKGZQsO1qWJJYH/jBsBWOjdZ5fGwe3wy
	X8tFxzBdjSDUHGoXeRDhpnyxWSq7WtfeWIpAQB0kM9u/dkrTWFdoDQ9RHNmYsWeNG4Yc01LNEXM
	E4j4ObmoWdOopVl0TzdCSowE5KCGis5YCXC8CZ5WsMMwM4N9QMHvM3ee9amTLj4NEtOyDmys19E
	1u5ds6OnkfaU+2xqU/0i4VTcpCr/7RcafJlaogOPNAb90X7FhE98CxtGQbnCGdDxv/0d+eH4dop
	ClemjlOKJYj9rHFL8xn7G47y/NIwJmEuiKjzmHyt0rfaKafcCJr9UC3PimNVhN5O2/Qru6+3wfo
	AnHHbTaaFFYmMZodYW6qosh1GyXD5JRaJo/joboPCEvUqnPELbgdsSKqJhpsDnGixtwKQaIjenr
	e2NDgC8W41Oe7Q/O5UeKvyQVyGuP0yHgjL/SK1R2RpJ6bOeRHV7uekJmEYfDBpFzu90GM0R7vRH
	O7XMjQkCCKnSVtbL701OpsrwTtMFPS9cnDMyBKb65nuathuZ0R+yna+vwrlQlHUP3/xcyh3q0ek
	uRGj1DGkI2kcFfTDUG7+PasV5y5yeeaCOFOls5uPJ8F9P6WRB
X-Received: by 2002:a05:693c:87d1:10b0:387:5117:e0 with SMTP id 5a478bee46e88-389bc549de6mr6013005eec.7.1796912503358;
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20297806eec.21.2026.12.10.06.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:21:42 -0800 (PST)
Message-ID: <22252011-59a1-4270-a06c-05a3cc3dcdd5@kernel.dk>
Date: Thu, 10 Dec 2026 07:21:42 -0700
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
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Silviu Daniel <silwhat96@gmail.com>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com,
 rostedt@goodmis.org, linux-kernel@vger.kernel.org
References: <20261208141559.4153-1-silwhat96@gmail.com>
 <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
 <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 6:20 AM, Silviu Daniel wrote:
> Applied on top of v7.4-rc6, same box and reproducer as before.
> 
> Without the patch: rcu_tasks stall with iou-sqp as the only holdout, nvcsw 0/0.
> 
> With the patch: no rcu_tasks stall over 300 s, bpftrace attaches and
> exits in ~4 s. The SQPOLL thread still runs at 100% on CPU 31 with 0
> voluntary context switches, as expected. No throughput regression seen
> in this (rough) fio test.
> 
> This seems to be the correct solution, as expected.

Thanks for testing, sent out and queued for 7.4

-- 
Jens Axboe

