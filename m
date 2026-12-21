Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892004;
	b=xVt5lp9FzzU1CvxJQwp09GJoQ4jtFYvPNA5Y3zCUHemtWLyGKM8floYBXv/FNKTQkd0W
	 7p4YxSq5ZpQpLSDLXpsIezgXhi8ppt3o2jS4YbEKCiAkF307oH0UgKZ/+XCie/F9y9xUl
	 lq4MixPKqyWfYhAviqJNxGqWMWGoxX+5wdulYJGyx4RlpGiCVBT8s8w95aWMZoZZfSOWk
	 OOaYl9uLIYs59W/2DZ5Ebbn1V8wwFYvukgub+H1Og2MHS884L8KGzQm/NQ7+VScfB7x11
	 0jMN6eD3kO9K4s0jjg8n/DUv5t7i2QZSlvoZ+wT53iieOSTkrfX3UY5xqwxdfZ6MTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lX+17QBpHS4BNoE1KjX5WEmptXW7d4v6B4l0cnPQbsc=;
	b=TBrAn0YFQDtNnAE0VI9KNIgO5ZD6ScKxJ/U5XyfHhYfBaCbCEpz1ETdos98DI9ptbDyl
	 Kh/mqL/pEamW51d97K6YYa8RQ0XgFU4XQA8TnuX7oTPBpqGwO1eri6xWAIS+fLzfaW1Xb
	 Y1qCFmXEs8eK2BGEV3CXi13yV1ceTI9sK+ve+866HwJd2V1ZwApEBQr5IG/IoQ8Yy9k8I
	 evc04+t3oMt18n6MtWjxTnQV7t7Ex9JY7K8peDVDfiH6TBxq+NlIwHq5ceo7Hs4VJdWzX
	 lbg9gWlbudPDI2hEg/fTo5APZcUFn/4bHy6GRLeB4ZepG5UY73vXR6rH88QQlRRd71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wmR1G/WA";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49628606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49628606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmR1G/WA
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd999df950so1450065e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892002; x=1798496802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX+17QBpHS4BNoE1KjX5WEmptXW7d4v6B4l0cnPQbsc=;
        b=wmR1G/WAB1jRRHDWmJ+3Aga7Ercb99Og3eKOUaMolE/ksZxaNrcRQwTNfFhgl3DIqW
         BLP1qO5M5HqEr+s4zL5PI4g1s0aVgre0VSiQfgHNGqwV9lcAQ5QmvbBzjQ4Vf50dIOEn
         5yUZhbP6o898ydK3Pibx6NS6sl8LoSRndCQa4ReCba7hgEI/PyzIWh7575Lg5b73tLez
         Pe+pbk6feuJab+us661QB1afQxmKMHX8VAIBR1Spes3AXnntCH0C0luKVDERCKjaVTFj
         rRseDTsid8+VFBQ0N05um6FWrIdpNE8WkWBsjS59kMqhCBqkVSzCjQXuFHGZDwqbAZuw
         7qoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892002; x=1798496802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX+17QBpHS4BNoE1KjX5WEmptXW7d4v6B4l0cnPQbsc=;
        b=Z5IkejMHebhLdMRAdXNfkgOCwT85smx4u+UrDiMQ7e21pYZU0vZQaHnZPKq4ehMYPe
         L4htNHsKJJUDNkdOy6LAKZdG7xQjIu5qWtII5uaLcTw/2WLa/bXVEPuY7woI186OOZU8
         CtHCFsDHzZOKq1x02Krujnz8LcKCU3PfTYGcvBjD3oR36TDIiZoBLeUUCgigwHVV4Wnp
         +NZUP2T3X39JDwd/3FBO+JX/pvuJRQw6mO0QqcCWH1nxyahUqaQSDpNT2R0lfJT11wYn
         0r+6dukK9f+5sCKEcRFbCkSSF/djkotH/60CRI0GUm3aSBAHYJ8pJqOnMvp7MmXsMTO4
         nxLA==
