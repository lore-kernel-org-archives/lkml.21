Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798136108;
	b=Q0CPhIIQZ0jOQxvNm9I0cy47/ro3je+yHc61qdjb4g/oLCgsRMfL+UQEjjutRo7Z/Iey
	 z/u5z3AaKOxMl2CZdWiMzNu44FZi84rVZHjgWI8AA3TC5dXnrZiHTPa8Sk5JKlSu1dqQB
	 4cN7JyT5yPY0WEMvyPbmSjeJrjzCD6WbP1riWcZwndr+YCUCabfqGgc4pswa43RQp/9Nm
	 Um5DDe6qbjnsEKMyNAfQTboGuplorhsSTs7sZ1hcfVt55NB/yD/bLF+bbzwpdnmABME/X
	 7LyGj7iJYE8pXlHCG2fUeNz9OlLG/lKX0eG0Ut4sLmdxa+XxsB+NizENBS+bax+VIXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
	b=BirkCEuy8yFdnhqHS3HI6AX6hq59pkwpO9xZIaCOG2hOf5btGgBf3hIoA8QO7PPPj2oH
	 /C5LHjuKNfHIEMGrqZxWCeB22HkmDcNlt2lauWnVUHPUQ+2qbA547mo0NelSDVg6la1+C
	 EpCo/aPvCV7Zvqu/5NYTiobQ9s8+fAkELYdcHM1uDTMIQrnG6Ajd3aBzhntmGmcw+SZwH
	 PQFkBD53ijgVf/m/SmpBPXbgT8SgasjB3iGJOuhCNF3KdILLGgLvkMY23HKY3shQpmLLX
	 cQzw7TOwU+86YAOp34PDZPYKwTT39qJSXC9ylDBSfxP7i1KOrC438O8hMOEaq7PWWXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucbDnFKs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF19606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF19606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucbDnFKs
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a35cdd70d1so757442241.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798136107; cv=none;
        d=google.com; s=arc-20260327;
        b=DUNFvm2vOs2rLeXV9d8LhgxuJNpK6QeGPtj+xMIUwLRyz+7xhDsTe+rTK7rDI4A0Y+
         MB3CZP6EQaYKMXZKMejDy4P8/JlDZaOB9UG2Qds1F89XgfCaYAzqjUtiXq1+7TP+0oqF
         jQZ8Bvvm8w3P7OAoRnp2aeh1xt/neg2nKwpHNeKWINMdUWs0dxdHva9TP3vkLwY+EOuH
         NT2446minw5tTDjRJJKFwQ5BEZzg1DSl7x4B0PVg0RWih7fGvlKUmnv4qmiRMWGijAVY
         ivRCQAT/r3tchboyD/9mynrTxVdLKgFfVch8ZQ6FHtuNPJG9VZ30ARGC3VF5Fv1y2G2u
         oLMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
        fh=3SwaPltBv0fISpQQ4tyY/OVL3PcYpd+I3qKAX4JqDXA=;
        b=WYJp5GQQhp/O0qIjBIj0h26SmBydKCd3Ebo5rIFrHn6zNatVFjhGKHjeLMF21n85ZA
         vbzh3S2Ioqvb1tNiINV6COxZ2BJwf21IqjnFM9coSZdzxegLxX8+lx9ijruENFbbjEX7
         OKg7rM0EGON109xvYZ/x7zCOHT9TZArBMLggw1Ro86u2g/Z5GVy1F964caJwMlZnMTy3
         wqq1ETT+OfgK5o1U5e+5SYMqoNYK7K7q/mcOkmQ5oHv7UBhUL+GqIvocrshjsrz5G68m
         NKAqfa++e0My+SjL+Uhg9Ma98uMbsbDWM3OR2qGheuNjo0MekSrFxYIn9c85COj39wDz
         5/RQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798136107; x=1798740907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
        b=ucbDnFKsGt8joVE/4LGZVydAg/nVy2ldKwD70dtWetewhB2MZkyvya3846ovg/vjFx
         HadUfNFnE9Y0IDi0vNfv/kLw3yQNLydo2DCDHfMos0yY8SdhTJ5fL1GehAZ4OxPIOWkC
         ll7/SUZhgCkW+z41NJOrMrryzzqZLe7mCVSE+ULU0YlOyCMlpGHI1Jvryr8fdoQ26mvf
         KSlAydIe5QAojGe1o0v7DMrrCMqBbqgzGyjy/DHelrw2X3z69RXmWCZ2ADEyJP2hk2+m
         4nXwDCLahJDKAw2C0zzxSgeSFNo6CTJx0QozcuT8GjdzyhNIoq1xrk/kE6Cn66dtXpxu
         OhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136107; x=1798740907;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
        b=WRIQlKJa311eT4avk2z6n3uVd8ZVeXeGRrFhLgZFT1+IwfEx/vztmkhQX7tNehjqC/
         X0nPvEyEo1MqIsYsQtJmf4tGwCz9lABwSygKx27BFn2UsmOhr8lgsbi8LGhvKEiwuF/C
         IszUBO+9EFzo2F9l5FDlQ63OVB5NJzLLdNFUyst3ROKziot/NdFa+v878+/EAK0bWK4w
         ZYazEkgx4LIhzKIBSS8RvFgabw3ylPjqZBoZePFH6ayEhsTJ1bzBwVbIDZFMnSbLNmkj
         GzTYOQVlvFy+iVmPWS/rLsCP9aVpyvhxPdboJBZ92lAwbI2EmhjR6jW1NiSBp4D0OoUw
         /Zdg==
