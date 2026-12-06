Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596268;
	b=Yd1CYDUFY3PZvLYvw5c5PlBl/ocEcY1sk/fyGJzbTjfu+lDC4ynkJ1E3mZhGaplFMXGq
	 ELFFlteyBIwx1o2vMIa4saPtzbAb2EW9xJPxSWeGS4a/TFoi+HZaEHRiuB095+2KI+jJ7
	 6iJviTb1Si6RF2J1EkPgtLCc4nUd3PqeP1sXPJZ7HkEjBdrnp2YEtD4DtH3Hs5QdufcRU
	 zrk2hin2S2Q3sXoA21bCFz/oQrxrKwKTfoRUp43pz169kAdboLbReS1qKneMVDP9SLyDI
	 oZszDq+mjZ9Bq00XXVZNL+VwYLeyr1cglcXzAt+tqij0q0Jy3Tujr7m1pNF7nlflgvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
	b=YwqowiHLYOstbJQ87tRZPInsdkr+shjxxDAw9XEiUoRC6tCRmBm/P7bfUpzXCvxhPmku
	 sqtBGv+gYGTLDI4Kqn0++pNx9o+Kls8VVnrf/6bQmv1A/Y/zL/1Lvb6fwdaM2VsbJX++y
	 sc87FTnRE8ZTRZYBjS2L67Y8/zhspS86m2yU6rW70bkG84PY18bZFuJLafYPWHOMusMGX
	 02x7UkWpFGM4+4czyNKU1aLuv6SozL23KhdhQjCsP0KhlqI7SgyMif0gE/BmiTPyglVAS
	 Qes0ktaeN3WU7cXSZvghaEikMsyEzJfYfPwSH3eMjIf0Vx+TXhcN4k+By5UOaKIqstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=diSa3LlV;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28413606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28413606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=diSa3LlV
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4cc095c0bso7660277b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596267; x=1797201067; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
        b=diSa3LlVIXrD1GaT7FnfJV3AAEZ0nxJsaksUcsN0X+E+TjO/pMa6eIAjTGzE0s4IIG
         y5WBCRM3LR0AbukcvAZdCSzONBpkgzAK30qmZrYIbloVTT5EZ8iZqF4QSebmQdr9qWiM
         1wyuM9EZDItt13gUBj6ZHEPG0aB1OX0+IR5IE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596267; x=1797201067;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
        b=dkuqkRKwx4BXi90B2UC90RhMlajneu2n47CuQRvb5zThZ4jc6TkcWJWW4WuZ3CD2d1
         pNZJpVeJckGB0rPpYpRZ5BAHYBHtfeDmJ6UmwfxbsJD+mkMNFTr1j53wRbZzzjEylJe8
         TuETA9T5hS8N7TpSNuwCpw7GLyLnyg1/dcpz+f12gGR4Zn8UYdFsmIZAu55WubxaQcpX
         NU9WT/fmBmtSbqDI4jPTav0FrdzpaUEwUPBeBf54p9UR7C70qYIXAN0rBWMqyiiKgTLw
         moDpyHv84wCpLOReVQwor5alfOkJbAj7upWZyzED6q0BEjjfQNi16pyrE6JMkL85Tckm
         fo3g==
X-Forwarded-Encrypted: i=1; AL+hErErA29/0rsH8Iort4G1W0nNNWpgt9tSo5ffuXMgJvVOv79IyLs6AvyUbdd3gDlSYqpCmy2oVcrNuSmcLgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyxF5ChpzQTKxGl5MafC2c0mPzQpHdJ/q1bzRB+GkP40eSvnuh
	7mVl+tnohETJ0ocIgxLK8Nx7p3xOvTxoWdqKtsQ16BEDmdxuiLENNf2jnDzeKe68MUU=
