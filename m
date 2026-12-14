Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.125.252.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223340;
	b=wEqZJyUIPyL0yXiubCMAk7QZzno1WXfvk+9FIBXpSzVUsgN0JRMuFCgm1Grbz8XMdN9c
	 6toVliOTOxU51p+0n/6/K3MpB4YotobskrE8czUqNagYsiwEGQooiNrxrB2I5G8lxdWI/
	 VjRUEsAkZfBCU5KcpV1XDFCqOzOdEz/I1/xsQmgzxme3VPdYQitxA/C/3aexhdage9vNL
	 ejTJJ/g+kE2+KvdKsfZRBCGGEWeCulTpOzH4M6u5xBcBCtR1TNqhG9hIToUUp+0Ckinio
	 qmgJ2w0Fcm2HPIzWN0fSs9Nfsj2r9p909ipVgxNs+XECgDI48UUXl/2ejlRFnMjDcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223340;
	h=DMARC-Filter:DKIM-Signature:X-AuditID:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent:X-Brightmail-Tracker:X-Brightmail-Tracker:
	 X-CFilter-Loop;
	bh=sPL7LyLMjxiUl69I32HjacSd0yVK6zZXa1PQPC0YTu0=;
	b=SgQX7+mq/XRZWB9wjrmw8Xus0j9VVM01xVtYqt/ssg/H7vEyWVBbFP68l4ycOfbwiHJM
	 1zncwyi0m8DFoSlL+dUO6o79Aa8Lp+PLBSIzIvCdgDf7e05aedL+HSHUi+pUdnd18JT2b
	 d6VjzBgqjdZvp4ynWZk02cRthXNMAGHNk1B37CinkA7QBQ0UpslQMkurRtb7ILdCcqlwS
	 tcNEfuuZiChfrG9LP4FYs9lUHyyaxDzxxpLBr6xyj/8xstFfw941C5+pq2Uk6m1hQWlyZ
	 ACE85iLHxzCx85nl/Iwj3jT1NPU4wh+mdfIfHwPNj5lf1pcZ+PRdOdVA0XOBpIH9CtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sk.com;
	spf=pass smtp.mailfrom=sk.com;
	dkim=pass header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=IZQBlPop;
	arc=none smtp.remote-ip=166.125.252.92
Received: from invmail4.hynix.com (exvmail4.skhynix.com [166.125.252.92])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87EB3606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sk.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sk.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=IZQBlPop
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1797223328; x=1799815328;
	h=From:Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=sPL7LyLMjxiUl69I32HjacSd0yVK6zZXa1PQPC0YTu0=;
	b=IZQBlPopA+h4vHN8YFTLlN49vdKbvgjTD8Az8HmnfyQYcOSZgE3MJMKzBp6A7oHm
	rtvEWAVmsEtTw0w/xJ4VwNiOKnPsO7GzZObKZLmMHpq2AmBPgKcKq0tgUGTm6cGM
	/MmBd3m6MD85jQ7LIZXiYRYiLKLMcewdQdmZZ09mtYLwdtI7SUanDXVnQAEvvaIn
	agvDJldGr2V4SRnkd4ANe3pjz7ZYh0MZPB/Mjnng+qBEjb+sYnwvvXrmK6Rw5fZp
	5cNbfC8ptKv+wtV2gBPwNW7VzfscHsYDjo6WzgkdEmlnVJVe9OwrJUMcwrQwx+vU
	BU74DPhfEum7Nj9WCSPu/Q==;
X-AuditID: a67dfc5b-3ebff70000009fae-90-6b1f73a07e09
Date: Mon, 14 Dec 2026 13:42:07 +0900
From: Byungchul Park <byungchul@sk.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, will@kernel.org, boqun@kernel.org, longman@redhat.com,
	max.byungchul.park@gmail.com, ysk@kzalloc.com, yeoreum.yun@arm.com,
	kernel_team@skhynix.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] locking/lockdep: prevent various lockdep assertions when
 lockdep_off()'ed
