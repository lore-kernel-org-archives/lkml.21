Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785925;
	b=w4CSbfU8V1D9yfEWGRtw0pG/UJsGnSoWI/i2113gJZrk9T+AdbS5faSvxfi3T+M+KZLx
	 kN7MLWaRyo/HRmliGyPfKm/6iYPaYx2hQbMYLWXne5MnnTJ9LXYjkawy6bmLax7w+r9SZ
	 qWgRN0uxIzLcf3ezPwtZkNEhVGKdmHRvJZ+l3ttcG2BBKrlla7YtODk/dJa/EEDeFeT5R
	 HUYraCHVUs6mDqkwahobpfxI7DsB/IvNIQZRiApWzm7fP4Y30WSSyue0pz1H7AnSn2ihm
	 KWs8e/BJ/GvklY21pKk4vOMc3M8pWxdwWeitqjjMextUEEb0DAHJMKixmkXwUnL6Yng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
	b=KwpjG43R1aegDPAhpazCbDZlItdRzQQRXhgcijuQ1F62zEksbTaIYUKslt+/V0fbJzFR
	 b46nIXnEgkYjwQKJsdlTr9sXkuemFl0NEQ3OblKinETdQ0atm8sA0QJ251wxGI0PUcaCH
	 EcPHJG9BqP8Y2MnsgyWCDqYYPOEC3lDtq+R6Sq4KnbffXkbWoaRhK9P7r1by4TMGCLZqY
	 jT+LN0DRNBrKMJzFxhZwpEZUcXp5ypcXkTrS6bMICt3uLm+rq0dIoVdM3wqz55EcaFa6v
	 SGixrpooOwfeJ5KW+FZhDG2FWkLKnkHLRS6PE3ThuUREChLazXN5m7ECRil5pMenTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM7oQwNz;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA966606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA966606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM7oQwNz
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so582443eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796785924; x=1797390724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
        b=xM7oQwNzdpP/qZXSNlm2jB+c4T0sY7/gbQWbOZLQTUBK7kUj5uh0QudiTTXsksiveY
         9RK8CFnEdOEqQYHz4cToXK8Nf7oxRQFB2rQe6BKUOy3tfLEBTTui90WD1A6jG+nR0kj9
         NIKbiTlOOnaR9qmDPi7TAdyupCAcj7yHnFHsu5l6HZlQWVb0rXbrFbF5W/bCeKV9rF7k
         JsMuIBni40PkBvrZSx4Hlg/x2RUTg/Hv7YwaWkyK28h1vN3P++KuZ6LRE9asifR82Tlh
         sPue53/KizJGCgcDZqUGBORt0FJDbdzzIMtnXPHw7/9ARX7ILZB0GG6JVmyl42BLepa0
         xrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785924; x=1797390724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
        b=PFrbnepvvKhU1qThQUovAFBXVegoRj4tCPyrz5wtxkVh/iYVaiBZ9+Ba/tBy7HIzmD
         l68D8J1sTja4HzI+GQGldDsXGbUauP5k3hv483k/qhwO2ZvV9DtHFXRQhi/ce7Yf/SoN
         KijTu9jVkW6B1Z84f0bWN4yDAfxP03bjR6X6M0hofsVZN3mtZLMEn9FUu+NQkWbaswFm
         +cHN2hymgrOxTWZFh/ThXuUiIVlwJGMutbcJI2cpwV76gK7BN/4HqqipviIlk+P+OBMH
         bOI6wcbnd0Rt6GnwID4JqCWnmAWFqSAWxE+Lj1EboCHM6bDn6OCpwvgUv9pKjfezNr5g
         zWbA==
X-Forwarded-Encrypted: i=1; AL+hErFYTV1lcfqksPaOBqZFcr59Lw559qaM7ZIeUs1TkyxW/kP9Pn8GS0vMC75Gvgv3TK9HQEfeWqXw7099Rxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5fEDchjSBqQ7Qn5aMtttoWCfzME6OLxdicBBJmy/FLECiJIVw
	F046mGVHRzOtpdv/mQ9kDfren2V+5ua2+C+z+/Q9rEi0Rh1EoIMVJrYWxYNb9XTyOO8=
