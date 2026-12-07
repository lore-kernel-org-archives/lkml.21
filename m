Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660436;
	b=fILIRaK/fn0WeOWQWowkOy/ws8forRm785k4zsCvZkCceVr0L8qzF6TxNYcE9PckC881
	 WGd5vN7elUX0luM+q6Mo9aLLKlfNuNS2PdwPSLA6Yre8tKT4S2pujxZKbNpiyY4/245Mg
	 gytMsMYMXkxEXxnei2/oMo2IRmu7keakElgZ07VQlgxSKvS/MFeRKQ8wGP77ZjSLuyWQI
	 FsnNTVpzoBOaSdndXRqnV0+6WWW6XdAEsTqKelP5wwO2yn6FhRERXp7ytKXdT/BWpEwWA
	 Bcof+gS2vw3X4mcbOfIZ8b30g27Jiz76RabK02qy+jdKHorBymbw/VBOIVYFaUegXTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=GZDNXZONS2gNTsa6i54G/DMKwVFzN/aB/seMc2feC5c=;
	b=B4K3IzkvoipJh3g/xpzawsZrknw3259sfy27UkIgDDhH7ZdPRSgPuJhoh5RpBIzg143l
	 bdmvqUXvqUThFrWXu4bDQJmIPwUlFtlfh9oMkCg27pMJGXYdjcOimzFCf3JDyOIjnDkcc
	 GmVJ37d2Hy682DxMjV3D1JEYUkyHFOGiZklvDqOkB44TNHZiFzaxm9C3kzxxaMjqUTVcJ
	 DdnJY5MKeHEWfBAVUo82HQwaRu0TFUvk3vV/abkar8QlMiXwzVh28LoWehoru09XKE1cu
	 P6mo618AgpQZLd9LdT9UKFV5/aeSsd/BjMKA4sIpjcvKR/if1Uv/O+cmSFPQFvOON/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=LAfgMOSX;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CB0606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=LAfgMOSX
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94961ed97bcso386993385a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796660434; x=1797265234; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GZDNXZONS2gNTsa6i54G/DMKwVFzN/aB/seMc2feC5c=;
        b=LAfgMOSX1pJxbHc5bvG7Kiwbsr9qZY200eZs6I0ka0Nj4jZZQCnfBtjW4VASDUjWl5
         fQGrO5k/gCL+jipL3GSDpzBfGkTMod7YabbnkNQmqfRj+gJiQlc3s7Uv/AfF7PW92Qbf
         ve06/uWFcZ1Y+4HkAvMWF/EdY3jQpcGB4S4Bbe1Acza0epSKXg8D86jFDqSxSua1EIIm
         wpAXSUrON/hv7aAIYEcIoqBqbGyHFgat9swbqUTcNbuvjtx0bEu3Aeb+AVdYg7vg4fnS
         nj77WCuapZEgHWq6sn1VRsfyBNqxo4oxsjQj9zcO6Xb+2rmMsw8JHNhmna1iLjWkwurW
         DknQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660434; x=1797265234;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZDNXZONS2gNTsa6i54G/DMKwVFzN/aB/seMc2feC5c=;
        b=u4anA3RicTVxzMwxrZA/SR3LmHdwnxOqibZ39PouMiltvP2KFk+l+D2Cktw7XFhIbZ
         8jn9Nc2yjyPzlL1qB0l6xrDYBy9UnSn7y21rJ1H0ejbSttR7M5/xhM1KJGtPSlPig3D3
         PX88PWxjSj6TFRqK4Y4KGixTu/X0e6Vk2XNBbXXqQ4wCUYl7/nnbRBuNrXIVSt4oozDc
         D2HecGg+4vqTykOFvXSjYx34r23SoYkyRWLGNGdhwnXG2uSwfxYEOwR3gk5aJulwlFwg
         7y9MNqfJrjXLvZQdIP52taElyBAx+m7dVS9SPFbWpJ3QioXwHpopckGCIFPCkwBHpf6c
         XYmw==
