Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788708;
	b=Vi+IERUBpmlybnuEFQCeDCdWxQxL8/An8wTg/5eoDkm0QR1LwfUe+Hn3koBxpgM6J27Y
	 LE+0I4fW7wmjA6u11Rb3b3aIW/SFGKc+3oyjdkJtcEFhcOGGVc2DksD6QKo362nVR5p65
	 epzMx+/7TfMBvZ+gwQRZ7BHfLoc7zM2fSK3WGXhv7/euXOIrNLYxPBpDaOrGv3K20IvXR
	 n9ca0GHd7uKqegSbd4x3hLOw0phzojqNEdSS+iop3qLyk9cJ02SEFPAAHrx4ZKXwtqSMi
	 uWVE+gBlyMkJHgBXk6GUSiIz7LTdRddgJZE5G/O7dn+L3egmAHNFNcH8hnflH1VAzXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S7rlwbcAHgEcQ7iy+WcSfvo5dskJLjwOEbPgQcT+Jq8=;
	b=ysFtRUlosO7GjF118agsjA/mtEvjIcjSh9yxS6k1Xc+aV2dCC4GarRgML6YpGvXKWH86
	 o21CORiKeIkPsgYqwOTEyBCXGZsjXMCLaZoS6IDHZMd9/HwMjPxzDBLSyi6BMpJJAWstK
	 NsAh6PzWu55eCBdkqtERV/DqVzzA44lViZo/eYWw1eFWTM82XL7fxwD+6RNf0V88BhAHH
	 rOBUjz4A3fxAfNKspAdqlIjPLGrVtcpMhVXolCLPiVntH5clhsTFz0zfRct14wmf6n58D
	 nfj9By3na/y5/r6lEUBZ4Du/bX8513hSc48pNLFqMBT1HTn98mqcZlownoKdB97jHDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Bh2g7s4V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297EB606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297EB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Bh2g7s4V
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ae5389c00so286144eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796788706; cv=none;
        d=google.com; s=arc-20260327;
        b=ebjn6OcZkr1HGgiVVuuRLB9kTMHCyNPewBiREzpxBuV2DolVX57My3FtBLNJUlo9Vf
         z751Yk4Yb0yHlT2GZHcGF8d8LPqT9WBTk8lnGyEEiwVTSLUWyTwGdqexjogWzEkwW8r7
         y5cKdZFjGvIn8gAKEqmLjhS0W8zGjeOROLWiJqDqry23uo2l3e9Q4mECDw5bEarNju2R
         BtZmGcNR5XxYW/Rl9UlbAWdx2exEO1xqPl5o/PZLB/tBW38nhQNTrIbmn/Amq6fkkbvF
         qnQxOIQXUhuMPkmYvzh2PjTyXOUA47ygLd3CEakk9Xhi2FNgo5DtOj1NursOvCyTWk4V
         1Efg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S7rlwbcAHgEcQ7iy+WcSfvo5dskJLjwOEbPgQcT+Jq8=;
        fh=oxJHAbXFudfUosLOs5qP4SKdA05fZyluJv3PirEI2EI=;
        b=XJUG9eUVy1HTwIjCCROdfXs7r6KaqpBI1v8TcEBOStc6rdM0F/k1b/vkkjjL32IGXl
         7WcNu9xkAV9HVg5SQOfZTBhQBdHeUX+A26D2IVuxCDmzIy5gDNta3/5zuwCrzHYyESSO
         7bagK4mHlwpkrIcBS5f7oUl263Gxbz3161pLW70gOwRfD1jmf+Y/G9jM3mEJKFVyPun9
         Es/hey21/Anfg+xILo+zGlt0vdKFdi7PC/dGXnMDYtB+vp2I5H8HiV52mZQR2RDyaxIM
         i3Ue/qnbg7hqRkbp/ZU6ucIqOZ3YaZeXlZdw0m3xBezbZTncb69hwjoBf3bN+wURTOCP
         BnOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796788706; x=1797393506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S7rlwbcAHgEcQ7iy+WcSfvo5dskJLjwOEbPgQcT+Jq8=;
        b=Bh2g7s4V9xK5fyClPyxghhHuttwghS7BtyN/o6UbIFk6PhHVUnFAb67zWrTugmfUl7
         nhhisVNxo8m1qY9GebNCh6oOmHFZprbhfXjwLoDsOJA27+Gec6Ijh7WvixfjFaMhr3Za
         9cGPczDZkWkcKPhs3bRLf3IEIn22Tu4rfn2QP17xKu0jDRWpZx8yBQgtVwtzU1RvnuV/
         oPy7Tc8S/TLhmb9O3k6ziIbuJeAUErmBXThln123eZ3ACVw+2qA/F2fevIKBaCo1HzAZ
         YVxmVippxHwUYiyIy82Svahr3qL+zntOSrQF3lxYlkIQ7DSFOyWBKmYPos/ytjBPkVT2
         HQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788706; x=1797393506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7rlwbcAHgEcQ7iy+WcSfvo5dskJLjwOEbPgQcT+Jq8=;
        b=t4qAiyL0x6L6cCftK7ByQuLH0ggwLgno1lMCD51IE0G6RU8HH7ZnkJKg6C5zmSg0SM
         tQLTmuDk51YJIfkwsC3HD/37gJdXTdjRJ5MQ7vj36ABIrnkZaIdg9T3mXJ3VQ1CA+Z8n
         5MX41VKiWMlm3KLU+fxZJgsSgi3tbKjUnIJDex8dtzCjn66BcUwLMtcmB62elnzPNBuy
         VA/tQbXFjQ1uVQJ9IZjFD74W4afWjS9uBAErYGakd0PNqK5+aaaxytJaZB5/HL5Nl7TX
         Atrs7yAxl24EQfnSS8dMtnQbZ+VWG8o6k0LtNrjWalFl2boW5Ou120rJIR9D3CF20tJr
         SOZA==
