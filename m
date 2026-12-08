Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744758;
	b=RMQzw//utMVkXH6asNoUL0BG8e/dcvmI32vBnnc8MR5CWPfBhaPZ4h+jarCRyVDc2o9q
	 x1szukU9zlHg4o2OvtxyHXWflZcQdxXT5l7cQGGGxAUvr2BcYDmVAnYp9XdtcTaY/o6TQ
	 I1tG/seimtOycDLwdcrZLMDnVTg9re5EdFzQg1aXLZGWvSwkrAiS8mxFy8Nqgqopodcnv
	 /LAZcHMSA7iCppBJRwDyA4W3cm9/ABqrhwYiUgpHe5Z3SypJVRQw/5dX0W0r/dqM4y/+R
	 9/ra5rdnCKFCRR4KcXLephOzD8zkXKX0cwUJHI+sy90gic+eig9IxVuSCCpvVGGVW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
	b=wv8s1InV7SeQ5JQ2ElOrF2lvRfGLwtVlYT29SQa7IBFlL8A/qWLuiiXm035PmMsCyp22
	 n+Fn+rBgi1muVlAoYgh8oWlXb9i1qvWParbPYf9MfLjxd+rUQNR/Nj0D05VkLd7aVnll4
	 O3XXgKKhWNWmNZvzOu3Dw3P4SNadszkQk9YIg/97noB/Xv/CVVCNFghHZSu9hC+o6oX1D
	 oKSAZa9fhrEM9xV6S1Sgk5EdtTiIdQylKPcinRdcwisx0qIRM2xQUff1kViNApqGYSHg2
	 FJhe9c4cORV1LLxZEMbgQBT4R0e+BJ9DYwYul0JAsUlkkQ3+wtXUxwEOHsZAhXlbafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MSn33OeO;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C794606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C794606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MSn33OeO
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so36143915e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796744756; x=1797349556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
        b=MSn33OeOoJUYGlRa6dmHM0fH2GvPKX7O+sqQbH8isP+Qp82WcMXtybCYNw3riMgizf
         /9Oi4qN/7wA6QZUVnhKa7y4O337m0YFmggihUMb1Lj/S/b8661/9YxpIMKpWnEdXC3tr
         s1EraKIuJos4L9ibc5YXLYl61rfJFBLOIOrhohYy3s/MwtnwCscv2OSwAneqS85T5n+t
         vQkKxsl+fFV2MxFNOpUA3Y1F88d4deaKKhiFB6zedtEHH5K3cR/EJfRKzyHpHdAgVWCs
         Wti//UHYg02E+K2CrEMMrKkZC7Jaw6gOFrHCLl2KpQfISAAt8PLAwtQLe/Amo7lDq7Sw
         dDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744756; x=1797349556;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
        b=DSaMi1KtPxZDweemZGD3qLt7wCyR8ziQhqZwQpGuz2KUsbPp99cp02HlhJ++g+eqGK
         C1TtUy224pTPWdQG95lARRKbkq+ZvhJrCbft0V+W3R5MUfW4y6UVvhhMHqUeaWHyNdnt
         heBi21gmE+69NAv6CY8k7uf0th6/u+Lz2Ta5g6k6oUSfJWk0yLSY6JZuQI0IcVCzogXY
         9BTGRCen12Xm2F/cbP+lYmLZkVIzcg+Q5aL+CQC8yLhR4kyzX5ZdRlquiuwer+2fNK9w
         sguu2ebycxvHODBcfbdPdI/b3CsUHryxtpeOLCeyq1qByoZGsokBeBFjIfT3ALOLlwGQ
         s83A==
X-Forwarded-Encrypted: i=1; AL+hErEa+o6VKQQOxcKx3aEIfeCS63J8FeZgWBfmEm5QnzHdImZO4Wvvt7ERNq6SC/8yVre0ggspSy7G7g7T1po=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iJyY4IHVi9C9kzfRfZlzKjMtSUKkykALuhca4SmjsVNmnQs4E
	DQw4KP/lk+FooRW6Iw/q4+GLFjrVHkgiohjXVAIOVeSjICCmbNa4fAQiJ+vZciAYSL8=
