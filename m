Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882972;
	b=O1SZOlTM05E4YExyNfgQq0cIOZ7K4MWGWin0u/L7FrQNIV8MLGA4+2JJVfZHL80k1YZ/
	 iJgxJQ8JK22otmChTIlsUrtWfc8fKKWVA/h43Bo0ST4g5k2bZOU/bY3wvWbMf2J34bl4r
	 tSvUxx5xFYKeWsIQyNpwCF83Y/SdLJXdI5UZJZ242RK7gNvjgdroeIatpK8V7Ivns/3yX
	 TboQqhAHOu52nIxDLytjtCFPZxInGyytNx6dbjboBoz2rBbq78gjXIGEWLpE0HCFsy7iM
	 Iw6OmPyD8f9pdidQMFElr1WhvOFFWmkKLVWrV/6XtjCpHMOvAEu5bC03vvW6eusWjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
	b=bfiliPnTjLzu1ioCjq9J0v46MsjqKr7elZFuLaQVkITZ1p3lzUGREptZY+oe4kTLBpVU
	 gqyymnHW5O97ws9Nk591Bn/JBx9QKH5CkIPwmALsP3TFu7ECZEtLDZuW1STl7CIrYRXBy
	 QpbjSShWI61K4RO6wJ45fZGXj1WQIock2c5v2CAJl0jjQQOKFolX/w4LlfS04Adaq7heH
	 RVtR1IQH58psc5sGTrWXOnj2+cwdW0Tumy3PTIPCAItGHWx/4YFbQKPRk4CbkWKSXiohD
	 qdVQxTGlkfezi+VtX3Gid6esuPCm4ZUx2dDG7OmVTy0Ob5ZRPoK4YZjadDxmmN9BVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8RoeNUn;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDB2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8RoeNUn
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1835178d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796882966; x=1797487766; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=M8RoeNUnAQSxWlnXHofu1zfwsaERZHbzSXSFEOEiydCh3WxI8ORI1Bwim74y5pFKOI
         Lc2TQPruihCSA0veA3DRdpKO3ndZkT6UZq4k9ivhaHSQ9HWaD/SpIpq3vP/+FYZiwFzt
         P3BUvpQ42slPglUbU4aLKsrE6/o+yVPiqnlAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882966; x=1797487766;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=djKa09O9XN3oIH8CaOUzFecMKH8s4nKpFsnKqAfjvBU3m61s4uuiT2vMdLGUTWVfcz
         JZtWav4N8WL0hMGmj9WhaFRzU2L0PA7pME7EW3h0PeJpBMyjhgaYqyvgKEHjDh1/B5KJ
         bp1Ml6+keEQNNa2K2k7Wz+X0VhbIwJQw3YfeN90aepk0g8foVTOUd2LxeJU58b0qXDgb
         7CkRzyD6rqGB621LR9ARH9wpDp0vr2RZPGuXF4+WJ8AG5FPHoWP5WZOCRLAEdkyC8LL/
         lfz3cBKcUnK6PrVTc9pmL4e6pGUUSfdbtNEnirSeANzdukCx6Riqw52Yin+LAws3+6qd
         PERw==
X-Forwarded-Encrypted: i=1; AL+hErHXDgPv3GxzAH4gu2/OvU6dWx0UI3W/LhCSsDBJa0CiC9+5/K4640lH44KeFfYUy6gdzUDh+6r90k3bgWU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v6yJbsTpv752MwNVfoGdpEKAh83VmymY7zuHxUh9RmzcYPQD1
	tmaLnj6BmVRRTI+OkwlxtB7MjP99nn+kUyMpMFmO/xjQqOrcGAVTrKC5peZPLjZSryk=
X-Gm-Gg: AZFdTZfSYBEGCwERN2fW3CSgaw6UnymzsDHk9tJCDYHdiCd6gFLVx/kqnmzXTMQEG+Y
	Wj6r9Yw6m/P/U05IJ2KfQQ2BahdDllTHVEj3LEOidLH+CfC5xqUWJABr67RbDqAgApCSUJgeqLS
	iDiE8o9kAJx5TKLduN7UEzP0+mEis78JQfdxLRxwGunVUcNp9sZL/RNfFZE1bZ2x9pfKozd9OZR
	T87g49BVfNgsGhlnlJyzN85zZd7BmvyY5PXzyexGA0eNXz5jPwEtUI2Hq4+fi3iihxsMwp4+kTx
	fousT+iocjytk1uAQ8HZGak0mHdi6ZCInrb0O3G5FPpnWcDpI6KSP+NYxkExTkJNZoGtuK5bAKU
	HVnZBgkmFfq8cpVnUhZsos+5FU1WKmlbKsg5jTAYlr/H1XaeAGadQKLzUuqEJ+GOQW9twGKJn53
	GgbQa7xLaZbP8q+tV7gfqhXSnQr6yJ/q2+41HANC/AE8OPA9HEXpSGiDwHkfjVrdblHfZH10wgM
	dMbDuzPgvJZes8x3pzU+mm5kVh7PzDPUFqf4Ul/Hu+n9pX4G2vVZMgy4mTey08ufoXHcikM3GP0
	zBvWgIZkZFeVOxnPNNVerbTrqhZn+ZG8fJ0fELLQaMFJy22XfKcPlRDdkoNcIuQTGs/bHf5FAlR
	YC8nECJkpTFnSOT55+1iPhUDrlINWaPpesH4GE/BTHevNQQiGkhwK5ZczWOZBe3EMPcgtFIfvqt
	oJgWSzmBirwdYjp0o3i5PED7lzwcLMKDHpTvHyA8eep/y3G6P/JHKw3vP3cl4/OQye7oHHIJHPl
	xDXN8oAvxjoDIHXo4F6
X-Received: by 2002:a05:690e:140f:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-6802d971a54mr1975403d50.5.1796882966141;
        Wed, 09 Dec 2026 22:09:26 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2434617d50.4.2026.12.09.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:24 -0800 (PST)
Date: Thu, 10 Dec 2026 01:09:20 -0500
From: Chris Down <chris@chrisdown.name>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>,
 JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>,
 Josh Don <joshdon@google.com>,
 Sweet Tea Dorminy <sweettea-kernel@dorminy.me>,
 Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>,
 Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
In-Reply-To: <20261209183232.2129429-10-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
Message-ID: <axpCEDE0qg3Q4EhS@chrisdown.name>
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

Hi Ben,

I thought I'd chip in from systemd(-oomd) side. Given the title I get the
impression there's an attempt to instil some amount of similarity, so I
thought I'd have a brief look through and go over a few things I saw that
are a little different :-)

Ben Gardon writes:
>+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
>+{
>+	__u64 *last = bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
>+	__u64 delta = pgscan;

This is a little different than how systemd-oomd does things. In oomd we
rank by reclaim over about ~the last second. Here the window is since the
last relevant OOM. So that has an interesting effect I would imagine, that
an idle cgroup with old reclaim history is much more likely to get killed
first.

I suspect you want instead to have the policy have its own periodic sample,
eg. from a bpf_timer.

>+ * Terminate an eligible task in the chosen cgroup. When memory.oom.group is
>+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
>+ * recursive group termination to the kernel OOM handler; otherwise it
>+ * terminates an eligible task in the chosen leaf cgroup, retrying up to

Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=kill.

>+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs can be
>+ *   supplied through oomd_policies, keyed by cgroup id;

I suspect like systemd-oomd you will want to only honour these on
root-owned cgroups, or users can omit their own delegated subtrees.
