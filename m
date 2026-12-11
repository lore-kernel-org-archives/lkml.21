Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023675;
	b=jB1nYcUebaniExPFfIc+xLYIc93dLUtUnqjMPpJjCV75+Uw9CSaN/s6eERVQI8w0/CXd
	 NOdqWGy6t1OlQfR0iF5+ttl+rKLOsQtkuEfr3MIVULT22S+78fqpUdqgCrKAq+PMHqlQQ
	 2BpfAj+lSK59oVmJnc8zm5ARvFNXlhMQyMeeVhQ/S+ZrL+rncAHtbQnvCFh4MOwzTzv2J
	 E0TwWGSuLCmYIep/bYiUBdS+i3sZMa8jgWpLrEQjs9iyFCSOqkWydcV7tBxb/SBlkUTuI
	 5cENooYAQSBevpFpY63K3s0l4Pcn2M2bhSoKYE/zT9xvrk9e8pFPHxAEJvcyFIslwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/DFJNYbrykBDt15+LAwFpF9eXsZzp9lBrB+S4GevBBs=;
	b=HAVHM1piCi50SgEx+36SWOuaetx1gsSQu2vD7EuK2KyMOX/W3dnEymSBjBCCc/IMARqs
	 +uRypJYb8i7BZQ5DsqvSbEounybwtqtY2luLBBzSbBL8wWhnJXNXettVaniNw946oqbD+
	 OtRxNrMDB4Ip80WDioljR/aLIJ6GQlnHdviKnRxiK+nyrDVG7EOvagO+cihWCFZK14/WL
	 HzILlCLIdlFxAxjv8ntcsYEZ8wWLZXrhRoiEAtSvNdfsa3sDNNLGKafIQhe2V3jHy1HZS
	 FJbZ5minoAejBlGSHfSLLdsErtlLEXIegWQS+KiyXfWbNUCL9bz/vhW5nP5dlcqDJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fghqWvhm;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D20606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fghqWvhm
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2680035c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023673; x=1797628473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/DFJNYbrykBDt15+LAwFpF9eXsZzp9lBrB+S4GevBBs=;
        b=fghqWvhmWQ6r1t6GpkzUIdFg3CLBoMuBXT065O8ElD11lB325HLDjOYjan55x5lpeQ
         KHNwhMomje7BO6C+2VJNcNya2iVN8XGjc2k2ZuLQ1/pjfZhiebFkEB4u9aKPPqewGMgK
         PP69S+Al+DizoS2wBoKZezQgY44f9VwVRdWLszNVOuleGFBp3RD99Y10DDG3SsdbcoTd
         haK3SavMRWEXMiiCx7kJUkGL/wzi7cgiyH6hGhxr9/6EzB0b37m0Pkk8ohhxEBnDceZ0
         Duv2pPTkX6ul1jc3fP29W/5oiQElZF7G4C1UU7vTcejNwoCd/PZM3Ra33R+Q+26aqlNG
         fOtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023673; x=1797628473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DFJNYbrykBDt15+LAwFpF9eXsZzp9lBrB+S4GevBBs=;
        b=EtoiU8vW24W61ih5+jgHVWPvmBIWK3wi8nQ+zmpHmDL4ON4GN0zhCr4okS/L06qFcX
         Uok/TKnL5MovqIqpKLcpJiKzYeBu82lJTz6wCff/XsKHOhhXdFEG8oMJ692Nmo8u7G8m
         Xnh494Sbs5OkhAzblc8KjRPUr2RxnR9Rfl7gjnGYfh/+CNvuKON2FyM3p4l73FoutU4e
         u6OGxjo513GTypyAQrrX7bK4TZ2dFABcUtMSReNVgBfZy9ggwwlUaB/87UaFmMt0uUHq
         vqR7sjdc1dYrbyAEUDltOwbKmrNAMax3wYnxCQDqoBEgRtNIYWhCm4MqmHoVcdHwon0d
         OkPg==
