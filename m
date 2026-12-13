Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202676;
	b=bc0d/6rp1I62Ub0/eZ3UKJ3hzpWZm6Jh3UYIrq/ck9vOhnHEHO+LpaMdsp2Qc00jm4IX
	 HEXsu39i4o9w4jPI6tCZhu9iPrw5f6nR3W9SHlxwFc07hSR4MeN3FE9e1K1rWZVLgHlX8
	 meu571uuT14PG2RjaeFuwRNqBjRdhFeTwWuzbVOX5cIXzTNTAg0gMr63TQZymN1sns0tM
	 y6HaDv/w2dy/2pdW45mfGGXaUoRI3Bs1z4HumOnXdGsaYWu2pSKACR5DLCKV6JZs80ylo
	 GSZVVPp6eS6F09GEpSN7k4HDShAeaeh+O/r08PNGnpryDe5zmzDxi05vW7+LDIejxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
	b=22QTcXobEHx95nqHMoDmCEQ4L2u9vbsi36OixsdofVeYEHEo2oKx5KIYiLadD9qk18qg
	 TRwR1bwDXZAz1J2unpsm8b8o+BzSqFYv9pz8D/8hKD/mkWt2iq6Ix8MgeENPAHh3HAXoi
	 73RAr55rKpEMEhQa+vFmmlmruzEzEDYQzv2PWTr2w6IYAkdzCI43u9Q99CfeNoCWp028M
	 fWniixtHD1NbTbSwh+hNkqjYsoW4h9hXPr4I1GdAin1jDB0LklHVHFEW8bB7YtgDeWANo
	 jmmpFwMvyeLLyHta8uPfxo3Bb17gTcGp21cLLKkcymvdkdSYAKLKyOZ8SXpC6A1UMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PmQSa1yx;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1C4606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PmQSa1yx
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so981705e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797202674; x=1797807474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
        b=PmQSa1yxXwxRQxqqdEs3jWtdqo3GrjndrZIqD4RI1nbkhw9ROApxmq+Y68qrCggA4F
         Od16uv0BEZeDId5Z2AKn66KerXS786KPi6GiXXb59XH6Lo8fzmP89s1oj25DHRu+9coY
         4puPstBTv7cQZev1nPmWx4fvG7Y/PhGWlvmRd8OTDH6OA1oIUl/VmIlmDiM8bNfb3yIS
         KrXjj4lZzb871u1WrMreec31G0Z0/q8xSFEaZm0Eb1ZVgoUCHw/X5Pa5oWoAgBYwW/KG
         GaxQu8fsZxwT05W5bV0WE/3g8RHMMEzEH3cqNZZ5YxrZw6eW2Q+vYvN0k4kfX50GrgwE
         UcUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202674; x=1797807474;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
        b=nta/q65S+HT5EaQYT7dC6PmN68TwVMJ7oXOSj6ThiGMbkokRM2BBI6u7o1QgbHfGgF
         1pQzbJ4WGTNW9R+uBaEymFzoHIFk8zYc6RRJbsIFnDx85n5Gu41FaszY83ckYa3hUiH2
         IMSrcU3yH3ISlLGQqhOQLjGHmpWAUT+WIJ5Lor4gkpXERvz21BLUlZfQ3AYuLYiI4D4D
         07jBurLBt3g5MH+xsSrDTlg/20PBwnJxJWoG6pWKpHVRBTJT5SuVkkDnszETQAH1qL/C
         OitA9U+qnaO9hVS6M0EaUsi8ou70DMgv9rkaROilZ0MAz7OV30giP0Nl40yLS51qeGe4
         WxlQ==
X-Forwarded-Encrypted: i=1; AL+hErEUZ4UsKUhPOiDJo0XNdK5a0vBCI19B8pNwFobAAcJtBZvbZPGQ1oSXFwjplDwVhHdtMD51dL5N0Uu4XXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5GWd6tX7PfGGyr4jifCdtePi5aq+G6NVHc5ib1f7D9xjqpFFz
	mAUwQx+w7W3oCuqWhS/80m71bokuOiou9PvVzhfRY9OGjIUWpeNjY0v7oS7695ReQj0=
