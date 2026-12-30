Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637694;
	b=bx3SyzjmjEnjZqSFb5Qt+dLAn1L+GpoDY0EfkvZy3rrhE/T7o+BPUqD/NAKzVnc409Vn
	 dC7nlxoPnNwiq4/PMkjRp/4Rs9TLyWur+se2io11otSqCjfet7dxJjzPF7tDzMhV25aXV
	 bo0di1cuPhbwXns2OCqieBtan4eizZHlcrMjkSvf6iDVNeHkRR/McTmtylt80bfFbMrj1
	 DJxUhNgdwu9OvRb6FiNeF6+DD3wnucR6G9JNxLaHGteda4YZJp4O8MDuAdjIoNPGSC+FA
	 hDhkBPzPcwom5A+fioNau5lRTFC8FDDXN7S/jyF871fX5k/NI6nw2O0M12b4W5z6e8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
	b=LeGdEFUxd2WlHY8o79jQlNdg4OZPJNq3iBAbxvPvgNPYo9ibxJ+9C9shzim1DCw3jAhd
	 AEqyZ1y29jQ7ZV0lK2imzZSBtnPOxuTDIxPd2S2I9hyS6HRm/pAHbeEZO4jgv+FdxYegy
	 m2X9muvLDCqiar4wdpQ/aXua7V5xSN19rxNuG6eDFeB2b/jzt0LpbxOyenZdpz9Y98J44
	 p6gePIOD3YejFW16pO4YSTtrXCzecmNQf8xUwvu441ndd6SeUXX5lq/woMY5pAFVyoFsY
	 LQTrXmtQ71ph9l9mqpBvY2O9mHSQ8Cjwle2jFdlRLcUP3IY92vHchKdwkdtYvO3AQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ckTPtL12;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A17606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A17606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ckTPtL12
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3515762f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798637692; x=1799242492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
        b=ckTPtL12w3BhMA3J3iAAzNwI2SrGHPMHu8uI0RTNHMUpY3M/zjTAP34T1XhqCIvWib
         czK3f4K/eW5xUn6DBRpOMjQZBqcSemmgohuN9TceX/a66pYU1BLeWME5X9tewWo9kekd
         G8TxQOO97F2Ff8sVR0MX86cYVWQ7dMcbK4QTR4pZpcoBEJuT1Xm0q14W/dCvAqCt3ChW
         ta/SpOD2bKCEYEahAISBalikNjFXB/vBfK1KFVWIwC3bebhJrn6KsU5gWXZB/57UkC5N
         eVJtgsL/chcpydm69W68SfXW8tYsLi3VwM+2IaxERHpSsF0v8Dpkq8wsogakTIJz5DzT
         4NSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637692; x=1799242492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
        b=IR8rFEnZz6Ysj4u5kay45kZ+VpfwB3Z/J1f4+LaYoLgi1SehbhrGH4mg4dxqMW3rKN
         Zvl3OMiBQPTsNt7oNsEfD2xQegEZlcVGp/PhvcaI8RkEkbrEZ98Rne9qhXhm6jIPaVIW
         /qhoMbGYp7F44MqB57Kzgc7+X/1ElPB1RnHt2OomUVpW/+Qdhck4AhtBQmctO3wqXy6g
         UQke/O6vc6vF1zLMwFEUZwXOW+4qM0eeBtiDPKd+5iejWDQt9Z+KsbQU9jmZef2eNH81
         hVuQ4J3lxN2FvJs9dq3oR0Ns1tdc2ClMR8sLqyX5TvOnhQUcisPKI5I0jYJglNIAzoyu
         HhxA==
X-Forwarded-Encrypted: i=1; AL+hErFrLrKppI/hi8bQUowvn5SqpClH78knIq8qy4mwoNI0KCOg79F9sc3ixQWWhBH+vZw6x6Tq/jjjE9C4t3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhDMrJrB/cISEk0ADbAcj/pdEXrKE9R6T/OK0PQ+UJP/pSPeQ1
	ge2RkRcTM1QH6fm/QN/WFDXw6LwP+6CGj3PmRWN8iUZWa0FRY/eayn1kNxgWqUbZa4o=
