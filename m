Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566694;
	b=KKLI66YzoGH2fkM+YcvT5F1Fi7Ru04dwcOn2c9UkiEFkewP4MFLK5VpJFxBWEbhFRnpK
	 rVACw7x7n4NiZsvgr3cBTGqjks469f9jat7ynVQcMsAaV7rykciSBgKevlV2BCo83tQ3D
	 rgcANu2JIbx1aCP+U/g5HgtKg7KdkPqIAkYpSrLdYOiQM7VTFi6rxv3NB8NRPIgnHqxd3
	 j8nNOcQ8ZnfEshvtyGHow46QvQbLW8ioc9udlhVHR1scR4mvjVFYONwmcgs0mlqQzJuSW
	 r+sWoqyEtOIRv/O47I7fZh+rcQGsTSPdcBNiroLTUFAqkFEdf4G4K1izElk5Xhfx26g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
	b=HFFwtHQfqekK5QRFfPwXmakC9Q7qvelawx+yDSGBCCQjZvfO7DzU/OmpXtQA+Ckv1li9
	 W0NxGhuL92ESlz36aL/qhkReM2ZOIV3yOhyVgNuMFcPxKY/MVfl0yg2yMT+ZQSi4XRR4S
	 rpaA0XRIClxIVRYRZDYim0jJ53/48ZBak14tF+qeoeWaCPd7PonfSpBdOgaiWvKHcpNbe
	 QsYrjLLBdML1UB+8+tWbztB6Oh2Cmo3oEYgExz0gMuDPWR8tamTUkB5XqKQYr6M/vmH0H
	 +MOEz0q+vOA12oa2j2FLdJRmE3d7OqSjtPqE5WxZmGc+prir1YXTw5sqqNKhyTSOHtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DM1ISvpt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32941606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32941606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DM1ISvpt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed488691d9so171650f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:04:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566691; cv=none;
        d=google.com; s=arc-20260327;
        b=rUfNMoyNyRmFV5D8KvNDM9oCOmipeZZvtxFWZ0igwiut6qwaEMMloDjGaZUVtbLsZg
         EdRDScmf7Lxc2XoBoJMMsebqGmzhf90+PdhXh51C6KOCVsMQuwHwI0Yv7Y4o4oXCOpII
         c2l4MU4sVVBm9ikrfA0GobeNP1w/R5sFU43t0+7czg3Sf0Qzz012U1Hdhki25i0GYAVJ
         4ZGr5rpIohPmIMnk4eq9WTBcZVrEFYjEnWrAIHV7BVfHtT7FIKBu4yFEsNBHcXbZNy/n
         CBVjIqf9OJaffF4saK8lxD4Oliftz0HNCE19Xrhgy2TN9mUBu40pIgmwqEB63ZrPZMGP
         qpLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        fh=L76XKVpR8SPDBkZnthRh7MNtfMmQdR6Quemxw5JCvSg=;
        b=BLn4i0N8yRp1SEYudzlch1Zv0WvF+sB22WiFisiNk54cBy0ThZa09/z0iXlZDhZyt0
         0aVt6I8tkEbp3tzUAYsZWvgG81mkXChWZrI4qoNj1blNipGxIOpUtIXNfw2TYqDopFrg
         hYmLbefOWfmEHi5T6VwYu1c3aUxvfdCDj7rAyBl9X55RaCo229K7wtBYNPcFcb2iFj4d
         8WFLDhbz4Cz33qu7kMLyPELogdFHpPPFg/rsj4KO4ITqrcPYddG6jTGSdggmV1luqpYT
         IlD8utVKqCm/J8A9McWos9kENMmr1TNlpNhRkmdRNrGaB5zpCQCr9AZcAZI0isKHEa1V
         Aa4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797566691; x=1798171491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=DM1ISvptFGKajKeCyz+mIEth+MbX2IL+h3BV8NhRB5h3ZanorgM5CXqcwobi+qODTN
         jqb7t81kqnN6KFuhvK4NfgFOisWMzVPM+iHnd/YbkKW90dwUUZK4Z2iOBpqlC+pfYulz
         6yboxzX8SjA5dK9RxygRZ00IFEtcqM9N5Yy0JEaG8UfUpyDE5QzatpHiXNf/iK4fmOUk
         L64O058y7wflFaqUhr7UkjNYSZJ5sC+tWOfCI+41SjLmLV3UQPqf8T4QbthRtiMbtZfR
         en1nOnkHsE8Nrm9AdGWDMFahtf1QvFNHVML4F/VZXAFhv9xRG2O236ViBkL23MbOUb44
         2C0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566691; x=1798171491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=u3EMIiriJARvk/+0+p5Gs5V9V5vHd/ug54ySU2JQnYhaesUtky26opidklBTps+pSq
         wTqs1t9Bd3eDb4GXYOz+ScO3WfmjWdorbfbDwr0Mq1/NxkhTZhfYgQSZ2qNZycQ2CTm1
         aUpLj2brnVhNZtefOTtMtdE4AlakcXQQz1yH6LRoxAw3oO6x3uWVYbXROawXglqQSeQ0
         PXv5Nf7h6FNiJpX7QDETsuzn7e7nMSSe4cPYZLnjD71WUkhmp8OxNWgzWtqmkwi6vWS8
         uIy8/HtPc5jKzA8FDxQ6n5tzLuxrKtgkjGWuzp9UKAy/uFklDURlrsYBWKL4TjXXhoAP
         DYSQ==
