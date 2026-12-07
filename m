Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662044;
	b=hT2l94A6iVcJ+D2FChW8ksvibQ9nGIeLDHiz3ZvLARpGYEyaY3+E1mX4wfZyKkaJ6QdR
	 5PBsseh1j6yPvx2oitZSyJAlCXahPw5Ngt4SPO3wuSJqdYkC0oGzgWU6/gZSo/9o7yN4/
	 QWPyjh2llzj1wMnUFbP+qKItFS7gTq5bp8JMw7Ib4/f9z/xtNhxwVkcM0GSflxonYUrk0
	 gI3ZqA25Ha1r5TKGmz+3a3V6kqOzrqCh9cDA+1j9oGPivzZRCybChSqtHUqCjCH+3AxWv
	 O8VQY3UiWkrgROTD3VFYEz6xEXfSlC0ll0X20pRfq8sgXl6XJDDt7fDbPzjd3+4P1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
	b=He+BQzpYTOEADbpy1+t50XZ1wyKLf52drtk78+oSRvDMpE3DOQXH9Bmu7cePqD9zy9Ku
	 CuWS6w0HeUC39Ao5Wtnyu2PaooK75zK05WVeVfGxzAc/sxx+GU7iwqZtEAnPSoUEQWeS6
	 80mr4o4e0J6gzdEZLgAwEQzazxPbZ7y9Cch35yt6goOx62zvu7iKDl4RYElBlin82uwLP
	 +VmNHOeSVUrn4yQlc8nSwFjxPaBKrHGtbhXIujViwTeZbvYEaDkk6NG3ba+MVaoC6glVL
	 N8AYJTtdB5bI/jpZyZ3+13K6x1bY2rJVlKJCvdcxGYD7oQ/lfhLR5sxuqBMq70LC56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FZqwyaJi;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11044606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11044606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FZqwyaJi
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba4be5f951so2479163a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796662042; x=1797266842; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
        b=FZqwyaJiVwshHJBIfgi+j1g6EMjNYywZyzvlRvYT5AVG8+ksXnHU9MaqHgTrb/Sa27
         d6l/VZ08hrP2gJ+pt/ZLw+0y3d5KArKl17vTK3yS6Z2SfYGcj38E3oaAI+J+HUev0exO
         sAl3phme5goxMhAGGOevsTu3APwW9mvhBr4T5nZ0JvnJ7Y5X5c0HI7a2OHJWjdExTG8j
         S5S5sRYbqm9T5J0stREITdW31/LW+3yIdJwM9BO/X+hyeIoa1yLcUSFOCIShYy+3NEO5
         ENCYJ0dhYZNSN+C167v/2cNauvcwRu9zQWMPx+HGYjP6OIgCAVgHUUMYElRIrgIq9Ozs
         BnzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662042; x=1797266842;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
        b=N0IJatm++OTV8s2//tOidp0mtOliYgLORT7rHH1P6/LNoNb7vhEINjhtQJVXoIoQvB
         Qwe8nmFnWsJPb/KNFT+gSeogbKFhecmhE4kGyesHPRJnX9T6Y30/F3esebL1vKH3wGPT
         H3Kzyf0D8JdpuRtcXw8Q54BydvuBUAK0FqhBQNQ8e1skosgov9CwMCO3kK5xrleTHRRD
         iKdgJW9dVQsNWEJNvYdq/3AleQjBtFAYHy+Vuhj2gOBMpUfxRG6p414DoSPIekpNQhOa
         zkeSQjH+QXsGH+nxc/MPwhLlj2wTQiSc7W1epI85pOnB1M/Rw8UYlSR1zqzePM2e2Opp
         GmAg==
X-Forwarded-Encrypted: i=1; AL+hErGFj3517uuwu12ZHhHYITXaB8WQd5dwjHPwni6v3j2r10VPBKAcSz9FSEPilG78+RgWcNINL4drQ8d3fDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWMo8sCvfk+1ZcbOq4CXP6XMC8YdCgJYjvxTT0XeN20h3y1zRI
	VL8EYJkh7WaLmVpVmCEHD0SWE6DXGW51daQ+tQPfVmRLIW2Dc+e5AozyUJvhZ8FvAZRvk1ya/EA
	2a/oRb1b034AWEyFIHg==
X-Received: from edb21.prod.google.com ([2002:a05:6402:2395:b0:6ba:b4a:84b1])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d4b:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6bcc192d521mr5752492a12.24.1796662040706;
 Mon, 07 Dec 2026 08:47:20 -0800 (PST)
Date: Mon, 07 Dec 2026 16:47:19 +0000
In-Reply-To: <axXZNnaCJGSmC4aK@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
 <axB_E-nx98Y57s8q@chrisdown.name> <9huzcxrinsu4.fsf@tarunix.c.googlers.com> <axXZNnaCJGSmC4aK@chrisdown.name>
Message-ID: <9huzv7559gx4.fsf@tarunix.c.googlers.com>
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
 Update] Notes from November 16, 2026)
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Samiullah Khawaja <skhawaja@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>, 
	Anthony Yznaga <anthony.yznaga@oracle.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	David Hildenbrand <david@kernel.org>, David Matlack <dmatlack@google.com>, 
	"Heyne, Maximillian" <mheyne@amazon.de>, James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>, Praveen Kumar <kpraveen.lkml@gmail.com>, 
	Sagi Shahar <sagis@google.com>, Vipin Sharma <vipinsh@google.com>, 
	Vishal Annapurve <vannapurve@google.com>, "Woodhouse, David" <dwmw@amazon.co.uk>, 
	Luca Boccassi <luca.boccassi@gmail.com>, Jork Loeser <jloeser@linux.microsoft.com>, 
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Thanks for getting back!
>
> tarunsahu@google.com writes:
>>I am not sure if CMA migration work will solve the problems with KHO
>>having large CMA size, but certainly it will improve how kernel manage
>>memory. I have posted a discussion thread here [1]. I would be keen to
>>know what problems specificaly you are seeing that stops the KHO from
>>enabling.
>
> Apologies for replying to these a little out of order :-) This week has
> been chaos.
>
> So, I went a little into what we saw in my reply to Yanjun [0], and I've
> just posted an RFC to leave hugetlb_cma out of the bootmem sizing [1].
>
> I more or less agree that the migration work wouldn't solve this on its
> own, but I think based on what I'm seeing in prod, both are needed.

I agree.
>
> Fundamentally, even with Mike's fixes and the RFC bootmem is still twice
> what the kernel reserves at boot by default, and all of it is MIGRATE_CMA.
> A number of the reports I looked at had memory stranded free in CMA and
> from my testing it looks like this would still significantly help on hosts
> with KHO enabled.
>
Yes, Agree, I have also replied to the RFC about how KHO can benefit
with movable pages migration to CMA.

~Tarun

> I'll also reply about the rest in your RFC thread.
>
> Thanks!
>
> Chris
>
> [0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
> [1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name
