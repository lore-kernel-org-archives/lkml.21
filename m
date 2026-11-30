Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035291;
	b=Xi4unvMcaPU2IKYdtl/7/njdmAWpGRRT8LY0jrgqA+bz4nkRT/izA3/K6Pb0ccF3X2+U
	 R3fpGELOmSJUTO7gliGOAFgX/7KhF1z97uWtiFeKKUhk+0ZybO+nKqVPw71W/U5PBEfwl
	 7lkm0v6Iy+ICfkXC0Uj4buuqaUIS2wblgEBSqV7/MdqNENNJLF2BaM/woHZETudmhtmBU
	 v+lWkAj/QxI+Wp+p6dYXTsOS/d+iIfOkL9OxW16BzfRBt5KtLZJDKkM8zjl0YI0/yr3HZ
	 ps5B+ajhCbdOjV4FVe5aVrEqjCOCeimUsz4L6+ij56d/nLmFLdAXJji5LX3wV1Zmciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
	b=SYknYv7i/5QsNbf5dJQNthOmhy17RtJuCh/FXyjxNi9e4N/DDJY6AFTr5wDZjDDsrlxp
	 RpGs1IwhtZqBGk5aBZ/F7ncNLaBfO6UR/3wfvqR2XlJIT2CkZsTyE5wpicHY42avDeVbz
	 lWctlX2fjfXnVq7Q8E8qtCN9fTWbaXmhSplyvs8/gPuKdy+J/0lNNie2Mx1vE4WVAoN59
	 7xQzqJqcHBT/6+FCP971x9s9NVj50b4rkrBtPCf5UUrWYTKZnJO1LZjAzuuHpT7sKj1Tk
	 FVpnHFrIAWQ8rUF6qE5rB9TWxjZQ6lEtdnTyHFTibWpdifOv2+QZjcCFB/DkLWZlp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="IwZ9cT/I";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B82606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B82606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IwZ9cT/I
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso130421f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796035289; x=1796640089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
        b=IwZ9cT/ImuNb8wOY3OVAgSSX5yS4oDye9Rx2cWfaipsFBKZO3774DkzDSSFZ2RSsyy
         1G6a4+gpmToz6BZ3F6mYdsrEDdNh9/nJcUzbbKY1xbvRA+/ClwRaBgrl6u1mrcVoOypP
         RfWwEmv3knvIeXN9k89uUUJubtULeF9uEggnDZKOZKULMtofgaO0oc1PGg9EYVWmvBkN
         YzWqXFC+senSTzFLGZIVLfGfQRSLsWZ5TKMTyzGF2YfrlnBYeyYynYlgaSh+xnDbTNpZ
         gLDOh9plMLanLy6v4RSASh2pF63BPi92YsO/yeygvHJO4VCm95+J4/68XfH/aD9KHlcy
         AKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035289; x=1796640089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
        b=VWaj+s8BUjVeaJRD27eDNdvJeqMF7rouGXhbdf7hyXym4kuAfhebYAGLZut+YZUOY4
         F+jebCU8JDE1xzAeS8eXUhrT23LZcOOo7bv1ixRxdyJV8RBILfnvNZZ2MaMdZ9WpAa4M
         9pFXuELA4GnshhtgRXNX7z2TZ8F6x4orWmr7+wahei8kYaKuCgjyEaqTV4QYXj+uiR0+
         xT99CZwI8uSrZ3A0gamenMIvTKh+NVSG+y7xFZS818d5n1gZ7O5exw/q64Da+fZPD2ef
         eUwCcVL//Gk940S99ieG5MJ0uErhXaoG6XG72+28a/K9NqZd1vS6X5aUn624LO9skgaf
         22kQ==
X-Forwarded-Encrypted: i=1; AL+hErFAMs4e/zbjpEJiutURYeSGMYCoXA+DUyd1d3sJRFqESj1xarvSLKOVdCgeVJauAVvqEFeGZQd7HR+i3m4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IKHublM/nPEIPabfdnueueRwKgcndyF1KBCZMBVQeCAG9gpE6
	6XN7RXvj2uIODmj0LjE+WMEe0DetufAVuDAy3vi7Gb131PhwtCjBCZQRVXRg1UfmqbI=
