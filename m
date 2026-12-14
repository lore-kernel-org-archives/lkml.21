Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246434;
	b=eMmNUTjURUMd3jeInuRuk13wYIi2YD7Rnjm9MtgSIUTXiZA/EfrB/5BE44kXPXtcxjlp
	 BOUn9xTt4fXXHV2yjShioGng1p4Lz3GocGKg/ERhh1UPczbBpbG+VvaNdw/DpGyOgGFDE
	 h+113Z7o/9iddLGinQsMGI5bFQxBy1u0WoeXTPcdtioL6ekwjBTt5rEugmnf29ZWnuFzr
	 DrILu64CcGxSWD45w/A7MBKgCqPfYm1ddtyNWqtu4Dd7jhV0H7qvasBzvhdpSzvvbyhim
	 3RUz2NdNy2pLJYwyYzMB5g2XjHUFD2Y+8gkagqfG8nRD71pPPhJGi510z/HGPVVzHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246434;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
	b=kBFdBB2yIQdtJjeTkFeRFMtX47zY8R7CH33+eU8ig/mEZIpoOOwm6CFjp1NaqYumLcR9
	 j0p2CF6mRcS7URvSoUcYZPqVtu1AaW/FygWLmmc3HOcCw+d3z+/G+74zyskIw+tDAau6F
	 zSJ3KKzm4lLImvfBONLYSzfm+pEnw5De1yJjphFCxrerUcK7EcO0ovMPTcYEPWRJgitiF
	 JgPwELwfQiHLNKkXDCbn9theMA7GCt19aMquiMr+yUla4dCU/fbRIHVmvz6/qoEEHIdiW
	 ItYrrjj11Vr91dgWKZKQaS8PqUfI3HBMJfon0mQOJdLNeXHxYRvDdpi4i+Giz+U2Qjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXyqniRr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OeFIvaHq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EA2606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EA2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXyqniRr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OeFIvaHq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
	b=aXyqniRrPAdS3aXGRByiq/R8FoJ0cUXv/ZzfCSubLa+ozgjYy43aEtF3sPCU6i8GEm7us4
	4iJQb0nGK4GYfwivOPscgKdanIssEQvolw6k8EmeBBUHflvm8vDoDuzmGRx7ELyjse8mO8
	1go6eAJlJxD3UC3kZrb24HAtV3F0JWM=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-WEQW0Z8nNnGNTsLYbqrv9g-1; Mon, 14 Dec 2026 11:07:11 +0000
X-MC-Unique: WEQW0Z8nNnGNTsLYbqrv9g-1
X-Mimecast-MFC-AGG-ID: WEQW0Z8nNnGNTsLYbqrv9g_1797246430
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so1651254a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246430; x=1797851230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
        b=OeFIvaHqC0oWsl0HyVBoaM1HZvgQVdOm94+hn2P6rX9sonpJG+gI9so9HYSrzIUAJO
         qelEn45G+/3r3GQWDwUZAl/w14jf3p+N2oQSiw7W6ysvofWaMZP16Ara2HX1sMRojf9A
         XT+mphkaVKpLFl+e+Tvat+3I1RyB9XVSz1XwtW0VWKTVnO0gyiryad7t3SYZPEiZxV9L
         cDa6FNQfjcPiwQsuravUUx2o5nnFhSeXGbm2G0GaFCxX2u6heOG5t4xU9sMHFLF1A/Vi
         c5vXH3rwihembW/mNVCJSS6ggW0mAscpi46GjnnU3Kn4dtVDs0jCEvKGWgTms8pELzmo
         XOaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246430; x=1797851230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
        b=pDG6pB0BMVQ+yf1jDGbbxyq0Bm+JP4WUD1VZVtAxkfdG2+PGYPEeCK5NE9v2C0EgsY
         QJDsqWdMtgQxbPnlU81pRLs/WZzoEcrS4bAMVfyFCQVe0k73I44e7gyPgAnUaUqWuTzg
         g8DLJIOgfumX4jwSZ4KJPtZBCfY2vZhpY5NsEcjwHJv8K3cZaq0HGbtPW7Rs+KqDDtFP
         3z2kfjjElrZofyiaJpyQVsHwhX5it9s4jCvEpR9m8cAW1nV9vDpqxfw9jtB6yT1yoTJy
         7Uoj7mY0R6DprBnpcp0FU4RhDLmhVx/TgAmRS6201PX2IoNBjY0z7bY7YoaI9IcE3BT6
         JSYw==
