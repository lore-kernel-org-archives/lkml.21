Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433962;
	b=j2XXBF03ZU11yWVoqk8L1aAf7HXUxIsBWuf4Yc3BiX976vizrKryeMp+JY4nit71Z7pd
	 VWj++NhVCdCoxwn9D2UJFSmK49XKT13+JBcyxUTT8+nNS0k5ZVMPKQEFUikemdjI6ekp+
	 1zpAoEkWWAUcXdcnCQFsr7WQH2vexYyxMY2U5bhtuSCInANMQZm2aajpBbPPCbdelprgZ
	 sXDtcMhq5oNxareremujU/W0gr8l37O7xhk00rRfz45FZGUesIvJa0ap29yrbPyA78i6R
	 TV4BUrJ+MVgshxOnPbwyo53pXHDB2mhAuv1zseqgqkE7ujFHg8kFRug3A3UoHXrkFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EwWCkM165Xw0YYCA7/Cn6hGGl2piOBKIf2d9+U/Umjs=;
	b=v3v1f5J3N3PBoTBU9zxxbz1EZsP/8+enTQVpW0c2frN/NwVcF5ZzL2y+GSAHeKaZjKaI
	 FOKvCney6kxWbYWhiE422bEcvMwszutqIiuR06z3GfvwJx4cF37ZxQR4tYVuerPORYlQM
	 n22uerOOId50NhiQ2UREOVmeoypZcsB7rbIvNEDGS5EKlYYIgzvRSwbd5a24+399f2ywn
	 ugLqdrSaafg7FAklVifLx7zeF5JArU5+h5YsTQLkjiU9BrWJBSXXLjpzTvFwKYbMqutsT
	 sOIxw1twR23zVQoAUJVPupeIHmoI50+gh0umPtzXLj3EJ9a5UrspS86qBd3/pYfx//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WvLRfWQl;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AD7606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AD7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WvLRfWQl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1345923f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797433960; x=1798038760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwWCkM165Xw0YYCA7/Cn6hGGl2piOBKIf2d9+U/Umjs=;
        b=WvLRfWQltbDEdFxn5lOfAe6y2f5CLTUdQoGNURtw6hZCtF0dhuM5STA1LGuxmZZOLB
         YlLhxAEDc7uNu2KHNSECmjagZ8DHakWMYeVzMirqCkgx0zcswZCTx7QultghW2G8ZZyZ
         JSRikgCYBpSnZ1qmXk43B5zyfABSTLdwJ5SYOd+SLHD0Jv++Sh6PyJLiF9636NSqN/Ta
         qGXz0shYaM5ZeoifncNzwZCf1cHONIIc6M33GTtIpJlh7/ns10iEc1IgUIigpuVMR5nS
         s8hKKCazlVHIRt9OFwtal3Mlq3ZYqbLfSe9GYHx8ox1tRYeQIBsvw1bnSRxKgBLOxVjj
         fVbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433960; x=1798038760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwWCkM165Xw0YYCA7/Cn6hGGl2piOBKIf2d9+U/Umjs=;
        b=aytIr8CHMO+NfFAr31+UeJ31qMk5TqJcnFOf8SGMq4Nwq6u+TkkCeUgu1YJZmgQ+Yy
         MPoFkgVH/CYi/UyxFCFOGSDnHR3yaH19PrnrjpObMHMTcMcCmKxDgCwUwasAcJ1hsnyy
         DxliRb7Sg3lFq5kwjgryooC1O9tA5Td3/PhjRC1TkXScN0o6rxrNnzfHNq+aHI0+/93/
         dDxnPRCbMpBmKENwhXcQRUux/rAzz1MJAXU37zAQT/Dz9nCgosEhu0taA/s8ywaGiMxQ
         HSm4AFooEG9SFLEx4jYcnGK3kqVkd7BNaEEwNfc1btX9W638xzFwDOvv3wvbA2av1tWs
         vCuA==
X-Forwarded-Encrypted: i=1; AL+hErE6r0vkrBCpX3NpwmILCPAzZ91UCCP5sNYekf+xiQPk+DDH0ukruY+8nMDisJRfbJOHGZn1QLOzfdjM2XM=@vger.kernel.org
X-Gm-Message-State: AB4q+uErs2vZPntKhWmRPyc4+j5COphitkGlGZffGHt94ULV70rNrGHI
	z9CzhJlFJb2wLsP7M9cgIdh5uRfAS/enPDQnD1BCWLP+yoUroanF1D0ZaGtLKKGXG0E=
