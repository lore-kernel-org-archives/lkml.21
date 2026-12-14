Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268220;
	b=pt+RgI93JxwIog98b0vuqXSr0A7/FIl7Vb6VId4r2/X5hdwnxI/6bu+RngnG/9K008St
	 LlJP/Qi+rfsmhQDy1lUO7822S1aalS6OExhx9MJX64MnlaooVqHYPb2iXF4V20LoADFr1
	 2kYq3HNI0HwaIx5GBc2vQ/NTG2RZgETbYet+T7H2qipl/PWLDtKOTjG5hHNhO/jSvyiCT
	 rT9UyekPOaPVFHQQ2tmUNenvPmieSxBxv1QIa2he/lXOxXUqffGfPcZ2KGnIeap17T1tE
	 tY4Excel5/bAVfNP3wtBkNPxrsEgQN+V/wXY4gedHAaZY3mcA9Z63jOReD137PUiBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268220;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=Dqvx14XIMxzXbw9sHrMkW2Z9iwxCgw6jU7YOXKD+54lTzNL3mfYRQo0B59cJUQjXzaRL
	 GWXDt9lp+rjD2mJDn/UmTaMPEjz6TqtYMCVRweHDQJ/TMJ2lfwiZCv0Jzj4jKiXFDJC6X
	 AaIO+SbIU6NtIxlsWY1TEStf5sTfKz0A/Afzm4tl+xUphfwSAKr8EGfusRc4DcYxdzqw6
	 JhxvfuI9xS1a3mmiTcIyXbaRvZ0OhaOUR9AVGhGumYEQVpRzhI6R513PC808SFg1E3o/H
	 rIV+YwPKgqQi/p02TcOQbopIMs/xkLa39JVovoToZmzToKJJt13cytJ4fMNulvq8pFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O2ioIB0E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="IcSQf/jx";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC0D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O2ioIB0E;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IcSQf/jx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=O2ioIB0EeykUDNQbdwPEKWAhK+GeM0JsTO7XlaYT1ZPj9Z/ZfeWjbGogOQxAQZ3XNc5hEg
	FHO72OUckqW1wiTRhvC9fXfTp7TU5MU8ILjrNdfrN5ICFaErDURbuSZxnc24PZgboi7sX6
	Yzst0RkrGh0cd1NLuDi8nA8tgR5LR/c=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-136-ur6DnGYcNGSr-IJOe2aVqA-1; Mon, 14 Dec 2026 17:10:17 +0000
X-MC-Unique: ur6DnGYcNGSr-IJOe2aVqA-1
X-Mimecast-MFC-AGG-ID: ur6DnGYcNGSr-IJOe2aVqA_1797268216
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so1973868f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268216; x=1797873016; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=IcSQf/jxxAIyuF3+Oomy7STv516Hp2KK9kiPelSq0JXpThCMx6Mw1JvBbNe0ubityS
         oHCbr/08bvX+V+Y4uI/6aPqa1k1UXJ687656lZ75u1PSxECaQP7f4VJCqBOBHwQSfyIq
         JKSjxbhJ5OpvQC23/HjXTb2bJVZRBNfl/WreHY1U2aY0PO1vP7EtY+MmLNyDlih+mH7Z
         Z8JDg9YXsnU5pQLTiTjQIboBykUj0I5GgJU+edJJm/K5k8uOesyiu1476ifk+iXjejX/
         D8QXLj5JYQUFUQn2eT0DkN2/14dWLkHcH0mj0QMh9D5oJEPNM84PRzEP+7tiin/Qr5B9
         ZFtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268216; x=1797873016;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=gSAx450b9LNPqSF0lGffhJ31j/uGxMkk7l7RVY9rQ6GLbe2kWFABrltKhINGCqJxEL
         /O+Vx0h1AFLkyu6dLfQ08ceDtYGIZlP1Q8btnZn6+1kqguHrOVFQtP0XbGuR7+r3d9lG
         F7EKO7zh0D0HaiYTFjMzqR73yG+Glmkqd+GqUy7Z7Mt8TXSg2M3VKlOx0BcdLgb1XcKO
         4vBiVf5rv46JBh4z7oFtuUrwGtKFqa7ol3Hkp4r6Nfpkc5XImle9dzf+PnhVP/Fhoj2W
         vqYHGA0WYcVxkU/25hwsj/EDNslRVN0fMFyntQQuVos9QQa7vSo4E9Xg5OZ9JMkr9a99
         +R6Q==
X-Gm-Message-State: AB4q+uHaMKoIamNc0KT4xC+QJ23d8pxTk6Swm9BvdHCW/rlxG5IoXECF
	HqETQ4cbniDG8vozERdqXwuCODBlsVmRHD3M6fd+XtYEtRsYvdp7tJcc7vA5H9AXUkD/X+SrcOT
	ErzZ10M4UliIrZn8WbgERYx6ZhEg00dJ8A1Dc6TUmcVrNxZfm2g4JRIcfBPfNF/reSQ==
X-Gm-Gg: AZFdTZff4ACGboWfnU3PJ4i4sa+2OL/J5eaU6oTdQ72rd7+P2dIg7HEYBBpdXoSdmtu
	5xcb7c/X/SsOyfXC0Kv9mrm7vxj2/xqoYqIgvo5i+hsQKIImK4hPD8zm6cqbzsLaHdTxgNUMSeF
	QY57Xc1U/1RTN56Ej0S+GdYjf32kTWfKEaxw42/H8UMCdiyuTlpu/56bc2GJ2OZBOzJfJ3d8Pt2
	czQRKURpXl7GcDSRk8qdJMrmVN7E2D5H2+JFwHBN4j/ap73uycMI6//Uq9THiucAoDB8+lYHLCI
	W34GwgVh/y4i6r7Gu2kxxay7/7ybyUMR2xSFJSfsixrRYQfwjHJjREf1B+NqzbubkQnnGNqo9MV
	C4XJ4viiPwJ/DJs2InDU1rdNz1dRbVk3RzXUMLnRzog2uDUNDfs/qwND27Ufz9mcYfsAN1lgit2
	I=
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060678f8f.15.1797268215190;
        Mon, 14 Dec 2026 09:10:15 -0800 (PST)
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060592f8f.15.1797268214665;
        Mon, 14 Dec 2026 09:10:14 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm10442380f8f.20.2026.12.14.09.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:10:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:10:10 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>    - sysfs init is skipped for !CONFIG_SYSFS. Sashiko complains that the
>      kobj are allocated on per-CPU and added to rq and not allocated
>      at runtime and miss a release callback. Given that the rq is never
>      released I don't see why the kobj should be allocated at runtime.

Agreed, embedding it in the rq is fine with me.

...

>    - Sashiko complains that the sysfs interface does not verify RT_GROUP
>      budget (which is marked broken). Do want that? It also complains
>      about the rollback in the RT_GROUP case which I am not to worried
>      about because we want to remove it…

Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
for it. If anything, I'd rather drop sched_rt_global_validate() and the
rollback from the procfs handlers too, so procfs and sysfs behave the
same and there is less code to remove later.

...

I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
since with a BPF scheduler in switch-all mode the ext server is the one
doing the job. Not to put more work on your plate (and we can leave this
as a follow-up series), I've put together a few patches on top of this
series doing that (plus the sched_ext selftest update), feel free to
take them if they look useful:

  https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs

Also, Andrea (Cc-ed), what do you think?

Thanks,
Juri