X-Forwarded-Encrypted: i=1; AL+hErEvqXd+RYhSmO0dSqXnUgnMD8xWFZGdAjs3U9KxdzaGHdgSCZjtf6Pmk0UC/ibFhccZaXUr7tYgjfhzl+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IeR6Y9VFBO1bHUjaioE5kKX5/kfinX8c/5ECAh3rNGxhOr1Pc
	RZeaGWNbLoUsiCGTbpDkj/NsainEZZv4UBK8WIaSEfei1oISWzDM6u44f860qdTLzmNWwfZox3R
	QYfH6E4XK6noKKPe5+AYBl/DATU9AGaCX/XWwGE9ZnA==
X-Gm-Gg: AZFdTZcd7MVrUiPdYGjhItLcc190TxSw+jXICL925sbU17E8LArDtESONh0ye7moscR
	usyEQRXxj+gX22pkndH85HT5Bkj1BUdbNYNQF7+aNVOepxLlxZBdWcBMFdqZw8FtleDJ8HR0S9M
	mlg+LIQ4RkcQbxwNMJnGo2n54ES/Luty41HzqQrIM+NBc/xKZ37zhtU1h3ISSrty67HNfqQ5bHH
	R4LNXACOeS8lOeHiWstDMzs9eNEVCLCltmYUEbBBrLHgyG17Tktbt6S5yn/j+M0o6aM2DAGyLJ5
	uMWHDOZoloFj1npmfvxjhONExqGB3uOMIiIhEu2ckyMsWcQbGfDODyJQQPG/cQpTqBxb5fw4Tjc
	QZFRiilbDZQeR0oHr0c6/RXC6jcMPW1jLrnftjGA=
