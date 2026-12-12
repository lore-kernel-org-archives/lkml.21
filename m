Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100853;
	b=K5dw3aolGeIai1s4hLJdnVd3FT4ShWvh9CsQ2u9FUc/qV6o43OLBtZlMlk/W2fxAB9jX
	 GCQHHjyvWFRlihY/e/s1OwnfQKOHT3h4Lk5rM61MXR275+p2WrJLFIPM5Bu3sqnZpap5O
	 +b6+UdpnTI5uXdSecllDpSGfImuUClQkL+Td4cz8SOw4yttHaK6v0uQJJbzCql2UgEqYS
	 4I5aq3qjY7QQKPAOYPJMkrusaPZ+OzmQbiqORl5mLIIYAarTWz35oxqKVAdO2Tj03GgRT
	 dGNgkoXyNz410JXzUB4EjM3XLympk7CXVdstUxCcmSrvlu2L7W8QqmylE/zUCdQYDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
	b=Rl+qMwOb3jFCs7zHiRsq6k4b0/03NBCys0mon/PhryWH20Wip8I3yhEyp1fYlTYPS4Ut
	 Ns2iiNysPg5OBm15M4prUnK/ECW2ZB704t7Oui5Hg/o64PY94R36Pn/TwKi4WkUAVMocK
	 pglrRtTaBd+OfoR8YrGXR5Y5Gqaxy5KdQyGlPS4zz35gsqZSvzaK3yHVW9sMJG5NtCD6C
	 zDIOAwFzW0QhjimK2P7eySi8mhCC8HfBpZvLZa15Dyy6QOnsnuZ/94na4wgaZfMZgG94i
	 sms5tlChUCg1TTHh6o3PPJmKqP9r43L7U0kHmQxgnJh45jy0O3ngAMvhCCFePfhVTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gdFoaz6I;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572FF606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gdFoaz6I
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so22732255e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797100852; x=1797705652; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=gdFoaz6ItvnEMrx96k089dm30pcdog09cW3rYdzLAFvstLjgo7VA6ckBJfssZWMD3x
         iOBjeL2Aug7YmkLwHtfLn1Turzpf1JYvPhYeS9EMZCnRPuMDDa1q+ZbifFjNm4btWmNr
         ZkITyjdgc5068O0oeZP2tPmLwMrrPruGXCYqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100852; x=1797705652;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=y+KOVLZgegHfUTHrwkoBJkKXiNIczjrg0J9iZz/AoFvJEdLwchyxO9yF+iYXhcrn1j
         WV6bkM7sZGMUuuxAqrTbecfhyKwamax8sEXB1GH5BfoxCe3KSdIcFShZcEn2D8AW+bj8
         IREaKB3EzVoKwdGtxPhSgjNbp4ydn9yLQMlOBUTlBFTkI+lzrHCWKEp58tbx2X8FkQPk
         sAI7hA1Szqfi8AAkuwpMji/syZ2oidWwGVoDAX7P+iVb78haFg6mMmidoW4bOedZMAb2
         Gb2SLsvEFw2tAtVAjrNtpVrsiILB1rP1dDFvFJaCvq01VfIdHE4AWSavGFpuuJa8fk83
         6dVQ==
X-Forwarded-Encrypted: i=1; AL+hErGyNsbwGRV/8K3WO6RV/vKFF5XUMaKs31FFZ9xHFDi9q+DaZGschcPe8F6ERpW3nHxNIuw3s7tpEvCxRec=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eJgCzXm6hQk62gjsnuHqyXuW1ySivFRzDjaaBl/VKcE/GYVDF
	0155CvkkCQ29blONBcHqIVJZdgHs5AEBvskIXjN3valTUNivoN02mLOy5Mfuv3B5llE=
X-Gm-Gg: AZFdTZdfrGhFdwV2jYUwmtDF3Gwfzn7cVDx5rGMK18XM2D39MKzsuPQYNN2NbNFHI1S
	5rmj2DoKChJ8QUJx43o0dAbDkTTuDQ8LNVVHHqd37nfsSx55pp3I6omqMZ6o9S7cF7NQUO7dc8s
	kH4ao6g2JYUxnjjplxOTQb6ckBNjAKwMo3qv37PKgqDnEBzP4V4G8Z/Ejvg4BiF8UV9+ZDVF0c2
	AVa4wa3un3LMM6N8GEHvkNC3VlL8iKVIOpqDR+pr1BGbwaIajhNYyRSHdG+XWUG+NzOvFGYLP6l
	KUyu2cK+GJ9pULE7NSmLb5pnGpJmBKjslwvztPs86cm8o1+F/2zxcsTtMwUpzWFw8Yh31papwb6
	B/OVCKckwwlwkiXOhunxiq3rdk5SqfZ5D1OD0G0Xvo1nlOYnzdW5MlB3Sd/UbqYw3k6hFtijHOL
	ZQmRJW0E6Fl2Xc7lXFg1q5+EtsXRKOXpPMvpQPwPUWFK8tvn4wE69AsAFBHBuBqEIAg1KSXAvaJ
	3mm4OUQWmj1CLbTY7yUnutcHhHt5aqQHLEXZ2mXKuXjnke/4/NIVOl3Z/JxKNnKDpZrTuGEHGUO
	MZ2RUV2475s55f4yCgWVcTudg4CUAbh8ay5FyvhJIb+xluznBdCVRpejqKe4TCHwqoRclAmlzEr
	SNXcXJV74lbtlZkMkQi6c8tX6Rg0mRuY/U3YxZtgcxoWNkwUPfX0uJbj0YokJ6E4v2phc6c3ejM
	ZUgsddiIIYgYEEmGz80bJfxSP3QEeUsApaYiKV5svVQ8JREgvJNqljugE=
X-Received: by 2002:a05:600d:4:b0:4bc:38f2:7022 with SMTP id 5b1f17b1804b1-4bc38f27139mr12467055e9.9.1797100851698;
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm210738675e9.5.2026.12.12.10.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Date: Sat, 12 Dec 2026 19:40:47 +0100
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
In-Reply-To: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
 <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Message-ID: <ax2VLxjzUfsMNim4@chrisdown.name>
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

Ben Gardon writes:
>The divergence here from systemd oomd is that if oom.group is 0, we
>only terminate a single process versus systemd oomd terminates an
>entire leaf cgroup.
>Not sure there's an obvious answer as to which is better in this case.

Yeah, I think killing the whole cgroup is the better default here. There
are a couple of factors I think worth considering.

One is that systemd-oomd defaults to OOMPolicy=stop, which means the
manager stops the rest of the unit after an OOM kill in it regardless of
oom.group (OOMPolicy=kill is memory.oom.group=1). So a single process kill
mostly ends with the whole unit gone regardless.

Another is that in this case the policy picks the cgroup by its pgscan and
memory.current, but then kills the first eligible process the iterator
returns, which is usually the oldest (probably the service's main process)
rather than the one actually showing at least some leak heuristics. I did a
quick test with a facetious setup and in the the first OOM, a 56K parent
was killed. It took another OOM to kill a 240M child even though (even if
it is not the cause) that would contribute far more to fixing the
situation. By contrast the traditional OOM killer went straight for the
child.

The rest sounds good, thanks!

Chris