X-Forwarded-Encrypted: i=1; AL+hErEdbM+K0XKDjhy19a0vgzBxKYXJEWdIhqJMesvjKXoslBqv6OiNvBfpDHHGZ4kfMx8Xm+tnA6y1dsjtbq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AMQJu4ezRU596sSVHT+Aly/9nyGy8E1BiL3YLXpvJZhg1XU1z
	QH8B4m7/kdIL9hqHBltEhL/OPlZVWAjjgYIUvI3OSDzaS/kBCHrlyJAETHchJgHw0bk=
X-Gm-Gg: AZFdTZfS0aFbATNQUSXbHCEzO/bUPlul5EFGpZIQ2l3dk0olinG2S/2iD87lpuK+5H5
	wiGxEIgC9JlKiyewgb8g0yOJUnp8V03q8bJm+nwec6aBsnrso1nbl5ZwxY0KaOegnc7mLdmC7HH
	vDqwV/inJtj82lxWM6CBeS4c/TZjmfWMJXNWfwTp6lNnt703H6E80mZOmVr6gD7vbHiSjJTpve5
	2dwRUZUxn1U2wnbnm7q/dC0trckCRS6+z293QNb32tb7Zyw0IQAfD+/DoWE3edYSzeVguCe1kdJ
	US50HTQ2L5s6Yb+JwkMAr1SbiKY+SsyxYvGvEPDV8cvRvzJijsrOF6Owdm8JpNwWeRHyndIYdwl
	4hDYoltrJvrcf7PkSXwh9gzviG8ORz4GAWS2Ec5xUrhnkbxVxv0iFpZBVG997I594XbvbJAjyrh
	V/Z+kfnjyKDRsQmAYrIwBPp8cB3ZSsGPPPqmPrG2khMviOBUOo9PCOYkPDa4WTqoMKUilAOXoLF
	wa8X0bR9PQtRhturMggjakJcGoihkUmeIVdflg8BwGEFWXlyBPjJTzjnv0rw+Tj7ix9T3T/i6b+
	CtVw+KB7zLKpEWUNuy+ZW2j/MIOPJW3/cPvxx0SZv38FoLhHbuWHzZ3Wi1a1uX1avOLf1EKOo3M
	a7UVoRFm8
X-Received: by 2002:a05:620a:172b:b0:945:f0ca:436a with SMTP id af79cd13be357-94a8269901fmr1601089985a.2.1796660434402;
        Mon, 07 Dec 2026 08:20:34 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm957536385a.16.2026.12.07.08.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:20:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Zi Yan <ziy@nvidia.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
Date: Mon, 07 Dec 2026 11:20:32 -0500
Message-Id: <179666043235.2841792.13416252302668729373.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 10:13 -0500, Zi Yan wrote:
> On 6 Dec 2026, at 6:38, Qiliang Yuan wrote:
> > hit memory that cannot move, and keep such tasks inside the lowest NUMA
> > domain around their preferred node, in NUMA placement and in load
> > balancing alike; within that domain they are still spread as usual.
> > Patch 8 shares the samples between the threads of a process, so that all
> > of them get the signal and the protection, not only the one that ran the
> > scan.
> >
> 
> It is unclear to me how these “counted as faults” accesses can guide NUMA
> placement. It sounds to me that these accesses are used to identify
> tasks for your NUMA placement policy. Basically, you are trying to
> 1) identify which tasks are accessing DMA pinned memory, and
> 2) place these tasks based on their preferred node. Am I getting it right?
> 

My read of this is that since these pages are ignored, the preferred
node becomes the default placement for the task.  If these pages had
incurred faults, it would have migrated the tasks because the accesses
are highly concentrated there.

this seems... reasonable.  Though a lot of the sashiko feedback is
essentially "this is a highly inefficient way of doing this", which
a brief look at the code seems to reinforce.

-- 
~Gregory