X-Received: by 2002:a05:6820:1355:b0:6da:453d:7cdf with SMTP id
 006d021491bc7-71c29a495bcmr1254287eaf.57.1796788705748; Tue, 08 Dec 2026
 19:58:25 -0800 (PST)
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
 <CAEEQ3w=LN-Wo98Gqn6mTTbCRCtiwiTDfRZe7VN46BDCqgRFPxA@mail.gmail.com>
 <86781f35-9427-4584-ac39-8d05881e4b9c@arm.com> <CAEEQ3wkp387dd2wzaYcKCF5i5LgVGBUHBCUs9uV8u1jmiVNeUA@mail.gmail.com>
 <e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com>
In-Reply-To: <e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 11:58:13 +0800
X-Gm-Features: Aa3M54opX_ldnnQH1HlA0TzqBE6QMJKiqqLxJZL9WLkzsWRe09apiv5RRQmwFHQ
Message-ID: <CAEEQ3wm_j2L99TT4R2OX7eWmAdjjnoebCXys8gHjixzNN4c8aA@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 6:18=E2=80=AFPM Ben Horgan <ben.horgan@arm.com> wrot=
e:
>
> Hi Yunhui,
>
> On 01/12/2026 06:28, yunhui cui wrote:
> > Hi Ben,
> >
> > On Mon, Nov 30, 2026 at 11:23=E2=80=AFPM Ben Horgan <ben.horgan@arm.com=
> wrote:
> >>
> >> Hi Yunhui,
> >>
> >> On 30/11/2026 14:09, yunhui cui wrote:
> >>> Hi Ben,
> >>>
> >>> On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Ben Horgan <ben.horgan@arm.co=
m> wrote:
> >>>>
> >>>> Hi Jinjie, Yunhui,
> >>>>
> >>>> On 30/11/2026 06:15, Jinjie Ruan wrote:
> >>>>>
> >>>>>
> >>>>> =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> >>>>>> Some resource controllers can accept a wider request-ID namespace =
than
> >>>>>> the number of configuration entries they provide. Arm MPAM PARTID
> >>>>>> narrowing is one example: requests carry a PARTID, while an MSC ma=
ps it
> >>>>>> to a smaller internal PARTID table. A future RISC-V CBQRI backend =
is
> >>>>>
> >>>>> We have been working on narrow partid  for a long time. Could you p=
lease
> >>>>> drop the patches related to MPAM narrow partid?
> >>>>>> Link:
> >>>>> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@hua=
wei.com/
> >>>>
> >>>> As I see it, there are 3 different options for the use of PARTID nar=
rowing:
> >>>>
> >>>> Static mapping.
> >>>>
> >>>> A static MPAM PARTID narrowing mapping. Jinjie's existing PARTID nar=
rowing series [1], is the latest
> >>>> posting on this. This is an internal mechanism to the MPAM driver to=
 provide more RMIDs to resctrl.
> >>>> The MPAM driver uses (reqPARTID, PMG) for RMID and intPARTID for CLO=
SID. This works, without
> >>>> altering the user interface, resctrl itself or the interface between=
 resctrl and the MPAM driver.
> >>>> James also has a prototype branch [2] which has some known problems =
but demonstrates that only the
> >>>> MPAM driver needs to change.
> >>>>
> >>>> At components without PARTID narrowing non-aliasing controls have to=
 be hidden, e.g. any MIN or MAX
> >>>> controls. The number of controls needs to be sanitized to the smalle=
st number of intPARTID in any MSC.
> >>>>
> >>>> The static mapping is useful for existing systems without many PMG i=
n hardware and that don't have
> >>>> important non-aliasing controls on the MSC without PARTID narrowing.=
 If monitors just match on PMG
