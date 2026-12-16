Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423231;
	b=xMC48cp8KwpPTRZbvtJAn3WvSoZlWpFkezw5YbeZgkndHIvantjS+aOQjgmhSOBMzwGN
	 jFufbWFpRR3AWtRdDfjvBBhGWBGccxYu9PtCThAcaEyLW9pTs7C7dltJuq1e9AFzO53p0
	 VOHuaEcuqEWhwS5YF7UeFzuL4SIXHFCTCNZTD23JL+xQ3/uIbVU+dnmQkR3X7FczATQ/q
	 zmZLSWNc+8TVrDNfHhw54z37gNjD0+qHn+ZCcxa/qkFWNRdp1sLrmrKxQ+gdosfv+WBNo
	 DSD389d6eZV6wyBDbS9odqgJqHzKeFiraKeW86uh+n/OYebv4a134MucUhUZSax948g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
	b=aWfp0RF5p0iy02WTIjiOl9AgFPAZbM54xuXjk9dXWTkjk6VIpXf7RPaJ/ZWh3AuFLfW1
	 8jCfoGxg9Krv1mY1stIwpUmzDOQAHEUjnJml7iYVWVJ/HJZe87E+aswPZvzIyhVMH9Lzm
	 oTqudihABqMeicq01x55F5mMOUC2I5P97/6oN+N2C0OgO+h+DkJovtdKTn556hbzi9b4U
	 ycK+DJoO3sQ41DvQzZnH6kpd2UGIdhedjvFjc2I3PTypdxetLmjC8ZtKvHZGNRH5tFyWt
	 JrdhQnJCgIkvLUygJcF77SFz32pdHBVx0aZkmTgIxI3A2Qnm/UgAaOUj2nHpVmuji1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD3A606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so1249421f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423230; x=1798028030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=LzxVU2+yr6Mke51BPaZ2WbbQArdSc9THV5SM1iQX4SI2AdZmtwMrqJf55AkUJV6Tt3
         ZY52USS0eg3SpOXAJ1vYwbFStSqYzV0mUSSQzcBbMjRVCPVIVzYPsOI0XkwjpjWUDOFY
         KAjRJWw+CeCY3qWFS9uWRyGJSyytRYF4276Nz1f0j6A5o0JK/KLo94VjbY45AcaMS0lO
         rxHRVbgsWQxgHcW/JlIncxDdJZGKKIJ8b2M/Z+CBwkUOhP05IVLapjsQAsh1O0pptSar
         F3frgVTBvBQQ2i5ea/oVtFflIfdnwJLTpldIzJsQJo20HyStkaLWB/sUoX+5rzeQ1mj3
         MCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423230; x=1798028030;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=AgtrxKykRLgN/3TF27j12i9meekuXQ6TjDrQZH3HVbCngZYCrF/PJvxZ7fSV6C4vjM
         3U/SYV8qF+aY++I7jNPOYvnVaGUPWmdVhGCiUVM2JfCFlRX0eTXnrxS/8vQQ935MiJxY
         t/gxKPh/OjEDqsM43TRqJGctkT7ZOOD1sJRV+NCsQg5HlZjyeoWvhaOWjnAnsEQ39gmj
         yQMepES9DaO0vHjIDpvXzigohm3Y/c6J0ErzbP09RvKYdhjQR+DMaPFVyKYkctDLPy+2
         HdEbB4+6zhXuGiY8/PNSH6FJpGk6YYfNmKfCp3mylm/BUyCCFq87J40HSdVlTdFYUhqa
         wbrw==
X-Forwarded-Encrypted: i=1; AL+hErHB+woBMsGd8lW4tRb0vIVnHUBSLSDOV2QEijJtUUiciLbmiaFic5euSfuhs+sCD6g+lpro4Pv41pLImpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRf9Xd1W0j+ZbnXa+RugnFh7XD1juQhdMoos1Vqv9952b5n7mI
	PUtY/nh2QftAM36BS/D6wGwh429VYrtBYrxVJdnc1tOJ6ZvzNbivYdlyvg17i35wErM=