X-Gm-Gg: AZFdTZfHifmPO0LgSFT9z6Mu0AhwWhyeQ4d7EELk/tNJrxkwczAfMNiWwXbn1LXA23N
	s1ymiJukHRU77eU3TVTmyhREFZxv2eUL4kOLdV1DuN8RKlybNbryeBdhfjDBDVYnc3FaymnE8YM
	IHhDvKeKjWPu1j/Z/Pqohq9XtBcg9xxx+aYR8qTgH8hLs9JNzN2gKQ5UIZRZACQbwj/p/I8GBGI
	C5agIBicNfmUqrlLer2ge+mH4xWqHEOnHOhXGgWi7Dnm+Qg+X2ROGJMtP9ln5shcW8YosuT67V2
	tG6KGSbY8zahEKcSkHPFMr4wBr18wro6RZ7YJW4ulYctuERJ06mZUk2Ar07Gx+o1T1V8vDmiN3D
	Js3mijgeAdVuPWoa6IP7nLmzur3tTU9uVqPjD8X12YTBjKPSIK48aZltwcRqfEcR5xTBgZCeauN
	vAD1VQFOidkxGnqgdChCaEHnMIZXhSeDyAGQNDSamvzHvJ++hMbjkQpka0ixXborywdNbarl/xS
	ZAyC/y0GKfleo1+ftyuSYVjJ3qaCYABjZeLlR7D5TGV5rp7PKOrAqx8s8/u5otea7a/tK5Uk5Wz
	SfdyUGZf6OngpgwT14WJjQqpXjdEJJgV7GGdxJHFWbFsZDBM6aG7/JSvTRbFqqmH66mf2WiZj9m
	20cgZ3794YuY=
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4abaa9773b6mr65764929f8f.7.1796035288684;
        Mon, 30 Nov 2026 02:41:28 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b3415763f7sm36427625f8f.9.2026.11.30.02.41.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:41:28 -0800 (PST)
Message-ID: <5893bd60-a943-4360-83ae-2281fe9c21f4@suse.com>
Date: Mon, 30 Nov 2026 11:41:27 +0100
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
Subject: Re: [PATCH] module/decompress: fix kunmap_local() address in gzip
 path
To: markus.rankl@mesutronic.de
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 7:26 PM, Markus Rankl via B4 Relay wrote:
> From: Markus Rankl <markus.rankl@mesutronic.de>
> 
> zlib_inflate() advances s.next_out past the bytes it has written, and
> module_gzip_decompress() then passes that pointer to kunmap_local().
> kunmap_local() rounds the address down to its page, so this works while
> the page is only partly filled. All pages of a module except the last
> one are filled completely, though, and s.next_out then points to the
> start of the following page.
> 
> For a highmem page that address is the neighbouring kmap_local fixmap
> slot. kunmap_local_indexed() warns about the mismatch, clears the wrong
> PTE and leaves the page mapped, and a later kmap_local_page() on that
> slot hits the BUG_ON() in __kmap_local_pfn_prot(). Lowmem pages are not
> affected because kunmap_local() does nothing for them.
> 
> Seen on a 32-bit ARM board (AM437x, 1 GiB RAM, CONFIG_HIGHMEM) loading
> gzip-compressed modules with CONFIG_MODULE_DECOMPRESS:
> 
>   WARNING: CPU: 0 PID: 224 at mm/highmem.c:623 kunmap_local_indexed+0x17c/0x184
>   Call trace:
>    kunmap_local_indexed from module_decompress+0x1ac/0x2d0
>    module_decompress from init_module_from_file+0xc8/0xe4
>    init_module_from_file from sys_finit_module+0x13c/0x304
>    sys_finit_module from ret_fast_syscall+0x0/0x54
>   ...
>   kernel BUG at mm/highmem.c:565!
>   PC is at __kmap_local_pfn_prot+0x164/0x168
> 
> Unmap the address returned by kmap_local_page(), as the xz and zstd
> paths do.
> 
> Fixes: 554694ba120b ("module: Replace kmap() with kmap_local_page()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Markus Rankl <markus.rankl@mesutronic.de>

Looks ok to me. I've queued the patch on modules-next.

-- 
Thanks,
Petr