> >>>> rather than (PARTID, PMG) as will mostly be the case in MPAMv2 then =
the static mapping doesn't give
> >>>> us anything over the default MPAM driver policy of a 1-1 static mapp=
ing.
> >>>>
> >>>> Dynamic mapping.
> >>>>
> >>>> A dynamic MPAM PARTID narrowing mapping. Again the MPAM driver uses =
(reqPARTID, PMG) for RMID and
> >>>> intPARTID for CLOSID but it changes the mapping at monitor group cre=
ation to allow more flexible
> >>>> placement of monitor groups.
> >>>>
> >>>> This was prototyped here [3]. Similar to the static mapping in that =
it provides PMG constrained
> >>>> MPAMv1 systems a way of having more monitor groups. resctrl would ne=
ed to have an arch hook to call
> >>>> into the architecture on monitor group creating so that the MPAM dri=
ver can create the mapping.
> >>>> Similar to the static mapping, the non-aliasing controls at MSC with=
out narrowing must be hidden,
> >>>> the same intPARTID sanitization is needed and is only relevant for M=
PAMv1.
> >>>>
> >>>> User-controlled mapping.
> >>>>
> >>>> The MPAM driver uses reqPARTID for CLOSID and lets resctrl control t=
he mapping.
> >>>>
> >>>> To make full use of MPAM PARTID narrowing the mapping of the request=
 control ID (reqPARTID) to the
> >>>> internal control configuration (intPARTID) would need to be made vis=
ible to the user. For each
> >>>> resctrl resource (L2, L3, MB, MB_NODE)* there could be a set of inte=
rnal configuration, e.g. for L2:
> >>>> red, green, yellow and for L3: owl, robin, nightingale and for MB_NO=
DE: wolf, dog, fox... The
> >>>> internal configuration would determine the actual hardware values, e=
.g. red could be the cache
> >>>> bitmap L2=3D0xff00. And in the schemata file you would specify the i=
nternal configurations, e.g.
> >>>> L2:0=3Dred;1=3Dblue
> >>>> L3:0=3Dowl;1=3Dnightingale
> >>>> MB_NODE:32=3Dwolf;64=3Dfox
> >>>>
> >>>> *L3 and MB will need the same mapping if they are backed by the same=
 MPAM class.
> >>>>
> >>>> With a user-controlled mapping there is no need to sanitize to the s=
mallest number of intPARTID as
> >>>> each resource/mpam component can have a separate mapping. This allow=
s having a heteregeneous number
> >>>> of controls at different points int the system. Non-aliasing control=
s, on MSC without PARTID
> >>>> narrowing, don't need to be hidden.
> >>>>
> >>>> The user-controlled mapping still makes sense when RMID is not scope=
d to CLOSID and so the only one
> >>>> of these proposals than is potentially useful across architectures. =
It is however a big change to
> >>>> the resctrl interface and would need some good justification.
> >>>>
> >>>> From an MPAM driver point of view the static mapping makes sense to =
concentrate on first. Any
> >>>> changes here can be fully within the MPAM driver. After this we can =
consider whether a dynamic
> >>>> mapping would be useful or if a user-controlled option supersedes th=
is. The MPAM policy for when we
> >>>> make use of the static mapping and if we need any flags will need to=
 be carefully considered so that