X-Gm-Gg: AZFdTZexsSP5jScnmI4KnlD5GyD+qHTFohG1ItnOu4mWTdw+oxMbN3S7/XRh/yYDGf8
	SOfHXsCEf5Zwu88u8yntUKQWN3cwaaTZG0QQpTAErYUD7BL3jgF0X4CpkoRGYwFgZS3HvIG7DFi
	xWRXI1tyTC4QPMt3lViNupcrClqlT4UnPg3C6CQl2nxSouyXfdFB1MJmqCVN8awZqz63KveQuMb
	yD3QyUo2EH4WEkl8rCu4aEB2nrYiZDOQraaF4lG6bODrLceTOySBo+BY3B8NyhY6I3EF1nAAzhH
	mKAw524wIFMLN1A22fz1UdwNBRmwLWbHdZpn5/KKecUoiN/dsfip4WvPLavNPodj57pKrqjGb2P
	bNcDxLlwsbP9lbBmiiEefNzcRK+uY65fKZVdUKKxX7+J086v6uAkMOAyQGInGqTcZRF/XWIcTDu
	1iZo58urq3Iv/an5rZsh5A+gvLLRL9A1H9zgB5Ul4tfFPF+Vbsu0L6IAD8HAl0HFozsxax1VFUx
	9GaesxLNpRm4f/+gRQjsqpDRCk8LeQc+ZzXss5ZPoF0ale946wO9uqswyDTGNBJgUOFnkbG7dOm
	yn6Y/l65aaU1pApWTQE11/YgC/uZSVlFXt/tskq1A4kvcmdknTzHkLxye7EfNn+HZ4yLFHv8Eil
	yeN6jfHyUFfdYPtoDKfmQFZmczADkVU6X
X-Received: by 2002:adf:e00c:0:10b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4ea5bf526f8mr4506034f8f.21.1797433959842;
        Wed, 16 Dec 2026 07:12:39 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm6793746f8f.7.2026.12.16.07.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:12:39 -0800 (PST)
Message-ID: <1f37dba1-c120-4ace-b092-731c4c4fb35f@suse.com>
Date: Wed, 16 Dec 2026 16:12:38 +0100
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
Subject: Re: [PATCH v3 2/2] module: report why forced module loading is
 rejected
To: Chao Huang <958028483@qq.com>, da.gomez@kernel.org,
 Jinchao Wang <wangjinchao600@gmail.com>
Cc: mcgrof@kernel.org, samitolvanen@google.com, atomlin@atomlin.com,
 bradley.morgan@linux.dev, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, huangchao@kylinos.cn
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 2:08 PM, Chao Huang wrote:
> From: Chao Huang <huangchao@kylinos.cn>
> 
> When CONFIG_MODULE_FORCE_LOAD is disabled, try_to_force_load() returns
> -ENOEXEC without logging why the module was rejected. For example, with
> CONFIG_MODVERSIONS enabled, finit_module() with
> MODULE_INIT_IGNORE_MODVERSIONS suppresses the version sections and causes
> the module_layout version check to take this path. Users only see
> "Invalid module format" from insmod, without a diagnostic in the kernel
> log explaining the failure.
> 
> Log the module name and the supplied reason, and state that
> CONFIG_MODULE_FORCE_LOAD is not enabled before returning -ENOEXEC. This
> also diagnoses the missing vermagic and exported-symbol version paths
> that use the same helper.
> 
> Fixes: 826e4506a0ac ("Make forced module loading optional")
> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
> Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>
> Signed-off-by: Chao Huang <huangchao@kylinos.cn>
> ---
>  kernel/module/main.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 039c2cb481d3..69d16b43c0e8 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -1125,6 +1125,8 @@ int try_to_force_load(struct module *mod, const struct load_info *info,
>  	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
>  	return 0;
>  #else
> +	pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
> +	       info->name, reason);
>  	return -ENOEXEC;
>  #endif
>  }

A fix for this issue was posted some time ago by Jinchao [1] but Daniel
had concerns about how the error was reported and the series was never
picked up. I think adding this error still makes sense and we should
merge the earlier series, which also included additional improvements.

[1] https://lore.kernel.org/linux-modules/20250829084927.156676-1-wangjinchao600@gmail.com/

-- 
Thanks,
Petr