X-Gm-Gg: AZFdTZdX4hkSv/i5pE+Hzb7rTL3zKCYj0jKPXxwqTH0Sv0chEbYgqb8Vq4TDZwGMQkW
	qB32QPbr5m7TEdJSFgCJs7AiBlYN9sZJRxAcpzEV1Pe6XIgvCRFG+YWEx+EYaqqlLdMm3ej5geb
	Or/AtsNTCXI2lZMMXtj2GA9U25zziKAbRLahtJfRQI0hr2iEqn5DRTHBM2J8GF3gvpLwJoTm2C5
	aN65O10sjvCat7Ayo16tzg5GXtDNmAsTZv2qjQ2spRUmG1HRqxP/nBw6R+LiXdV/6yufKWGnnfQ
	xqUUSKyWzaNXEcbsBg3d2Ilds5sfhyI/AQxXzxFaFlP7KilSGbLCNuqTnUyzwidhgedqxep7hmJ
	4azyUXdNGRJpwkj0kmiWnWCxuOS9Cnu/3SQgCbxf9SgHObO8NxB5yjbixV/h63WZ4kQZ2N8m9Jc
	9TMFvSRPy1YkjjxjaqHS9dQqBZrkTEFN2Aez20JuiqnvUmdcErBBUhY3lfxF+9DJiYjUHw5emmV
	QPnPmZ3fWt/rSJFy6PP+7z/FzjAsvw6xHEJDWMNBd1UVHw/BMMJ4LvcBfEdtpFLutKvP/XBOZF1
	vAVxk8S2bmcBaYnLEB4TATdNEFqUt0+660vvxkCnH+OOEgC3uD8aXRJ/3gr1bhVUxK2yDfAOgAT
	5c1LrihzrPn6VKivV/srIbTjiPBF2eWMsbaj75ZCllE6UfZ8Xu27kUxT4yGvZ1Q9ifiJzK7pzfi
	F+MtMI4AWsvCzaAkpNs6PwDIHQxHG4AQgYj/oh0nDp+YBoK3luKsXJbWWTOkVj4m9+r+j1rYfYI
	YMXvFyP6c3v2mU35Q3bloM=
X-Received: by 2002:a05:690c:dc4:b0:8b0:a8cf:f442 with SMTP id 00721157ae682-8b660de1a2fmr30493817b3.64.1796596266935;
        Sun, 06 Dec 2026 14:31:06 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37662567b3.1.2026.12.06.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:31:06 -0800 (PST)
Date: Sun, 06 Dec 2026 14:31:04 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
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
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <2vxzmrqmtt86.fsf@kernel.org>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name> <2vxzmrqmtt86.fsf@kernel.org>
Message-ID: <axXiKILnxEX0Hz5P@chrisdown.name>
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

Hi Pratyush,

Thanks a lot for your thoughts on this, I appreciate it very much.

Pratyush Yadav writes:
>Why? What exactly breaks due to bootmem size? Did you try with Mike's
>sizing fixes?

I just sent an email going over this a little in my reply to Yanjun [0].

>If you only do large preservations primarily, like 1G, this idea isn't
>too bad. With a large number of 4k allocations though, the performance
>really starts to drop.
>
>For the VM use case we have today, I think that is fine because most of
>the memory is in 1G pages anyway. But other use cases that need 4k pages
>might suffer.

Our key users are VM hosts too, but guest memory there in some cases is a
shared memfd faulted in on demand, not hugetlb, and shmem THP is generally
off, so it can definitely consist of 4K folios. So we certainly need to be
mindful of fragmentation.

>Yes, if the changes are simple enough.

Thanks, I've just posted an RFC [1]. With it and Mike's fixes our 64GiB
hosts reserve about 2.8GiB (twice the 1.4GiB in [0]), about 2GiB of it for
the memmap, which makes using KHO quite a bit more realistic on our fleet.

As an aside, the next kernel only needs bootmem for the memmap if no block
is free of preservations. I did a brief test with a 4GiB guest with the
node's area set to 4MiB and the next kernel booted and took 46MiB of its
64MiB memmap from a block outside bootmem.

So as a first step towards discovery as the primary source, would you take
leaving the memmap out of the sizing, with the old kernel checking before
kexec that enough blocks are free of preservations to hold it? Its size is
known to the old kernel, unlike the rest of early boot, so it looks like
that might help here and not be too finicky.

>Here's one thing to try. Currently there is a single global bootmem
>allocation. This means on NUMA systems, one unlucky node gets the
>allocation. This node has more CMA memory than others, and is more
>likely to run into memory pressure. We could spread the global bootmem
>evenly across nodes to reduce this a bit.

With Mike's fixes there isn't much left to spread :-) A 4GiB guest with two
nodes reserves 364MiB, and the global area constitutes 4MiB of that.

I _think_ I should be around for the 14 Dec call, but if not, I'd love to
discuss it on a call in the coming weeks, holidays notwithstanding.

Thanks again for all of your thoughts!

Chris

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name
