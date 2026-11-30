Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047806;
	b=s64lU730jKwJeAbq1WaisjiV+F8jKCgdMEB3ULGeHHmLc9KFnw3IMKmJiY1aAthSI/Yc
	 Fpyephml2fzB1n1Xn21DGLITll0WI1I6kSAiWMaO5dznGDcswwdflUMhD1FTMPBAipbN0
	 LX6YyW7586QfLzi6IteOghXrrtbuZ2t5iOkyiVWq/tc9OzudtOS1ovJYQ5gcJU8nJejkO
	 qEpm8UQNkIdg0DtrC6SDEkUJTBtylUQm9u8Dku6Ln1McsvsVHLDmzg61o3IhvTySSf7ip
	 846PIhfGftW4W96mhSRj8wX8M9byWjJjkdeQjcuapjPJXoYr1LrKRbSGvLJdI2nCJAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
	b=ZiHNYlkMW4G5x+W9AEv5fZvn6E3Sq2k39cHvEK+1Np9cksa2tXxNPBP+D4SX3vjSC2hP
	 3/Ax3GsK2/ibm/6KycAZIJW45NgU0WZig7HzzvJIPUP7gQNNI3has8tFbrvjxCXlNIQJg
	 2Ii5TLSmzt/L9S/StNJH//O0lmMQHVi9Jy5kj8ctRrW+JW5S/5S9955YC+yOHX3AKld9E
	 vcnwzqSzdghOsAWDfcJmxMsMwpWpaz3o+91HbcmyhzloaYAHk1BEE9BGL1Cey2Cf/2PUc
	 sZSzU4R82kcKtmlh4sS/HNiqdM0iTQ3epwJfn24qNNtT3gK5kQXAiDhQvpPb5nALPwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Hjhs24iJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D6606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797D6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Hjhs24iJ
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8479f46ecd8so4165560a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:10:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796047804; cv=none;
        d=google.com; s=arc-20260327;
        b=j6mcFnNA6J73Y7m09wPKT/uec7fT+M8w8rwYBV2XzHymWSr+gnAJwNWZPkwOZnODBc
         qECCpuwMf31/EGwCsvaGGA98yUTJEX2TrY8VTccQHZkmBL9tsreRfEf08jzdT7/mVros
         ntt1i5UfXk/U4hUG9xK7yCt3AUpLN6o8D/rornI6jFUf6W6FUiTRfdYvYFQntDrCa7fW
         PMLV+CXPCGNcsDP/fDrZiX/cuXtZcbll0LIAJaIq6n2xdZrlz153pbBFUGA0obDzsK4l
         Y0F1NZ+i+XmsFZRxW9LCHXkUE1SFX9ndYEjYCvK5jRBvmoV/iC6iOgjagK6/0Of7+su6
         jTxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        fh=hx2xU4Pnm0iOZAG2H4UHMbu0jUoUcK7N2ob9eML48WM=;
        b=oC+Vd9Z4HFZTRYkKk1bQMvFbP9IwrzuTGU32N4NObjdUCu0NF1Xi4iXPF1+DFVspEl
         o2VFW2mAl2Zgv5VNcWZMYnN0VlmCVkLhzRQqWfAZKdTalmXnBDU9Lq0RYEoYn9UAhkx2
         QJY9FvAgHLl+1alnY0vKmfiirmMysTo0veDqYhiD5AML4ZL7Z3w0mCNh64w54cjD5NWl
         atMhZ+x2WR6b3N7v3ZT2MpTkm3j4ogceAXJNy8z4kxva2hUwY+I9itWVy5wJ0lhorBVc
         6+0of4EzJfDWJVHPPMcaHaIudOOmi+CEWeIgKWcKc7QBtBf5xmIblvzsHjdH42ktWcWH
         4Qaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796047804; x=1796652604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        b=Hjhs24iJmSBbAm1WcEAR/q7iDJ+PnNSYIrbdg2YmWwcfVXUGF4Rq0hF9CFyrGUKE4I
         4EJWTrU9jlY6upwBFzhycpl7u+zT47PLvZekhm3wrgXMVC4z6Y98qhNnue2xQG5reuOT
         1z5cdm3k6svpKKWwAgRYgnMP6TcEiUoNNMM3gKRayh9kj9mt0gq/30PFfXmhBg6Hj4km
         K34eYY7TF529qfFkqPqGjcij5l+LEhrV/b0bkhG2lVDmLmOKsp6/4fVkIOoNrBDlTCL0
         kBU/LoV4WjUVjDCan7KE86qRo4dip6hhX86lohdeaBjMd2epyaj5K9kFr6fXRELjcC5e
         MfrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047804; x=1796652604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        b=hu6wMvuMoPHYVmb7oHxh0io9QLNKRW0XeBPVmEgw/IMqfofEnjo8KhnQu3Tp9bbUZh
         iuQOnaIyAkskdknzEvNmx9WcffRDZXbRKoiASj5H4RSNNfH++nmbY0w+MVvYgzeTdQ1i
         J0uEpHno9F/3nfls8xwv/51YHEoQ4zLOvoIuDSkPVerZXpjpeaMnmeO9WK5GjmwdI56N
         T15yv0wxEQsTM3txhmTYXfYPmHJbVdY6u9JnoYII64s9YCEy5Xs+bFS7eL3ZUjgnSCab
         CAvDJym+GASy2ty4SzvGSw4ubbEsUiwS5VlmjBArP8nGnymf0m6RCxBwXvfIyF3mGTCb
         6s4g==