> >>>> we don't make future options harder.
> >>>>
> >>>> Yunhui, does your series fall into one of these categories? I haven'=
t looked in any detail but it
> >>>> looks to me to be a constrained version of the user controlled mappi=
ng. What's are the motivating
> >>>> usecases for this series?
> >>>
> >>> Thank you for laying out the three options in detail.
> >>>
> >>> As I understand it, the existing Narrow-PARTID work primarily uses
> >>> additional request PARTIDs to expand the monitoring-group namespace.
> >>> Please correct me if I have misunderstood or missed anything.
> >>>
> >>> The use case I am trying to address is the control-group limit impose=
d
> >>> by the smallest internal PARTID table. Consider a simple example wher=
e
> >>> the request PARTID range is 0..31, and both A and B support
> >>> controller-local mapping but have different internal table sizes:
> >>>
> >>> Controller A: 32 internal entries
> >>> Controller B:  8 internal entries
> >>>
> >>> The control-group ID is currently tied to the hardware entry number,
> >>> so the whole system is limited by the smaller table:
> >>>
> >>> num_closids =3D min(32, 8) =3D 8
> >>>
> >>> This allows only the root group and g1..g7 to be created.
> >>>
> >>> Under the current model, g8, which uses ID 8, would need to select
> >>> entry 8 in both A and B. A has that entry, but B does not, so simply
> >>> increasing num_closids to
> >>> 32 would not be sufficient.
> >>>
> >>> Similarly, if only B is configured for g1, the desired result would b=
e:
> >>>
> >>> A: g1 -> root entry 0
> >>> B: g1 -> private entry 1
> >>>
> >>> The current ID 1 instead selects entry 1 in both A and B. Although A'=
s
> >>> entry 1 can be initialized with the same value as the root entry, it
> >>> remains a separate
> >>> entry and consumes capacity.
> >>>
> >>> The approach in this RFC is to treat the resctrl control ID as a
> >>> logical ID. On controllers that support mapping, all logical IDs
> >>> initially map to root entry 0.
> >>> Creating a control group allocates only a logical ID, and a private
> >>> entry is allocated on a controller only when that controller is first
> >>> explicitly configured through schemata.
> >>>
> >>> This would allow g1..g7 to configure only B and g8..g31 to configure =
only A:
> >>>
> >>> Controller A:
> >>> g1..g7   -> root entry 0
> >>> g8..g31  -> private entries 1..24
> >>>
> >>> Controller B:
> >>> g1..g7   -> private entries 1..7
> >>> g8..g31  -> root entry 0
> >>>
> >>> In this case:
> >>>
> >>> A uses the root entry plus 24 private entries: 25 entries in total
> >>> B uses the root entry plus 7 private entries:   8 entries in total
> >>>
> >>> Neither controller exceeds its local capacity, so all 32 logical
> >>> control IDs could be provided:
> >>>
> >>> Current:  num_closids =3D 8
> >>> This RFC: num_closids =3D 32
> >>>
> >>> My intention is not to expose internal configurations to users. The
> >>> existing control-group and schemata interfaces remain unchanged, and
> >>> the kernel establishes the mappings in response to policy writes.
> >>>
> >>> Controllers without mapping support would retain their existing
> >>> limits. The intended change is only that the internal-table size of a
> >>> mapped controller would no longer impose a global limit on the whole
> >>> system.
> >>
> >> Thanks for the explanation. If I've understood correctly, please corre=
ct me if not, you're always
> >> creating 1-1 mappings between reqPARTID and intPARTID except for when =
you are mapping to the default
> >> intPARTID. At control group creation the mapping is reqPARTID to 'defa=
ult intPARTID' and the mapping
> >> for a resource is changed to reqPARTID->'private intPARTID' when the s=
chemata is written. Once
> >> you've exhausted the intPARTID for one control then that control can't=
 be configured away from the
