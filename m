Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593979;
	b=ztqcrLDleUEWLk2rXBhbj3gP1e0AOcSsiwxfpAMkL2BYVSQRoPpn7GotEioWcCH3fYUQ
	 iUIebgMU2N1accvWsddCzHcKQ0hRxqJ32b3p6OtpASC7xxFIGpSzVBapse35jVZY6FwPR
	 +wA93J28GYipPF6dX+GJD6rxSbzWVSSjEXhBD7f7rPVQywQmZI7eSlwhcSz8Pv5O8uKXs
	 tFh3iHJBaV1R7UyNH6awfB94oSp7cEyl+6qH9YqLgNKMjzdTkyAB5Ou3sexGVsfDjF+8T
	 CbBJdK5siPaJ8fXfPGH1jjayTcMk9H3XiF3gp4RkNdMGN55IzpKzRmpT726G0H2ecIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
	b=S7x9KhDeSodY2/lzT/ubtvfSaaul/fffRJYnkIAWOYHHts8s28NG9ROPODmnRrlgeqss
	 kshQjoes3MQLUQ7HeWQrH0z+lehlu2ZXTF9u8sEV1scgVnK7VAoMeNCQ4BLEbo7PD6pTF
	 lEe0+kJE5rCN5MN1u6+M4hwkl0pANiC6J1zRPhDDHVLEk/g2/GU3BfdiBc3qtYSyvll9/
	 +BSZ21bR7bCrSKAXjV//HGkVrlA1KhcU9Bk+2Jj4xXfTLkRR6hj/tc+UTv3TFAp/GvN3K
	 WEZRGH3wzRQ7CEew8PCIHhT9qMhq1s6z9w2MJPxm7e+k1BfiEPBqDvtafWjid17bhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cxi+VUc8;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202DD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cxi+VUc8
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67eb1a27e56so1065999d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796593978; x=1797198778; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
        b=cxi+VUc8SlCuaDjH8lhvLeoPEC+UgWIyPKDx5cjfTnsCf4yFUsRYdapUBT0RVg9XxW
         PKkpeEzrcmPqGe7TfCmrij7qgRW82NWR52J/kFr6LsH+6hJIoXDsNpZqeJUQtxyadtLf
         UlFqqbYjNYMvzEzkfSwOBUAatZ1H5e/d0Plus=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593978; x=1797198778;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
        b=iY7nygbpuRFs4/sb4C3NVS3+svuo7SxWbimIk7RTHosg7UJMBiKW6QLuNUIUGrZtdi
         zxGMtkor/NAG6Ii2etoy7POXznwfVTVwItetwgccZvxroCA6gSVEHF/3ooeHvhzbp5zL
         LLvHCjvJoUvdCmNzIPtp5+rNVEDQfwBLb7Ly4y/4CwCrQuoptAIHC/ev+t/2B110unBO
         dch4nMqrOvugw1Tw4jCyPHnjApR28y34orIaPOYAnd9JC9OZbeZq3x2uaBQIrZcuJxxG
         MPgZRzNqU6piOsf5zDYCTU1kXgd2cMThS2S9NQd0MGXXItayf8mIv1+6C+W6xO1tPi60
         w2UQ==
X-Forwarded-Encrypted: i=1; AL+hErEtOsVkWNxt/FZtaIwjlOn9FfYJKeDrSVGc5iBpl36yT9RBm4z9n+nAOm1O9/hpBk+awcnydhqMlXalwG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq471IObaGytKEITaQYrl6W2WaYzxtr5pajGxrimNp7HHshsiD
	g01kqSGmg5SyDb/s/AdB2rAP75zQ41jAXuAcZTMajeoCMIRgohMR3UrtHGfV61gP3os=
X-Gm-Gg: AZFdTZfkoFcNM2x3+/QT23wcnVMGxGh514KjkNn20jcmQxT0//YxDtCUJcKnU9kKNXN
	IPbNQIBMJWOuzezl3BrK7Pat3Dc0rM+ghtGoueg/WjyAiqAn2GvMf4bv3AIdU7SDjex4aCtGvWG
	XsjxdZkrsaOSqyM2JUMP6KW6xp9w/oc8FSqW+wv9kW5YQkEuw566ZjeZLwF4AHXSGxQmJrIapIT
	/HsibPgPXj9KExh0q3Ukb9dHn9oTt391+Z9MaLpVlhTHl7L+Qxb4TsVVj0GQhEIinUNZ6Y26wm9
	HIe/oO7hxMKJVMrlKq9REDBDc8tRbqM0nrxGUwD52QftuhWS86Ghu3x0sUtGYWQ4NMwNkj1DjEY
	7uCM+2I6oXG45fmpyordB9U702jeifB46Yi4rCaCGzonuCdpwXsuTmcfRwX4vWIAwtQYEEvxtal
	1X9NHue2mGu8Vb463qsNyWmocTJ/P8aTrEslBN3WsgoQQCyxlb/soo7RJW9zsOkcmwGrgG985F8
	IL3vkiWu57OHmq+5435eun4rsFtW4hr5/94vkPb9NwYhl+iniHkWpdIKTGA13PDMMUR29LQTE9j
	t/lNRUwRzqYP8dRMLSHnNadd2lRUFWZ43jjDRpd5jZlE+TpyYF7GKWU9A7bGSk8Z2rbpd7VqAVV
	c5XGfTW83yaUg/TYD/jE/CVUNvtgm31/L2XDslj3EwSxHqMoIPwPJ/yzINlGvgNH58sYi2RemSd
	GN5h6U2AvqcqL3WvNT81plH5BSPiPUUNUHKcVBO8POB2/uj5+lu870hGWwJcLUdV6kaGra2vdDr
	XgQLR82qUlOw0DGgnBZc20=
X-Received: by 2002:a05:690c:e3ca:b0:8b4:ccfc:e38a with SMTP id 00721157ae682-8b660d50c89mr44423567b3.25.1796593978180;
        Sun, 06 Dec 2026 13:52:58 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm36968077b3.11.2026.12.06.13.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:52:56 -0800 (PST)
Date: Sun, 06 Dec 2026 13:52:54 -0800
From: Chris Down <chris@chrisdown.name>
To: tarunsahu@google.com
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>, David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>, "Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Praveen Kumar <kpraveen.lkml@gmail.com>, Sagi Shahar <sagis@google.com>,
	Vipin Sharma <vipinsh@google.com>, Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
	Update] Notes from November 16, 2026)
In-Reply-To: <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name> <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
Message-ID: <axXZNnaCJGSmC4aK@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Tarun,

Thanks for getting back!

tarunsahu@google.com writes:
>I am not sure if CMA migration work will solve the problems with KHO
>having large CMA size, but certainly it will improve how kernel manage
>memory. I have posted a discussion thread here [1]. I would be keen to
>know what problems specificaly you are seeing that stops the KHO from
>enabling.

Apologies for replying to these a little out of order :-) This week has
been chaos.

So, I went a little into what we saw in my reply to Yanjun [0], and I've
just posted an RFC to leave hugetlb_cma out of the bootmem sizing [1].

I more or less agree that the migration work wouldn't solve this on its
own, but I think based on what I'm seeing in prod, both are needed.

Fundamentally, even with Mike's fixes and the RFC bootmem is still twice
what the kernel reserves at boot by default, and all of it is MIGRATE_CMA.
A number of the reports I looked at had memory stranded free in CMA and
from my testing it looks like this would still significantly help on hosts
with KHO enabled.

I'll also reply about the rest in your RFC thread.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name
