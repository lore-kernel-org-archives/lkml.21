Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020429;
	b=kGnTQGmwmW/mzqPUNfo/0td2sm8i05UJglTXwDHOecXaw0+DPCyYU82fwCCs+V1YyIfn
	 js+OAJxP8f3K+b7ZNSADVdeKcvDo3ZRC9BEoP4rDyVIJe7qR2NROO9aefCywdaLAgbhcf
	 aJIIv21YUUrgk+PVxaVXm5lIY71xPD/n+qilAjokazOySU8mDN0fi+EfrYyuO5AjaGj6r
	 +BwNp3VT2kA17Q0fRFPkNRz3t63od/SAQVXoneoANKIhBiS8eDSpXoqvNpRFV/dSVrCFV
	 RYNsm3GRgr5jm/8MFXz1UUnmhCW09UHpHU9KPHAIf5uD3NB80mmkTdboohxra9MfHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020429;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=eno7fhG3efsY4ihy35qnsOykCTFGyk87HNxa5xTo020=;
	b=azXauw7rH4OIDxc00R2xP/yRU3ap9TbZWEOUBE4/gSfo6T0HVO9Nc+T9E9dHSa41H4Y2
	 sTzf/+mvi04XLN+eLzF/NAAvudLdY453tHW1wREbeEwTe0HeATOQEAr8BdhBKug7nFzIy
	 oCZOmiQzdCvdXsHd2qLzkrTiS0Kcg4BGNdmRXe9OdmOaUrp0cGqwxht+K4KWgMw7d+Jy1
	 1T+Z9LaLn3/4GOXdym6OcRJ9rmSjMVgkSRMM6215yG2RqXAfY/6tNDpHhO3+qte25XKNZ
	 ymHMSpaoivPODM1mQR68ySUpf6tCw0O33EBkqBst4V6C6SIXX3XyJqYLTon2GqJZaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WB8t9IJG;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B99D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B99D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WB8t9IJG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eno7fhG3efsY4ihy35qnsOykCTFGyk87HNxa5xTo020=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796020426; v=1; x=1796625226;
 b=WB8t9IJG+qAalx18K4P6EmNF96lT/fHLw7zEiwg9dgeqLxo4S9rrxbuji0f3kTdsRUWXhlQa
 7aC4GcMT+Oe7FJ8xlTsBjy2eE52da7cOK/0cdco9BkBEs8hBzSELmKnqN9w6TdYrU6oA+MJFXa7
 AJ2cu8k5Jz3s/Y+KBInXol/A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a079602423b6f26;
	Mon, 30 Nov 2026 06:33:46 +0000
X-Mizu-Trace-ID: 3a079602423b6f26
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7196e87.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:33:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHvWBuA613K5JHcxogcEDz4NMCUjTKxolBFzAwbciReZB1HQbi7XVcHZHUxrIJYo2QnDFEu4PYQIqTnSqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RXQf9kqzEGE0d6JcR6rhn72nvwS6IVsSK8llWJ+MD/Gdtj+vg
	eBtt+5spxnAFPAOLLsXi6F0AnQgU6Ae7m+p3tqrNSsVjd9mM7ogsuzpBp4mz8K8KpO9FYBRK2SR
	kGTr50nplpG3ya5O1JSe3URWHGe/sJtlphBpwP/j0
X-Received: by 2002:a05:6512:158d:b0:5c3:36c0:8a91 with SMTP id
 2adb3069b0e04-5c336c08cd3mr251875e87.7.1796020420050; Sun, 29 Nov 2026
 22:33:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127120623.891129-1-fuad.tabba@linux.dev> <20261127120623.891129-5-fuad.tabba@linux.dev>
 <87jylwne6p.wl-maz@kernel.org>
In-Reply-To: <87jylwne6p.wl-maz@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 06:33:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy1YEo21AZ2UAwe-X6ygca_Qb7pnbpe0DMQmMzRSTHMRw@mail.gmail.com>
X-Gm-Features: Aa3M54olUe76ipBZ2ytc6qtAmbZ5SXicGzSHuzHJntz7km8-GeaF7SyShKRq_jk
Message-ID: <CA+EHjTy1YEo21AZ2UAwe-X6ygca_Qb7pnbpe0DMQmMzRSTHMRw@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] irqchip/gic-v3-its: Zero ITTs reused from the ITT pool
To: Marc Zyngier <maz@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Zenghui Yu <yuzenghui@huawei.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Steven Price <steven.price@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 10:06, Marc Zyngier <maz@kernel.org> wrote:
>
> On Fri, 27 Nov 2026 12:06:22 +0000,
> Fuad Tabba <fuad.tabba@linux.dev> wrote:
> >
> > Commit b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a
> > non-trusted hypervisor") moved sub-page ITTs from kzalloc_node() to a
> > genpool. An ITT freed back to the pool goes to the next device as the
> > previous one left it. MAPD is then UNPREDICTABLE: "When V == 1, the
> > specified ITT does not contain all zeros" (IHI 0069H.b, 5.3.10).
> >
> > Zero every ITT that comes from the pool. The ITS then no longer needs
> > the pages added to the pool zeroed, so drop __GFP_ZERO from their
> > allocation. A pKVM guest shares each new pool page with the host,
> > though, and pkvm_set_memory_decrypted() doesn't zero what it shares, so
> > the host now sees that page's old contents.
>
> I really don't see what this pKVM comment adds to the reasoning, and
> it reads like an AI leftover. By definition, if we don't zero the
> pages, we see the old content. If pKVM needs to prevent this, it can
> do it itself, but that has nothing to do with the driver.

I'll drop it in v4.

Cheers,
/fuad