X-Forwarded-Encrypted: i=1; AL+hErHhzZM9amwQz7YJGpDy2Lt2ljYPjLvKkAaX+Kj+ysc7ZCepyLTSG/MyoV1GotFFAkcPY5PmiRZBYeD/R/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAsDx0xJahDLXUUtjzbru6qRzrf3Zk54L5Xy5tNvwUCwMerWcS
	FtzjfsMB5UaVfW1PjU3gBzyc0RuVssIzSpNuZRC69IEeRZ6UPPjuTdc5cs3AIKR7XFUVXnUpg/6
	/vN9f4huBUxi9UuFpXAST1eAK1640r0hTrWXmp3lCvTQPTwyV6Oq3r3heyxNEa4GRGQ==
X-Gm-Gg: AZFdTZd/7kRWXcUO8N6SdCpvskdLhhRVO1WCTSc1FfbKcH8DA4aWpEF7XpK9SJH8eqa
	z7mozYtnJkpqAtowc4FhabSI5v2+0KEKsofJh7wR1NQJ0B6616gaOGkkiZDP5ClKzE9IWBUpAqx
	/GTBGJ1Rd5lihVBnKZd3v1egLE89UO8+AbOKRf+wNWzpKFZswCfZ5cMNKtj16X23Zpll1wmuNw7
	Fb88llgrWFW1/PrSwlyEm8vfIzuLGysHgDFlkpPhgsF/G8PyvnXVbKLjfA7kXGQtKVZD9crNV22
	DDrpd3bWHtj1PieNEdg/NmM3ab4eQizFFj9Q3onEcdyG4wewhIYKDO+s1/Vh3Jcf3nSo6GJTrz4
	wpM9OWGA6YLBWQdPc95jvd55oTq2NOBnhLCSIfhtlR93booUbF1V5bIUNcQtHwrn81R3B
X-Received: by 2002:a17:90b:39c7:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b8e05bb4c1mr5674218a91.15.1797246429912;
        Mon, 14 Dec 2026 03:07:09 -0800 (PST)
X-Received: by 2002:a17:90b:39c7:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b8e05bb4c1mr5674165a91.15.1797246429199;
        Mon, 14 Dec 2026 03:07:09 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm16773336a91.7.2026.12.14.03.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:08 -0800 (PST)
Message-ID: <df7380b9-2522-4300-9ea9-6b32088d71bf@redhat.com>
Date: Mon, 14 Dec 2026 16:37:03 +0530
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
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
To: Mike Rapoport <rppt@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
 <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
 <ax-yDleLBTnNRTEJ@kernel.org>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <ax-yDleLBTnNRTEJ@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Mike,

On 14/12/26 2:38 pm, Mike Rapoport wrote:
> On Mon, Dec 14, 2026 at 01:00:06PM +0530, Mukesh Pilaniya wrote:
>> Hi Mike,
>> Thanks for reviewing, please check inline comments.
>>
>> On 10/12/26 10:37 pm, Mike Rapoport wrote:
>>> Hu Mukesh,
>>>
>>>> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
>>>> index b7e29e4d4ad0..5b08d6785ec4 100644
>>>> --- a/kernel/Kconfig.kexec
>>>> +++ b/kernel/Kconfig.kexec
>>>> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>>>>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>>>  	bool
>>>>  
>>>> +config KEXEC_ZBOOT
>>>> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
>>>
>>> Does it have to be user visible option at all?
>>>
>>> And if yes, can you move it so it won't be between two bzimage
>>> configurations.
>>
>>
>> Placement fixed in v2 — KEXEC_ZBOOT is now after the
>> KEXEC_BZIMAGE_VERIFY_SIG
>> pair (kernel/Kconfig.kexec:123), no longer between
>> ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.
> 
> Thanks!
>  
>> On visibility: I kept it as a prompted bool default y to match
>> KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
>> of the decompressor selects. If you prefer it hidden, I can make it a
>> hidden bool with default y and have arch select it — please let me know
>> your preference and I'll respin.
> 
> I don't mind it visible, the question was rather why user would want to
> enable/disable this option and how much expertise they'd need to decide?
> 
Thanks for clarifying and thinking about it more, the honest
answer is that there isn't a strong reason for a user to say N.

Say Y: the host kexec'ing a distro zboot target; Without it
kexec_file_load() fails at probe with -ENOEXEC, so kdump can't load the
distro kernel.

Say N: only a custom-built kernel that knows it will only ever kexec a
raw Image. Even then it's marginal, on a normal defconfig ZLIB_INFLATE/
ZSTD_DECOMPRESS are already y via RD_GZIP/RD_ZSTD, so N saves just the
loader.

So the expertise needed for the common case is none; Y is always right
there, and I'll make the help say "If unsure, say Y" in v3.

Given that, IMHO the prompt doesn't buy much and I lean towards a
hidden bool default y if ARCH_SUPPORTS_KEXEC_ZBOOT.

>> Link to v2:
>> https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com
> 
> Heh, this loops back here :)
> 
> But I see it in my inbox, just haven't got to it yet.
> 

-- 
Regards,
Mukesh Pilaniya

