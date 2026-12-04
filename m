Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356350;
	b=P9jcCf89wN8TlomRzHvqHEuRL4uDSiX5x30lWyLXKQbgiPpnkXJ5YzyjB8YZFle3gusR
	 0HhxIqW6KdXQGd+EUfI8EcCHUuS4P7caXebN1qpzdYu52KteVN+GtHbs4Gw4iPq6heaJO
	 7V2oFAOMEVKQYkgIpqRXome+W7FO0ctKk1D6TURSztJUNDwChDYYjEJ0xa29g92fP/wpM
	 IfV5aLD4bGfFNcyI/6SvbMtH9CuZg523zU9KClEhP+ffb6W9U0Nv42U9e3afqyRK//avs
	 +Vf1Qr2f5mLGgPG7jTPw/U8uTZaevDA/5QX2nZJngvxYOQpTOTbAp8SlhCFZd8wJt3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
	b=PjajUt9lGciP75wKt7W05ODuVj6dV8TlaWrU334ttiIIycHM2GvNNtH6crIEkOc5o/q4
	 8KMA7QRdAo2/OXuQfmHpTqbnWGfOyL0/VI5E8cs6bMpn+yIfPwnfrWLFZpPn6ZKqPuM4o
	 XgC+G0fjB1Pc7Dh9a/886H8NzZo+ZsxcmU5Z1s8tRaucLhV6shp6qhfPULWwfqzB8p1PI
	 V2mawEfy/iUPQq4+E6/H50DJ0vAEJqgw1pRFSZApr3SZlAu6aKdNphkMGIvafKJH3IoLM
	 BT+UC7juVOFirpjarC5RqrPx1mejSMFvtgz4GPTZarw00Yc+hRKvmDWIYZUHlP8jXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fh8Nt7zV;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C57C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C57C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fh8Nt7zV
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so360603a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356350; x=1796961150; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=fh8Nt7zV9MwPMwX6ixXMmxsJhfQXmNUQH1XerCF7Ma0Q1UDLWQku3FaghvDYS304+v
         wnWymajLc6HU3Ll7nyacGIrFG1U5fV4kpU4LLA+kILRy+UMFo2J8k5Sr2UP5QXD8HL07
         W9I99xlU00H4ZvvivJKZowaUXpZ5gdgpi9/+dpFQE+ID6MzULrYcT+KHPC9nxkJyOhmQ
         vwznxWzbPRXzakoRmQMbijwSscTCD3Wa+OF9+VfaSe3zQJGRlgqk6Hq1b3cbPh1qjLRX
         99AjBUIX4c961VRhb0caYqlr6ZkN9lagOOrbPLsBSypZUAYgSyFLeT+dRtu/p1UMQ8g9
         2pqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356350; x=1796961150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=VK8RavoXiW2wEoSrSd7Dm1Crfq8bWz2q50iQ87AogrurECfzcIwd0LLMLyeN8FOHcR
         U+z4iV6yGMAI8OKt0aGUWDWpuya88Cy1PGpsXF9YjMs/0ePxrz0i+HqCrRBqJTCnTLgl
         421Cu9e0f9P5YJmvWDb5vF0gMLP76p1ZCiD+/K8XG5JK7+xNg1YPykysY4EEFbKQRWjX
         UJsSkmANflJcgLJJna58A5hBgdkSIbxLHeUyL72YLp+RGXs7LKQ74Z+1KbBnunpq+b7K
         QdfaFL/fpYeDC+YRFDmTdfWNCU1CtVlYfTxmgF6TiJcxFNTaavb+dKZB2qiYmJX5XBYs
         OhQg==
X-Forwarded-Encrypted: i=1; AL+hErEpNgg3W6jdcdHrEncHfAo17g2jLSKm01OmRpbCIZdWtvP9YsbPiKIXJ0Izp1NPP9kfxQ/3Px56FnqtX7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oeczoEM2b9rXYrlFstHgr56nC0Fto9ydX/i/AnPqrTSpMhEuI
	VltIGNkFJYeX3/6cEE8Va2n6Gr+ytioYyyljRJMCfsJA8L060rh2BJDK
X-Gm-Gg: AZFdTZelh9magEap0C3Tpg18B5tQESBx28w7nZMAfyvcFC8IVngkbHIjn+Zl4oqD3V5
	BcCbDBo6WW2LqmFC0wSOGI7UC5k612RgtLV3DPkMcM+UWUR4wXEQJYb37Gf+O6mUDEVBQHzf0eI
	YG/I9xYQS9+vL8e0J5FSqiRiP6zF7lMXBwrTfPOWHA3oKPCfxsOpuWmE+enik+FCfQ0eApsvJwE
	e5oibfMHCquenRaAkXsCsCFWG2gpyn64qOEaj6qKsLF3TFuCqKCRVSHCA3dH/xOIO36FvGAVArT
	sMvD6sMA+Y+xrkuVCwzaHGvKvI9xJMk+5sqgqYrI+NzF7iZeYrPF5eizcDEKGXEHFckUjbmGPXH
	RJ74A+sMpZP//9RFjr89IHxWaanBP6kv0LHVPAThO+KDJScqgpc/gzON1KcRyJFP135nR0M0Voq
	poZVjdIx09UMllvzWGlngS8cr3ytrFyyjL8K7h/AOq0syv3r2QJ6luN+uuVdm44hd14on+erFbV
	9wUvOmWelqB/igHJz9xylnMgJ7CDXk/lP/QBQI27xUbFa5Fnh0mvqqSOgT8oHVerTSmMStn0f0r
	PtVVGmzjKrBe6VCqzpDg26Shk5bE7uG4zSE27ANtm1p92ANBKdlqfwrU98HBmtUbO6UyTb7wRk7
	QGMp3VRzncwIqcDeconLMR/Rdqt06cY6JjQ0=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id 98e67ed59e1d1-3b5e064624amr476629a91.45.1796356349592;
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm1653687a91.1.2026.12.03.19.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:52:28 +0000
Message-Id: <DNBN6HYLSK0C.2Y915DYJ40L34@gmail.com>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Konstantin Ryabitsev"
 <konstantin@linuxfoundation.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com> <axESaU7dczuVf6Jt@gpd4>
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu Dec 3, 2026 at 6:55 AM UTC, Andrea Righi wrote:
> Hi Alexei,
>
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
>> Only half of the patches reached bpf list.
>> In this shape is unreviewable.
>
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
>
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Sigh. gmail oh well.
Pls resend.

