Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440624;
	b=p7SuyKpVNxRTgXttl2Kle1DRceA8ngL7AUUNRmDsbTpvKONcm+idLhPOQMhJXX0o7PiK
	 EXzNIUae2u5V5kndvYIwDRJmpYANv2zQWmstYNwgaJ8YcVOpaqMUKqvyWO+4mHks55Btf
	 AsW8vgLlHUT87j7WEsvI3AMQlG59QsjftUpC9E0LK4abE0UjmXG3sYwoTQST7S2OVmZMo
	 WMkswkzKzP9YVhY5cl6oLKEPFRysfOKtt67Qr9ijf9OAyYntF5pg3/eC+BmtUyjiQe+R6
	 l2RJ5kljAOEnx8/SBE9V6FqWKEruqKXfdvY7ofRD/hnFQj1Y9tBZ8dHj2B/lortsCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440624;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
	b=HdnoMbcnYptrfe9+jkYCgBm/FjzwzlIZy/8r/bRJYU/UtIZIy5mgbrulqvznGpIoRcTI
	 c1pNmhB53gMYJFftU2ulJAPP1rZurpVQV2CSuE8Hk6zF4zR0kWqO9SYVButo9LdVjwLJ6
	 qd2Mhz+H//VzbI/aLl5NWUQpaQcO8BrY5ysDxZ2Tdvz9xCGzYhVadtwkGn2sEzvJtbgl3
	 FOSI14CNWHzEo6wcKvVmZlwOP+2qKgoe9h9eEkuAnd7/lkBUyqM6n/O2JNoE8GB0B+mBP
	 n4MqVIZH9en0a8z0lo0FDHLpKMAmWff68uMmA5K0K+ZOqeHntjinzxd7FpgvA/duYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XFUx1NNr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDuKUI2L;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03372606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03372606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XFUx1NNr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDuKUI2L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797440623;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
	b=XFUx1NNrFSoYl4zO9XQBbAyOnyVhUGGrL8WeB/r55J8gUOaEbQ7atQlxHzH3s0zFAXq0Bw
	L5jaYIP8g9yls2XDy8CfKpWPlS5mOglSP6bt1o1cJkJ4u68B4l8G86UEzeR9u6FzOX8vYi
	CKV2soRvTpwdMRxJ1DKw1BqP+iNPmA0=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-249-IeF_IpwDNKqIqlkNTuQAdg-1; Wed, 16 Dec 2026 17:03:40 +0000
X-MC-Unique: IeF_IpwDNKqIqlkNTuQAdg-1
X-Mimecast-MFC-AGG-ID: IeF_IpwDNKqIqlkNTuQAdg_1797440619
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so1522501f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797440619; x=1798045419; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
        b=TDuKUI2LbwzW8PN/aaIBnVa7Bi9rN+/2mS0fmEISXmPS977xI5lUWpuiXQcMVxSIIQ
         DtvFt4l3/J0hadFxBMdvHVbdisTFe+8qpniQNSUeHYd8kuRn8J3FLOeMb7qnKeCJHxpz
         9eLN9yDB6LCc9hm4xPVOQMUmW8p3tIPQYs0VTcqw6wlmEbu6d9/aQ2/EWiUG8sKq6voW
         87wVH1mPvcuJEd58vzehx1vHD3sFbWL45OFmklOadhpM3R0yJylfU7zsc92+DuyUNT75
         zJRiuoI3TYUeD0Mo2z9zzvhfTLVfiIzVcOgMNX69cXao7vN0lF1Ja/OxWSnsB2lBJmje
         7XCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440619; x=1798045419;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
        b=O07pTB1n/EJhjTe40lb6ZAyJ3OXmTLLo538z9lVzK+0wuy/A+iAWi7z8oQB4KANEyN
         4xbscknoUU/pJ9ZXURIVCpuDWqRifFxHHk/2lTok/Q+S8JLDf7PsfOhUW4HcrbaltadP
         hcnI2akxToSK3SlhayHam7D5ER29ei5OR1ftjAgU8QiZ5wVKV3uu+jeKVioO5g26K4VH
         I5dMWV6SX60u6IjjU57KtMlvEgVqWJD3jn1tLzVzlGttN2gYCPaFb5rCqwyPrumQC7VP
         U0321rxHSXEHwpzyV7ZoTDg/BaQU+GXTPpTDUkOfIR9UZu+ou61JMJXgzwH+wAW1lIgB
         DK2w==
