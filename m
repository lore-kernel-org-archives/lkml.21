Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416802;
	b=QeWvM7GvcIWwjhg3o7Rox7stjk9j09WkucW912McDS+Ssczq0tkp1+ZA1byuMxwBA03b
	 EoF3Ge5cygEZJ2qoDXIDdOTsJG/9wurphsifdtxmUP6dYrqBcRyDzWCSTL5A1gMa16/8i
	 K1MeR9lTwcJZL9VSPK12umuHpYJVr6j0miJCbkDwULaabjaU0nEW/Txzrm/E2PpUMkv5F
	 +TzNBD8g4HND1xBc6j6vbYPGuiaz4YfTXNZG1smCc0FYM4P+yVTDEQ+z0EfCVCiIFOQA/
	 MEFedmB1+S3PTsOaa58ue5K89k3ZwGEfkPL/tIxVtaBdb+9Rkv0rEmB2rEQRVobqRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y2XTj+uLgeF2yM2K6G2Plnytt3xuLLfVqaqNh2eHcvE=;
	b=eC0bnr4DKyFwcrBKtJTJtQA66YCP1chNFmZ8853EfCzhYywoDgInG5S+Lbiqybh+DqMe
	 8apjLBrM8yVv0ffTxKSAwydEkuGJN0A/wyDR4GEOxFNkhvHxfBCQNyRAPUQ0ApJypv/1p
	 ReWBOq3czY/QtD+M64ixsBAhvcn6DeHEQV82rEpPUgiXXg3ybHzvXHucJ+xTWg/VZTmWb
	 RP1QhYh0ULzTsH3cR8vZWyOTL8LhFJvTPhCAlDHiO2bycIxZI0CdOKPNN3pH6yvF8VrHQ
	 Ggjw+/5ZP48SuxycKP5dfPdWW3L0FzSFmRw02iDFcyHWbcevF40aOoiXSSidTORkdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eDWRo5TF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACD6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eDWRo5TF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10402575e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797416800; x=1798021600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2XTj+uLgeF2yM2K6G2Plnytt3xuLLfVqaqNh2eHcvE=;
        b=eDWRo5TFhaBe0bvRySqL5qWNkVV62CckXDEIcEdBcLVdz2G1TvRDtay/pgXdKJ+X23
         jm+7Hq7FPlkDqf5z9PToxA+GdrjxZGTLE5+Umay+j+K/yjqvzderXX8emM+ZpWM20nj1
         6IG7vEV7OffVgCl8sK+0Qq/X76Mb7kINAODXDjjXA1uZCniZ6Y/V1vKf5rNbM4XutYXi
         rrwWtv8n3OjdMZu0SZx1I+qVhw/WEznRU+xdHXZGZjrWkvDGRXZDKIjqOeR4wVoUvJQF
         s7bV43ZZkIPmzYpXzB3D3SkzCZIglWXibpbCv6cpFSo7KdFcQiwv5fYfqi2qJRD3t6uu
         6DnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416800; x=1798021600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2XTj+uLgeF2yM2K6G2Plnytt3xuLLfVqaqNh2eHcvE=;
        b=qXYF5UBH5bmToxLeQ+EernBxGRW5gq2pJM7cfWIw42RixCBul356Xwn0FUQMReFdyN
         pCnsAFdzIJdbkTbYgLFl+I7/RxmMI9Mu3dJAdnr7lV1Cthfmru/tpA/f/BVtajJeBNaL
         iAjLIcMQc97OV7HQEOXk73SrheQgFzZCsyNTgl+AHp5WMsQdcedk4kJutIZfZc2fAxSw
         ltzvazGdY9EcxyQwJd210Mp4MjKAF0yBydKPgSS4a2TP+mi1f+V2uNNw2Dk1hSJss/d+
         WMJ5sfHd6odUnOTBA4fN5/tzfhaeSV2urnW0joVLru0SZ3pfO/VEZbMpKyQYwJuEDn/9
         38Xw==
X-Forwarded-Encrypted: i=1; AL+hErGO96Yx6Y0ZCCfPC8TiIDMSGPnWZsGXgU4x+syQ05J0NewV4DizaKdVq8KAqpwCq0ZwduLot/GX4Ge7+8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIkjMK1e8kAlPP1TV53j48f7L3joUbBce4wHGVLT9vl1MN9QJL
	g51yacc8HcOvbG1HJ8HTvV94vU70RkgbhZ5x9RrckAq0IIFYmyNLiuJFgysyY38G07o=
