Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718362;
	b=B3QA0gcfWOHAWkEDI8YZlfuYv6jEQq9ZgE//7s/cjZu6eUJVdkYMGAHTX2hukE9+p2GC
	 8J5Yw09885Af+EBO+VgjvuNdopGHC/ie20cs2kFJJdrmom5ECwz1Gns6F7WBwOBLPjEVq
	 PGZGo2uIuezWC1VoKVBhHBdNiOUmXpBQj5/co0ZlA6pl+Vhcd6u2xSSOhBPaXKGFooy6I
	 nq7qttbdfsCv/bB1VYH/i5RGg7jxteMoq913MyAzUTM4oG59YX78Cnc4X2XAEmoYGNJX2
	 ammYSCdn0/XpSUfU2Mh1aekjAnY1t/wPDj/B8lJ2BfJ4MSR5J60YMCrbdIrfS37qaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718362;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GkB1nVMN3RCYfXUobRG7ZaXDVgYd7Qs9SeN5jrYo6V8=;
	b=RBMWoVFiC7wrQlbfGX1BO3BJbPh5KkMV6mhf6Yj/QlmU27dXU/QRZUfTR6/oHJiwt6Gi
	 yze4FEh5/SwblhfxMQCF/yThtZvbxqADa1jY8h0qwYFh6Jg6pYOmwYgXyCpa0jEQAVikT
	 N+Q02XbbORm/SHii5xgmJU8qK5TBlG9C1w+CT3BOh53W/P8+sLcZeTbYRGpY8c4Egw4o9
	 6ZgVV2VCpS9ryCMXpEJHPE8Z27nmelzug9f/zSoDENfMV9Tk5dZsJc+UpB98Gh6aNC7j4
	 8tX798ldWCe5RHJmyADM8K2HDhR6w9Be4VMZVnilCOmbp0Ln38VhQe+o/AARfmlIy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljouuVEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B413F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljouuVEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CCAC1F00A13
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718362;
	bh=GkB1nVMN3RCYfXUobRG7ZaXDVgYd7Qs9SeN5jrYo6V8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ljouuVEPl4G+1Bj0yx/n6YNfU7DT6X0UdcnurXcTeVNMDzaYbc2UzhatZsvorjA9F
	 1Zcodp0FRcuY62iUklstg0dLAEpF7oKMF0W/m8B9I3RvVWZmw2tBaQPPk1qefOQrqX
	 5YuIkg1FqWFXtxEqmTN+iEvY1owO69tLpiXG6WfWnpuEC5PMKHQ6M0yUaGuV49eGLJ
	 4POiRwitmCACCEQpnlWIfwRrGyUbHAPKK/irAyBYfh5ToWLEqcykaGWOaos95hGj6U
	 wkwd26RYMPLWE0Ed7zKTas7aBdEDCosTX62m7zOcC57YnOnPv21IMVYH44dqK9uFQQ
	 5RN45S13TS4MQ==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94962d80d34so268991285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:26:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEJEOPmJvlSFdndoVbdWyDwru69xao2AKYFaJ8347uZAON/QJ/BYW29xRZYvAkjPU4w8dwdh4/kIFashrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a+W5xy+ns7Ymz9Og7PHvo7t8hfNJw7EN7qf0AaYRsv8UDbOHW
	xELEIAEIB4WC5LRE8arBJFofzpSTtQTc3HRnXM/3Z6VATJa71HrRS1wwhmaQFT/1DExnVqSSNxb
	b1Y5QUQFzSOdi1XVqClz+8bgnxzuWr2M=
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id
 af79cd13be357-94a82ddc571mr2024114785a.61.1796718361597; Tue, 08 Dec 2026
 00:26:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202084826.2131931-1-youngjun.park@lge.com> <20261202084826.2131931-2-youngjun.park@lge.com>
In-Reply-To: <20261202084826.2131931-2-youngjun.park@lge.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 16:25:48 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
X-Gm-Features: Aa3M54r7ZQr92rVLZNhCk7QwGhEeGPEIE_P1U1W2K4n6wJzDCAasLpXcMdliUm8
Message-ID: <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:48=E2=80=AFPM Youngjun Park <youngjun.park@lge.com=
> wrote:
>
> Per-cgroup swap device selection needs a notion of swap tier. Devices of
> one priority are used round-robin and different priorities are strictly
> ordered, so a priority already works as a tier. Add swap_tier() and
> SWAP_TIER_MAX (no limit) to say so in code, instead of adding a separate
> tier structure.
>
> No functional change.
>
> Suggested-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Youngjun Park <youngjun.park@lge.com>
> ---
>  mm/swapfile.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa8220862..95928d9f85da 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1427,6 +1427,18 @@ static bool get_swap_device_info(struct swap_info_=
struct *si)
>         return true;
>  }
>
> +/*
> + * A swap tier is a swap priority: devices of the same priority are used
> + * round-robin and different priorities are strictly ordered.
> + * SWAP_TIER_MAX means no tier limit.
> + */
> +#define SWAP_TIER_MAX  SHRT_MAX
> +
> +static inline short swap_tier(struct swap_info_struct *si)
> +{
> +       return si->prio;
> +}

Hi Youngjun,

I'm having a hard time understanding why a priority is a tier and
a tier is a priority. Treating the two as interchangeable seems
rather counterintuitive to me.

Would it be possible to drop the tier abstraction entirely from
the code for now? We could simply have something like:

static inline short memcg_max_swap_prio(struct mem_cgroup *memcg)
{
...
}

static inline short folio_max_swap_prio(struct folio *folio)
{
struct mem_cgroup *memcg =3D folio_memcg(folio);

return memcg_max_swap_prio(memcg);
}

This would make the code more intuitive. We can always introduce
a proper tier abstraction later when there is a concrete need for
one.

Thanks,
Barry