X-Forwarded-Encrypted: i=1; AL+hErFRTKttHxWSXyswQoWFaRd3UsKPaRN91DdS3FMDTn0PeUJ2VjHaDOvz8b5mI5QJ8+BIOuiZUWRNd6C907g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrz8co+HQaGsCzr5zO6xTyrsPZEj9T7tgRJQnO5swKmYu/yx09
	ldh0WS/7ISci480exUN3f6XwdvDH49o8aaqgi0UpPtzpxZph153IsM/os51uQ/cdw+fGJIuzbdg
	Piev3jvOO9jSFFtQX2H26lgBgOiXShGpLdYixp+OtrALT5Zs2JyTQ5RQLDlNUVvSnfw==
X-Gm-Gg: AZFdTZeZX0EH8+kazBql5gKMZs3M7voNOI6xVubdZWLopifKk0VA0pZDI93zKeorWj6
	3E8FBiJdz1wUmWf/VxVyRp7+P+/QJchd2oUlMFAwEvV0sPhQV30BYAx8mGd4nMnIHJjipYxSOa9
	Xjq9dR2k/bjfXW4Ie6Uu2WuKjAEaQapNAZY5fzpF+TBZkZpfk9NukENAZvnvHRIyZJYqIHtb0CV
	sSGLKCpGfhmwKUs5vi1p1U/n9uDmBj3shelXbkl4STenXRxnzH85p+HFeAmdDV6h1dj97XoKtdc
	zqz6UFeqW3g8CzYSIBnf0ONUubD0fjNplOrKwZyJjmP2/F/NYh+ZujI+Hl/kwqw45ur2lSMqBqn
	MBEOMRO05dK5AHeZJ0wN+7KhwGhni+8ch0zbCxYJLm2q7r1bUa0F03s5zd9CGogPhTKY8apW85/
	oeS6bBKuwr0/fLmQ==
X-Received: by 2002:a05:6000:2886:b0:4cf:418d:84e9 with SMTP id ffacd0b85a97d-4ea7ad5e15fmr5214799f8f.1.1797440619360;
        Wed, 16 Dec 2026 09:03:39 -0800 (PST)
X-Received: by 2002:a05:6000:2886:b0:4cf:418d:84e9 with SMTP id ffacd0b85a97d-4ea7ad5e15fmr5214706f8f.1.1797440618770;
        Wed, 16 Dec 2026 09:03:38 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm135265f8f.49.2026.12.16.09.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:38 -0800 (PST)
Date: Wed, 16 Dec 2026 18:03:35 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: mumumu0722@gmail.com, Waiman Long <longman@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Tejun Heo <tj@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: RT/DL tasks in isolated cpuset partitions
Message-ID: <ayLEZxaly9N6tpYg@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261207144347.294504-1-keisuke.nishimura@inria.fr>

Hello,

On 07/12/26 15:43, Keisuke Nishimura wrote:

...

> First, with deadline admission control enabled, no deadline task can be
> created in an isolated partition once there are two isolated partitions
> (or an isolated partition and isolcpus=).

Right, that's not intended; it's a side effect of all isolated CPUs
being attached to def_root_domain, so the span check in
__sched_setscheduler() / dl_task_check_affinity() sees all of them. It
also means they share a single DEADLINE bandwidth pool, and RT push IPIs
(rto_mask lives in the root domain) can cross from one isolated
partition to another. Giving isolated partitions their own root
domain(s) instead of sharing def_root_domain is probably the direction
to look at; whether per partition or per CPU changes RT/DL migration
inside multi-CPU isolated partitions, so it needs some thought.

...

> Second, ... RT and deadline tasks can move within the partition
> via push/pull if their affinity allows it. Is my understanding
> correct? 

Yes. Isolated partitions only lose sched-domain (fair) load balancing;
RT/DL wakeup placement and push/pull work on the root domain, so tasks
whose affinity spans several CPUs of the partition can still migrate.
Waiman, that's why the "should not move" expectation doesn't hold for
RT/DL today.

On the doc patch, a few nits: please mention deadline tasks as well as
RT in cgroup-v2.rst, and in sched-deadline.rst please avoid "do not use
isolated partitions": a single isolated partition (with no
isolcpus=domain) works. Better to say the affinity must cover all
isolated CPUs when admission control is enabled, and point to the
example above (cpuset.cpus.partition set to "root") for pinning.

Thanks,
Juri
