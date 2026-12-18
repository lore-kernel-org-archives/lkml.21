Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570924;
	b=HLRiPyOr9pNygRRfYjwQQaSeehUkR2mpCNkvhs3c4i9vTvOBqIpE1RaTGUdqwJNtoX9N
	 pjYJ50l575VycY/sZEzQfa/tmHf5BC2F9BKPtAfIz7pA5BJCUrXugCfqKtr4Ntk2kxlCj
	 2e6ipY6DBzKYAg/TsCu/iK1BgwjaGhC+ZRPnycf9aztY37X+nn9Ftylrc1oYE1HcDH9ns
	 0dKlRD1RUPDbiAk4qw294gx7CaGnzrPQtRe53XFf6FufiBG9hQFxBtSIaiv13GfarssHT
	 j/Qja6u8w5CflzYFoB5sdZEJ+q6jj7r/G+EywMgGIRUTuWFTxzH4QAvFOQBIIX1Hpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
	b=2T6CI+ygwgXXzf2yJloVR5bHaXNekzfoOufi01wXIMNnHtbdwkKrH5M1bex5zVOvrS9m
	 0WtNBMNgkCpjcNzSYIvYnoepda1aAUtlVfPIDgt7RGBqLXMd9so/U1vz2q6zJh5b547jB
	 cDLIb1tfa3mVrngNbwLlgtgZ7S9VGn75Fz6IGO5qZMvfqRxOrjRXmCLcq5Q7L60tk+S6+
	 tbksVehlFL0duFkYYBtRxsVtN9GJLVp/XcF3AztmM5PG/HovmW85YKSGznii5A4yokNHi
	 sIOvAqGpwhgOaGONdZN9hT13MSdxIJs4lWzAYqFnMNrUNS2SbbgAJoi9Hh/QFaHng8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=T8O1ZBX5;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67735606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67735606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=T8O1ZBX5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso14520755e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797570922; x=1798175722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
        b=T8O1ZBX5TNOpNzUtXLfFjRjKFRwoAK3WlZ/gAsPuomLukCl0Euy4GwCKv6T6xvM+AL
         a7CXwPEA3mstntUeDyw9Eq6vbE+HssbHldIJVLB0yJgn3AT+tlhTQGVm09PLt5Zgy2Aa
         6qw7+ZnNmJ+CsyFgXDMzQ0YGiRCfYwfscQmKN+niNbjqAlbo4HvRDpvkUYi4kGVEoRDJ
         hiZAeEOVjCUi42NRb7mPSHM4qL3qZJmfqE+0c3tWlEOlrogQ+S6A4wG8tV0Z4lq1itJ9
         WfJ/QHf3FZrGuHSgxIILwgJG0Z0aBBvcKHJghoz6/HVrbGm7yMwycXEHBDDC/ygi14y7
         AfEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570922; x=1798175722;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
        b=rSc6lydJNNoktskx46twsUdQlw7D1r7QZ+mup+AVQAccQnFm7GUXFkc+SWlGleqzqG
         fQAVZOIcg/y1amVTsD2MhZgAHz02/hRK1bQx0w6r5ItDHMJVFgJ3ZBU+rLimlqbOwk+u
         o2DqQ3wsiHKyEUuyyojVQm6QQ29M5oXkhYugxUvb48RLrL0vfP2E7CHxFHjN/7MwCNw0
         EQ6fYTaKGEljI5R2Dz5VbymT1ei2uKE7FCxa3mFP+7hormdedsmxS4OkOq0O1g2dXn0d
         g/EV3YWbIUoHHq0rpnPfkVOrLMbHEVKIeBMC1uAdzRBxKWnkYiAE5EV6eZ+89G5ZSMIL
         clbQ==
X-Forwarded-Encrypted: i=1; AL+hErF5EeLnXNGYmWZkXpoObgA7nmMh2+FinrpOKoVBMlbbmQTPOu9vTExUBJ2PaiPuIew7bBtWGdvX/YVkO98=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmPrGuFrsN8SJLtLTIEGyPwLqqpI0qJm0B63Bs0nBQnWipEjhj
	eGuNP1yMhf4JR3gctYycACJ684/dJrEY6WzQIDN7o2NsaBrOkcTmqQJ0LODwXfuhs0c=