X-Gm-Gg: AZFdTZdcpWYmZ/UtEhKGcsAc+R0VqSa9zaU9bYkwparsUWwKQ0gtDCCuYehhC+ZXNUN
	og2/ECHeoq9yUvtc2G+3i8qGKz6zl0MC+22HtbJTf9r1+xJOKBSrDq+iTHKhNQ/jgwcpXAQgFwe
	QEfm6EA3xkmcuc9rXJR1scEk8YNXJ6z9sV3fMip8wdqqmdlLeO+YYjv+HuuFFhvytTURdjdNYzI
	zUkktNFeAF7E5kcLKK8jHO9FxbgHVCJHrMbsK9+7/vZAL546ahqCxifkISK7apf3JXzeJPqE1eU
	XILlSfywje2CrISVEwr/9b4h2M05b6MUVi6G4b+uV6+p4u/PyI+Rh772j5Y1wAEic67jRTjY/55
	aIzSxyGz/xiTaa+Y018GefZA2SyQs+87mJSCVll01Vp70He2u1AvbnN84K+D2iL29JGBdcaU2/l
	G9IcsVXzSUZeUaVIjpfpK/8t0yaVuXZ0+iy2XP7DU++FjoHOiN30wYjx+luBza08nbkvL02JFtr
	5OIqEVdCuvsLGx1I8TKm8uKgxIhwlCqU3T3wVmm0SAnH39oBbWgMHXlm23WGVwfFVaHwSCPblkT
	j3U15baiUr7M4Dcc5Rr6EzQhWnZlh2Qg0oQcScPNs9/iEnvZCAAnnMdF/6Sk+7eY
X-Received: by 2002:a05:600c:8b67:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bbeb8dc36emr256779345e9.16.1796744756504;
        Tue, 08 Dec 2026 07:45:56 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm52170875e9.0.2026.12.08.07.45.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 07:45:54 -0800 (PST)
Message-ID: <48dcc9e2-74a7-46a8-8701-6233d251c0ea@suse.com>
Date: Tue, 8 Dec 2026 16:45:54 +0100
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
Subject: Re: [PATCH v2 2/2] ftrace: Drop weak function locations of modules
 when loading them
To: deduce@gmail.com
Cc: Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, David Laight
 <david.laight.linux@gmail.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261004-ftrace-mod-bsearch-v2-0-c1de73e72e73@gmail.com>
 <20261004-ftrace-mod-bsearch-v2-2-c1de73e72e73@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261004-ftrace-mod-bsearch-v2-2-c1de73e72e73@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/4/26 9:51 PM, Lawrence Lin via B4 Relay wrote:
> From: Lawrence Lin <deduce@gmail.com>
> 
> Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> adding weak function"), ftrace_module_enable() calls test_for_valid_rec()
> for every ftrace record of a module being loaded. For a module address,
> kallsyms_lookup() scans the whole symbol table of the module, so loading a
> module costs O(records * symbols), all of it under ftrace_lock. amdgpu.ko
> has 16821 records and about 67000 symbols, and commit 4099b98203d6
> ("ftrace: Fix softlockup in ftrace_module_enable") already had to add a
> cond_resched() to this loop because of it.
> 
> Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> mcount_loc table") fixed vmlinux at build time, noting that the real
> solution is to not add a weak function into the ftrace table in the first
> place. Modules are not covered by it, and still have such locations: a
> weak function in virt/kvm that arch/x86 overrides inside the same kvm.ko
> keeps its mcount location but has no symbol. In an x86_64 distribution
> build of v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has
> any.
> 
> Do the same for modules when they are loaded. In ftrace_process_locs(),
> after the locations are sorted, find for each symbol of the module, by
> binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> and zero the locations no symbol marked. ftrace_process_locs() already
> skips zeroed locations, so no record is created for them, and
> ftrace_module_enable() no longer has to test every record. This costs one
> bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> time.

Ideally, I think that build-time logic similar to that implemented in
ef378c3b8233 should be applied to modules as well. In modules,
__mcount_loc entries for unused weak functions could similarly be reset
by setting them to 0 and canceling the corresponding relocations by
changing them to R_NONE. This approach would have the advantage of
performing the processing only once at build time and using the same
logic for vmlinux and modules. Unfortunately, it looks like this would
require some non-trivial reshuffling of the tools that post-process
vmlinux and modules, namely sorttable.c and tracepoint-update.c, and I'm
not sure how well it would turn out.

-- 
Cheers,
Petr
