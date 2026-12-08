Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746659;
	b=lepMiO1iAivxxzSU0gg6Q3cocH+UeO9TOkKlcZzGWDV7GSYr03w8T5QL14EXoh+6sORi
	 ZMmrTc4zR+o3E6bomKdyx7f5RCM8J2VaO6qae0dtsWKUF5o+UiOdPuKMEkCyyGlnx2Tos
	 SU5a1azR5BjULNTgqRDaPhSFWSQF4T3rrMWdOKzg6DaKExZoP+m3iwFjt7mrQzYxPhvPc
	 ag+O2I7z95uRcmNPCdUFuJEl/7a/180WOQyNAwe998g6erznHSTRxKqI1jinvi5q0+Hqt
	 pjUj7btiz7apHHlC6d2Co4vrDyfbXCB5vQgEDyq63jIHlzBO/v5WWJi9zcqclPc75Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
	b=ifxXfXo1mmkv53kipvBJ8xLzfWj8/Tke3y7dwLrA7y3dnJGRQwPJ4dqpeNiMh5th6JJN
	 DhbI+jJ9N9FC7PuAGW3xaS7G7LRC1RoDhFW69zYVVUZI02AV5XmknVOB0k4JQm7XcFIO0
	 AuhN3PgvWsFHogsyxs3KpWu1ZwzAHuYYw++AHl3uG+J2CeXjAUA/HhCp00xIBmvjaVBK9
	 /eTUAVb9ywWcXM9nEk9+/V5i+g5gnRJGQARtMOjytHd8FQ6fg0V7i73RVHeYoo+jPP/Pa
	 wWh7EAcNM4PqDNXWtuQRuQz5ElKyRtNSO9kkb9fM536FYykzZROUEW1sT3Bf1CvGMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2AD606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2AD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so46051605e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796746658; x=1797351458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=DhFqqSOA33d4FBaJaP7B406ey91KDnusERRvHapfO10o8/8K/os65/ddfj0ETVjhu2
         e4Pv70lPJeSWcyEU7rlcgrc6BKmPXeEMNThcr2W5s8S/rRhTE3DiHRresFi4oP3J3O14
         DAyOinfPRNM58Mlsg+gC6giwHeJ13Trn0ewxsxhyZbmHTCJHaKDA7zR4rT0khCA2Op6i
         /5wV56RWy+o8jtxGIBKt1mS435S2OauxdmuHgJXwzvAbp0FtlQ6dM0L+tHVo0xjGvhBJ
         P5IL0kk4RJgR1gFct8fNP2Ln9W5u00KGtV6noI4Wl4/bx0rt+D0EFKH3NCFq1Z4JMEiV
         BWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746658; x=1797351458;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=HYL849CCzR+JfIHF+9DiloDLncwBPhR+hGIyDmMu+WHVAq/p2wymTW4F6oJlMyFTCx
         nLE0hA5MLpWxocuw95khgO2irZ/2mgNl+O+Oic+bIydepNjCDK2E7scTeoz6PrGBWmoK
         n8Ss30vhdgEMHYB9S277TPh6z+VWHlXWE9fdlSWniOIK6rph8O5Xo+QzFaz/WramdAnj
         FCJlXJKMmRdmYbIzQdgNCQSGBn9Ak2RT0Q4w96yTNaSm41ACllNKEVxzOdNDmmKvj+oq
         c9wMjO98sbOjYWC6TUHMkqvDa8Bm8TGXNR2fjKNhBv5S8F2kse68G84NDGxtQZz6ihAg
         Okag==
X-Forwarded-Encrypted: i=1; AL+hErHp5YqIHDtLqcfwg7Wk7FoEoHVWnsdcQIOU9E3/wY4dIriMIZbwXeM8ajxtbHzBXOycMxikZgsQESPp4sc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hlx16HjK2EN51ndXHIptjfNcOB/TW8ceXRlcy+9Abaenc9iWG
	D53lX3x3PZDdh9wm6J9nYlJgSjqZgXD69esAiabH5TcDK6oRpNLaplCNYToVKdLqUig=
