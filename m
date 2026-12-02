Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191756;
	b=CjOvtcAoFICOvobguAk9IyK7ZCIrHkv56JEjGFIMmmJHFp9oFzOag4z1P7pGP5KdEDVi
	 uFRfrOsPG9eH0mA6O6xc2LdmNDcA3CcE/sGCclaCLjVKwn+o+L9OLfRJNzhvWduw5cqvu
	 AhVoS2E57DGEbcOIxkj4VBJYh4E6IDK/65GDCgVwxEUboe2v7sddVD5/DzdJwumXIMOsk
	 +RNWxXtfazCSylcFgWbEps53JEIGiFfIrhUxnjxqlVzo8ekmOLgvQ15KoZ7KLbQpbg3pr
	 7P0ZV3CFB/guLe7oc8aM6OmIxGBHUvnY/4dLkxOkPFYs/+/VnSQSEe+3jSc9q4qPU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
	b=ANYKMXhQgcnqE3b1Q1duT4y7aokItpNy0J5llpaI0dgwIZZXOoOER8XipXrT0039Orhz
	 tg0XjwjE/hvzXnDtxCDvYMPNzlcTunQgjOvmI2xEfI/DqeQj0NMD9nGslPL84b9BYznjV
	 hrhtAMa/poQAheabpXTuAYRcWigGICmjAtlv0hawfVz3yIZZX0/V0I2sOk1VMRiVQrQEA
	 nlO5JjZ0lg3mLKz76RsprAsCbBXyyfmacyzL47GHJs4rA49vyYRMmSe5AAd13KS5DyHYf
	 7Rud45nnbSOyicU/Sv5l0Rpc8k5C9U8bjjTlWR2lLGLWb7SJT4M0eMVG1xFzirtyFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJHoKz3K;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397FF606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397FF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJHoKz3K
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b467581b98so116909655e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191755; x=1796796555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=wJHoKz3KWteuVH7giV3/5Cpa7MdkjSO10GURsh9CNi75W0eewWzQK5DVrxDTqFMs8c
         yX54CIO/Qk/Vp5Y5XcAzNwYeB+cLsadZ6oS+hStaYTl7HzAT3cKI9yzzEAFXYnutyu6N
         qMzUogP/a7fhFJ0xZ1YYq+Bj/mZoEiA0xnz5GAGDGwhEQGr1H/uQs6CBNXxjwlfxE/4w
         NCsNsNoEslBhxRLOLoZ2VfYgq96ikJeBB4YPKbmRu24wL0a4Bm9tEixlPLGl/qrCXWR7
         nzfZ12eIUI3SjkeoqlOSIJQvxoxTLVnQ0CPowOcVZLel0PKBNcgaeWpKjXqe+oQWNOCv
         kqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191755; x=1796796555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=M5EehWdodReQh62sBp2lN4JsfxKdu7uafBX9FghWan0+pSi9IKwVvKC3kFRStvGs93
         zaG3K3qGrJTDJPMJnvRM4kOnJTKgSp9Q3KJTvNFD4pTGpJIoV6SlsZw2QfmIfdsdubUt
         gDkA97/UjuBPzyWF4QvsYJ6ynuYGHZwOuyQ9bYfBZrnJ3kXi4yCnzVm2I4EtNmRPv+5D
         b2cZGR+LI3dR960qvPfUmMHiPay5jtHoeU6KcBx92GICMZOs9D4ttJLWc57TIjwyOlXz
         Jd9pV8jijsvOWSNzCClgVTDK82jbtnvciC5JjrUO1SXvSqz5mQ+LI71kiFJNzaaRfUVx
         CX7w==
X-Forwarded-Encrypted: i=1; AL+hErH4WYLQBXaRvJoxu6JDxWokBlqnq0zp2g1GoCLGb/lZICpvuQSm5b7o84o2K4m0aP2mq7d7MI44XzjP3CM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+zhEw+DC46tO/H2QDSHCMqB7HY3/H7K18G05rPHihS2Z6A8XW
	AKfFGvqkOFfbDYN2rNOENx4Z21SCp6ZZmoQ2tcyCPRSzn/Wpi1mH6tLF
X-Gm-Gg: AZFdTZehEoLfoG4ucGs2QbTQkzRSG56Ne1dse/uGNkRVhylBCuzdvrd91KeOIG3wfQN
	BmePJwBi7JcML4xBH2oE71igiluU2Vof86d4OqRCLr+n2fjVUJdXTSCJ2iPh25w6HuK/QkJ3lc1
	MngaNft2lRYeSxREvb93bQtgATE08BHO6bCucCs8bX5k2VufDtGaBOV7vSpAOabYJABfrfqIj5n
	mR8JsWKou/JYoVNLE9YXzW6boX37FknGKFOldTpVVMi0sLXPKNP6T6p9U3qB+Ao/gAdk5CfIR/7
	qHc33UrUzkUViQgxpzEUZGO0swJ4tV2F7pOMUizAxsURazomuuhP1bh9cez3Gs+ZIsnBg0qNruh
	xkuM9pX7UWLLr3qy7XEqZXROmXBU7bEE6505mh+bfoVvhHulwrlr5ihdUdGqso3eD4tz2iR7yxv
	2kYlsdEuImQb7R6SA16OoCn3wZtnHCP6768xUj6ZoyO73f1hBpP0qk7U5NMzP602V9PUki2rxSc
	dsCHj8ZlRpwLrcmHGX8LIdKKyXO28s8iDrdG2I5/dRyN78kl5DG4tQfMEIEXOw+6M5BLF35uAkA
	dYKXcawOYVHsgI3g9vFVEJIF1pHI7WWRWko3s6mOt6cVw4IOQGDyKuQ9zRTHke8QnUuEwgggUXu
	yRaFewcKpR0ENx307pajTxFK+btOrDABMenr3UyKH6g5hjNIAlw4abj3WDp08oNR215+TqBueLD
	jCi8+hd1L201FLT5YFBdq+AVMQJrQIB2JZDw==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr744973085e9.16.1796191754463;
        Tue, 01 Dec 2026 22:09:14 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-b32d-7d01-e9ad-246b-fa87-5267.310.pool.telefonica.de. [2a02:3100:b32d:7d01:e9ad:246b:fa87:5267])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm738319875e9.0.2026.12.01.22.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:13 -0800 (PST)
Date: Wed, 2 Dec 2026 07:09:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Amery Hung <ameryhung@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
Message-ID: <aw-1ou1al3d9BiSG@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
 <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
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
In-Reply-To: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>

On Wed, Dec 02, 2026 at 04:11:47AM +0100, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> > locks. This is deliberately a conservative RT-only guard rather than an
> > attempt to classify tracepoint contexts; non-RT is unchanged.
> 
> It's not. Patch 1 adds new failures on !RT.
> 
> >  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?
> 
> No.
> Pls do not send stuff straight out of LLM that you don't understand.
> 

Sorry I tried to revisit this after the stalled v2 discussion and got it
wrong.

Thanks for the review.

Karl
