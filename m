Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847931;
	b=pE4VXFYOrAPjyZdChdAJmrAk6bE7ZjwijJHilXcCjV9EAKEh5KH5XeIN0M0m+CkX/ypE
	 iSZpj+qvH0+QLUZY8yhwJXK1K6/K5a/nEiDgXtcv8pzvb5PCf1rfJ3RfSTb3Rne3Ef7qe
	 vKbFSHlWsskuSYRdAliuKNtfDeqX1A48DB1Qu/t+SWP8q+LH9oHpHEj7SJvPaFMkqvLet
	 6ZHVDMJw5sed5OjLvem/SDW6YNjWk8ID+AVCY+TEKP9lLInOub6t8qfo/KT+2DjPea5rY
	 m8Aw1pfVkqK0QrGUFxkPJ6oSmOAUP6M1qgkPqacFVCkgx2ZBN1wwORlpBPjQIgLyTXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PxMI7ruqaJNv0U2vxYMCOwckkaa+Nw5UWxZvbRW83V0=;
	b=wmP6I5RP+MPbA3uSBw2uHbz/QoCyE7g3Cr4s2b4Sp4Yckn1tALBM0oQEiIaImOadPygR
	 G7IMA0J5HgiPz9V8Pnk6NYzE54cooeJcD9S4q2H7nSBKowLZLN7wLXN8+drQHI4evjGgT
	 3NyQkpsI4ukwWu8QhpRRaZFWveAd1I3AgasFWsOmnSRcLOn4xYIAXrfGx1ALgkVGPsFOQ
	 li1HcDick9KmmOaqerM0AFXx4p9NaU7DcuJElYXItr7CJiRzUbqHFLHxO74bdXb3SRWkd
	 KkKhyAGsQAZDrZum4TBdHgztVkCR/OShH2QwdgMxma6bspHmLjaakUo0zSO6l8VTd7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VQHTqdVS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962C9606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962C9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VQHTqdVS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so517103f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797847929; x=1798452729; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxMI7ruqaJNv0U2vxYMCOwckkaa+Nw5UWxZvbRW83V0=;
        b=VQHTqdVSFZ4bdR3HvbOpMJKq4KkCKlQi6OqYWXi5pkY8GW2QAmsSj6jWIwN4UTZlKm
         QxRQZSv4zpRkyRklSmk7dcHCo/kIckOSimGZubJ+rGZHcf3W+M137aF4ObUn2cb7e2hx
         4iAYXZgTiJwafa76cPQWhfpFC7Ou62V2Dxr8U8Z9jlvnpBDaTw/RDDDYCOCrFXcQLu9k
         +LvbMqMa9CbrwUJyKOCy0glVm98yJyd98+KakHBR7f1fUpX2TvlPHUG/J2PU9ewx3+Wy
         pm+4nIojvcPiB0wm2l58eFtDGJpn1oaw+NgEDHEWSASL1Jw7l6HOXJ97OKilwRD8KzIA
         rVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847929; x=1798452729;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxMI7ruqaJNv0U2vxYMCOwckkaa+Nw5UWxZvbRW83V0=;
        b=IGA5bIJH6sUUFINiTwrTzs7F/JyJP8L2ahETVktziOVNmbenIYIqa4sSZ7mqW6rvR/
         7Q1OvxZ7S6QjDvvlPg4ZUmFDyxqwn445huUhRPUyO59WQqZOQnMmhb27Bx7oyOVv4Nho
         GX8X4bwDAAfLJqEEEZq0ndk4sx2awW+Y5cD7PtdTHpLZUo5roVJrhxpTl9FxRQdL8QmI
         qwbpCMXr4kYcA3kL7ip5Zv+wyWNd9Kkyz3ZaAEoZdR5cnlDbez6MimT3+1JgscTlwW7r
         LEJsvrOj7OA/WUMQKdrlUX0nGuROdb86qr2tgtRKaoO4PjZ0G1bWgBlYdlpGbc5aYidz
         /kaw==
X-Gm-Message-State: AB4q+uGHW6LIH4vN8BMIp80C4O+F8p87Vjt7cUWpMAfJNv+MORSstKnw
	fNj1B/pGiZlGeV01F8yZ2vzjuimcOUxf3SlOQDanxzkrhspi3D0osJ1oNa06UIOdk1/N9tcJFXO
	a1irYU2g=