X-Gm-Gg: AZFdTZdCqAqtdA7n1HTI0zaPynYVskbY7jn+EjSYh32vZQELw/d4gU3JggFigwZt3gR
	/KPp9fmY3tPc987XVeS9yOKIN5cvyMjCi0tXH1Zvc0Z7PNCvd7x/vYghROZVL5F7aLc2a6R+uik
	EZce3MSbhREWCJHj+uJJPCyF8Ij1TSvEFzAjsjq8fzwZtvv0TUs3qNNO0XUYduNWO5Jw8TH700i
	HwJ1y2GQxEsaSS0Iu9I83dVD1SLrsO34QoQhZegCCfOLVsStsPStA17MBlvC6+6I5xKor2wPejQ
	Z9iiQbeQYvce6A1k3Uumbe0E3ZVo2WTx3UUtfgvaQIPePqo37eS3VhtcvVEEmawS8zsC/1JPA5k
	h/06WnagVZLiXk+y41bWNsvhSipMSZUT84yCotwk2atdAXx4KM3K4QP6kb9WHjB39NOYaGEK6T7
	wiGXOgRDyOvbqnQTHSXIHTMHgJZEwlqO1eYYn8oPi05rLcKEkqkqrozFY0nRiuaWO6zH65cK9Pi
	q7djrWcNh0wvtsQo9P6HW8hW3CxssYyiwlvF4OkkO/aN1Hkz1LMJDwt3ZdtGq5gpQCMh/zAESUc
	DHYhZ1WthHiaafwUBSxUXxfzCdrOpivCyRRLdW1KiZR1g1EGMVk+chs1
X-Received: by 2002:a05:600c:198a:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd92c72be7mr43284735e9.4.1797416800000;
        Wed, 16 Dec 2026 02:26:40 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm180299075e9.4.2026.12.16.02.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:26:39 -0800 (PST)
Message-ID: <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
Date: Wed, 16 Dec 2026 10:26:38 +0000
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
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Leo Yan <leo.yan@arm.com>, Puranjay Mohan <puranjay12@gmail.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>,
 Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215184917.GJ7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 18:49, Leo Yan wrote:
> On Tue, Dec 15, 2026 at 04:33:53PM +0000, Puranjay Mohan wrote:
> 
>>> I'm not sure if we can remove this unconditionally. It also makes the
>>> results inconsistent because sometimes its set if someone else is
>>> running a kernel event, and sometimes not, but with no transparency
>>> about which version you are getting.
>>>
>>> Should we not have some kind of opt in option, which then causes other
>>> incompatible events to be rejected?
>>
>> That makes sense. Intel has something similar: it clears
>> FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
>> rather than for consistency), and events with different LBR filters
>> can't be scheduled together.
>>
>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
>> it together with kernel branches would fail at event init, since the
>> handler's own branches would then be recorded. An event with the bit
>> would not be scheduled together with branch events without it, the same
>> way as differing LBR filters on Intel, and a group mixing the two
>> would be rejected at open. Without the bit nothing changes. Does that
>> sound right?
> 
> My take is this patch effectively reduces the rejected samples for user

Only for this specific use case though.

> only recording. When both user and kernel branches are recorded on the
> same CPU, this patch keeps FZP set as it is today. Would it be a
> reasonable trade-off to avoid adding a new ABI?
> 
> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
> that support it, potentially reducing the mismatch cases.
> 

It's hard to tell. I'm 50/50 whether it makes sense to make this change 
or add a new flag.

>>>>> With FZP clear, BRBE is no longer
>>>>> already paused when the interrupt handler calls brbe_disable(), but the
>>>>> ISB in the PMCR write that follows it still orders the pause before the
>>>>> records are read, so only the comment needs updating.
>>>>>
>>>>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>>>>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>>>>> bogus traces with the freeze, and none without it.
>>>>
>>>> A side topic, could llvm-profgen also check the callers if the leaf
>>>> doesn't match? This might help with kernel profiling, where FZP
>>>> stays set.
>>
>> I think walking the callers would recover the samples where the program
>> made calls after the overflow, but not the ones where it returned from
>> the function the branch stack ends in. Kunal can say more about the
>> llvm-profgen side.
> 
> Yeah, walking the callers can't recover a frame that has already been
> popped. Just curious if it is still recoverable for most cases.
> 
> Thanks,
> Leo