X-Forwarded-Encrypted: i=1; AL+hErEdJwr3fL3U+EiAqrH0Jns+pz6y0JR46AqmxhrCBlqBU6ShHVH+DaqgobpXK7LYGvflMHS5+eKvf2Xpglg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1TgjqhPMmXEZJ6c4CBMOOdsdPQjIWLWACdrwZxVm99RJTV3XZ
	ZzuNBwYwNg6fozNwZG72EVIL9ypCJf1qomgf8sUJ9jPHpbTiSEJWb9at4VKzgB+xkagkJWEDxmh
	aJu2/wKWwBSiUL8ZxKnoR+Nb2hBOpb7HY6EhOj/5PaQ==
X-Gm-Gg: AZFdTZdkd0ACykYlBox7iNlWUCYU3duHEIJvF9+RTEZpZgO86n0f5qaEnIYdVLmYyMw
	uii+bqRvHhR8jOTg+fyhr5e42kiUOsonkhK5Ad0K8ltkchhXDpUFXaRD5U5/LsN/ryIIdf5S5RY
	VvYMuSQqPa/7RwZ0loeIb5UyDztctnIZXh2ENI7DIHMtRDgGf8Y7pel0R6ol6Nsd77XlQy57ayZ
	foXuTypRyaKFn+MYu+pFcDKs37GQT7DtqgoaY/SsnUjaJsopSskqasFV+aEx8OIbWztPRLkR1yD
	40ZVMQ9Xmi/3jOtkHZS0DdPsX+W86OisEFs1JHw3T4/bEmE2LNTlEKZ4eOJSOpU70j5KyWLGydg
	TtjqeuaRAJVUhGn8WPcaJ4YWuqYb7eVIbqAkpAOFnrRc=
X-Received: by 2002:a05:6830:34aa:b0:862:b979:866e with SMTP id
 46e09a7af769-86315674ddfmr41095171a34.12.1796047804163; Mon, 30 Nov 2026
 06:10:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
 <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com> <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
In-Reply-To: <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 22:09:52 +0800
X-Gm-Features: Aa3M54pFVx5CxMWArrtKDkrjvHdVuGY-3IqTSY5J80wGedreBnSQIYN9brcSoXA
Message-ID: <CAEEQ3w=LN-Wo98Gqn6mTTbCRCtiwiTDfRZe7VN46BDCqgRFPxA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Ben Horgan <ben.horgan@arm.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>, tony.luck@intel.com, reinette.chatre@intel.com, 
	Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	shuah@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Ben Horgan <ben.horgan@arm.com> wro=
te:
>
> Hi Jinjie, Yunhui,
>
> On 30/11/2026 06:15, Jinjie Ruan wrote:
> >
> >
> > =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> >> Some resource controllers can accept a wider request-ID namespace than
> >> the number of configuration entries they provide. Arm MPAM PARTID
> >> narrowing is one example: requests carry a PARTID, while an MSC maps i=
t
> >> to a smaller internal PARTID table. A future RISC-V CBQRI backend is
> >
> > We have been working on narrow partid  for a long time. Could you pleas=
e
> > drop the patches related to MPAM narrow partid?
> > > Link:
> > https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.=
com/
>
> As I see it, there are 3 different options for the use of PARTID narrowin=
g:
>
> Static mapping.
>
> A static MPAM PARTID narrowing mapping. Jinjie's existing PARTID narrowin=
g series [1], is the latest
> posting on this. This is an internal mechanism to the MPAM driver to prov=
ide more RMIDs to resctrl.
> The MPAM driver uses (reqPARTID, PMG) for RMID and intPARTID for CLOSID. =
This works, without
> altering the user interface, resctrl itself or the interface between resc=
trl and the MPAM driver.
> James also has a prototype branch [2] which has some known problems but d=
emonstrates that only the
> MPAM driver needs to change.
>
> At components without PARTID narrowing non-aliasing controls have to be h=
idden, e.g. any MIN or MAX
> controls. The number of controls needs to be sanitized to the smallest nu=
mber of intPARTID in any MSC.
>
> The static mapping is useful for existing systems without many PMG in har=
dware and that don't have
> important non-aliasing controls on the MSC without PARTID narrowing. If m=
onitors just match on PMG
> rather than (PARTID, PMG) as will mostly be the case in MPAMv2 then the s=
tatic mapping doesn't give
> us anything over the default MPAM driver policy of a 1-1 static mapping.
>
> Dynamic mapping.
>
> A dynamic MPAM PARTID narrowing mapping. Again the MPAM driver uses (reqP=
ARTID, PMG) for RMID and
> intPARTID for CLOSID but it changes the mapping at monitor group creation=
 to allow more flexible
