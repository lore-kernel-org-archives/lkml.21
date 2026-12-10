Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878943;
	b=L25Wo0pLqhHjhrp2ldYcS0MB4SuDh1xC2THeoltHBQyMZxe3+zcfdiqmLnRsntw87vhd
	 U9HIzvVnkayfHbeAbfBZdxTZAbYHUq8ZJuN5ejFB8ZPIU7yoCtg371F//UpDoUq5+zKjm
	 WHdY1ljamDp2nM1pdCaJvQonYf5soH8ThXoktACZLXh0iowbNpytTNP/lKOU2oclJiP9Y
	 agEkrtYwAeZFAXPbsLKf+LzLug/iCrn0LDM179EhrUI27vLnbPVjoWvfXx97Uf0eMJQMP
	 peVN82X2ZJ/n8gjEKSyNjFU48ZBTlY/vRaJH2j+uBuxiymgjPhV5Uo6IEYFvfOfrblg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
	b=tvWOLjP6r7sklTWdh9mVWiAAxZ//KU0DdOn7KYrYUKBoEm6Y9puVYCG9Z+cl6gAcIsr5
	 YPHy5bvCTRShBpxZ8foG0idEQuN1srgXO3uEdjjON92eY7wjhXw85VwmIjQ0BQ05ootT2
	 kNofbcv8qiXDwvisNEArVdFRl5I7kgfdxF10rqL7+fxSv4hqxVnPrO9l+TxxCD3UQYXw4
	 hyKFKvC2DcpvPPosqmaCQe9EkFL0vmcz5KEmxRh7ZDCLdVVFeng8ZpHKmIvUqz9y8JOt3
	 T8tVnU8007J2mdbDWkazw9qONcJzRBYZi+jRbjTejQLU7/NJm8yL1bvxXitJZ210lLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IHFGyzSe;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF40C606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF40C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IHFGyzSe
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso356847a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796878942; x=1797483742; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
        b=IHFGyzSeuXwgAlrrYd3ij9mjObaVkun0JtkNZHPDYlzL4W/I5c0LimwbRnBS2ecePi
         I3foNJNcuLNZUkw0OX1++s4W0dRyiB5DuCCaLM0cf3c+dKVfSacRdKcPca4hXqlPw1qW
         jIKbiFiFl5UnHRZrM9W22HzHu79sLv5p5pUXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878942; x=1797483742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
        b=nroJM+C0lLpMEqPyyj7o3UYlCOEuNwqOCEl4rVFgWqNc+VQE4nDENK/a48EVbw6DoT
         QFbnyXap2lWZzozViUrahgi3p2HaiVPzXs+B+zz7/qxvN0v2ZfudonlLkpQcps3HU8l5
         ksFb56VLLWMCwEWrWt6IK82RlDkhUFyHWxKep2BwsmRbx0koBZVYYvCqrLt1zKjAy2mo
         jbwIGtkVZBrAYUpYWcV3ZkM/Ogak7Z+jqwMswtFlHJe441svr8idgK48E3QfhI0EZWBq
         p5uCUwyinami4x1t40rOOfS2z84XuDi+g2ePcdnCL2jF27PiTgl8nJf3UJ29waawxeEs
         TjHA==
X-Forwarded-Encrypted: i=1; AL+hErHKLlmP2dGBa30boDqlr5znFrwz9w1Zaduo2D1uokR5p66hb6IHEMgJxvV01zN2Sjc2FytdKPoAxyCOM8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYqMBX9lKPLpXyX6A3D2gCz52SpjIvMAbjeEqYvAoszqOi6fBz
	spHJm0QD/gmti931U5pwKo3jrxNCe2FEcDj8SMBImzxEG89KZ4swOg4gy/d0ia5ftLD3dfRmI8j
	xLDk=
X-Gm-Gg: AZFdTZdvcXfmmGN3WHeTPQscwVkgHQwLtTyTZVhzFQ+CPbGdDnqQjkciL+NDlwPDsEa
	gmNWXd/hF/tJfHoDg66CxihleESODaghE3PtBca10SHIOadJCF8AF8uir8+e3pVUFyUs/XLcTKI
	gKTFTZYgSaPLTXZeTB+07bG5wULe7TxL4k36RPyvojV6cKgE9jFnToPbZDgdv3DZgYOVPLqMhRG
	QzB7gei8eRUXiiqMdDCGKiF2wdZ/RdV3HXZ6muQhJYjHKzHpu5ChpEXoaUTpNFkr2omps1N+dYv
	jbJv++UPgK+gcOeJz2Ou813Hz5MXSHh1U/1g66CaeM2iyz+4WrWJA5mrwWscXmHPX0d1d/Uoo7B
	ncUoLcNGsec4Jsi++j+BKcN8ZOs+WYofvkcmZzpPlohnOW5ycHjJAdJaIbu7V4P2IPmjlm880FP
	eWeoR3TS94aLMgOV7sANZqzpvRRpBf1J8cembT9i9NQ2tL1JHY2GbCMztjpb7BknHvb8aOqZBDE
	qUoxgayFGiwG5rBnAsWqmUXX2y52NS3YLIQyDM4pRNh8mlx/tfGYFhRTBFFXhY4+sH+q2+TNAMt
	ihRrgoF+5lD3uykT93WqgeY8VYqSCunrUJS2+lxIaUaBInsdEuw7YKztiI/R7jy8cnnuqw==
X-Received: by 2002:a17:90b:2686:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b89d01b40emr827611a91.33.1796878942187;
        Wed, 09 Dec 2026 21:02:22 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d44d02csm2079896a91.14.2026.12.09.21.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:02:21 -0800 (PST)
Date: Thu, 10 Dec 2026 14:02:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axoxRzLSxzHvvS8T@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>

On (26/12/09 21:24), Nanzhe Zhao wrote:
> Wasted memory (mem_used_total - compr_data_size) across 5 runs
> (values are mean with min - max in parentheses):
> 
> Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
> ---------------------------------------------------------------------------------------------------------
> Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
> Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
> Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
> Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
> Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)

One thing to note is that what this doesn't include is:
a) CPU / battery usage.  I can't imagine deferred compaction not being
   better on that front.
b) Memory wastage stats when system is not below watermarks.  Deferred
   compaction should help here.  Wasted zsmalloc memory could have been
   a page cache memory, for example.

Probably even more dimensions/metrics to consider.