> >> intPARTID. Assuming that is the case, this breaks the user expectation=
s of resctrl of always being
> >> able to write to and configure the schemata file when its there. I wou=
ld consider this an ABI break.
> >>
> >> I do see value in supporting different number of controls for differen=
t MPAM components or resctrl
> >> resources but I think we need to be very careful not to break the ABI =
here and to create a good
> >> interface.
> >
> > Yes, that is how the current RFC behaves. At control group creation,
> > the request PARTID maps to the default internal PARTID. When a policy
> > is first written for a controller, a private internal PARTID is
> > allocated for that group. Once the controller's internal entries are
> > exhausted, the first private-policy write from another group returns
> > -ENOSPC.
> >
> > I think your ABI concern is fair. Although this behavior is introduced
> > only when exposing additional logical groups beyond the previous
> > global limit, changing the default meaning of num_closids and schemata
> > could still be surprising to existing users.
> >
> > One possibility would be to preserve the existing behavior by default.
> > num_closids would continue to reflect the number of control groups
> > that all relevant controllers can guarantee, without introducing a new
> > failure caused by controller-local entry exhaustion.
> >
> > The allocation of controller-local entries only when a policy is first
> > written could then be enabled explicitly through a mount option. In
> > that mode:
> >
> > - num_closids would describe the logical/request-ID namespace;
> > - a new group would initially select the root entry on mapped controlle=
rs;
> > - the first private-policy write for a controller would allocate an
> > internal entry;
> > - if the controller's entry pool were full, the write would return
> > -ENOSPC, and last_cmd_status would identify the affected
> > resource/domain.
> >
> > The default mount would therefore retain the existing behavior, while
> > users who explicitly select the new mode would also accept
> > controller-local capacity limits and the corresponding -ENOSPC
> > behavior.
>
> I'm still not a fan of this. I think the abi issue still stands and you o=
nly support one-to-one mappings rather than
> many-to-one.it is not a full solution for supporting PARTID Narrowing or =
mapping schemes in other architectures. Having
> an incomplete solution makes it harder to add a more complete solution la=
ter.
>
> >
> > Would this seem like a reasonable way to address the ABI concern? Do
> > you have any suggestions for a better interface?
>
> To make full use of PARTID Narrowing on a system with varying number of i=
ntPARTID at different resources I think the
> mapping would have to under user control. You need some way of configurin=
g the internal controls (perhaps a new set of
> schemata files) and some way of making the mapping to them from the exist=
ing schemata files. There is lots more to think
> about but that's where I'd start.

Thanks for the feedback. Building on your suggestion of configuring
internal controls separately and making their mappings user-controlled,
the following is a proposed extension to RFC v1.

1. What RFC v1 solves and what remains unresolved

RFC v1 decouples a Group's logical control ID (CLOSID) from the physical
entry selected at each controller. Each controller can map a request ID
(the logical ID in this example) to its own private entry or default
entry. Groups can therefore use a wider ID range than the smallest
physical table.

The same separation is relevant to MPAM PARTID narrowing and RISC-V
CBQRI mapping. Sharing a non-default entry requires hardware that allows
several request IDs to select that entry and a driver that programs
those mappings.

Consider A and B both accepting 32 request IDs, with 32 physical entries
at A and eight at B, including their default entries. The workloads need
independent cache allocations at A but one shared bandwidth control at B.

RFC v1 can give 31 non-root Groups independent A entries while they use
B's default entry. For a non-default B setting, the posted code instead
allocates a private B entry for every configured Group:

G1's B =3D 20% -> private EB1
G2's B =3D 20% -> private EB2
...
G7's B =3D 20% -> private EB7
G8's B =3D 20% -> -ENOSPC

The hardware could serve all those Groups through one shared 20% entry.
The remaining limitation is the per-Group allocation rule. Equal-value
reuse could be added to v1 to reduce these duplicate allocations, but
the shared configuration would also need clear update semantics.

For example, if G1 and G2 share one 20% entry, a write of 30% through
G1/schemata still means changing G1 alone. G2 must remain at 20%, which
can require another entry. An application that wants both Groups to
change together needs a way to request a shared update instead of two
independent Group updates.

There is also the creation/configuration guarantee raised in your
feedback. In v1, mkdir can succeed while B's table is full because the
new Group uses B's default entry. The first private B schemata write
then fails with -ENOSPC. The application has created a Group, and may
have moved tasks into it, before discovering that its intended control
cannot be configured.

Allocating private entries before mkdir succeeds would move that error
to Group creation. However, reserving one private B entry for every
Group would limit this example to seven non-root Groups, bringing back
the smallest-table limit.

These requirements call for a mechanism that lets users configure a
shared control, explicitly choose which Groups use it, and distinguish
updating that shared control from changing one Group's configuration.
It also needs to make physical allocation explicit, so that requesting
a new control can fail for lack of capacity while selecting a configured
shared control requires no additional entry.

2. Proposed model

G =3D a resctrl Group with tasks, CPU assignments and its own CLOSID
P =3D a named QoS Policy containing controller configuration
E =3D a physical control Entry allocated for that Policy

