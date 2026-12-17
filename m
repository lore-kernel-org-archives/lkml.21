Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534844;
	b=jkkFOXE0fgv9poex0BBr3ranvorBGVxH3inkzpyK21zotydV2vdS8sGedwO1jjGwfs/g
	 c/VcXJibVlgC0tfm3/NHx1eoR5/1TTntATnQ2/xeETkTz49l63CLSh97Dp37MlJMJycCz
	 NuHU1f9wdWKulbwfri7rJ8uYC4dE/SzhaFhCZnyx0H5LgiSECFdqOqZUNa/1qATbhrQgE
	 B/+bkCzYjHz9BK0iuBej91emK8Nky3V5IGMQz1ztUZrg9VnP5Kfw3k5xBbTiEUfHEhtFE
	 k6VEVwmMIpCALeYLtHm6trFJp4xOLEQnU0kAOeA/GxM8VpMW0jKJXBdYvv58cXr62Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oOlH8C3NCQAJhSs70sdFekniQledxzGFTH7Ot7j6u98=;
	b=5OsB2qq9qtK9kyYcJKRyc1GuvM83xlJ7rPqpOxwQ9smHCVsPieHsUhu4F2nP0bRm8NHN
	 iesTINAO+wW7o4g+yGmPjiAZb2FRvTZbaNVZsO1b8Xl09lU8h4agE19Bm9mDbG94iDQY4
	 WaQYz78d9ftWH403ClEPfpEUVyJsAS43ggLRFCjVKPm+S+cb6pvMD9gHkprr1+bp0k/Q+
	 ZnElhxg9trjrRcOC3S9gv3twwTZ1NRVxfmrb4CDa7IRM4KA3hr6OIBzHh1VwuvdQpU9pA
	 pYCDOX3XvA1EO69bS+wsTHjP/5AoofPiOInHdfH0DQB3MZoEZdDo0H4XxbflhU5Ar8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wb7hpjii;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C7A606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C7A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wb7hpjii
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so668546eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797534843; x=1798139643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oOlH8C3NCQAJhSs70sdFekniQledxzGFTH7Ot7j6u98=;
        b=wb7hpjiiVDvkgfqZhP2gEvtGnLI+aUBaxqSE122Mp2vokVe4K7c44gBjBpJd2E8oBk
         URnzIY8wLo+CutizLnW8RtUthA8Odz6qRcTO6gNlI+LHpzhzk8WN29w82MU8cY7Z3rWb
         Qbyeq+FUVrQA0s5iniMZxL5bbv7q1IiwDT4lr/xmS67nbw8R4FAEUb+4OqAYlB1P8QGB
         ZpE74gjfy9kgTaoetDmxQbl2p1t7N/lOiCMMh8CqSdfPNcybySwzMK992X2gBwvpbvev
         gDTCBw+AVtzDzzfIC5O7lFo0ptOqHTCmJT1jQgVF/0s8OMe7ZD8hg/cNMjEfrlmOev9H
         I9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534843; x=1798139643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOlH8C3NCQAJhSs70sdFekniQledxzGFTH7Ot7j6u98=;
        b=1ag6a23Bmfx0GstdPziTrTE2g6MOLqRfdYns7f22AZx++inhnodLw577oIsYkvLRgj
         Q4tAh6x4uWWEaVEaDn5yoRJrLCqn3veQmWkZphGSPSc8ADvDbaDG1clhCPExCjR4tm+a
         A0osN1HbKVvMupu+sTMrpW9mE7pBMqZvvYvVBxLDJG2g5/oVks8EqJ604BKZ49Cnr7IB
         Jl+iqoCqxxKCEy6tUqXMEruZh1F9kzk+NbAjXwQiKj3YXi9oWcoLJQa91ymcAnoPuL71
         enZCfyc3VIVD8OBHcAwXxLX9hgYJpt6V0NHrLd4aJbA4u0VLw2bw73KKpXzzuBk+1C3u
         AMLA==
X-Forwarded-Encrypted: i=1; AL+hErH/Ki5nzS05OnsXqmGLdD+6nup1GRA1mypCv4ZBkrc8V67MmtVYIHwreJNMWxg2ZjjbavMrRP1LwGJ+nac=@vger.kernel.org
X-Gm-Message-State: AB4q+uGziLSVdoEbdAtfff5jM77EwzV+Un5K54dxHep1WvSvvMW1Ujpk
	0Go7XXSb7K2Jz2P6xhAcYaSMOyUPN4DKPw9YbZ80wq05DmePXvnKNcUIXCbqICEfKDM=