X-Gm-Gg: AZFdTZc9bkTqyhLogRxQHgy4JW2Oj0LyBQdpRTTu3Z6b57UTX7EjEhmYIGWcO8XdvLg
	wn5BrH6NzYGX2FhwhxAfPStRy+kKiFB04QP1mUIvOiEphlaINrNbKFcvJD8xEEZIc87ctRrn3rr
	J7fcpsZ2VSeyLFKkDKYp968rEZ0rcYb0vTNsqsgtL4vS1FpaOSq7bQC+P2EQcX+1X/B5Rb1yv4E
	KqqNeNN1TQb5V42+4wSRzgOI/VjAJrIvT8GywTz9R1dO9X8svvpWyYEqMJcpCHwvUY2afSprT0y
	ZlNVxZvd7AWBy8a4FQ3YCJZwRBWBINHWLsh/iZjkbau43FoglDHVx9a5UtAvadiPIXNr1FArevS
	P24AfbWpSbeNgco5fWPbv1JRd97lo/lRcgModoqnhOs3sXVviCEfLwM/xx6ogpfmrSUv/XqehbB
	ndqNJoxcZ4RSWITYOGgHWO6cFqcr8nr8kkBpbkkpAKnq32UPjU6Z9ZWSm9FV5gnGVVltvT9wBLb
	qC8Jc8kDRzKtqjhAKpMZpVkc0nasQXpf7s2FZVmyHPlkJ3gF3fPrXjcIA1c6GVIHgF07Dpcwxza
	Smw0gxUh4Sgj0n+G9UBF9A==
X-Received: by 2002:a05:600c:6387:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd84eef79fmr2098225e9.29.1797202673883;
        Sun, 13 Dec 2026 14:57:53 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm24017415eec.26.2026.12.13.14.57.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:57:52 -0800 (PST)
Message-ID: <3c0baf19-ad11-475e-9883-df09dd9da3ad@suse.com>
Date: Mon, 14 Dec 2026 09:27:41 +1030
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
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: davispuh@gmail.com, miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, linux-btrfs@vger.kernel.org
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <20261213212553.43715-1-davispuh@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261213212553.43715-1-davispuh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/14 07:55, davispuh@gmail.com 写道:
> Hi,
> 
> On Fri, 11 Dec 2026 09:31, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>>
>> Now, there's one subtle reason why we might accept more than 255
>> characters: Windows.
>>
>> Apparently windows also has a 255 character limit, but when they did
>> their (completely broken garbage) UCS-2 thing, they made it be 255
>> UCS-2 characters.
>>
>> That's not the same thing as 255 full unicode characters, but if you
>> translate it to a sane format (ie UTF-8), it can become 765 bytes.
>>
>> Put another way: I think we at the VFS layer should limit path
>> components to that. And because 765 bytes is such an odd limit, let's
>> just make it be 1kB with the terminating zero byte.
> 
> Yes, please don't enforce filename limit smaller than 765 bytes.
> My use case is that I have a lot of Unicode filenames/paths on NTFS
> filesystem and I haven't been able to copy them to BTRFS filesystem due
> to `BTRFS_NAME_LEN`. This is why I have been planning on submitting a
> patch to increase it but never got to actually doing it...
> I don't remember if there also were issues with path length limit.

I don't think btrfs has extra problems accepting 1K filename length, but 
simply increase that BTRFS_NAME_LEN to 1K will easily cause 
compatibility problems.

As tree-checker will reject any filename larger than BTRFS_NAME_LEN.
So if newer kernels generate a filename larger than 255 bytes, older 
kernel will refuse to read such tree blocks in the first place.

So even if you want to enlarge that, you have to introduce a new 
compatibility flag.

I know this strict checks can be problematic, but that tree-checker also 
helped us finding a lot of hardware memory bitflip.
So that tree-checker will definitely stay.

Thanks,
Qu
> 
> PS. This is only reason why I still have this NTFS filesystem and I
> would rather copy files and delete it.
> 
> Best regards,
> Dāvis Mosāns