X-Forwarded-Encrypted: i=1; AL+hErHCvxUfIg6xjyHIJore3ECaMKRYEzG8FVm539zS9Tvj0WSyLNAC0tHBs8kLNAtiaSKVnAOBP0QHj+Ae/Js=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsCxqX7Np05K2D1i+YyNSJEUsD2RNVItRKwSgDG+Wj8lXwWi08
	qm4m7El9hAXOaLFYEKIslWLizZGw3PZeZvimJI9a1fG1zRW4+DqcN1ylFk4XndBsX1WtpSSAywB
	MieaMkl0=
X-Gm-Gg: AZFdTZcBaZ/Qyql3QaoYE1NoUqiA4RB2NpDbiw65RC+vxeJU97L03iuSU+ZbuAj4C6e
	RkQ4nX+CLas0pIFwCmtDuE6+BlFkNAT/o3yiYe0/2bsmYGlB9T6LhOy8N3OcbE4QOjeaIKOXLhs
	ubIJm8BihU7xiyB3+HQb/so7kKz41AVTJD/rDc9GspmlkkPSB9ZV0zZrBX7OFK/qvPG0QIPD5xe
	qPLhHiEXaqrXxDumRURn1tLRin6Nupvk3Y0E20fQF+gMbqZ8WZ7j9WNdZbvYZOdikTYaz2IXh6z
	jgjC2iICnUfSc3rJE5KRj8FMfqN4zaA7swg98y5qN0uTw0XQB3TH80QVXWLO4GuARLZxjOkvtZ6
	qAopaFBW82tOx/yBK9ft81ei7+AmVNTnkl4GoW0jWzHYDIuZrmprt4YFXFGJbF4Ifxt5GqzoCpy
	69uYPPHnNhP+k2DHY7ZOdPlHMSTlaDsnxGZ3thO8TAk2Ir3zJjHIJ87WuSwRawxa6yGS9722dZV
	guDkLSCiL0kpLk2wVMjs/8Yi+6NKi8kKqCDhy0KJYE3HcHEj2jqvdG5GgE2V3DdL6fI3nqUN2Bl
	yGuIZc8wj7m5sUujrLIbrhDK6+/+hjK+Gy1TE8691/602OmNm5U2KqvN9NATqJair6VYj63ABkZ
	uMKyhyfHyOKbi2IiIbpoNTC6kT67PtSChGZz8ZTq2wF8eiYaU
X-Received: by 2002:a05:7300:324d:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-389e3650d49mr4190830eec.30.1797023673324;
        Fri, 11 Dec 2026 13:14:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f38e86f6sm1586669eec.6.2026.12.11.13.14.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:14:32 -0800 (PST)
Message-ID: <5342e532-9935-4106-b8e7-b39e69fa1a0d@kernel.dk>
Date: Fri, 11 Dec 2026 14:14:32 -0700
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
Subject: Re: [PATCH 1/2] io_uring/sqpoll: stop SQE submission during teardown
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
 <20261210160535.54513-2-zhaogongyi@bytedance.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261210160535.54513-2-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 9:05 AM, Zhao Gongyi wrote:
> diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
> index 7a83511..dd2785c 100644
> --- a/include/linux/io_uring_types.h
> +++ b/include/linux/io_uring_types.h
> @@ -340,6 +340,9 @@ struct io_ring_ctx {
>  		/* internal state flags IO_RING_F_* flags , mostly read-only */
>  		unsigned int		int_flags;
>  
> +		/* sqpoll stop-submitting flag, set on teardown */
> +		bool			submission_stopped;
> +
>  		struct task_struct	*submitter_task;
>  		struct io_rings		*rings;
>  		/* cache of ->restrictions.bpf_filters->filters */

Blindly tossing in new members and not paying attention to the struct
layout is a huge no-no! Please check and think about this, there's
actually gaps in there you could use. As it sits, you're blasting state
across two cachelines that was a single one before.

That said, I really dislike this patch in general... And I have a really
hard time seeing how this could ever return into a hung task problem? Is
this an LLM thing, or is this something you actually saw in practice? If
the latter, please explain. If the former, let's please forget about
this.

-- 
Jens Axboe