G / CLOSID -- binds to --> P -- owns --> E

Controls using the same hardware mapping table belong in one Policy.

A Policy has its own schemata. Its first successful configuration
allocates and programs its physical entries; for example, configuring
PB1 at B with 20% allocates EB1. PB1 then owns EB1 until the Policy is
explicitly deleted. This configuration operation returns -ENOSPC if
the required entries are unavailable. Policies consume no CLOSIDs.

Creating a Group allocates a CLOSID and automatically binds it to the
default Policy at each controller. Resctrl establishes those default
mappings before mkdir returns success, so the Group can immediately
receive tasks and CPUs under the default controls.

Users can then bind G1 to a configured Policy such as PB1 at B. This
records G1's binding to PB1 and programs its hardware request ID to EB1.
Binding G2 to PB1 programs its different request ID to the same EB1,
without another B allocation:

G1 / ID1 --+
            +--> PB1 --> EB1 =3D 20%
G2 / ID2 --+

Applications requiring a particular non-default control before a
workload starts can configure and bind the Policy before assigning tasks.

With independent tables at A and B, the 32/8 example becomes:

Group / CLOSID | A Policy / Entry  | B Policy / Entry
G1  /  1       | PA1  -> EA1       | PB1 -> EB1
G2  /  2       | PA2  -> EA2       | PB1 -> EB1
...            | ...               | ...
G31 / 31       | PA31 -> EA31      | PB1 -> EB1

This uses 31 non-root entries at A and one at B, preserving RFC v1's
larger Group space while supporting a user-selected non-default B
control. B's physical capacity limits the number of resident B Policies;
the Group ID range is bounded by the request IDs all controllers accept.

Editing PB1 updates EB1 for every Group bound to it. To change G1 alone,
users bind it to another configured Policy or configure a new one first.
A new independent configuration can fail to acquire an entry, leaving
G1's current binding intact. Separately named Policies remain
independently editable even if their values match; Groups deliberately
share a control by binding to the same Policy.

Policy lifetime is independent of Group lifetime. Removing G1 leaves
PB1 available to G2. PB1 also remains configured after its last Group
is removed, until users delete it. Policy deletion returns -EBUSY while
a Group or unfinished hardware operation still uses it.

For compatibility, the existing numeric Group interface would remain
the default, with the new Policy interface enabled explicitly through
a mount option such as -o policy.

The specific file layout and binding syntax can be discussed once
the overall direction is agreed.

Would this be a reasonable direction to take for RFC v2?

Thanks,
Yunhui

