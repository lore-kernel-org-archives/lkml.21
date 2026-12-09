Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821080;
	b=vvgbr49epyY7AlAsjKsUGIeZLWSR+NyQAt2ZO6a735huEMPHAh23X54tpezfAJsr0j1T
	 4klqg1hK8Ruh025MsbOEcaagji6el2uVXRnVEFwNs85SOjsEMDCTED91zPQVRYBRqbjm3
	 H61xEIAMCPFJxnIpPygUCNpbBM51PD6dUpEkHQLdJN7FyaF3xgpgr5BFbSzpnkepBs+xR
	 ez6DiAbHKtFjwAqIlG+HUAj6VVo7Ys0fkColY5j4Gho9zBI1g74GxGL5AmvymcdUlnP/O
	 VaHUQvU/p9i8qYl3nvzto/e0k74YTo7GCgUDiDoF5BkjEdvrLuyggebnMhBIab4XS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
	b=oR/nxcvYS8iQrq5cb4c3HzuFgRl23SgyuhD+qPxq8y47CLb5419Zur42Yj9q+3Hcctnb
	 loG7FaJdtl0AnF2ZqhnxIvo+sW5rrEtN9BQg6npw9UveamSno8egFsmKt7OEZIMOha39K
	 1Ksipoz2DH+ueIMjoJa+ASjMgRamR0H7Oy2VDyseqAJQ7TRXZhGR//ezuWuyacsJ3zZl4
	 mJaLpjtiWhzE/e+lff7FpNxPUDidDWYmFjVJIaijk6XcSOv1Y75dyGKxaJYCMT/bKEBGJ
	 2t5nTLR6LivyOLTzXm6zo+LyZ8z9WCp58Rmg2+u0i614jF+xfhFwWIYhrmD/z7uyU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A50606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A50606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so766954f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796821079; x=1797425879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=gTsHSLLZ29hU/o43iNqLQRgXQa3icH0eQnFhSJOZPMxPjvfCBoccJJur3hjQBhFb/h
         NwEJqjj212JARy6bAHCAZvwDJwg60qWKzJf2Yf2XtSgng+iDyzMuRb3qeCd1Fr+YHS86
         U2ttHLkUMETAc344FnVwDsOsbkxEWdWNAe/UPlyBGd6xYcoJuixQJFvJ1UOi9JAJ83GX
         oosq7TCULOa65B7pDTBECynT2C5f1BmK3h9G9K5CSl3ad4npjr3fqSQub7aCatZ4NeB+
         7MLRYrrpgnpGQrKWYt+IAyEloxnL5YHs0KQe92xMZbgNYZAumb2fd5YV+gFXSUVfaUII
         PxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821079; x=1797425879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=EcKHhCGJ1UCt0dba+WNFtG6iZOmYLqsWwdfgxrZEM0Ec3bLCcnHsahPJcULRNFQzaD
         2/Te9opj7BKgB6sIcZyNA6EYuuJrgmetjc10ofNjD24oEjME2zjvFTXXmvio6TDdeeDj
         AKunH56KJrh2CTPqlpNp9Qg88WGSFNq3wa2rxal1NeXuAy3woq4WM6QPXsVE3iIvcQEk
         dCDXpCV6MQp6JvnARP12j2i+Y0+dSeaSDqMTFht6Q9c0qGLE/O1TtOmzKrNZZOQ3qzXh
         FqCDyOderuvrQY/7yKg/7Nbj0WeHMyHi8OANy5Rwya2YBYZbEcvw8FPBsgAuMzaiKYj4
         h7jQ==
X-Forwarded-Encrypted: i=1; AL+hErG1PVuJGCEVTTYPMeNgxQB9oLfYEVIjlRKPbiI6lVTDORpF4SJ7yLcRhVIsV5hK3nufgYGrKoQFN1dOqos=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+l/hnSxABKaZsVWoItyLoQrLVTpbGZfAroni4M17/r5K+8d0Z
	Adz0o3XwjXEAgaXGH31kHZ+hixaEYmSBYF0S6hscmEDwdtTgmkUkEdj/uAdt7naB+hg=
