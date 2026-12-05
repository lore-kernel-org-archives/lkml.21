Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444593;
	b=1TkVPjjPxXImrMD8w+Rf4mWRqhsNVeKWaLfSvGo6iS0ZjFfOTL+XzXccvukEcjibR9tm
	 p0pkGHtsd7BW9s0LslK4R+YYme1dWSSxtFTXwoT7R27dJVUyc1nHWO41Uv8plAIS8b+iT
	 Xu7y2riQFTrTwTDY0GDVXT7IFTYRnNHA+hwrE1hwjwImaotXFC55yqxpe84OiEeqDqrag
	 AqxQBaOrqKqQOxHmFyke1VU4Nqw87dPFrvYQsTKi9XEOlZuYVSlQJCgIjVC1vefC28RC1
	 /cRVmPgeEMV+OqZl7vvEaqrVkDRqURERXGPUncOSgqRwxmNmuQDHe3Osj+HwSrT94dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
	b=3DH8UgarbqgAwCpEhPk1R+dLSz+ZrcNweoE7R5Z5yyEUAk3pvbZAAmGpX5LuLjIZYCQh
	 K9nLDQm9qG+/oawV9byF15kU86l/Q+OZ9VftuQ+QxWDS7E0hCsPIkhT7ipEWoFH3AFnkx
	 G3gSYC7ewVKQQyYQz2PG4Qbdv5BBBsWIkoO1R8Dcbv3R2dG7Qh3X+/4c+czj+7T4/LaCG
	 TjvhAte4KRR2wKDtsG44ChkHWuJcIFG1frRmTxHY9/sEmFFz225cmp4A7pzuFsOLQIsLI
	 lGgYtQhVQ4Dr1+GXtrPNwTXm5cR190+mw35IPEq0VYNvIlVPCkNq64Nwjl0mD3r9bTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA91606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA91606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso989998a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796444592; x=1797049392; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=tZ8A1JXBRqxCG9u0LySDqU/Wp+Y66bPhMnOyETyhW2zzcoagCBJ0WfgYsy4xM6p5zX
         pKT4KlWSve21rgBzYodrV5uR1P43ZLdNseDoQlRv2FlWtKUvifuictSAe+mnHNuJEpb4
         /S24xoqx6wmzrxEe6YFqhedNy7j9XtzcjP986Krr8PSdQxXwfBbZFcSJA3ob6FS16D4I
         Tx1eRjHOU2Cvx4RrhBszEhyCowi91kxes33Z3TTGfp9ldSQ0nMoo9LfKQxONbuSD8Y3I
         eTiQxToh7BpErcDBAIeMj4+gMxWn61YYPqgj2jk5laV/sU2s98ZMZbTnd7oxAQREcyqG
         cjnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444592; x=1797049392;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=q1YqlYfFeLYamjg9z+GRQCBstotwxT+GcOCK8mAYRTmCKyY4qBBi2IRnOI4WIsxzld
         rVFIQH2hZeaLAWO29OMiOWwS/q5duxhRBou6qH2yYNVTm7Pd7fb5YSf/zDGOXa2yMVNa
         8I3TjqkqI/R7Qa462aTXhNWiM+adS5oqWpE73dw437TK5Ni/u8ugbQs76xGwIFYJL1we
         LTCeQyWX7m8o+IlJiSbb0b/Gu06GFnNl0eV9Yl7N/UbMmdUoygr/kgajwd257iBWre6y
         dZqiWwbMYFugXzLjBQK+s2hr/JpVOZuGDwczb9RD6eoTcCX/eMsDa34ocfH5/dLkoiPq
         SXSw==
X-Forwarded-Encrypted: i=1; AL+hErFlp8ZDswWJ8NeEFX7n8q0rWcJqlG+Ti2xHAAuHc6F7+0tllZXwKpUZbbcyrDjtOJvOllon4n2VKVmQ9vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPi9o5z8yxzLe3oRGPIPS90SHZ5FTRRyCKBXyit2A0uaih6iWO
	xIg/iGY/fCLi05ZnKhnp794wWNpknGKOIL4qhTPjoSW9U+4AEvOdXDpa
X-Gm-Gg: AZFdTZeLMcZQvDoK7WcpGucFy1XhlPwSR3nhhuWz51D7fAXH0pUGGqjFDyr9BwnFOu/
	ooMEsmRPjD08a0TBBpOG0T68D9+A4ywA4QvOmCJAcH37GgzUbiokSK5DgoxgPmPy0XBBUp3gtPz
	tgbkZ9pMIFDzaO28InQ2IoDxEsPZI0cy/On43BImrDhV0SUPrjH7/A+rxApKkhBWbwZ0hpYGN7G
	/YtmZh2P2mP9Q+lQ5796fS9IT0PkZ94ozdtPhW+BbP7DAFMJZt5cCkQNtSM18mPKJ2YPEHP4A4P
	HIxHf6qzr8UqNdFQVz06OQYbztiIHv8rPf3SgbspLj0KMPDXlXQXY/pBB9eJeWCr4GT5CLIx3MM
	+RNYjNSz3TfC16VIDCJqi4oiOywye3VD2nP4tBVHEL33XvaqYDYBJj2lwESTSRPx6+LdviNWqdX
	EltFCgXm+RH5hNIy5L5ufHcblUlMIqBeXpbp3pC8llSzWpxzKbdlQG4UF/FsAaGqSJzN+h7ay4t
	J5eoP+CQoUY5FYE/SZRtdhMjeGFmGwTEzyLqsDViwILS9qBsdWLmL4AIipXqdMlDMTzfCiLuakR
	FxiSM6g/YNp5/58kK/k5cmSFlDOpdfx6gPjkMnQ2J1IoJz4SAvdX1SAK/H57rL4DjIifEvPkG0O
	R6XsG5prmIxCDGypshcDp8JzPmVPIDO9lJQg=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b5e060703bmr3479546a91.31.1796444592089;
        Fri, 04 Dec 2026 20:23:12 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm12170591a91.16.2026.12.04.20.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:23:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:23:10 +0000
Message-Id: <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>, "Thomas Graf"
 <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <tz2294@columbia.edu>
Subject: Re: [PATCH bpf v2 1/4] rhashtable: Add trylock_irqsoff for callers
 that can't spin
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Herbert Xu" <herbert@gondor.apana.org.au>, <mt4022@columbia.edu>
In-Reply-To: <axJF-QDb1VlRdOLl@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu> <20261122-bpf-rhtab-irqs-disabled-v2-1-207aedcc2215@columbia.edu> <axJF-QDb1VlRdOLl@gondor.apana.org.au>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:47 PM Herbert Xu <herbert@gondor.apana.org.au> wrote:
> Please call it something more obvious like used_in_nmi.

It's not only NMI. rht_lock_nested() calls lock_acquire_exclusive()
with the bit set. With lockdep a prog on the lock_acquire tracepoint
runs there and in_nmi() is false.
How about "reentrant" ?

> But I have to say that I'd rather draw a line and say that rhashtable
> should not be used in NMI handlers and if you guys need that please
> design your own data structure.

BPF_MAP_TYPE_RHASH is uapi since 7.2.
Are you suggesting to copy paste the whole rhashtable logic
into kernel/bpf/ ?
We can, but that's silly. no?

Can you live with the flag under a better name?