>
> Thanks,
>
> Ben
>
> >
> > Thanks,
> > Yunhui
> >
> >>
> >> Thanks,
> >>
> >> Ben
> >>
> >>>
> >>> I hope this clarifies the use case I am trying to address. I would
> >>> appreciate your thoughts on whether this distinction makes sense.
> >>>
> >>> Thanks,
> >>> Yunhui
> >>>
> >>>>
> >>>> [1] https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@=
huawei.com/
> >>>> (Same link as in Jinjie's message)
> >>>> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/=
log/?h=3Dmpam/narrowing/v0
> >>>> [3] https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@h=
uawei.com/
> >>>>
> >>>> Thanks,
> >>>>
> >>>> Ben
> >>>>
> >>>>>
> >>>>>
> >>>>>> expected to need a similar mapping from request RCIDs to controlle=
r-local
> >>>>>> entries. Resctrl currently uses one ID both to identify a control =
group
> >>>>>> and to select its hardware entry, so the smallest table limits the=
 number
> >>>>>> of groups exposed to user space.
> >>>>>>
> >>>>>> The framework uses a logical control ID in generic resctrl while e=
ach
> >>>>>> architecture selects a hardware entry according to its own model:
> >>>>>>
> >>>>>>                          generic resctrl
> >>>>>>                         logical control ID
> >>>>>>                                 |
> >>>>>>              +------------------+------------------+
> >>>>>>              |                  |                  |
> >>>>>>             x86             arm64 MPAM       RISC-V CBQRI
> >>>>>>         direct index        MSC mapping     mapping (proposed)
> >>>>>>              |                  |                  |
> >>>>>>        hardware entry     internal PARTID    controller entry
> >>>>>>
> >>>>>> Without controller-local request-ID mapping, the same request ID d=
irectly
> >>>>>> indexes every controller. If g1 configures only A and g2 only B, g=
1
> >>>>>> cannot select its private entry in A and B's root entry while g2 m=
akes
> >>>>>> the opposite selection. Each group therefore consumes an entry in =
both
> >>>>>> controllers. Controller-local mapping makes these selections indep=
endent,
> >>>>>> so A needs entries only for the root group and g1 while B needs on=
ly the
> >>>>>> root group and g2.
> >>>>>>
> >>>>>> This series gives control groups logical IDs. A new group initiall=
y
> >>>>>> selects the root policy and consumes no private entry on a narrowi=
ng
> >>>>>> controller. Its first explicit policy write allocates and programs=
 an
> >>>>>> entry only on the affected controllers, then publishes the
> >>>>>> request-to-internal ID mapping. Controllers that have not been con=
figured
> >>>>>> continue to follow the root policy. A same-value write still creat=
es a
> >>>>>> private policy, so a later root update does not change it.
> >>>>>>
> >>>>>> Entry reservation is completed before a multi-controller policy up=
date
> >>>>>> and mapping changes are published only after the entries are progr=
ammed.
> >>>>>> Group removal maps requests back to the root entry before an inter=
nal
> >>>>>> entry or logical ID can be reused. CDP keeps separate data and cod=
e root
> >>>>>> entries so the default policies remain distinct.
> >>>>>>
> >>>>>> Identity-mapped architectures retain their current behavior, and I=
/O
> >>>>>> allocation continues to address a hardware entry directly. The gen=
eric
> >>>>>> framework supports both direct-index and mapped controllers. The R=
ISC-V
> >>>>>> backend itself is outside this series.
> >>>>>>
> >>>>>> Base: next-20261127
> >>>>>>
> >>>>>> Yunhui Cui (13):
> >>>>>>   resctrl: Introduce interfaces for logical control IDs
> >>>>>>   resctrl: Add prepare, commit and abort hooks for control updates
> >>>>>>   resctrl: Add a release hook before logical control ID reuse
> >>>>>>   arm_mpam: Record PARTID narrowing capacity per MSC
> >>>>>>   arm_mpam: Select PARTID narrowing per component
> >>>>>>   arm_mpam: Add an internal PARTID allocator
> >>>>>>   arm_mpam: Add request-to-internal PARTID mapping
> >>>>>>   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >>>>>>   arm_mpam: Separate request and internal PARTID limits
> >>>>>>   arm_mpam: Map CDP data and code defaults separately
> >>>>>>   arm_mpam: Add kunit tests for PARTID narrowing
> >>>>>>   selftests/resctrl: Add a test for control ID allocation and reus=
e
> >>>>>>   docs/resctrl: Document logical control IDs and hardware entries
> >>>>>>
> >>>>>>  Documentation/filesystems/resctrl.rst         |  88 ++
> >>>>>>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >>>>>>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++=
++++-
> >>>>>>  drivers/resctrl/mpam_internal.h               |  25 +-
> >>>>>>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >>>>>>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >>>>>>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >>>>>>  fs/resctrl/ctrlmondata.c                      |  28 +-
> >>>>>>  fs/resctrl/rdtgroup.c                         |  18 +-
> >>>>>>  include/linux/resctrl.h                       |  17 +-
> >>>>>>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >>>>>>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >>>>>>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >>>>>>  13 files changed, 2470 insertions(+), 62 deletions(-)
> >>>>>>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >>>>>>
> >>>>>
> >>>>
> >>>>
> >>
>