X-Gm-Gg: AZFdTZeD7m3jjoxPS5yW49gxmZLt60k03YYSpk/Anphqd+SvqOoNc1tlLemDxRg3g7W
	v96s3G3IiRYuukQxGjGDUuESgm94kAPPFssY8cI8Gov8fvqU/t3LgWx+UOQTCt/IjsJdAEfc8JS
	Ed6+3sf+vzMgk57c4C7O6JIfMjma6d9o6WT9kP3SmC1DCA7t6Y4XPTY6Zc4F5cxdYE0ArU2Mf4D
	u6sTOBHIz6yIxq0L60uTGyNCPhV3inYOEcdHXhNJR3LCTb/UWsQ7DMVW4iHNz9BGaaDJWBQu9MU
	Qps9m5r+GVB00tWEjvZxaVWuARfrcS2mVhnGnP3UFUPzCxVYbO7pNLltmFgWDqwGj55iyvjvfrn
	Iy+c8+iodC0zCTGtl+6ZR/rG1lufNwVv+dI/qzqnl0lRqKeDRXVJIqFbxHqYnyxSr8tJMbMKLfa
	iwlwICBfBZzZrxXLPuqZ6YtjVKjd6VPyPtkjqrtLod6mNHEaaVLs9UEr1x93KsViuwqUR7JWqef
	x4cKmmbQNmnGaWsEc7cT6m8qq4/mINwSJjBVTVVk5bVUj6AoaDBEKcHo8pOxhrxvakWMpojUFJk
	qRaXeERnVROafu+iHXIfTmo3f7uz3B8++e2YAd3kpifTle9VcVBp6Pmy+3fCmrUn
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bc0ed1114bmr51259495e9.13.1796821078893;
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm30572995e9.14.2026.12.09.04.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Message-ID: <4b57dfed-5e53-48ab-9416-879664d6fa37@suse.com>
Date: Wed, 9 Dec 2026 13:57:57 +0100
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
Subject: Re: [PATCH v3 3/3] module/kallsyms: enable indexed text lookup for
 livepatch modules
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-4-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-4-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> is_core_symbol() returns early for livepatch modules, preventing their
> core text symbols from entering the sorted index. Address lookup
> therefore falls back to a linear scan.
> 
> Allow eligible core text symbols to be indexed while preserving all
> livepatch symbols, so core text address lookups can use binary search.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  kernel/module/kallsyms.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 4e7a1c5a3b8b..8f8ac540ab5f 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -82,17 +82,18 @@ static unsigned int is_core_symbol(struct module *mod,
>  {
>  	const Elf_Shdr *sec;
>  	enum mod_mem_type type;
> +	bool is_lp = is_livepatch_module(mod);
>  
> -	if (symnum == 0 || is_livepatch_module(mod))
> +	if (symnum == 0)
>  		return 1;
>  
>  	if (src->st_shndx == SHN_UNDEF ||
>  	    src->st_shndx >= info->hdr->e_shnum ||
>  	    !src->st_name)
> -		return 0;
> +		return is_lp;
>  
>  	if (is_ignored_kernel_symbol(&info->strtab[src->st_name]))
> -		return 0;
> +		return is_lp;
>  
>  #ifdef CONFIG_KALLSYMS_ALL
>  	if (src->st_shndx == info->index.pcpu)
> @@ -106,7 +107,7 @@ static unsigned int is_core_symbol(struct module *mod,
>  	    || !(sec->sh_flags & SHF_EXECINSTR)
>  #endif
>  	    || mod_mem_type_is_init(type))
> -		return 0;
> +		return is_lp;
>  
>  	return 1 << (type == MOD_TEXT);
>  }

Looks ok to me. If is_core_symbol() is updated to return an enum as I'm
proposing on patch 2, the variable can be changed to something like:

	enum symbol_class lp_or_ignored =
		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;

-- 
Thanks,
Petr
