Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777441;
	b=AMI0CU97KdKFK8WbCWYnWWAwpfCm0CtK0BC093ECI7CZUxBu3GHCJBeOoTX7e7NCxjH7
	 R/4Tei1PqV9WTAwhYI0wvvVbYRtykA0RX7qjlmQlCKV2bXTQr1/uTPoWm7fpZILp1Xph6
	 md+MkIUVq4q2XND9V2aReO6ZRsl7UyZy4lCVeDfuJFL/DtZqH5BKj4wD5sZcyIHiWxu8f
	 nerZk/m/wmQR/F4ymR0+ekQwuUtbM4IvG+JbsjJnsYPg3CxMJ7EtmL2WBvWV9ScP8m71P
	 rh4Pz1adaLkboVvxKXyRz1AKLVlyiFW4ZSBzmY8LnIMndgEO3XTma/6+dBOdPaeYhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FeMd498WbcW7Zp0UNH32taD8hNP1hmD9kEzXYI0jUhA=;
	b=YGPVmRkyUEvdTN1iYiVIFKzK7iH+skrsCwEM+FkovvzLw69Cx8yTYHPOGiQaEZkuQW5J
	 hrELpe3NjOg6odSqCxFUK9U4Dixqd+u+D0/9NqOLZdZv3JMLh48SBrAUmV9kD79a8LgbL
	 v7xFoLYQSv2gwWeEee0Mxx3OtsXaJ0fnmAYaLN6nn08KI9Wclevgrlhz1pJhfcI+kBA5F
	 0tJoEBHqUKKdBqIXTQlextioFdpjrmYjieYimscKxrp/5/BjUpfAt1iVPTh4JTQfTg8UR
	 42RPCUESWOauQJs1uvEWKt1L4Yw/9+bBBhjNLFyDBfBFUkBksOWDIyNUJIO7s1G/biQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UUiffB2f;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB1B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB1B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UUiffB2f
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso67673485a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796777440; x=1797382240; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeMd498WbcW7Zp0UNH32taD8hNP1hmD9kEzXYI0jUhA=;
        b=UUiffB2fu99gacbmIfFpi6TLwWVCNu4VFZy49xfGV/MYKSQxUP7M8A6MgQ51E4a+Fc
         GXdxpbR3eYCU01fpFt0g+EXmq4Q4otIeOvvmOO4Vd0Z331/OvPMxMq+i6FJePS/r4btf
         VMzQFCok+lzlPXoeUoZjPfpB6/LMcFERnCS71/N6gmIf2qq10K8DdYt0mvgvT2O6U/f2
         HgVMhrBEzeR/+2JI9G/6z0yfg2qkDQt7pBJbcYDbUaHM3KSRQ7t0DstH00vi1fkgDGZb
         j0KEjL4ZMWMd4DRIpsR+lkoA+YlpIrEzrhpkIGZJ8YnFav+JcFCRXqgN3iiiigLiunjD
         +ong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777440; x=1797382240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeMd498WbcW7Zp0UNH32taD8hNP1hmD9kEzXYI0jUhA=;
        b=EAsZFlGMHjCvffvS9Liybddzzg/WEqRu88GYa57VibI0Lh6CvOqv2NRGtzNqX+tIet
         h9REzA+X4hNfXERg2Lq3hkBgUiC+d8otReLPVrvJ1S6UpXOA4ItXYQvuLc4/AePc7HKv
         l6ny4WpClL2hpjYdLfz+Fwqjxv38/gsVNZeZvUHjGuAbgkMKwPuecA3wbcmhiPz+BBV1
         aNn2I6au8iJDwXY6Jr8PpMYAiBVz8Tj+FT+PFE6ky7FUW35emxS+HZAQK2rYJaRV2g1j
         cQJ9qZwxPQbtJGM72n5/XzyF2YlPVjDVmdOqc5S+c/b3JAbh/mmeCrhsNucNuDO293iN
         8oFQ==