X-Gm-Gg: AZFdTZensjOfj0ORynSPKxj5fVsofCq5FT5hFLDpJb/18zjvEUxV0p5qOywW5pzQOHn
	5l+ogn3zeQujcYgleUj2ypwGcc9dJppnU9K3MteFYjD3nltNwZWIRHj/6mfL4Z7e/07vBW8vt9W
	s6EA9dyKqwtbacaYuNyrz4856jSbvf793ptFQrR9MOoFA7DKac8M/PPTd7GxXk/SGowN4B16sUc
	M6ez2e+jaFPCS5sAX10ujOt9UHi8fyFiUY/uHF8QQzgBFODdGbZSBA5otWdyRVD/e4VPgH2bZga
	+XEIvUCr1d5X6hNbHnno7yPslW9L5zo2EwwCPF2K8boYvFcihW5BvxB0F2iJ0BMt655XrhtaIps
	R0WJ3+dUc9YFOKhe5oAwSAK19RG5twhD/ZKWydgDTvVg2xO2wKiM/NxucSXz9gTLkvka9hE4b2g
	JNeGwKvu0BLIVC+uHm0UXQP5t1XfXakojV3vXNr/QKvSV9pCuD9EsWN9nP+ws2eAsP+m4u5PUA/
	EOjoT5HSoW0gbCdqOU0cJeusnp1wn+7kCOnNvSJqywVa1HOQlr92M4xRipEU6THaB1JowvE9heJ
	/gxhI+eLQayXtJgCj41v3ccXa4aLLe7vzqMZtItTg0nHAhcnzo6nDQWrxEw=
X-Received: by 2002:a05:600c:a307:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdc9a2abbdmr11306215e9.24.1797847928210;
        Mon, 21 Dec 2026 02:12:08 -0800 (PST)
Received: from localhost ([2a00:6d43:105:c401:e307:1a37:2e76:ce91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm17309995f8f.47.2026.12.21.02.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:12:07 -0800 (PST)
Date: Mon, 21 Dec 2026 11:12:07 +0100
From: Marco Crivellari <marco.crivellari@suse.com>
To: Tejun Heo <tj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Michal Hocko <mhocko@suse.com>, Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH v2 2/3] workqueue: Avoid CPUs outside wq_unbound_cpumask
 for WQ_PREFER_PERCPU
Message-ID: <ayj2yURAK9xQFNHo@linux.fritz.box>
References: <20261210170725.895691-1-marco.crivellari@suse.com>
 <20261210170725.895691-3-marco.crivellari@suse.com>
 <d582bf1a52a966559dc9b6968fda19bd@kernel.org>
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
In-Reply-To: <d582bf1a52a966559dc9b6968fda19bd@kernel.org>

Hello Tejun,

On Sat, Dec 19, 2026 at 05:56:29AM -1000, Tejun Heo wrote:
> Hello, Marco.
> 
> On Thu, Dec 10, 2026 at 06:07:24PM +0100, Marco Crivellari wrote:
> > +	new_cpu = cpumask_any_and_distribute(cpumask_of_node(cpu_to_node(cpu)),
> > +					     wq_unbound_cpumask);
> > +	if (new_cpu < nr_cpu_ids && cpu_online(new_cpu))
> > +		return new_cpu;
> > +
> > +	new_cpu = cpumask_any_and_distribute(wq_unbound_cpumask, cpu_online_mask);
> > +	return new_cpu < nr_cpu_ids ? new_cpu : cpu;
> 
> AFAICS, this doesn't select the CPU correctly. The first
> cpumask_any_and_distribute() doesn't look at cpu_online_mask, so when it
> picks an offline CPU, the selection falls back to the whole mask even when
> the local node has other online CPUs in wq_unbound_cpumask.

Mmh, right, thanks for pointing this out.

> I don't think it makes sense to calculate the masks on each queueing
> either. Maybe cache them? e.g. One cpumask per NUMA node which holds the
> node's CPUs which are in wq_unbound_cpumask and online, or all such CPUs
> when the node has none, updated on CPU hotplug and when wq_unbound_cpumask
> changes.
> 
> Selecting at NUMA node granularity is fine for now. We can make it more
> complicated in the future if needed.

Makes much more sense, yes.

So if I understand correctly, create eg a:

  static struct cpumask **wq_prefer_node_cpumask;

Initialize this on:

  workqueue_init_early()

And update the mask where needed (cpu online / offline and cgroup
partition change). I will introduce a new function that will be called
on these locations where the mask need to be refreshed.

Thanks for your review!

Marco