X-Gm-Gg: AZFdTZdn6fYb4hV4AiZxkw3pOec00q2lxrOysgRl8ksMZhHF0rbexAR9gfholbCKFIE
	QWQDjnp8X6ef5McwowOw5lVbkvhrNTrY61ri/SpeeKRSw4sP9J/tOjtOs23cgiZyzTNRlvxnGRX
	w9KsMzUcQPQ3htIIli167D/RlPjVsNJzA/AUop5+e7x3qpBo1PVTkUmnKfyf49d/reHBan7DMpV
	txdhYfkczRv9iqi7GGZ3O8OCA4qrBbO78UnJW70z4IGLfGtI7PjYpRsgVojutvOYJ7mJl6f1xxp
	U3LjD1SygiU8Rpj8Vvt1N+aHSbfQWWyF7ewA+5yjoEKGOUfcKdeV5Qp9Jf5NNl8VAGWnt0/GhIj
	4tpdqB2aeVqjUavMPAH/HuU89jJJ/SGh1HzKC1BSnhiAlvrSdGCk3nFB0Quy3JpRSWvRATgnc9v
	o3axWag9YVd/tyTCn+EK7fP+/2OYOJN1ERtDnevaMBUdLozcgC3ErOD065x4jGRKzF8aQ1ckH51
	v5T/e14LxXWlEbWNmI9CyIZDRtvUAbtADikddkzvS7RBd4qEdwig+U2ycB+hmp0ho1VJRKNDmf5
	SHo7b9X8cKkZO5tAn531/VvqPiEpoQN49+fKBPi30tiv42PewDYMrTyt+rMDZDS1PhcSXxivzKx
	7SvND8XSZbjv3j2NrCSm0h5XnRs4TONIa5lcLVK5DknZICgW4S3vYvxrL4w2471bl6EVT
X-Received: by 2002:a4a:d4c2:0:b0:71d:354a:601b with SMTP id 006d021491bc7-725cec0641bmr1825020eaf.2.1797534842801;
        Thu, 17 Dec 2026 11:14:02 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm9806188a34.22.2026.12.17.11.14.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:14:02 -0800 (PST)
Message-ID: <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
Date: Thu, 17 Dec 2026 12:14:00 -0700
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
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Matteo Croce <technoboy85@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
 <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:11 PM, Matteo Croce wrote:
> Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
> ha scritto:
>>
>> On 12/17/26 9:49 AM, Jan Kara wrote:
>>> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
>>>> rw_verify_area() fails with -EINVAL any read or write where
>>>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
>>>> Such a request should not fail: a read should return the bytes that
>>>> are there up to the maximum offset, or 0 at end of file, and a write
>>>> should write what fits and return a short count.
>>>>
>>>> This breaks ordinary programs that read a file up to an end at or near
>>>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
>>>> the last block, where it should get a short read, and cat fails where
>>>> it should get end of file:
>>>>
>>>>   $ truncate -s $((2**63 - 1)) hugefile
>>>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
>>>>   dd: error reading 'hugefile': Invalid argument
>>>>   1+0 records in
>>>>   1+0 records out
>>>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
>>>>
>>>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
>>>>   cat: -: Invalid argument
>>>
>>> Err, guys, is there a *real* usecase for this? It's hard to imagine some
>>> application just for fun accesses a file close to 2^64 boundary, has larger
>>> length and expects things to work... I understand that theoretically things
>>> should be working like what you write but IMHO it complicates the code for
>>> no practical benefit and only opens avenue for bugs where the shortening
>>> will surprise some other code in the kernel.
>>
>> Agree, I feel the same way. If we could fold it in with existing checks
>> it'd be a lot better too, if it needs to happen. Also not convinced
>> that's the case.
>>
>> --
>> Jens Axboe
> 
> Hi Jan, Jens,
> 
> Fair question. The 2^63 file is only the simplest reproducer, the real
> problem is with large counts, and it shows up with ordinary file sizes.
> 
> I hit this while experimenting with splice() in cat [1]. Like the
> existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
> rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
> returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
> the file position reaches 1 GiB, because pos + count then exceeds
> LLONG_MAX:
> 
>   lseek(fd, 1 << 30, SEEK_SET);
>   splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL
> 
> So piping any file bigger than 1 GiB fails, no huge file needed.
> 
> copy_file_range() with the very same count works, because
> generic_copy_file_checks() already shortens the range. And short
> counts are nothing new for callers: the VFS already shortens every
> read and write to MAX_RW_COUNT.
> 
> That said, I agree v3 touches too much. For v4 I'd keep only the paths
> where userspace actually hits this, read/readv, splice and sendfile,
> and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.

Not sure what that means, why is userspace only hitting it on those
paths?

> Jens, I can also try to fold the clamp into rw_verify_area() itself
> so the callers don't grow extra checks. Would that be acceptable?
> 
> [1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6

Yep I think that'd be much better honestly.

-- 
Jens Axboe