X-Forwarded-Encrypted: i=1; AL+hErEhIYUpJc1DdedmCSZXpanCbkIp6G1q6IAgMrF2fRSHKY7MU4KEmxZeGrQgdnPI5fN9IxP6mnzHbJi2WXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XQrpgw/0qv/DTBZ9E+mZh0Y1uRgU77kOFZ73bxVqLFQT8vtm4
	X6qsSxysxyjgTS90P+3ciSPUjK5+0eoyz0rmeG3WxRiW5ePvCnxGJQi3vMOCxeXseSGUV7uNzkU
	MSl/uf5L8hg==
X-Received: from qvpr1.prod.google.com ([2002:ad4:4041:0:b0:920:ffe1:3a6b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:710d:b0:93f:1936:b1fc
 with SMTP id af79cd13be357-94ac2ebf28emr202589685a.78.1796777440075; Tue, 08
 Dec 2026 16:50:40 -0800 (PST)
Date: Tue, 08 Dec 2026 19:50:39 -0500
In-Reply-To: <20261207224731.1740952-1-toddfreed@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207224731.1740952-1-toddfreed@meta.com>
Message-ID: <willemb.1e312eb5c5e68@google.com>
Subject: Re: [PATCH net-next v4 00/13] psp: introduce socket-less associations
From: Willem de Bruijn <willemb@google.com>
To: Todd Freed <toddfreed@meta.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, 
	Daniel Zahka <daniel.zahka@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Dragos Tatulea <dtatulea@nvidia.com>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-rdma@vger.kernel.org, 
	Mark Bloch <mbloch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>, 
	Pedro Tammela <pctammela@mojatatu.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Simon Horman <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	"=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?=" <ast@fiberby.net>, Qingfang Deng <qingfang.deng@linux.dev>, 
	"=?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?=" <toke@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>, 
	"=?UTF-8?B?Sm9uYXMgS8O2cHBlbGVy?=" <j.koeppeler@tu-berlin.de>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Alexandre Cassen <acassen@corp.free.fr>
Content-Type: text/plain; charset="utf-8"

Todd Freed wrote:
> PSP associations today are bound to a TCP socket when created. Traffic
> on that socket is encapsulated in transport mode PSP, and encrypted.
> 
> This series adds PSP which isn't bound to a socket, which allows PSP
> encapsulation and encryption to be applied to forwarded traffic. You can
> use this to transparently apply PSP to flows, with help from userspace
> to manage the tc rules and orchestrate key exchange.
> 
> Socket-less PSP is managed over the PSP netlink family. Tx associations
> hold the peer's key in the device, and are addressable by ID, for the tc
> psp encap action. Rx does not have any kernel state.
> 
> Since the kernel keeps no Rx state, it doesn't enforce key rotation for
> socket-less Rx. Userspace must remove the decap rules of an SPI before a
> second rotation lets the device allocate the same SPI again. The
> documentation patch describes this, with ways to use tc to keep track of
> the rules.

A few high level architecture questions, especially with the follow-up
series in mind:

In general, tc offload mirrors a software path so software and hardware
behave the same way (e.g., for exception packets and netdevsim testing).
This series adds a fair bit of core stack support to handle egress
transport mode in software, yet the planned switchdev modes (ingress
encap and tunnel mode) would be offload-only. Is the sw path here
expected to be actually exercised, or just for testing / tc rules.

On ingress encap specifically: in switchdev, a VM's transmit arrives on
its representor's ingress, so the tx rule is encap on ingress followed
by mirred egress redirect to the uplink. Patch 6 notes that software
drops encap on ingress because IP routing would overwrite the dst
carrying the PSP association, but mirred redirect bypasses IP routing
(similar to act_tunnel_key set + mirred redirect). Could software allow
ingress encap for that redirected path, and only drop if a packet
continues past tc ingress into the local stack, rather than making
ingress encap offload-only? (which also breaks the sw/hw parity which
questions the reason for implementing sw egress support).

On tunnel mode: skipping a virtual netdev makes sense for transport mode
only. Once tunnel mode is added, though, there may be outer headers,
routing and neighbor lookups, fragmentation, and MTU to handle (unless
always fully end-to-end). Other protocols (like vxlan or geneve) pair a
tunnel netdev with tc for this rather than doing tunnel encap in an
offload-only tc action. How do you see tunnel mode fitting into this tc
action, and would it make sense to work that out before settling on the
uAPI?



