Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222216;
	b=YcPNs3RAKrUbzdGMtF+9K4QKhc66gnWF2OnrE3N6njiAsPLrj8zT1SvMEm8s/8Ln6uh8
	 e/PV98Ixcs6Vtte3oWCcinD/AnCsIpU4vbRIqsU0J4Yq6WRsQ7Kfca1ZeW/ntS6ipKmPQ
	 5+JDBxcv4eI81dIDJFSNB9vZSgGCUySjGSr61I+YcXLQ1F/mj60yL5lA64TofeTrOuqK3
	 hTSJXwzOtkoHxm479fVQaBDWXd1vg7AuuPNMl0IHU54cxWi+Fxh+7VB1n7RQb4Xp6V9Jr
	 EYFNMYqZfy1BQ0Vx/vzp8n6iFOTb5MipW5FO7EGZLeAh/wxMtLp8JDos7Ai2gMu8/eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=0Ra01LziiV1X5JIQm1zF6iJ6ShvtO+KOP88oukEWgOt80SPINMBwf3WYEqVL0EhIyGAm
	 CmcQgNyvJ4ynboy0yXjdGXJgwuEXY8xGBqmXe4jRql1IUuh5adP1kUF5iFYo3GCRNuGja
	 /41aYELVboebKr80++pCgVG6f04eudrckh+9u+pN4xkW8d2bziFWsG8dqO7Zdzoqk7444
	 dm9BACnY6PHHxhZsP7OXbWaAVPSgojXjlwn9/uEE4JX5SjuxZY4d36OvkleF2PGehu3Rd
	 Tv1/kRAw8XAg+DkFqMPq708MLkGtJRwmLnE3/rV6OXrjHuOpGwbqVlBV+YGM+X1eSXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5C5606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso125424875e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=Pkj9Nq6jcno3E75YCrkQ3La6+45HzagGJwoUK0yZfcRLJv7iy48ymrhREypuTiu+po
         VOUm6gGy1WRf8YvOdFxeUA4G3w//laIRyo5xcIqZXNDhaChbcBRZsG/M4pdTKoKDvqqR
         ZiDg1hL82ZiLvM1qq0YyzkZWTw82lZ6ibMYFvEIvspVHJOLIxJ7ZCsq9mIlIEPIP/+ZV
         T/qltAzbnN9XfCtq0nd1Y5J4IlpNTCgCZejU+kPiJQ9jNsIu6wyj8lITdx8veufg9wBK
         S51YwKgzzmwPaWLXFhp3Zb7oOapNKDyXkL4dXtWo0rzBvhu6vyWaC4NvdpmFgQr0uuei
         lnXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=Y/JveNHpNpDzl+lu/dJ4qnr0nG9Fzp0WYJgK3E7v+50=;
        b=BggH4hcSuemZdL0m97HImfpcDWSC4TmL8Jtr5cKXkvE7PPxJpufuXRJwfUdKX/Gmue
         3Kb8vmZZULFidUvUZ3iwbXDNw2wfqH1XjmTHOIp0cxhpqYd+K2mZBrAbo6IxJDOtOpg1
         G+bIeNZrA+qvTtbkWqmMXlJPLFxWg/TLa4R5Wn1SxF6t7qp4Cu9m3PgGlxV11oNFOoaI
         lJ+0YNDt+2JsKT7IQhSDgJM8OIvWdZ1fjxbm3qHymMRBHrQkx25N593FqRKkWGDWd9Un
         ZsR8QprMOYDs4181GV/hlh6PtqVf0+Mep/USSlESrM1LVMe6FgckGMN7o47STvU3iXWk
         IwBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=ZlDTa7KIu+eeSRtbSPGbuH4qvwnyOCtF9ZOR3/+b7BlsU293nWqC8c1K8RVZ/IxYzJ
         0aD1Gy+yk9fsNplmALPhD5HlHMk28TEp2oABD38C6NnTGYr9vVN4UzUoVmIyaHHznPzM
         pG7fS6XOIYAJm6xZTOzCENBXvWTCw1pPPFCw63YBBnzv0b02+tbDCbNjNN0oTjpi7F+j
         t1SUxw/mEB68M7Ds9f3Zgim+puauPCD0T/IjrD0PfDG3UMVuLK7ON49zLL8H2axlHcCl
         8/7T0rLhlVdYgZBpgrmsap+myzdiP+sPmS9CU0w1WWDK72ipwmI8m7vGdp+CfURqHHHQ
         OESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=1OtxbGXBeuABz+ixHtxNnYuCBT78bO27jEk44GjyMdzDlb1sB8jxCQUd9A/zoq3ko6
         xhmYyDoiVzhHVl/k+AVp9psZ0+NUTucs+R5hI1utYPZgPcrjNqeq4MKuys2BfLip/WFw
         F9Pdk95wZSPcEyXycgoHLRx90fla0/gHHBvM0gvKU+1fR0jdc87Wy2l+j4gGzXzxhNEw
         cTZSwQ/N6CyBpTIhxDsBI4/NlFuK4WiNL0L1YhRtC4iurKTO3H7K1mLy39BsFEr37ZfZ
         ivYGnsqekD6x3mHmDvquo8RG90FevYfdsVtUInGg12OgCDV8orOpr1qXwAJ2bEuzS/OA
         e9SQ==
X-Forwarded-Encrypted: i=1; AL+hErGxy+Hx3K1iXzrs6CBM4aD9Hv1JJ7mLzprD9AFu7ItUAcveTQ4tCMqjjVVpOzKaJZ6PExKLNe23wzr80W8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ICpxi5+Ow1a/bJHAGoH/cbpT25tfEHJTXn6QZ8PYajDKPVubH
	DStGpDrNlquFh2gtFetwMOe/GHMgInDIO0Obx3+zwGeYRqAh6JlVdV63JTN5/Gf+K+tL+bG8jEd
	llnsk2bN67qLcP8MCry98pmajZ9wiCa/YfuFRapZC/Q==
X-Gm-Gg: AZFdTZcazlY3d0ypDVucy2ru68nbgAAX65/0sfvFuovVdw90nNgs3RYn45Ccq3jF5bA
	nVok+TlRoGjfRbmrTHDdSkB7Ldkp654POy9TJ8v+RTK+bf4FSA4y7mCbf2Uu8Ip1wUeLr21/CgC
	tH0CN3wyfY+funnLlSbUCjiiUcExWBEoMlYtHgL25iuQiE6Nd//iZQBr1b/udvw5axxNv0UBgyX
	h2m/rY0DfM02H29ZHu5JvocAEK34EkUuLQxeuMHaQi+ahztV+HUgZnTtm/GF3D5tavJDf3SifFL
	/sSHy42UhqAySA2K1IHTEUPa4OHdtQVY9dyV7ejtLUOTtuv4SXZ0cLcVCdmfO/qt4s2WYzl/tI7
	rrxG2xLlT042xE27k+gC4a5bJSCNoaGHyBzYf7TRb8lg2xWochTL1nSWcoWzzh9X8BcH7V5JLn1
	9H1aYmy5akOQ0ssFY2W4Cu3rkzARwFV4lDdCo0NFyw9u+jxFlwFbpGQg==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>
