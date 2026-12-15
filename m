Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358130;
	b=lfXxyYIT71bsVukVyumlnKtln+i5IRJbtquONx1Y6loeQeucQ+YBJ9Iqj3Sd3FQLWDn7
	 Atqp2EtWwMVVg/RN/qADfF97f5bM8mfUBPutjknaTpX3RmKuTG6tb8s3Zk2pn5/W9oCcb
	 IiAxTRqbPLxIjSTwe8be4aEGa3ZpFY1rAKqO/gay3Fb3jUO3NgKNARFKYevitxB0chYSQ
	 vXJCgkhojtZVr52FkjxOpAfmoiHJJZsihHZxulRKENPgsq9TAqz/zi/MNpgF3k5WCQv1x
	 Q+2BZgQA60fb+3cTgnzy4gCux1ItFgxMnwVbFfPJ0tcPF5vGl+BJW4eyzh2RbSmSfoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
	b=0UeO2KJbg7Kty7OP4mmjYc0XpfA8gkZ9bMtDUrL14gxw7xgemeTtXcMSO5BDY/jt1Et7
	 mkJmH2ffk2kmZPBEN588JGKEzTNeMMYMwvL7X15UgKZgOT+hDagzEgwmhb635IU9aVzR6
	 FA8J1ZcxxCR2eaT03NxRU1/UT7pYYJtNMRz60onsqqU4/o2LY1aEJw5QQI44R4CfLqseI
	 WvXA3hturca6vy+TFvtpLa9wKIW4ijl0/XnLey+9Fye1Y1wBS+UcNSXMKMifclFA7Cuh7
	 xKpYO7HmNf2XSRZ2r1MHDnM/7QPIjhXriEzJvyZvxG1MtFzftK2KcjaS8G3B0dQZf2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="k6JX/y8t";
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0790F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0790F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k6JX/y8t
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-53dda625f63so648495b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797358129; x=1797962929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
        b=k6JX/y8tDLKDnJa2v8CwuOfvq2P3E0T1P4krou/YetPEDzd8eWC/Yv7FnMyZPYyFHv
         m9UKz18kQKfcyWdoCDk/c8dHGbAGttIArXtPK2sEGf77vJefQkKHqy9lGeTOpziNVuPq
         QqQqAnbDp2IpkFsJQXLPgayELaXORYGZLKOWf4NGPiXFaskSkyi3uGzPduvoUbtouhBf
         GaGKYthALKaTTjBIt4q2BsnBpiVLTLtaunBsjko5nw5xGXsiFNAGlkoc8lODKyJGHz76
         Pb+hX1BvlahwhnbKJQvcOnQTVO8BxwIH5TcPFOUnqRXrNohMmBEC5TwarGaea+l46BfW
         c8Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358129; x=1797962929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
        b=hFqkbBJQ4iTzaCHxtODQCbQZGCFTBTARu2YN815kopTgEGDCTnpJXgMei+J7oUY0uJ
         NT/B6iMzxqeFT+2xoLIaGyg4l6DWkW7DcEVHF6qSb636LXFXUdZwL+4rz9JMWQXC1Lwf
         oUbNnyuzoUmbET3FwCx6skJvrffQYxDFg0LMoC3KfjIa+r4C0yqngBiev00LPfpNQ5kk
         nc8e3KC81M0AWdr9D9PBKPh5qhwxMbsyn1UZ8rEIpu1uSB2OqyFDhE/NHtSikNdnUhhz
         E2CWZfZjVE4K+klQiFYVmf0Pm2WKVUHfIpAhoP15JxDf8Kdiqlxr8oSEsgqTpZPxmR4/
         /nLQ==
X-Forwarded-Encrypted: i=1; AL+hErF5wpBSgrP82muLTzhJNuqbVVa+ADnFiw+yqIlcXKHu2JGLBRoV9wiudFtfzOWQh2y0m+jHzrAQALuobHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/26Z9u0pq7zdABLl+lTwS/NcgOpeqsDj2A6tHD0gaNNxJ21eqF
	BrkkaUZCQyj35CjKzrd3at5oZ5Sz9rl7jHavPyOnXOWDTrQLmZoyPeKeVw9m/xWP8J4=
X-Gm-Gg: AZFdTZenX+YpT+nup+rakEIsEIJmSckDCqyAsX377OvPyaoU65PhaapXzVPP+EhTU7w
	OrD3VslnZDEoPxgQojZ8+PiJTSrLEa2IzZnzfTI31OxXIaCUuS0XtmDyRyEu41uPR3rIfvsRwA5
	geIXhajgQTLB8lSbFgBLVH3ob1H1Z8hFnj7yv6lJ49Myyua9afY8boDKuTlzNeEMDbaS4Pi/9zp
	Uc2HwQ6jXyroNk7aw1u4AGn6RE/6wVc+aemOlBbPZ/IxsJdmB7yElQ9pnipHM6YSQENFkkJakfw
	tdf42zwfI/TL25d8FITS7h50D5HyaENKyutJephR7ap71iVHeERWlICdyj3ksLHuWEaTnK1T78x
	W6TESMrVMvgRwtiEDDehZ0st6ntd/RqjZ0AuTPBtZqgwIcmHn9zrzHwgvul4X9VFF2U1UVKakH1
	QpipvFE1viiT8eiglFUZ6XsjjMZADfG0v/T6iUeMKPzn8+vuWUnd4K5E6NJ1+kpSU+7L0FtCaG9
	1msZpFm6RmW2+RcyEPsFDZcPJiApEkqLwo/F1rl/cZ16QAIoaPyn+dDnwLk3skPLEZXcHMC8Bok
	dT2CXVJdJhBnN1IYF5D+MG3YmOHtxE9aD9PCJM8PtTZiEokeM7zRQ0VBEQo90dETGlsrKGYBGVf
	xP3+Lt0O+YABATY51Rm5KTZG5Js0hCJkZ0uP2Y8BwqIUZ+x0=
X-Received: by 2002:a05:6808:15a2:b0:571:7119:5855 with SMTP id 5614622812f47-581e55a66ffmr400070b6e.52.1797358128753;
        Tue, 15 Dec 2026 10:08:48 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5bf7sm1809018b6e.4.2026.12.15.10.08.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:08:47 -0800 (PST)
Message-ID: <073c2988-34b1-42df-945b-e5ef9ffa7cea@kernel.dk>
Date: Tue, 15 Dec 2026 11:08:45 -0700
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
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
 <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 10:49 AM, Bradley Morgan wrote:
> On 15 December 2026 16:00:54 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>> On 12/15/26 3:19 AM, Bradley Morgan wrote:
>>> Thank you, so so so sooo much for trying my series and deciding io_uring
>>> should be the home, I have one short question tho, what about rusage?
>> Have
>>> you tested/accounted for that? Since it seems you've got a better rig(s)
>>> then me :)
>>
>> It supports rusage, but if you want that with your waitid with
>> multishot, you need to use provided buffers for it to have a space to
>> attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
>> you don't get rusage. So yes, it's all there.
> 
> That kills one of my concerns, but what about sync callers with no ring?
> (Edge case, but let's look)

They get what we have now, obviously. Or setup a ring and there you go.

-- 
Jens Axboe

