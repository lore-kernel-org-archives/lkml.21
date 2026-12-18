Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595720;
	b=VMNkq/6IRiOiMoDIqfh8hk4Iaza+ekTPNYqHhaKwP1vxt6jm27jlpSybdI3iBFCuXqlO
	 7UZS5gSo3uvsPcLarAYHMFVG71acPSmtHuXBxc1x9OX7KjABy5d6C3119rQQ0mRrzuuYA
	 q8k5YpiLK8rPJf5EwLIWumEEsZlV2PlOglGRlyv5wmB5ilafWJYGIMUKMJ2k56whUeIxp
	 Fqlm8zANDtEW7Qfw9TJoy3dc5VamvK6OrZnpS26VLJxbg872HAyJJ3jHJ4Q55y37C9EaR
	 qstSVevXAplm7c4wFb4ToKJGpIhKOBUJ7opQ5JJoXfdUkPykLIIKXclE2ukE9/pyetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
	b=5YEr2dhygSDn1rh2wsWNbfYV9PjBDO1WhsSiiHn5nmRMKC8HDbWFzMLMbyRM0/QJBXZ5
	 ykRF8ojcBtjATHQ966j7rfVU0XxXiQ3Tf5Y2FeCZIl/TD1WsUDhECuAUpXnCSEUa6Rz6t
	 EC88llEfJ1rZoxhg5zJvXvYy9QAgvhQvnbkQjX5keldeHfYUeEJEBho975nAOVNTm0bY+
	 kmqZAGxj7MGD4mgwxPYTN08o5Bd62/urjDXOtJ//geIWZxNxf7Rw2/29krzLd3abasc4i
	 4bUn9DQOfwk/iyDZVGdMzWBv8C6+r/N/2sDrfvfmBvycwbGCbyaC73zAkWhM3a4zDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=p2ETvxzV;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B04C606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B04C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=p2ETvxzV
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2865990eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797595718; x=1798200518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
        b=p2ETvxzV+UO4eCHlAD3KSgex6dVMxTloOTxOcryT2l8w7VNvUL9tHYqt1Y78yTMGli
         moXsgYPpIrcsydmfcqjGZA5n2pE2F3Wdyf6bd2mD+K1Kqlepsyo4DuinI+7Kb9yMhjXw
         Q2ezkVCFiaxUeOvIbsAh8B8xN8rXzsPBKCWcbPCBP3pm3KDIu6OBwJ35BWNs6FXSipNC
         Xb1aeUCGQLCj78HPgX6Z9cTlp5xkuyGFKhGjZC/6kaIFa8BnMRHUyM235c/yDJg4/hIQ
         t2wUm8V5fGYxkMC9pLJXSTbQzDjubTxIioGg21EZE33yw+6gwSfDDKbvNjGhdE0afeKa
         KyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595718; x=1798200518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
        b=ByKh3T8gWrcKE0FRzDYi3SkCJaqkqDru8B2M8bnCd875fjrEzpZKNPbw+fCLR+GFCp
         Y+253KhLSBw0yvtusaFnMgVy3/ez9uZ8rDiZgUN8649Rm41YVJKk23hlIBfyWXfdW7EC
         6EYN5v/TCBL24dH3cyw9XyYQebbmk+xkIO9vvT7M0tKssNltP71fq+AnBjrNflR94L9q
         g2KlTEtjG8sANgdBdofqdmG43ESKSYIOEuvLb0B2AvRZCUFhWZmCpY4q6HEdPveePQdE
         dHyJrF8dHDDcztTcSaGFP+jTsinAPKwxJpYDqjr6owAn6tapvBGxIRHLPyWVkA/KUz48
         wGdQ==
X-Forwarded-Encrypted: i=1; AL+hErHrYXPISfWvluNCB7B3KQVfso0OcDB+sJpjU/hijMxHVxXolU4yvOa3Me3auUY73O05DdWyi4mxZnchyoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpM5ks1V2MhS/J7ehntDrr2fpH7akf/SMC7MtW6QTyuD+YlDPS
	HmkzcgQ24GA5YtSMdNAnVzfZSeL5QBjZGsVQ8lCiCuam1LgOwZaDkIraLCmxeN0Y9MQ=
X-Gm-Gg: AZFdTZfUq90y1CSDpalc2d+Bq1h1gCIAYbNsuvvkeRzZyDMgLuvDQU2/uxhgJ7G1f3y
	/hLy1JZWTkA7WX+lqS6ULsJqZ08xPuqJn1hiavlJDOyIKhZEjY2QkImz8Q63O7NIHRypurMFb8j
	6xz71gINMtNCfAWASsMpNEwA7DVhxgltK5/sM7ZxkY8cvplFGeqn/jzfy1PlsAbtOXbbr8mm3Vq
	xK5eBIvy52L/Q3ctUPD9I7sRtQnpBNy0lwtzHVRzepY9dLEmeSpRl922S8uly77HJQFEYqAZBWu
	fyJiUrsiW5d43dLK9y8PhCFuE8FfhSJ60MxMoEOxuV4ZyyLWimKIk96KAaH93NocWCbXJoA547+
	aekecwFFTC/O6vcaPpp/qepRlK2MeEG2ss0OhI1UpBfh2MPU1KWpk/mq4u8yB0y2VHpTi4IlAxX
	e1x3pEP8ASK3bHte2CBT5wvjPGf7yz34BOxdsogKvoPtZEAlWlXe/cN2X/KjtvTG0OK1f8PZSoH
	6WfK41PdMKC+Ggn11cOU9mZHu1al7V+aMI0pjnRq9EJ1YTzyCN0PCg2gh8bT0Fn/xHOKLOyFTed
	IGW/hTFWfbDXZOcKaptjHlwAiov7U7CTnS6XWKPWeYTBmC1NWB9DoG4H7scGNAcWYaII9te8caT
	NWWuW4lMrnso45iOvgRwBfh3qPyNEvnGxbp18H5OMswV6bNWSTw70nIDmT4mWSpQa27WnDcjsx9
	uUNdCTo9x3u6y7eUo=
X-Received: by 2002:a05:7300:7306:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a84d4024fmr2683614eec.10.1797595718347;
        Fri, 18 Dec 2026 04:08:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm11598405c88.15.2026.12.18.04.08.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:08:37 -0800 (PST)
Message-ID: <2f8f99ee-18d8-45d1-8dc7-bdc65e31f779@kernel.dk>
Date: Fri, 18 Dec 2026 05:08:37 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Christian Brauner <brauner@kernel.org>
Cc: Mateusz Guzik <mjguzik@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
 <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 4:15 AM, Christian Brauner wrote:
>> This series has two parts. The first part removes tasklist_lock from
>> the wait path. The second part lets io_uring reap many children at a
>> time.
> 
> The whole prep-work around ptrace, exec, signal, exit, and pid should
> please go out separately. I'd take that for v7.6 only.

Certainly, it's really 3 separate patchsets in there, just stashed
in a single branch for testing purposes.

-- 
Jens Axboe