X-Forwarded-Encrypted: i=1; AL+hErEcbiq/xRKBYX5pBiEsiqloZfwOOMX4w7GKqllEA7oe70B5agZFMgNNRb+Oq5Of6Zj9BmkodwLhI7xAVQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQGK4912R4CR7LdbxABI5rcEhF4ljZLlT/MqD9R3tKKYo7wZAb
	WurOo0kC1WYAkS5cS5vyOq2GiE8FJRoHrpHmi6sbtAu+YvxsjJorpLu099TLUg==
X-Gm-Gg: AZFdTZeF1cF1Z+NVclIOQbzq0ZqSq58MmDeaDCNI1MUxP9KtBObfUha9uV6FieESuLl
	UffbvXIJOPylOVZS4txtZV6S9CsJAakzl04FsiMa/7aWDuGQxrWtTXUt2Xg6QtPuKRcmEqFKT51
	FqbRfx+M8LRuYT/rgLRjn39XdTFp2/QKqfm8t5anJ+QywCSojb36aXLDxLgA8RjgoRdZPcEvi1W
	PzLhwVeaV+NPdaL4Lb6paVjMJC2YD55nx8N/EJXCbfz+uk1JVrWKAIWi4x0g+HsY3uM58FCn6pw
	BV4xvhu3NWrLcLB4NrRbG7jM90ADhVxd3ue8aMItNUbnsSqtw9KCMDzsBEKZNuTNWKFBvYCx/Pk
	3oeYq5y3m0aSS3hD8dQfENrOiGpMIWxbF3h7JmQ9AelMg4I4ZDFTfuKwdgVMABjzw7JS0IOJplj
	YoSUJ+ELRAzg7eBrAZC3FxN2WX4x+xoRJinMlaWTTTJgAeNVCWxvlrqdIkLdlViXwErYHEiSp8H
	y2NYYZuTVjAppzfa9/UQAoIySKADL9mFjuog0LtkKMpIBjWzIHffI2mHPKCAx5z4GHFKOuIkJOi
	rlvluCNL7y/FFktoFch0ZeobnNtEaR9WcwDN+2v+/yANC06RXfKPp+y+rmg8G6QGbX85TpInohC
	kDsJ+7maheSee9YQpwEXUHXMSOALo7yGgD9zPHHP31WHz8sMi8wo3KJ+HGahePJjIMRvR5MiWEU
	T9cl3KMaZKRHihtkcmqDNsu2ZB
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bdcf8c1d01mr3213115e9.16.1797892002617;
        Mon, 21 Dec 2026 14:26:42 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm245547455e9.6.2026.12.21.14.26.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:26:42 -0800 (PST)
Message-ID: <f55a4996-c476-4051-85c6-a0221c57b94b@gmail.com>
Date: Mon, 21 Dec 2026 22:26:39 +0000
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
Subject: Re: [PATCH 1/3] io_uring/loop: check task_work_pending() before
 sleeping in io_loop_wait()
To: Yun Wang <arsenova@a7snv.com>, Jens Axboe <axboe@kernel.dk>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219034738.2729132-1-arsenova@a7snv.com>
 <20261219034738.2729132-2-arsenova@a7snv.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261219034738.2729132-2-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:48, Yun Wang wrote:
> Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
> task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
> even though __io_run_loop() only runs pending task_work after
> io_loop_wait() returns.
> 
> Requests submitted by loop_step() can queue TWA_RESUME task_work on
> current (for example, ____fput from IORING_OP_CLOSE, fixed-file
> teardown, or deferred fput() on io_uring files). Because TWA_RESUME
> only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
> TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
> pending. If the awaited completion depends on that deferred work (such
> as a pipe write-end close delivering EOF to a reader), io_loop_wait()
> sleeps until a signal or an unrelated wakeup arrives.
> 
> This was pointed out by an LLM while testing a change that defers the
> release of bpf_link files to task_work.
> 
> Return early from io_loop_wait() when task_work_pending(current) is set
> so __io_run_loop() runs the pending task_work before sleeping. While at
> it, move the misplaced closing parenthesis of unlikely() to cover the
> full condition (non-functional branch-hint cleanup).

Looks good, thanks

Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>


-- 
Pavel Begunkov