X-Gm-Gg: AZFdTZdP0ufw9zVM1GxgXCOCGIA24qXJdue3JFvFqIbFEw0yLco58JSwmgBQN0QtfHe
	eEA0Xe0Ze1pk0nw5pSoInf+bhLRtM7BqliOWxuCXp1tkPSjnfeOZHVozH29s5kJuscK0fMrLYeS
	eImWFPk6tKJTycyM0AIzJ7n3UpoHznDxLea0zKnb+l8IB+ukxDjSHsqza0YUb265MOh9zfOsfC5
	HLrlbDWQYmU7EdZgGUQCFU3JJwHAI0uSyYRaRHamFvBkfekzEEm8aKc8MLl1aYV2HEJwAGDb4/7
	GpObA5bdYNVKbEc5JK6A2G+UCsMx9QKZkGYQaWsf7vF2QvlZvzZWcJHpvOGLhOhsjXQ3QkxnnRV
	BAIn5Vzs7cQsqomfRS1pmSG4wJgwaOk0PA4mhVLH1ykUiAKdYNbWqMBzPlkUwtDsCJuD5IxnjOp
	WTWLpbCHbbbZ7UjELKKlpRwsaXM4yLm8gtPY6cdI/eVRlp1MZz47q1zpbZQiiIlV7qfLUVD43fh
	FDtRJLGMfoRauODzdgVb9efV9vnGYVaUD7fU9YLT80NW96QwqyPkpDoGQfS++WHzJMSIGy49rIt
	qsldNITl4cDoxJ7+8EApmgczqr7zsK3Zo3gCOiPsMUAyiFUwhzTdbn/IliWCDfCGfmsMhyF1u8i
	JB1pi9zqhZcU=
X-Received: by 2002:a05:600c:6986:b0:4bd:8f32:ac08 with SMTP id 5b1f17b1804b1-4bd936a268dmr38686865e9.6.1797423229811;
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm134189925e9.13.2026.12.16.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Message-ID: <57a08488-c57d-4256-b9f3-9c6049261591@suse.com>
Date: Wed, 16 Dec 2026 13:13:48 +0100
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
Subject: Re: [PATCH v3 1/4] module: Remove BUG_ON() from
 strong_try_module_get()
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-2-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-2-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> symbol_get() causes a use-after-free if it races with a failed load of
> the symbol's module, and oopses if it races with an unload.
> 
> find_symbol() skips modules in MODULE_STATE_UNFORMED, but free_module()
> can set that state right afterwards. strong_try_module_get() then hits
> its BUG_ON().
> 
> If free_module() sets that state right after the BUG_ON() check,
> try_module_get() only fails if refcnt is 0. After a failed load, refcnt
> is still 1, so symbol_get() succeeds:
> 
>     symbol lookup                 module load
>     =============                 ===========
>                                   mod->init() fails
>                                   mod->state = MODULE_STATE_GOING
>     symbol_get()
>       find_symbol()
>       strong_try_module_get()
>                                   free_module()
>                                     mod->state = MODULE_STATE_UNFORMED
>         try_module_get()
>     use the symbol
>       /* use after free */
> 
> The fix used here is to accept only modules in MODULE_STATE_LIVE.
> 
> Fixes: 944a1fa01266 ("module: don't unlink the module until we've removed all exposure.")
> Signed-off-by: Chris Mason <mason@kernel.org>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

As a side note, I think find_symbol() could take a parameter indicating
whether it should consider only MODULE_STATE_LIVE modules or also
MODULE_STATE_COMING ones, which would allow checking earlier if a given
symbol is really available. It seems like only verify_exported_symbols()
needs to consider symbols in MODULE_STATE_COMING modules.

-- 
Cheers,
Petr
