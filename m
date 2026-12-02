Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229562;
	b=XoLfQ/q9GUXwD4uMCV/pJu8KwCBO0/+dK0vG6/L+Z8WY43WowrA/IZafXVMegEtFc2Z6
	 UPeTAud5anSlDXi+VqTciLL5wfyPvrrau1GD8ns8R9YA0AfTtqtec5kieqGytBDBySVvy
	 4b3QhdRocbX7CFTZpRVvqsqK+a3GyRyQC98Ixt2Chg0xM0B0zJkbdlYs49N6q1HuRtAMp
	 xpeyqpZf9tGA3x1mx2s9vGTUcMoTv1j8uXl4luZPxFFjuUyub9Wc+ZvfGquy1Cxu4XMbQ
	 hdNwXj7tholBYFL6qtIAW6ABhFgxonrXGPGj7NtdqHrL/BmVld8nHtycBLOebPmKT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
	b=n/ue6QawhMXqvclH2nGDZx51yjZW/oKEig7ld2j3dxIz/D6lBKn5cEeHmNMlrZbAKk1c
	 T9N86lVlhTG0UzIvRxcBINEmWZ9yb/JvSh3c7MXoPLL7nRR0nqSW02UQvHEKhFoyqAe/f
	 Z4rSxS40bVdGZww7brHApiiPUv0pDjJnrDbZPed84A/7Bw/0zpziwA7Fc7uQKJbDXgIKL
	 ewQX4OOjZdIL3kWvJkNXeg+G9+c2Dk6VIn3wIXNHlUvy4+Rorhp6M/2IpCXwQWJv1gAQy
	 ghpW3n+c5nGQs6jTK7xJdnV/byAZkzVTnw5+sB91NcOMuToJ0Yxa3zCPl0rIder6C9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPs8sP6F;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F22606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F22606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPs8sP6F
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so12585385e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229561; x=1796834361; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
        b=OPs8sP6FPVwNzrpY0xbjM01pA1e3XbJF+RGaJCWcDMWwAAixzA4lt7Hj0Rm2ri+b6v
         Zu/R6OCnDJhji2m0Anb3OL5gNFzlJ1BQHwzcdXFD8Vm7tLFFB3iitEKN4TcHAPjZ9+nv
         cJ2F49tqO76lT9v54eg8LE4p/EEuK33hU/wJpKCxvA3reUugdjuF+K/iFD8Z9GBLrQPs
         teq2OlSSd5ydb0b2QSA8MtTWM6MDN/TmSyFE7e4sJWvHov4/QUFTxVBvaYZrEJiFC5iP
         a4CvgWsniVz7SMSSvq6fh3htXfTw3JtD4t//nP/x8YCRZge2WwV/UYKaMqZgIPqQe88i
         zk6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229561; x=1796834361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
        b=sbo9bnvLjValYd+aKvDDFSpyAbqASakWUF/7aCKPYuP8HH6Pl2h+tsvBqv0lpispev
         AHO7cvX9hg00kIv2Cp+yYAcp4Hjul2tcr25FQbxigfz7xcIv6Grdwpkh9CrB9XidffFE
         blvvRcG1GV7H2IYerUbXYazCkuLCumd4LyCIEqngE/DhTwBKz8PNPGP2UzbsVJfifXpG
         2DB6x9jECJ+wvbkRAaoLxWT85TeyxpHy3EAXN0klfphYM5dM62Ae+xlUZ6MkR9KJux0o
         nD7+jTLTDmTsQfV1Dky5gIcbttQi5EWHjlaWHNnr7mFPYo/EdYsjowTJKBTEDGFTpXVy
         pZOQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ6GiE9mlbXHWFrkK3Wfclx1ia+/Wx79cdN5UEXt2vaW2TXFLrkK0x7ezk2iNlwA91/gvlEogSl1I6nwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/a8WE8wGvvY05IeeUjwQvJdPtlC/mp/WF8ZQrROWoVBvJxo0NQ
	xK879ugZPOnlBAqH7fhYAe+99DX/IgXm4NaFgZe4W7qemZCqCYYwBIss
X-Gm-Gg: AZFdTZcoLyyvaLwDbdwWtA1LFTdlkqoSje/m0A7CDMDnBsv6YWnW2sj92aZKImUz7/8
	2aAjaAFdYtZlYtQVO6TBXdX24LYjfWiCGdfo9cCswEy9C37db23pd5NRcKMhiIgz4Q0Bi4n9RBL
	++GkMdo01pSaNYXA2avvDBLLB1DvzENhVsYy2FTNODiRAd/K3Aixya2vk1anISZ0q7/oOAIejFy
	2cfhAEGdPfsc9aJpChJiOH1kv2DDjga3iq6W3tMjvYoRlHkL9B0FLhxEc1Cgpxda9Uyg4QCmEFF
	G6S//BTG2vWYN1kqOn9ChmmomzQc7GgeS5Tw2ZCgE6qY/V3s0DagA+8jztzLBRUiZvrhjhZMkuF
	JiRh4id8U/GoQOj2RHEJJfFGE0k2nbKpTEzgBidtgF4sk6Wc0NJaa/vmKrHHbh40k6nGbBeOTMe
	AvLIlvkQUa9aXjSaMzTAko4KL3RhvZsk5wUIaIm7MIoF7QciX3t4zp5C0GOY3epKSzbSUWDUdpQ
	1F3EWycPXhohV/iDd9dmM0xP9esBphYSujCUEblUa+M5twkdG06E65uMieBq6xnfbQfS0emOPEv
	IJjVHDrQkPJY80p0efb6Bc69bmmMTa222V5UR86lIn1Bhpar9NqA15U=
X-Received: by 2002:a05:600c:8210:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bb88785da4mr750732725e9.0.1796229560408;
        Wed, 02 Dec 2026 08:39:20 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1163172975e9.3.2026.12.02.08.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:39:19 -0800 (PST)
Date: Wed, 2 Dec 2026 19:39:16 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axA_8qPG-WBr9t0l@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201211018.41673-1-penghuang@google.com>

On Tue, Dec 01, 2026 at 01:10:18PM -0800, Peng Huang wrote:
> On Tue, Dec 01, 2026 at 11:43:10PM +0300, Kayra Cizmeci wrote:
> > Even Proxy Exec. wouldn't help that much. You can't make a sleeping
> > task run earlier while it is sleeping.
> 
> Right, that's why it's under non-results.  This only helps when the
> holder is runnable and preempted, not blocked on I/O.
> 
> > But aside from that if we really want this, I think it would be better
> > to try to make this compatible with Proxy Exec. rather than
> > trying to implement a new mechanism, no :-)?
> 
> For writers I agree, once PE supports multi-rq and rwsems.  That's why
> I asked if we should leave writers to PE and only track readers.
> 
> For readers it's harder: there is no single owner pointer (sem->count
> only keeps a count) and multiple readers can run concurrently, so PE
> has no single owner to donate to.  And the series already works with
> CONFIG_SCHED_PROXY_EXEC=y.

Can't we select one of the readers as the owner?

> 
> Thanks,
> Peng
