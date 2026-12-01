Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118965;
	b=OvNO7ia9BjqvenWtZ4V9G5MfjMl/YKcBcYPfoYNdTvMmyiIPmX0lRAEL7YCQMK93CH/H
	 vfRAdbmYy57JXCHZC0SQafzmu4ZGtrdL4rG+WIOBrAGRdfsRy2JuNIOsN0tusJ2kvGYGY
	 a5BCAR+D/KklgYI7OwW9sIsw3hBZypk5G4Wr0fZovHI4HjxEQt1rIW7PMjbmzxBn2KHNL
	 vTva9SWUephDojITglz6JlTDNbdvKVz8K8MGe46KF0yqbDqsidSLms9KmtZjy2i2v1khE
	 dYCNx92F5+bhKW/ogDEO50LpX/wSp9mbnlpQVxcwmFKDob2v5hULsaG6xhMS6Oe4exA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
	b=4AJX1wQbT8GEsBZhFi4xbntmUKjhjeN5McfIMaZsfS9nT37XaamFE9XlaqSW9EF9JIwl
	 6zIZD77Fxp+mIHQGd6PLvixSbwnXo42n+oMoNa0zOp1qT6eVPT7AE6h5swAsbTxTAkEP3
	 5qEyO5fZ0mV4Qmp3iWIqWcgni2r+5F1u6OAfOlT/jGuDSd7nnOl6N4D1X8rsAECby00YB
	 g6dB3lHx7bMCvPDs63fzbMTo2DaT1xuU3B/KOjQZAXS+D3CjR8gkhwC/ViuEtppVj3tS4
	 9+Ehn3JS1OX2UDnCNtCnOlrKB16AQ8tK+RpLx1csdCt229ypsKbQo7qaI/7miNOrBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ax57HIJp;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C80606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C80606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ax57HIJp
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6849275b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118964; x=1796723764; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=Ax57HIJpedOfccR9aEGhtmUz6o2vKsAgIWEdFOx0hY/iXHhYg1EXpAH0FK26S4kB2m
         5xq6RKUg5Zaya8IOg6O1aefLaQ8Gj3O5a/i2ULsNPCbV76+fclJ8sBjIPKu0iem6ttPA
         Dle2SOOOlg/WPJew0/Hp86krg7Zni6BvbZV3k10HLUUeMKywpMugIlK6wTgEC9dZWv2R
         FS+ABU+pTNQKE4v6PiZcTgVIArLb/6luL5Zkh4Qq83KR3dRR1ivErRdmx5X8hYnV5jzK
         +mgOz5/Ny1rHnmfDjG6WLbSj7IC8Rq9ZhD2V034PasqP12HAgdxVeA70gIomWDZJYAo0
         oyrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118964; x=1796723764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=ALkfi5xFWEXvGxLeYc7EJdXk8jGw1Zns3bGJBA0R75pRy2lRDgLm0QFXiQKn4dvi4a
         Pwql9edGkIuVk9sh3LJaPKx3T9eDcfjzMFPY1K/sexDx8pGV65LA/Id6nqfrR3ujNpp+
         T8NTb8BewZbb08tx/dFvWuniRvNuqB6vLzmmq97Hi9KgkDGOxDhgZ6+lCv24N2UxsJlz
         ehcwkif+AkrccdKFheAaNaKWrBrw6409G7GKGvx+2B7NV58ZKg4vkpGneOVSJCF87yew
         Tcm430QNh27VwEVXHAga1HTyxG7NY7vw6KW6g16HH8VtFACGgqZXmQDtU0cxiEF0Vqa+
         F7PA==
X-Forwarded-Encrypted: i=1; AL+hErGD9tGAjGOf0rhynoQ7KzVAM+pPLd/ANHcCJQZOM+DDrotoT/MzJswkrD7KnNKfCt2gLJZrv+vC3VwQM7U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vCixWqoVblPuaU7ChPiu+rrA3UG2Dy3MCbdnNjyv/a208g6zn
	KwsV0dE0nh/iA6+kNS5c8NSts7nrrhVd2joB0OcYll0khNQcDrbl57US
X-Gm-Gg: AZFdTZdninP1HvMcfmNWkSVy+B7A5fAp/Q3JrceERZ06uCnZpxnDcHImN7SM3exN/Ak
	wv7qSD+DlMRB+T62qTTB6KD0KJ/t7Lu4Fr2sxgBp1Tczl3brJQB+Dmmi0SLlHw14m/mwEKd/UW1
	4sPTGQIQwqC8cbpn30kJzyjp1qrL/gd/KxtfaA4l2fuMlkYZHo/naCPZIUfTWTOywscT2v0RlsH
	zIA9f3dITyspyp1tfdrDPwOfaramvaLoW9kpEyCPpVeSmqB0zq+QKWJzNJuXnRwG0cwGPJCJnHg
	RoAmhIZ0ltBidaQxj+74Ly5Xdt9ZlYFvfZHdDz6jmTxMMUmalgo4C3fJLqtGw9x1nw7x1k74eRb
	KHnBEPy+sJAHrp0wOXrSE+dSvx2fNF/CuWqwjK7CPuldxhcu3GJYgtnaUcNx2LpGOiO3/jvqh20
	60bWKxJkFc+edVsCe9JPCgwpSuU19X5i2CMhG89LjzWAyDNJP5aFeBXySWD92GVEAn89V0VkDub
	VEbtxpTL/O7BTDkhy8AEORuFusNCkjfXKPgalRKTWufQlM2LVs9Oq9rh/lJ7QkzMpE6DVZzjRVV
	DfzHndBjUkdAW93DlfC01N7o
X-Received: by 2002:a05:6a00:1d99:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8c87c486ba1mr21386225b3a.11.1796118963933;
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm19023321b3a.26.2026.12.01.01.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Date: Tue, 1 Dec 2026 17:55:56 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, me@ziyao.cc, aurelien@aurel32.net, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	p.zabel@pengutronix.de, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
Message-ID: <22wk65eoc3uetcif3s4tmur5mtmvntrfgbcjo4wbt4d34tgu3l@bheabe7v64w3>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
 <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>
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
In-Reply-To: <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>

On Mon, Nov 30, 2026 at 06:04:18AM +0000, Troy Mitchell wrote:
> On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> > Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> > controller. These banks contain temperature calibration parameters and
> > other configuration data.
> >
> > Banks 1 and 2 contain the root key and SSK. Keep them outside the
> > readable NVMEM ranges.
> >
> > Reload the shadows during probe and cache the data for subsequent reads.
> > Use a 512-byte NVMEM space with bank-based offsets and keepouts for the
> > other banks.
> >
> > Signed-off-by: Jiayu Du <duge1256@gmail.com>
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested on CoM260 with both the vendor firmware and a build that skips the
> eFuse reload; nvmem contents match the shadow registers

Thanks for reviewing and testing this on CoM260!

Best regards,
Jiayu Du

> 
> Tested-by: Troy Mitchell <troy.mitchell@linux.spacemit.com> # CoM260
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 
> -- 
> Troy Mitchell
> 


