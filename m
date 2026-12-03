Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312399;
	b=VT+ABU4ZlRJ2sCu/zeaxbn4a7wdB0egwB61bp6LOaU+/gfMp6ukkSWklvn5O/EGNxttN
	 4G1Tqf8q7YQ5lFEPDarWt9TufE06s2i8HuHIHwOIwSJflcyIYjX7h9TpO44evMFBHlWN7
	 xX8QnR9XUCNer5qnOCBwwGxphChY8pU/FPFxn8kKNOduJpx5PpdoHek1Kfsol0KikdAw1
	 4Q61u0mqgqu3+mkcV5E/o0KdM/czXyK/JkhN5Ed5Maqihvg/UsROGephM5PeahwUsHVoZ
	 Rwa4ygYbcaxGMq9YT+obM6hAzDNsOa8f2T8rdcqh0S4eMQT/K37R9cTtPC8sFjh9Y/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
	b=aRFiAsyRXULTnTFeNPuXpPRgBxPogv7TPJAvAPOcJ5NPcFZAiCB5ouV2gMdLGaVlzVbt
	 uQKwkZ/hW/qL5mlcbwyNxq5jf5UOlw8GC2MDi0yoW5YrKhjs4rImqcha7efFN0qJM6hmX
	 CHo2bpQhyKUhERavlqMWUayvmsJ8vvCjjodTH+ycZkPDLAcFDhWQWUR0UcsYAAg+U2Z9B
	 kYTclt/bVWkBsB3pan2j0i0xf36XmtgRwPkszCC/gaecclJxahtb0wW+ln9OvadFK+GTy
	 9sR201Qfu+0DJ6YA35liXPVx3wQZrrrPj4WkJbshQmA6WXMDqb1LygnIudYNYkUKJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VQll573m;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2B6606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED2B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VQll573m
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86298f9267fso1193a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796312397; x=1796917197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
        b=VQll573mwOMD9GEVPcgVwypCyyCUdjXh3jJnAGzzSy/aDFoiWFql+4hj9zrE8jx+NB
         Y78tV9t/zVphN+NKDmWOEvEMK9l3TME04qwge8uz8BlbMsf/4bd9PFuKlXKTn9vzaHGM
         tZuDF9ZJypFOQlVIHm8jbEzev8RH/CZbB7+sQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312397; x=1796917197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
        b=UoJ45v9L7Ntf4rkC4n4CMW4OpKtjh0VLfzje9iy1ereiJ/SXVPBVOosyR7AhqhGBIv
         ZKnnsbhw9S/rFTLQxM8wuygprBc/XzSPGbffgC0gPshtbE2nnw76ZxeLPzqaAjXeBCMt
         zZeESDHsij5QimX+cHYL765LZrxnC2IsAebyp2u6XppH8cAHyLfR8fxqwJg3x5241fWF
         jT77TTF/+B9nMkg7tGkqaGj7YjezvDioUpgbP06GURo6FhidG4QC0VToPBr7kjxpYzft
         3L+FEyfJWVrpUZ7aSdHnnu40UJVH8CeAPeGKUKFjNw2iOEkP0t9im9fAj9ySLRpN1/gO
         tLDQ==
X-Forwarded-Encrypted: i=1; AL+hErGs4+rwmWqnC/pCCadWy2HwmVOrf0LKuXT0yoMiFkKuW9ZGsEjknejZaYGVhISDLVHznI6afzz76l8Ibq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wGJu/q8cYV4AZjblaK8GL2Qu5fF1B/C4wdCDoAnG3zOOMpECz
	MtPBZDnpbMSIZB/J815fkF9MoIDuVrMnRBFQgZKCg0p6uQ9qnCMEsaSMYLvog81KTB0=
X-Gm-Gg: AZFdTZeXxlrJwQ+4P2u3M+Vl81Vbq76Z/LAf90wb9vPMOnvWTKKXiMRmudP5mmszuAn
	epVlaCFGpWTLkbJP8R1p1BVGzev7p5AWV+EBtvoEfZ1GdZfNNX/R/qOtuYXdhsg9z1MNBLGuUjR
	B9yuD98tXdGmC0CXXiufYbaV9tNVBBB3KBw1hdrUMDOHaLpVdBnzi7yPaUJ4KQCPinRu65qAQ7e
	ytSLmVssEjWQshSDNrriSphCJW3dsjzWRQ9iBsy2CJyfBL15ElPbyTx//lJkEIH8IAR4T7WjO77
	aHA6tTWjv3R3f8SkaOeNHFR++Kt5kNsvwQgYWO4+DGUZV/7Wk4JGCTclYBkkBkmqef7WWIiZm58
	s1PbWFALjyBOQX5A+nqmwDfsgCWXRCG7UjDb1Vl7vmQoox8xfUbjsb0qwZj5qNqlCKtQwJGQRkt
	Lcpss+2gs+CrYGF6QJOK3dF2BcBuGNnKXqkWURtb/lkWqyFj0YZLjaZwXKerEh+xDluVSa3l+bj
	H5D0dGh5QqXF17hYooHD+8td2QAqxmYYfzmcaAl7NN4pDDb8pY/XDAhlvJfJZfKp0O3EAQHhiOv
	DVl3bceDyKWq7NgPs6KGJL603Uw8Yc7Z6rqvQg==
X-Received: by 2002:a05:6830:84d3:10b0:863:161f:266b with SMTP id 46e09a7af769-863161f28fdmr27889526a34.6.1796312397015;
        Thu, 03 Dec 2026 07:39:57 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm35478507a34.8.2026.12.03.07.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:39:56 -0800 (PST)
Message-ID: <1b5ae9dc-41b2-4335-8062-3a87e0456ec5@linuxfoundation.org>
Date: Thu, 3 Dec 2026 08:39:55 -0700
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
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Shuah Khan <shuah@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2>
 <20261124091833.3c3d705d@gandalf.local.home>
 <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
 <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 18:41, Masami Hiramatsu (Google) wrote:
> On Wed, 2 Dec 2026 10:37:33 -0700, Shuah Khan <skhan@linuxfoundation.org> wrote:
>> On 11/24/26 07:18, Steven Rostedt wrote:
>>> On Tue, 24 Nov 2026 07:32:32 +0900
>>> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
>>>
>>>> From: Masami Hiramatsu <mhiramat@kernel.org>
>>>>
>>>> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
>>>> parameter and reserve_mem_find_by_name() are built unconditionally in
>>>> mm/memblock.c, and persistent ring buffer instances via trace_instance=
>>>> do not require a separate Kconfig option either.
>>>>
>>>> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
>>>> selftest config fragment and the boottime test README.
>>>>
>>>> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
>>>> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
>>>
>>> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
>>>
>> Masami, are you taking this through your tree or do you want me to
>> pick this up?
> 
> Hi Shuah,
> 
> Can you pick this to your tree?

Done. It is in kselftest next now.

thanks,
-- Shuah