X-Gm-Gg: AZFdTZe4X7YZYLEas416/OHZ3bi1NowuAkfarlkDuTlciAqYtfJQ2wbqJNlawF8RGWj
	88SsQ//QgCAhF2kfoCCK5wO7idHsoQRlf/RJiP5CXN+TXLnyewU7yrQXIe2kZ4unftCOfk0VCHi
	gLPxPGF1EF/0zwy5SGowV7DCDW+c5clM9TtMS+qEfX37lmUyvoJ2IayvGtN1e1LbLW6ezBIAw8e
	NVJanGgvtFXpflgYYBnFsrdyptfUycIzqrd9Wcsoccjn7LK4s9JWmablg35lw5HCyQm2AOri5SQ
	8cYpIAQZ56dL2vDmfx3kBIvjqqs9p+JNMB3i8720U8XhAQV2XVjCG2ZMWRulT/frrv9gRbVNmNm
	vfFqxPWc2+IwK4gSZGQFYH7xorIplScQLg1VVqEPxyP/odGEuKWMwyQRCRx/lVVpYtrOm+m2UaW
	dISBPOcpsvAdpxCu3+3ujrScT3ItlOk0cCWVshu85/XWIJUX+2e4Fq3GGveeQaLrcZZnoA5OUTO
	/ym62EPHfMD8HpqVaiBhlsUYUhZudWbQS/XqrxXgVZ5r6mI+hsFGrbUJrtfRpoTavQUyaorvBKo
	tF4n7VP1RcVOTvSQy2zAvx6bwGDwaHm1vBJmwOP19C//hr7lOiILIG+DihnHXlvQSnyW+Fp0eXI
	Szax728ITzQnfj123NFK9ZzdEV7LT8x5TBmRvXnuSZuJgXrI+lhrCWqCkr6MSsfirk0W2r/TF1o
	ERXGyjGyU=
X-Received: by 2002:a05:600c:3494:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bda5f72c23mr10349685e9.32.1797570921751;
        Thu, 17 Dec 2026 21:15:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm786714a91.4.2026.12.17.21.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:15:20 -0800 (PST)
Message-ID: <35871b3e-a968-4c78-b187-2595b0c23a2a@clyso.com>
Date: Fri, 18 Dec 2026 06:15:12 +0100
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
Subject: Re: [PATCH v2] libceph: Avoid unsequenced accesses to jiffies in
 dump_linger_request()
To: Nathan Chancellor <nathan@kernel.org>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
References: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Nathan,

On 12/17/26 6:45 PM, Nathan Chancellor wrote:
> After a recent improvement in clang to warn on unsequenced accesses to
> volatile variables [1], an instance appear in dump_linger_request(),
> which can break the build with CONFIG_WERROR=y / W=e:
> 
>    net/ceph/debugfs.c:269:42: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>      267 |                    req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
>          |                                           ~~~~~~~
>      268 |                    lreq->is_watch && lreq->committed && !lreq->last_error ?
>      269 |                         jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
>          |                                          ^
> 
> Per C11 5.1.2.3.p2, accessing a volatile object is a side effect. Per
> C11 6.5.p2, unsequenced side effects on the same scalar object are
> undefined behavior. Per C11 6.5.2.2.p10/p12, the evaluation of arguments
> in a function call are only indeterminately sequenced with regards to
> the function call, not each other.
> 
> Add a local variable to hold the value of jiffies before the function
> call so that there are no unsequenced side effects, clearing up the
> warning.
> 
> Fixes: a407f9961902 ("libceph: include current latency in debugfs osdc dump")
> Closes: https://github.com/ClangBuiltLinux/linux/issues/2200
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
> Reviewed-by: Alex Markuze <amarkuze@redhat.com>
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> ---
> Changes in v2:
> - Update C standard references to be more accurate
> - Slightly reword commit message based on my improved understanding of
>    the standard
> - Pick up Alex's reviewed by, as there are no code changes
> - Link to v1: https://patch.msgid.link/20261115-ceph-wunsequenced-v1-1-6910c560ba9b@kernel.org
LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