> placement of monitor groups.
>
> This was prototyped here [3]. Similar to the static mapping in that it pr=
ovides PMG constrained
> MPAMv1 systems a way of having more monitor groups. resctrl would need to=
 have an arch hook to call
> into the architecture on monitor group creating so that the MPAM driver c=
an create the mapping.
> Similar to the static mapping, the non-aliasing controls at MSC without n=
arrowing must be hidden,
> the same intPARTID sanitization is needed and is only relevant for MPAMv1=
.
>
> User-controlled mapping.
>
> The MPAM driver uses reqPARTID for CLOSID and lets resctrl control the ma=
pping.
>
> To make full use of MPAM PARTID narrowing the mapping of the request cont=
rol ID (reqPARTID) to the
> internal control configuration (intPARTID) would need to be made visible =
to the user. For each
> resctrl resource (L2, L3, MB, MB_NODE)* there could be a set of internal =
configuration, e.g. for L2:
> red, green, yellow and for L3: owl, robin, nightingale and for MB_NODE: w=
olf, dog, fox... The
> internal configuration would determine the actual hardware values, e.g. r=
ed could be the cache
> bitmap L2=3D0xff00. And in the schemata file you would specify the intern=
al configurations, e.g.
> L2:0=3Dred;1=3Dblue
> L3:0=3Dowl;1=3Dnightingale
> MB_NODE:32=3Dwolf;64=3Dfox
>
> *L3 and MB will need the same mapping if they are backed by the same MPAM=
 class.
>
> With a user-controlled mapping there is no need to sanitize to the smalle=
st number of intPARTID as
> each resource/mpam component can have a separate mapping. This allows hav=
ing a heteregeneous number
> of controls at different points int the system. Non-aliasing controls, on=
 MSC without PARTID
> narrowing, don't need to be hidden.
>
> The user-controlled mapping still makes sense when RMID is not scoped to =
CLOSID and so the only one
> of these proposals than is potentially useful across architectures. It is=
 however a big change to
> the resctrl interface and would need some good justification.
>
> From an MPAM driver point of view the static mapping makes sense to conce=
ntrate on first. Any
> changes here can be fully within the MPAM driver. After this we can consi=
der whether a dynamic
> mapping would be useful or if a user-controlled option supersedes this. T=
he MPAM policy for when we
> make use of the static mapping and if we need any flags will need to be c=
arefully considered so that
> we don't make future options harder.
>
> Yunhui, does your series fall into one of these categories? I haven't loo=
ked in any detail but it
> looks to me to be a constrained version of the user controlled mapping. W=
hat's are the motivating
> usecases for this series?

Thank you for laying out the three options in detail.

As I understand it, the existing Narrow-PARTID work primarily uses
additional request PARTIDs to expand the monitoring-group namespace.
Please correct me if I have misunderstood or missed anything.

The use case I am trying to address is the control-group limit imposed
by the smallest internal PARTID table. Consider a simple example where
the request PARTID range is 0..31, and both A and B support
controller-local mapping but have different internal table sizes:

Controller A: 32 internal entries
Controller B:  8 internal entries

The control-group ID is currently tied to the hardware entry number,
so the whole system is limited by the smaller table:

num_closids =3D min(32, 8) =3D 8

This allows only the root group and g1..g7 to be created.

Under the current model, g8, which uses ID 8, would need to select
entry 8 in both A and B. A has that entry, but B does not, so simply
increasing num_closids to
32 would not be sufficient.

Similarly, if only B is configured for g1, the desired result would be:

A: g1 -> root entry 0
B: g1 -> private entry 1

The current ID 1 instead selects entry 1 in both A and B. Although A's
entry 1 can be initialized with the same value as the root entry, it
remains a separate
entry and consumes capacity.

The approach in this RFC is to treat the resctrl control ID as a
logical ID. On controllers that support mapping, all logical IDs
initially map to root entry 0.
Creating a control group allocates only a logical ID, and a private
entry is allocated on a controller only when that controller is first
explicitly configured through schemata.