X-Forwarded-Encrypted: i=1; AL+hErGWVKDsF27BhekpjdzkrCc0K2Z/leuJkIlgRk+HEGTafXDGPNJciCjz9tAy16bD4Hv+pMNoLysESanfQkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzU4Bs8mmhTNDWsf3YIDQcQVfAxICNbCfs/p0NbJgNJ9rk6OEG
	MykrDEfmsYBV9neNMek786PkBAUka/vAr12oLpeU8LfLDXfxssBojXC0I6Ehp53R/1veWsYTMfL
	k1xH1W3XSd2G5vPZebN+//VVCrYGfjU8tqRFB3Gi+Dg==
X-Gm-Gg: AZFdTZdEJxDQMwP6D7GHDUiAmRz2JKU3qLegQ/hS+3Yt8rJaF7JvF2zeURFqw/Di1aH
	6CUesXB/7CuSWNJd7tEFCBo9wkmkG+DndnYHweC1/PZHHys4du5GUjRuc5e2MwV3a92pT2pQzoO
	pMEy3/977aajjh/VBwD3j91Jli6FMgnmuRIv7ClO/ecStLiY0NFzZZhpjlXRwhl9sW/DUqIcDLa
	mEGAKFuoF/q3DGr9jhqt+ftWmIxEDsbQ1FPlC5FUTtEVJaC63XAfrqttzQoDBflzLSBMorSHOer
	Dtc5C3wp9IrqFucr19uTjCl2drXzlu5yLVzjwhiIxaMv0SKDPpjUku2B9u+ZF9LkbczRjjjnkro
	251e5iCO/pCucP5mcf89v1Vo9Y2IM9Vjl+dE5KgQjAjt0IKfaO0fCo/C2Y0pa/mnTj6r3SJ1mX9
	28tgdsr6peA8/CkzhhTTO0Zaw8RH8F9ZHjJqLEHAILs427eq3/5ZxHnF4M/beqb628CI9m3MQKE
	m09
X-Received: by 2002:a05:600c:1394:b0:4bd:9564:39bd with SMTP id
 5b1f17b1804b1-4bd9e0dbd56mr68378385e9.29.1797566691092; Thu, 17 Dec 2026
 20:04:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com> <20261217183907.GA599975@ax162>
In-Reply-To: <20261217183907.GA599975@ax162>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 09:34:39 +0530
X-Gm-Features: Aa3M54oWLLGpDIr8d1zaKhtUIaPwA8LqLVHzjIk1BoqwqEDS8rjInjGTZqSjL9k
Message-ID: <CAAhSdy0aMdhv2E6acD-EN6R=nxmmdDLXdBLyhGXBbjVGvP2GSg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Nathan Chancellor <nathan@kernel.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Atish Patra <atish.patra@linux.dev>, 
	Andrew Jones <andrew.jones@linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:09=E2=80=AFAM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> Hi Anup,
>
> On Tue, Dec 08, 2026 at 08:34:05PM +0530, Anup Patel wrote:
> > On Mon, Dec 7, 2026 at 5:43=E2=80=AFPM Anup Patel <anup.patel@oss.qualc=
omm.com> wrote:
> > >
> > > From: Kyle Zeng <kylebot@openai.com>
> > >
> > > When unmapping a GPA range, flush TLBs for the processed GPA range *b=
efore*
> > > dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure =
other
> > > MMU operations will either see the present stage-2 PTEs, or can rely =
on any
> > > references to the old PTEs being fully zapped.
> ...
> > Queued this patch for Linux-7.5
> ...
> > > diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> > > index e92d564f9c77..1f86f80dac9b 100644
> > > --- a/arch/riscv/kvm/mmu.c
> > > +++ b/arch/riscv/kvm/mmu.c
> > > @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *=
kvm,
> > >         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
> > >         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
> > >         struct kvm_gstage gstage;
> > > -       bool flush;
> > >
> > >         kvm_riscv_gstage_init(&gstage, kvm);
> > > +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> > > +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
> > >
> > >         write_lock(&kvm->mmu_lock);
> > > -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, fa=
lse);
> > > +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> > >         write_unlock(&kvm->mmu_lock);
> > > -       if (flush)
> > > -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> > > -                                           size >> PAGE_SHIFT);
> > >  }
> > >
> > >  static void mmu_split_memory_region(struct kvm *kvm, int slot)
>
> The version of this patch applied to your KVM tree that is now flowing
> into -next (664c6a508d930cafd9d3c7d7d63d693eed30a180) is missing the
> first deletion line of this hunk, resulting in the following build
> warning in next-20261217:
>
>   arch/riscv/kvm/mmu.c: In function 'kvm_arch_flush_shadow_memslot':
>   arch/riscv/kvm/mmu.c:210:14: warning: unused variable 'flush' [-Wunused=
-variable]
>     210 |         bool flush;
>         |              ^~~~~

Thanks for reporting. There was a last minute rebase of riscv_kvm_next
upon 7.4-rc6 to avoid a conflict. Unfortunately, I missed dropping the
"bool flush" line in rebase. I will inform Paolo about this.

Regards,
Anup