X-Forwarded-Encrypted: i=1; AL+hErE/vhc+uuYvhGXo0qFgY86OtUouRMvcTybOPR+149WOMlI8R6JFVOFH2Azu5GYSIxof3wPsHnf7qez9aa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvxSAF6ivl+qsBWDQv1Wmw2mOKmL+9CGON/kblmqdiEqY40lQX
	m6Czvx4psoVGcihxRvAi+29MqPtc04ym8iph6BHEZ1pkKIQjwXR5+7eYHacNUXr73pFFqipJ+gg
	EjntEijUgi+9fFpmc1NwJsheAWdt6qK/rcEdH6e6sMNH6
X-Gm-Gg: AZFdTZd7+lQ6zHL/Ia4Xt+5C0avFE32V+F13Yygo9BX9IY3RyvSnVnmgUm4m1XE7ndT
	eP2LEa3n4bb72FopUXYg4GwfUoJoryINauOGKgs31ighJ4wlxoA1V/xJXRo9zJx9Yh0wXW2p8nw
	JB5fEmio0TMqztMrVTOEmNBJdteaAi0aS8qPzU6n8IbP3tbsXkCtOmOwg4xZE3g3RUTI6Q5P4Cq
	3zkEDOEMZ5Q8ZsvA6D+LrDq5IoAjiSmFObsNpelAs4O9GdhrQpGGTGLVrz8l4I4uYvuMROZkLvD
	rzUswfTH4WHyYN2FVMFG/YvEReZ9TzeOI7EofSZd5tbdjZ9iHEqNb/61CY9t/d4Uyj4QXbeZBGs
	QfcvBMax3BhxVSHxzqD0PMHF7SdJxVuTZ7jAzSC3B6xAQfbN4uKEYY8qjANUcoQgjaQNcOu8Xc7
	+K1zsxcyDrVJ8xSsaz8HFAQ9Y9/3d6C+mpAkVz
X-Received: by 2002:a05:6102:14a8:b0:7db:1584:4987 with SMTP id
 ada2fe7eead31-7ddbffd8a49mr2832091137.8.1798136107187; Thu, 24 Dec 2026
 10:15:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev> <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev> <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
 <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com> <376a6105-9d36-4041-81fb-649b1951e5b0@linux.dev>
In-Reply-To: <376a6105-9d36-4041-81fb-649b1951e5b0@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 25 Dec 2026 02:14:30 +0800
X-Gm-Features: Aa3M54oO3YuF-CYum-KPBzgSqx2kEtCHmOgQoHwPNQYU_kZDc5E-klCQxhos0RM
Message-ID: <CAMgjq7AV3vHhZ=uJU8EVf2839q1KvU41UY71poidm_De=01wWg@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, 
	hannes@cmpxchg.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 8:24=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> On 23/12/2026 00:28, Nhat Pham wrote:
> > Just to be clear, before swap table rework, it's *always bad*, i.e
> > either way we're paying the full metadata cost, which is statically
> > allocated.
> >
> > After the swap table rework, we get to be smart with the allocation str=
ategy :)
> >
>
> yes!
>
> >>
> >> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
> >> also good? I have a series for that (discussed about that many
> >> times... plus the recent objcg_map) but considering the load of
> >> ongoing works in swap I deferred that swap table shrinking series on
> >> propose to avoid more conflict, and pushed on other parts first.
> >
> > Always good to reduce metadata overhead (to save it for something else
> > *hint hint*).
> >
> >>
> >> But anyway, having a smarter swap_prefer_free_cluster looks good to me
> >> at the moment, we can always simplify it later.
> >
> > But yeah I agree. I think this patch is small, works out of the box,
> > and is backportable. This will unblock real deployments.
> >
> > Let's just land this now? :)
>
> Thanks! I will send v4 with Yosrys' guard(rcu) recommendation in the new
> year and hopefully that will be good!

Sounds good to me too :-), I'm trying to lay low on emails a bit while
most folks are in holiday mode. See you on v4, I'll check that out,
and happy holidays!