This would allow g1..g7 to configure only B and g8..g31 to configure only A=
:

Controller A:
g1..g7   -> root entry 0
g8..g31  -> private entries 1..24

Controller B:
g1..g7   -> private entries 1..7
g8..g31  -> root entry 0

In this case:

A uses the root entry plus 24 private entries: 25 entries in total
B uses the root entry plus 7 private entries:   8 entries in total

Neither controller exceeds its local capacity, so all 32 logical
control IDs could be provided:

Current:  num_closids =3D 8
This RFC: num_closids =3D 32

My intention is not to expose internal configurations to users. The
existing control-group and schemata interfaces remain unchanged, and
the kernel establishes the mappings in response to policy writes.

Controllers without mapping support would retain their existing
limits. The intended change is only that the internal-table size of a
mapped controller would no longer impose a global limit on the whole
system.

I hope this clarifies the use case I am trying to address. I would
appreciate your thoughts on whether this distinction makes sense.

Thanks,
Yunhui

>
> [1] https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawe=
i.com/
> (Same link as in Jinjie's message)
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/log/?=
h=3Dmpam/narrowing/v0
> [3] https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@huawei=
.com/
>
> Thanks,
>
> Ben
>
> >
> >
> >> expected to need a similar mapping from request RCIDs to controller-lo=
cal
> >> entries. Resctrl currently uses one ID both to identify a control grou=
p
> >> and to select its hardware entry, so the smallest table limits the num=
ber
> >> of groups exposed to user space.
> >>
> >> The framework uses a logical control ID in generic resctrl while each
> >> architecture selects a hardware entry according to its own model:
> >>
> >>                          generic resctrl
> >>                         logical control ID
> >>                                 |
> >>              +------------------+------------------+
> >>              |                  |                  |
> >>             x86             arm64 MPAM       RISC-V CBQRI
> >>         direct index        MSC mapping     mapping (proposed)
> >>              |                  |                  |
> >>        hardware entry     internal PARTID    controller entry
> >>
> >> Without controller-local request-ID mapping, the same request ID direc=
tly
> >> indexes every controller. If g1 configures only A and g2 only B, g1
> >> cannot select its private entry in A and B's root entry while g2 makes
> >> the opposite selection. Each group therefore consumes an entry in both
> >> controllers. Controller-local mapping makes these selections independe=
nt,
> >> so A needs entries only for the root group and g1 while B needs only t=
he
> >> root group and g2.
> >>
> >> This series gives control groups logical IDs. A new group initially
> >> selects the root policy and consumes no private entry on a narrowing
> >> controller. Its first explicit policy write allocates and programs an
> >> entry only on the affected controllers, then publishes the
> >> request-to-internal ID mapping. Controllers that have not been configu=
red
> >> continue to follow the root policy. A same-value write still creates a
> >> private policy, so a later root update does not change it.
> >>
> >> Entry reservation is completed before a multi-controller policy update
> >> and mapping changes are published only after the entries are programme=
d.
> >> Group removal maps requests back to the root entry before an internal
> >> entry or logical ID can be reused. CDP keeps separate data and code ro=
ot
> >> entries so the default policies remain distinct.
> >>
> >> Identity-mapped architectures retain their current behavior, and I/O
> >> allocation continues to address a hardware entry directly. The generic
> >> framework supports both direct-index and mapped controllers. The RISC-=
V
> >> backend itself is outside this series.
> >>
> >> Base: next-20261127
> >>
> >> Yunhui Cui (13):
> >>   resctrl: Introduce interfaces for logical control IDs
> >>   resctrl: Add prepare, commit and abort hooks for control updates
> >>   resctrl: Add a release hook before logical control ID reuse
> >>   arm_mpam: Record PARTID narrowing capacity per MSC
> >>   arm_mpam: Select PARTID narrowing per component
> >>   arm_mpam: Add an internal PARTID allocator
> >>   arm_mpam: Add request-to-internal PARTID mapping
> >>   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >>   arm_mpam: Separate request and internal PARTID limits
> >>   arm_mpam: Map CDP data and code defaults separately
> >>   arm_mpam: Add kunit tests for PARTID narrowing
> >>   selftests/resctrl: Add a test for control ID allocation and reuse
> >>   docs/resctrl: Document logical control IDs and hardware entries
> >>
> >>  Documentation/filesystems/resctrl.rst         |  88 ++
> >>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++=
-
> >>  drivers/resctrl/mpam_internal.h               |  25 +-
> >>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >>  fs/resctrl/ctrlmondata.c                      |  28 +-
> >>  fs/resctrl/rdtgroup.c                         |  18 +-
> >>  include/linux/resctrl.h                       |  17 +-
> >>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >>  13 files changed, 2470 insertions(+), 62 deletions(-)
> >>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >>
> >
>
>
