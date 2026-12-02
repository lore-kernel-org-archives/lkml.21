Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233071;
	b=ASOHgePO71Ao6RVlGR2EGvq/09jcMdNKa3KElggRGercQ6EkyQOxMO4X/tkV2Zd5WA5a
	 qwxzwikr/f2bVA6bVP6XizOA+b1QiKtlVA3cZRlM3ZXeUq0ks4pSUtB63Hm0nnqjaH1pW
	 1vU4BZzC8/bj/wnNC8M6dr6ut68QRfsQNZGCfVf3Ct2ZoxLE/0DOggsIgs+RxflPj4rSt
	 cwgp3gylZf9lqpTqHwIQlhj9z387yfAAzdR9HV38XGePKJAShnlhVJo1I7gJgPZJnCE25
	 GCpjwue6MEIExBkuRapX7QYznszEVBN8v5BJ7/tEC714RfoUBGrFpklfLU0bzK4LuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
	b=Mb99O9PGD223F+XuYB+pLKoAAZYz/bP8ItWuRn1szl7bje1rMH0DRbU79BRi7FoAtP9k
	 oMvz6jd79xe5PeeEO+eWwH+SGnQxYDbNN/SL9jGRjVFk/Gg/SiFIq3yP/L5MXo3lOvF8D
	 rItcO17LSBZTgzznRNufk/GsQ7q7Kbsp7TzAY4fS8JIm3bzqiIqqWnfs9hsHIMLz3JmaF
	 HobuOb1bQKW2z13GD1mCLWgrx7nllr+Kn3Z1EkUmJKf+oVRY6bOGRw9L+itkguw0Sdnpf
	 mgQRt6aWlHWXiqEmPYeauIEM1/7mNlATKOmRcRyMFHuP5gfTEo2hdTgef+HtVI01leQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VwxSFcXR;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B74606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B74606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VwxSFcXR
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-84a248254f4so7713715a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796233069; x=1796837869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
        b=VwxSFcXRc7QiivAHeYTmkESO8e98AWG35c6iBUgwKCkxmbSFIrEnWacZOu1Y4B36hW
         eSv3om0RgVjzSP7mgIz6vTQB5QXy4qVOKhSROrGUYKTs9v5vrd8ogu2DB+Dwy9wMwWat
         Brj6+pTyqQjp6eBr5JNdeznSmSKZ3n7zdYD5M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233069; x=1796837869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
        b=rkSKblyDxotx1B9Az2wi9yTHaxRLrYc0KgkKvgzBsaPrF2YFtQTbXr/wLF7dNlZ86m
         xmo1a4JzvQ4nkcvfIH4PiDDPuNAw05sA5ya+QHgQXNDTe2S88kbOKp/SnK0UFqwOOhCh
         BASKvoxuj58ryiWWNJPEIgim97D0Jokzw2cXisIx6I3p/NihmpGWE7Gl+J3JemLb5LUc
         qWmjYbjO7Z2MSzi6wzZmE47jwYf7jaDSalciVpSSYzotpbniwGEWqL1rf+S1l8oIj0t0
         bVHlluFxKWwDOsmm+0PlSssbDiPQUSmUBEKPK4SNl31oW7eLg+6BCb6PWpnl59w7ahrF
         5gOw==
X-Forwarded-Encrypted: i=1; AL+hErFer+O8Oy/Sr7r61mJ7s4f8x2A6gD/mb3nWmZQPrrCRUyh6d5Z5i1+2gCAuzVZSxmQ+RnshD7ljDAcdZSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m054cSAOy6JTVlwOsb9MCM+73mXnJyEgozYXWWMk1R9tbXCf1
	FeEvxMuwGtjshfz2I/bvZEiSgxO+Okvvfjjvn5uKPOOq5yBVhwhYhtVyowrgw7bAZJwGup1usNs
	2EvxPvHs=
X-Gm-Gg: AZFdTZdcAGN/DtX7IeFJ93qS7f/K4PEFjfB3pQOFa1lBOEruF3heWVSiiSCgGZgseJa
	us+i+cccPI9GxsUPKmDqhBMI4H4ulriQuH3zdJ5gzxqAe57vknFAxknWti7Wh35vcrvwZzux+qs
	ug2byNuuvmPVxcD+Wi0/nfZdo9+FtYZcZrjNQnuxnDhnnx5mm+KNzcU6EO45WZHJP63dZJFvNEd
	YIWNvZJpIpNwqL7TAMqhanbg/G25PDBnzPAkh/zIH85ShSFLB9+Tfu7ZmszhqyELrc+j/G1pzTT
	/rWz80VlCw7onPCW2VXpi/F9yOzRGkVpI1dy22HgiaxA9dgcVXZ1ds3HYRZF04UlI4N/BrbZNYD
	eOhK3Or1IXpPwVlj7cFUBbiuNyRu90gxxEXQBWOZaWWxk+toBluE7ljc4yLinUtOhtRwUjl8H8f
	cUuzAlpYsp0UnmrakjuTo1+ySQ+x8R3dV6JinHBvciOTSYfFs9CoEZaZdyLGA1iOonODfmqiWn4
	gO2nmbTWo4z81oGpbZTDEclfQxa9o6PwTpCUJZOYIx/fdBBrrdYogFgiYU0qrt8nFjEiVgjZdBk
	hl1pmjrEwaGtuRBCgNkpOHUnLUvpCOezYS2tjic=
X-Received: by 2002:a05:6830:2309:b0:7f6:ec23:7956 with SMTP id 46e09a7af769-863152f7039mr44215653a34.2.1796233069627;
        Wed, 02 Dec 2026 09:37:49 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm28533173a34.23.2026.12.02.09.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:49 -0800 (PST)
Message-ID: <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
Date: Wed, 2 Dec 2026 10:37:33 -0700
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
Subject: Re: [PATCH] selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM
 from config
To: Steven Rostedt <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2>
 <20261124091833.3c3d705d@gandalf.local.home>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261124091833.3c3d705d@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 07:18, Steven Rostedt wrote:
> On Tue, 24 Nov 2026 07:32:32 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
>> From: Masami Hiramatsu <mhiramat@kernel.org>
>>
>> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
>> parameter and reserve_mem_find_by_name() are built unconditionally in
>> mm/memblock.c, and persistent ring buffer instances via trace_instance=
>> do not require a separate Kconfig option either.
>>
>> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
>> selftest config fragment and the boottime test README.
>>
>> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
>> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
> 
Masami, are you taking this through your tree or do you want me to
pick this up?

thanks,
-- Shuah
