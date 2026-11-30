Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053225;
	b=221KIY6SsaWc7M7HxTmYaqt8qFZ0zBppCt6xGVofK1F67Sx8tYByYZWmwzYTWyVJUQDe
	 ze6OYTL1Gi8TI/PGIOVb3tpxyVanFNMtOZxO5+CT2sdbPGIjjVd17dhC0e8Hj8xlLsPsK
	 DHgTNp6340cWbUBgHxM/B0lLKHdlA3J5pyjvxMJ/bLuaMFxZHHM3Po3iJe0aW0cCkjJIj
	 C/wgpRvFunpr8AourzAKZk+R8P/23/NZ3NPgITCMJzzZNRN/xnWfN2jcXOtYwePRWQluc
	 oSsQPROdrvbvpDa1ZRgpsMgl2YvBiG+OrjE9IXrwK5O/30EFOjdmNcRAZK3L/SJv05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
	b=XemGZ9macmcvTaaeE91RRJIJ84AmfqUOEwcmNbSfftZtKNmouJcWWc3WLauLd+YRh/jJ
	 j1IxSbogNgDv2rk4VsLaK850OcYenhZDRsSOEdQiDENQHz3mrIVgLlFrF4L4ffSxCgCYI
	 +hWA+Mw6VVWt25ApnVyn92qYf+ErZjvN6mJ2IWSvqCY94gVzE3BAxN7pIQw8ubp4ccx2R
	 /7edSTQrxxe+Rw6RNUArkLqF7do76gI1hVf53kvn4iBTKzFsCmCfPBX5rwj3rF4KvzRVv
	 I9cWvYV/b+XBYJexzDGAbvNprGkQN/xRsNW/t+efZ4MWrBg5wTReV+/Q5qxWeiNv8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a44uvX0B;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC47606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a44uvX0B
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dc7eb1442so11391890d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796053223; x=1796658023; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=a44uvX0B+op0mClUgmHQ+MIbWjy/LvT0VFLYU/kzYHDomjhM/mbr0gsm1+FDYlutlo
         XiAYS7FW+m4wC9Xoyh1TOgSvZWeMumBn6L/4A9tNInvzv2bATCLPR/sQAA0i4CJobqH7
         manCeuz11SRCLVolfPvdjRlhoD/cc/0AdvPk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053223; x=1796658023;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=LozMJMJAJdiR7qiD+sVrLY0TiHM2q2QA72nIKuhl7a+KVVcXps5ZtHDEBL5cetRtzD
         5rLCkhtvblbS1yHanJwyTkCqCDtKpPjjQ/tO21X9K7GXlKJH9l4acD17ypwBeL3U6ljS
         mVNR4yL2v4RonGCOTSSEw6n1mpsxKqM8FoRY/hu9NQzKmRXBJ9GcJl7xAO0zvMqlqmNn
         fUIKISNemF8egLg/YCE2oLURE27PfMFMdlnMpnoe24SWuPZ2pwkcSN/7nnXNvGkf1xMd
         dlWudhc6LO3jrN8A2Pd5ho6a+wqsIvs5W42v90VyDnR/PQlvthQDvzWJ3VFg5+8ehwAt
         3Lfg==
X-Forwarded-Encrypted: i=1; AL+hErHgIhLXZ+L7d8m3RKUMJLmkXoeN6rjD5OjcV9PO/kAABWsEYQ16UE7c3awH2DxDTGzvDRD2acTzRIHxC1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kbqncpLYGsddhFRAMK3BAl0k17+IeQga4gkFy6kIgUunjw6JC
	eVfST9q9Y7kzKU9kEEvhr2rKKyFeLnlmXM4pXJnP4nVyOPqI2Vxyi6pscio8i8+oEOM=
X-Gm-Gg: AZFdTZefy9/sMNaIAbK0lNqT5UYNqZI8KqC+ypKaZEbNnpsoFirLurDcN0UIgXkvVCp
	O9lkntBpN2aF8KdrR3AvSXzXebXnQGRq5QqSGdM3Bts3bzTuk6X10SSWXGa/Ckz8R5YsyDA11oe
	QtKKCUxI0/yDhKrTzLqGGiPtm+64JrFzBtFEwndNx/e5+bjajCSBnvRJU4mnum2HIeHFy0z2pv8
	L8tS08isc5hTFU4cIQCxuRq0loFmBMpoYXH/QNI3TUCaXM7nzo8ZZn0Wpdsopy0hmdsWEiHPI1E
	IPRY/9hEk0q8VvSkZU7tbV93+14VWLC6FuBNZ/LHAc2iyGcDv4xSFvrfy8WRDX8XOekyO6UvUcu
	hw2nnan7R89v3ItIf1leCbAisE1m85OeoaETQZE2/PDEEpiuYaQpGUqzwvhglqPU8CLdyplFTpC
	QWvWTSXK5aeL/BRIkj8JKXmstqMSVeUVPmrkp0FKAyAvtiVsf4gP7a/jX+oAA5f/gSwPbZT52Mp
	M7qqaYrsibYpa+13omKFbi0Ai5UJfLzaaP18vI33GcZR6w6JmH2kztxYZD2eDUR9QeERqzbddft
	sDxrRso+v2l3Vh8LxPDhK35YzeoBdXO0dPIbaceWVVkyT4ELXGY6R+WSjlP9S49DPYb6vicI2Xr
	1aQRVa6RrS6Rb/JPpTiDmVyczCqeumXJL1IjyoGxvr7bRUQTgXQmvSI0K3BmN3X3A0+jJhUPrA3
	RVn51JB2Dbo0XnNmKN3RV9ITiyhpS9eFQ1mE2DcSCURk7QRysR8CQCTZywc8e8ITdevXaEpfNbK
	QOJY+z6w1WgwV+gHTmXy/4=
X-Received: by 2002:a05:690e:4893:10b0:67d:d80e:bdd with SMTP id 956f58d0204a3-67df4439a23mr10664172d50.51.1796053223288;
        Mon, 30 Nov 2026 07:40:23 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm15404611d50.20.2026.11.30.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:40:22 -0800 (PST)
Date: Mon, 30 Nov 2026 07:40:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Serge Hallyn <serge.hallyn@ubuntu.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, driver-core@lists.linux.dev,
	cgroups@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
	group paths
In-Reply-To: <20261130075842.GI2668804@noisy.programming.kicks-ass.net>
References: <cover.1796009856.git.chris@chrisdown.name>
	<e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
	<20261130075842.GI2668804@noisy.programming.kicks-ass.net>
Message-ID: <aw2Y5DfD5_AkM7Sl@chrisdown.name>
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

Hi Peter,

Peter Zijlstra writes:
>So truncated paths now look like: "...oo/bar", rather than "/foo/b..." ?

That's correct :-) Since the leaf is usually the part one cares about when
differentiating long paths, this seemed the more useful end to keep
(thanks, Tejun).

>Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks for the review!

Chris