X-Gm-Gg: AZFdTZcI6kHLZJRnFbgrTrWqvOnA+8oLuEtNpkk6LpYH7tvAZnChinwdHnyjEwQflrg
	CZ3cLejq8Qk2fXBfOJ1+8DJoYvce9bTsaHoFMWVZJAj/sHUOvOmpBdxTrPCed5cFT1NzNFRsxlY
	kIRufO4/wDNQJDA5MbPCs8yhV5WzBNnOWtsJJhUjWzqEEcyUE0OvtJqXRc9j0LxhWo542QzoTF/
	WJvUiZcKwvSOcQ5/zABCQtppg7WDvT0gTqpmL0NeqdgV+nc+YrrNPX1roMmiLP4GgCOIk+WUtOB
	5qt3qd4OoS+bIB6P0DUdRRzUO62Ey/cCieFQW9E3E/bBE+MDIPS0e68i28Jut055Clm3YHjXwwI
	I3x1N+J9WajUbO4v1rEcAnZbK6rl7Hn3xgB+ar2/4+7+GElmAZus8PpN/za9tI88w4WId25TahB
	DNhdiyv4ecmMHcHHhC13pdVKo5dZTRCQtE0DW02opwhCaHMR36oa0RgLfGsdgr8sfnvSPchQEfo
	nsv/lDlVZVE3reqEUOz6lICX9UhawqqXRe/8n+o4E6AhNZvB0bBsvdPUBCDuOQ8mZzXOohnCbao
	C0+TrdWh7589sXXxPAoha95UvGtZ2nRfH3M2eQpiaj6bvvhzFO5KJS+ynVc4PM0m
X-Received: by 2002:a05:600c:3b29:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bbeb895630mr302313435e9.14.1796746657693;
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a54sm19326f8f.11.2026.12.08.08.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Message-ID: <229d361a-9c67-4f8b-a07f-e59267532554@suse.com>
Date: Tue, 8 Dec 2026 17:17:36 +0100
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
Subject: Re: [PATCH v3 1/3] module/kallsyms: include empty names in
 is_ignored_kernel_symbol()
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-2-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-2-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> Both modpost and find_kallsyms_symbol() reject empty symbol names.
> Handle them in the shared helper to avoid duplicating this check.
> 
> This also lets is_core_symbol() reject empty names referenced by a
> nonzero st_name. The reserved ELF null symbol at index 0 is preserved
> before calling the helper.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  include/linux/module_symbol.h | 6 ++++--
>  kernel/module/kallsyms.c      | 7 +------
>  scripts/mod/modpost.h         | 2 +-
>  3 files changed, 6 insertions(+), 9 deletions(-)
> 
> diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
> index 698d3db2b37e..b93ef616a3f1 100644
> --- a/include/linux/module_symbol.h
> +++ b/include/linux/module_symbol.h
> @@ -8,11 +8,13 @@ enum ksym_flags {
>  };
>  
>  /*
> - * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbols are
> - * not useful for the kernel, for example, they should not appear in kallsyms.
> + * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
> + * These symbols are not useful for the kernel and should not appear in kallsyms.
>   */
>  static inline bool is_ignored_kernel_symbol(const char *str)
>  {
> +	if (!str[0])
> +		return true;
>  	if (str[0] == '.' && str[1] == 'L')
>  		return true;
>  	if (str[0] == 'L' && str[1] == '0')
> [...]
> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..eb01108702be 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -196,7 +196,7 @@ static inline bool is_valid_name(struct elf_info *elf, Elf_Sym *sym)
>  {
>  	const char *name = elf->strtab + sym->st_name;
>  
> -	if (!name || !strlen(name))
> +	if (!name)
>  		return false;
>  	return !is_ignored_kernel_symbol(name);
>  }

The NULL check could be moved into is_ignored_kernel_symbol() as well,
but either way, this looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