Message-ID: <20261214044207.GA7774@system.software.com>
References: <20261210042209.61301-1-byungchul@sk.com>
 <20261210083306.GF2668564@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261210083306.GF2668564@noisy.programming.kicks-ass.net>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFnrOLMWRmVeSWpSXmKPExsXC9ZZnoe6CYvlsg43PRSxWbNzJaHF51xw2
	i9PHTrBYXJjYy2px6cACJovjvQeYLFrumFrM/WJo8WX1KjYHTo8189YweuycdZfdY/MKLY9N
	qzrZPBb+fsHs8X7fVTaPz5vkAtijuGxSUnMyy1KL9O0SuDL+LDrHUvCfreLE7a3MDYy3WLsY
	OTkkBEwkJlzeygxjf5y6nAnEZhFQlTi1qo8NxGYTUJe4ceMnWI2IgKbEyrb7YHFmgVOMEjtm
	14LYwgIJEi83HgKr4RUwlzjetJsFxBYSKJI4vPIgE0RcUOLkzCcsEL1aEjf+vQSKcwDZ0hLL
	/3GAhDkF3CV23F3OCGKLCihLHNh2HKiEC+i0A2wSq94+ZoS4U1Li4IobLBMYBWYhGTsLydhZ
	CGMXMDKvYhTKzCvLTczMMdHLqMzLrNBLzs/dxAgM/mW1f6J3MH66EHyIUYCDUYmH90S/XLYQ
	a2JZcWXuIUYJDmYlEd5tYvLZQrwpiZVVqUX58UWlOanFhxilOViUxHmNvpWnCAmkJ5akZqem
	FqQWwWSZODilGhgrWKf+X9fSubPHaoJI95XNdziVkowX/K+7m2gvbV1idWXNBL6fqsvN2Wpa
	LbMuGK34tfv7iUTXay4NNWlGTzXNTQpT3s4UXvXeR3TaQ+fQcyUrEn0WXbRpyL+8ZA/DiruC
	um9lZWMkQtcZ7Ko5OXduhy7ngqU6J2IefJ6+adINe94j9z7+4bypxFKckWioxVxUnAgA+6tu
	NHoCAAA=
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFjrHLMWRmVeSWpSXmKPExsXC5WfdrLugWD7bYPtzVosVG3cyWhyee5LV
	4vKuOWwWp4+dYLG4MLGX1eLSgQVMFsd7DzBZtNwxtZj7xdDiy+pVbA5cHmvmrWH02DnrLrvH
	5hVaHptWdbJ5LPz9gtnj/b6rbB6LX3xg8vi8SS6AI4rLJiU1J7MstUjfLoEr48+icywF/9kq
	TtzeytzAeIu1i5GTQ0LAROLj1OVMIDaLgKrEqVV9bCA2m4C6xI0bP5lBbBEBTYmVbffB4swC
	pxgldsyuBbGFBRIkXm48BFbDK2AucbxpNwuILSRQJHF45UEmiLigxMmZT1ggerUkbvx7CRTn
	ALKlJZb/4wAJcwq4S+y4u5wRxBYVUJY4sO040wRG3llIumch6Z6F0L2AkXkVo0hmXlluYmaO
	qV5xdkZlXmaFXnJ+7iZGYCgvq/0zcQfjl8vuhxgFOBiVeHgd/ESzhVgTy4orcw8xSnAwK4nw
	bhOTzxbiTUmsrEotyo8vKs1JLT7EKM3BoiTOO6f0X5aQQHpiSWp2ampBahFMlomDU6qBcbXU
	crYHbgea42/57GXPX7pluf475UV9MdPfbykq3s+2PTr57evHXbcjSlScHjxeGyYt/yJm0pe1
	W/y4HU9E7LFZ1LZ77s8itcmxbCck+mfJyk3Vr0mwlk0/yvvtWpTyP1EnEw+5s1n23wU9XhQd
	EXfy5I6psTLhuZvaduFAYPohrSN6vyttlViKMxINtZiLihMBCpdW22ECAAA=
X-CFilter-Loop: Reflected

On Thu, Dec 10, 2026 at 09:33:06AM +0100, Peter Zijlstra wrote:
> On Thu, Dec 10, 2026 at 01:22:09PM +0900, Byungchul Park wrote:
> > lockdep provides APIs for assertion only if lockdep is enabled at the
> > moment asserting to avoid unnecessary confusion, using the following
> > condition, debug_locks && !this_cpu_read(lockdep_recursion).
> >
> > However, lockdep_{off,on}() are also used for disabling and enabling
> > lockdep for a simular purpose.  Add !lockdep_recursing(current) that is
> > updated by lockdep_{off,on}() to the condition so that the assertions
> > are aware of !__lockdep_enabled if lockdep_off()'ed.
> 
> Where is this a problem? Basically every instance of lockdep_off() is a
> horrible hack. We should not legitimize them.

I found some cases that cause problems.  However, I understand what you
mean.  I won't legitimize them.  Thanks.

	Byungchul
