Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936926;
	b=D5UfTeo5CD0UY/cjgCO1hFhiPKQ23z8fv7h7VmgBoA7ZCKPcK76pqu+x7VIYTIUS2egF
	 q8PqLl5ZI4UKCW6vm3A2nA7DG1gJqXhIQDQo+5MYDETs/c3H/l6IAN/EW9jGs6r5+62pf
	 w+wNhx0CeJIt1uu+UTC7H4bzzMBtFx/zqavawj8f8vWY5nXeVhSt3VRzKu7KC90BT7mM7
	 UElPDAHR0aRw1sYp9hlseYVIP2gs7MNs5KKgHGVms6c13Ou2Yyp2mDbNtUCKRCeFDJarr
	 EfhDf7xIRCb4hF9UefOws+CLShb7GTC/s1bRZbmBTudNSy6649GvDsTeX5FWeUg/CUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
	b=JIw4n3vUC0pooYSCMMKVt+f03XrS5robgrymCikFB+paO9ogL2d9UmeJu52bM1Dh4I+j
	 ODacBdiSKmBtJHxQrbalcxu5eInknPfkY++v6ZDAofxa+5/vWYUvJUViRUqIW2GDx9kYv
	 AvPvlIeyjreGuRRBcl57CXAN34HZeXiHtLPCwKyXtmh8nh/SlyPHWSrc+k4+plqDgKSm5
	 j1L4z6BU7E762G0GBeBLlOJxzU4deBgb8Cw7Bs7kx4Aj2yeLbJHArmvw6odKQ90DgCjRT
	 tUttw8Mj/z5hzRjr74qH+SyIw8GBfVhqJdBOjVjgnzC5L7UKcrXiNOEWpOrUZOreh/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14001606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14001606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so56535b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796936925; x=1797541725; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=b2D5SSMC3OOFj5q/DSjfnZF/MMQGhpfn+xM7N1Lt9/uhwY0eVfHCvubIfojLd0+hq8
         M3uebYR/WDntmv7/jl3Q3k3B7/2NFgYZAHB/u9EOSP+T99TXHVV5tFUmmZP8R3Q+pU8Y
         y+olitmAH87AZFkWwB/8K/sp/ylu3Tpd154P/fTub4kq908M9NpuLLVKPGEM0YIypZti
         Xqbuq0EmyApOGDq58eB+tMDs6569u5EOXIvthsGZxiPNeJ+Rjo7ouqKbRxgACa0I/osA
         udM2k893Mc7tu7YjskMgKSxE2bVzyySM+yynUMK7DVqPSfT8tbGi6JPXZu8kUoM0Zl39
         PsGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936925; x=1797541725;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=iw4Oa53LMnGrDH3lmvpXLE+/Q3XPJX/Q4TmafBAAGRrMkijLdT9SlUy2MqWWnjwfCq
         T20pxIXmMEeK4m+ZSGjk8+Rj/ZFRt+Lu+NhrjaH7D120MspWZrhJevsLfd0k2xkq2/Tc
         57a/iW414ulE/S7bcfNJyWFaB2VdyTr2q1VPvrPA3uk/yswr4WK6A08FyVRY0qHgNloB
         kXv71EpzT4O2Uz4lXYZguDW8K1wU2b3eEVccAlO0Y3kUg+dxhnQ63cENfQSCcaMqIzra
         EnwO1KQidLfPzTtJqK1fddJFklC3K2qjC2qmcGmwrv2yXAIHSTDRgLPJ8Yv33MVCGQFV
         7sXA==
X-Forwarded-Encrypted: i=1; AL+hErG+gXPJymCeDpwzMc6FtiFXNVRqsdBQwkKAOgozi+49Wx6QUhtMGRpk3eGYdweCYI42cyW3Cx91P/7stdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN4QUgC7a4HRS1A8ND4Z+vrdyNxo8Jp1be6923KCQbCdiCBPG4
	h8g+KbFgBPQJyvOeUgjehQ31GwteibHriQhrhlj8vFY/IW81Nj2Q7WuqPhkbfxRm4NV4/WHl+zs
	x40I0Nm0=
X-Gm-Gg: AZFdTZda+cpZP60GPR/dEVzFA5Fhn6t/IvJKfRo8J+2bs559Ojwk+Fa5p4D24uiOOUE
	REtWUFm3eyvzbdTslRX4bV3Z7cROJt0Lf9zHDP7VQ2tjLMiejPEPmLjCJIJLvbCOBBI41M04k04
	qmDa3+Z9bhnHPy1hGYxAomcohSpMgYyUtvgBJ4yAF1NMdbtYeLW1uj7L71eyo34vFyakv9aKxG1
	RL+Exzj4ZrdxqfsLLUWJFrleAM0GGt7YkN/NOJc/YEoor70Lk5sADFvAKs+6zKRL5EnHbuWLprZ
	2a7Qma19rBPCUHnryNwQPnqJbptCU5b4BeKHzZmzN1C7UoLj7ybcZDBKLu5mVH6S2/Xp1raDbv4
	RgqNwyLrOp0lTG/cgHWNEXnIXuDBaSCrE2zbtZn/f14nfnlaJtY/+SbRf4uNVFU7XIm3KbRoVnO
	w/shGNXtxcGPmwals8ok/y1IiEQ3bKr3tiyOMlP20R2TeqlTVXTRFzjPCPL87ZRekkrieJLHTW5
	QKGB/FLmvNw0COiHppDrdjl4VLYGW0oEfZbxbNn4RZaU30kTO5CZAn+mLyp2ZkBH6FkjgSh3HTK
	cr0OT1ZTdYTE103c4Ki7NeM8swHZfnr48bSC1YK/nSg=
X-Received: by 2002:a05:6a00:2d87:b0:8e1:9cd4:ce41 with SMTP id d2e1a72fcca58-8e7c40b8f15mr745728b3a.9.1796936925195;
        Thu, 10 Dec 2026 13:08:45 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:71::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f41bsm155280b3a.44.2026.12.10.13.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:08:44 -0800 (PST)
Date: Thu, 10 Dec 2026 13:08:43 -0800
From: Joe Damato <joe@dama.to>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
	cratiu@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
	john.fastabend@gmail.com, sdf@fomichev.me,
	linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
Message-ID: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Antonio Quartulli <antonio@mandelbit.com>, netdev@vger.kernel.org,
	saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
	leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
	sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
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
In-Reply-To: <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>

On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
> > Without cache injection (DDIO/SDCI), the first accesses to a received
> > packet's headers and skb_shared_info are DRAM misses, and the
> > net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
> > them. This caps the packet rate of a queue.

BTW: I just noticed this patch was originally submit over a month ago. I have
no idea, but my guess is that it aged out of patchwork (?) and you may need to
resend, but I really dunno.

Before resending, you may wanna collect all the tags from this thread (esp
Dragos') update the commit msg to add all the tags and cite the various
performance numbers reported by people as evidence for getting this
applied.

IDK though maybe the netdev maintainers are just waiting on ack from some one
or something? Not sure, but if it were me I'd probably resend.