X-Gm-Gg: AZFdTZdrjI3J0PkIMPt8sJ049xPbpudPRFyndXGuPCfctHSb5/nZXMWHoGWFbLazsyT
	NUmyv+Hnd0UdiVYZjo65lXB3WRG6J4sBJiDpZR7vNJK/MQyHTJgStFg74YPy81xvFwR4E0YYxmk
	LsTvxDig/4Ml71HPGsrB0DAvOhJiINAPRRZmkE4utMYg16kFZydXTKRkLLwxEL7rlE0CzqQ/TmE
	hMWnh1jtBN03sqSCJ6rqDUWPSk5mmfdU7cXnjVJFajet4Z1vsh0DZUjMXpqeJ0+HjyFrI2u3IX5
	UtRBUOhKURNAxngQL4hmRJBNFEQ/ULMBpoHJEb/+HMsjMVK3FhWSSuVAlOH2fI4pson0FB8Htk/
	8sA0obX2Pnt0UKE9oBHfmw4ZrcfYJAB6Nuc9pViF/4/n+ftuww8hSzrf2RGjs0EaHj9Jecbz0Qg
	JpWdCOOUS6z2pu44gWKwCXI7EbN6dfcJF3Dwu9u3vlsHxObok0dfQLvtHRivj+6YaccpveX175h
	LYa/dLgEvKIkOtLQkmh1LCV6/H2GYIH7zzb7zbaF9K/DnjiBSm6qPk9xJlg0FKZjtAsWo+GqwrF
	TOlwJEpDDXgSvf+G0BpgaI28ceZ7pR6/+wGZHteY8B8T+ZfWrtAj7E8bMNTEVWu8JRF//HR1qvc
	gEp3BN8gNYfe7IuVd8jvov0kD9wWTtFEHisQEqnrr00b+Zyc=
X-Received: by 2002:a05:7301:5091:b0:386:a93c:a637 with SMTP id 5a478bee46e88-389bc39d46amr1398833eec.34.1796785923925;
        Tue, 08 Dec 2026 19:12:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2793342eec.13.2026.12.08.19.12.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:12:03 -0800 (PST)
Message-ID: <ebb10665-59e8-42bb-9ba2-7a9eba14b385@kernel.dk>
Date: Tue, 8 Dec 2026 20:12:02 -0700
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
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: Henrik Johansson <dahankzter@gmail.com>
Cc: io-uring@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
 <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
 <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
 <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 12:07 AM, Henrik Johansson wrote:
> On Mon, Dec 7, 2026 at 10:09?PM Jens Axboe <axboe@kernel.dk> wrote:
>>
>> On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
>>> +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
>>> +{
>>> +     struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
>>> +     struct file *out = sp->file_out;
>>> +     loff_t pos_in, pos_out;
>>> +     struct file *in;
>>> +     ssize_t ret;
>>> +
>>> +     WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
>>> +
>>> +     in = io_splice_get_file(req, issue_flags);
>>> +     if (!in) {
>>> +             ret = -EBADF;
>>> +             goto done;
>>> +     }
>>> +
>>> +     pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
>>> +     pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
>>> +
>>> +     ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
>>> +
>>> +     if (ret > 0) {
>>> +             if (sp->off_in == -1)
>>> +                     in->f_pos = pos_in + ret;
>>> +             if (sp->off_out == -1)
>>> +                     out->f_pos = pos_out + ret;
>>> +     }
>>
>> Let's please _not_ touch f_pos at all, it doesn't make any sense for an
>> async API. Both conceptually, but also because it can race with other
>> users/writers of it.
>>
>> And then the usual complaint on requiring io-wq to perform this, but
>> probably not a huge issue for something like this where you'd presumably
>> do larger copies.
>>
>> --
>> Jens Axboe
> Makes sense, I'll drop the f_pos handling completely and reject negative
> offsets with -EINVAL in prep.
> 
> Before I send a v3 (dropping RFC?), I wanted to ask you about the two
> small questions from the cover letter:
>     - failing IOSQE_IO_LINK on short copies (like splice/rw) vs errors only

Yes, there's HARDLINK to not do that, and links need to rely on full
completion to not break the chain.

>     - keeping audit_skip = 1

Looks correct, don't see other calls doing the audit call.

-- 
Jens Axboe