X-Gm-Gg: AZFdTZd4+ygiZFV2Fv1ieXbbiWNS1Ez97gGuCkFPJ321YrjtvJ0QD3uR3SG9N5mp3XK
	Ku5FC7nFPkv0TAENKCgvLnL5EdwYe24smKKA9Mw1Hx9hvYsMoRiQIC6gsWqxC/IoRO/vsbtUJsn
	SDVG1bhIRmZxVsP6BxMacuEbUm1NK0TeRqQsjIM/VFxbcLWFSChiDrIb23yuvRT6RdS0ePK1suA
	RmXMGWz2+DQNpmy9YGHF+lVnMszND+uEv+vHTqMsnL6Ed5onVs9xdRCzvIf1I2ke+/QBseAibNC
	DhMB1evap6MDaIUUcc28ZC6eM2yqQcg+CdttUBsTWg60vcLDE73uCf1DcCM6+jX7mYSuKN+fHnE
	OZ9gaQeE8hKwkMYyVPFiyIFrDp5BmLsqodvoaLt/bg6zo1n8jOGRsOcG4hlLrvM3fXrKV5+GTzn
	SwoNP+I001NoL58jltjAK21r8p/oSO6YA1JyS+Bvk8MXQNTQeIqerbBkl6jPAjhYRi15nT1y8yH
	DZnYD1jR10Jk42o0yWfN0H2U6EywmYH+axvaee2ltA3/s3nT5rboHlzorTPr1miPsBGQGHA/DDU
	jIkTBnMNV8Gk1HveDA7X9otn21qz7IFCYmvzZG1CAp9+uHhNcRNqy4pX7yq+4B1ykbxyxfI6rSm
	jKfjUpGA/awU=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr428746905e9.21.1798637692083;
        Wed, 30 Dec 2026 05:34:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm72054684f8f.59.2026.12.30.05.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:34:51 -0800 (PST)
Message-ID: <c81baf77-186a-4e62-bde6-a5d8bcedf684@suse.com>
Date: Wed, 30 Dec 2026 14:34:51 +0100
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
Subject: Re: [PATCH] module: do not BUG on an address lookup that races with
 the end of init
To: Sasha Levin <sashal@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Peter Zijlstra <peterz@infradead.org>, Rusty Russell
 <rusty@rustcorp.com.au>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227010903.3143006-1-sashal@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227010903.3143006-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 2:09 AM, Sasha Levin wrote:
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 296a3c57adf60..b19a67f33a844 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -3963,8 +3963,14 @@ struct module *__module_address(unsigned long addr)
>  lookup:
>  	mod = mod_find(addr, &mod_tree);
>  	if (mod) {
> -		BUG_ON(!within_module(addr, mod));
> -		if (mod->state == MODULE_STATE_UNFORMED)
> +		/*
> +		 * do_init_module() takes the init ranges of a module out of
> +		 * the tree and clears them right away. It does not wait for
> +		 * a lookup that already found the module by one of them, and
> +		 * for that one the address is in no module anymore.
> +		 */
> +		if (!within_module(addr, mod) ||
> +		    mod->state == MODULE_STATE_UNFORMED)
>  			mod = NULL;
>  	}
>  	return mod;

If the previous 'BUG_ON(!within_module())' can legitimately trigger,
what is the reason for keeping the condition as an if-check? What if
a concurrent do_init_module() clears mod->mem[MOD_INIT_*] right after
this check?

If I understand correctly, a __module_address() caller can currently
obtain a mod pointer for which the result of within_module(addr, mod)
may change while the caller is still in the RCU read-side critical
section. This might be acceptable, in which case the
'if (!within_module())' check in __module_address() doesn't add much, or
it isn't, in which case the synchronization to free the init data should
be revisited.

-- 
Thanks,
Petr
