Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332548;
	b=318pR2cfvwVfjCxeKTw3LqaolzeAAdTq751e8eVM0YAQ15IABvNQKIE4WEh98XzX1v37
	 pS6rSkOt7Bv/nRH0x9bbmRm8SkXLQfBKVxXXGLxYdmyaXdFYypsvqjdfveotw5JhFZ3Oj
	 /yPTiFf25XS54LLCh+qOs8xLvfCcTYjX1cmkKQwxsT8KM00h0IpexwwppFy3MoJ7+wD3c
	 9gaO7l9pCTHoba1YRg5vdXjTJ6zIvBh3nWgxq4MIjnhO4s9RhrhpXaRoUNsJEAQClMC7Z
	 StikCw66gFPv7no7ps3w5AJozH8nwHMCPcLGl+XWSCzYDr4/AtAMFPYX1lPTz137+uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
	b=ek+wMKn4cFG2jnR7o9WolqOOlFCq90HsCzznkP6BaBybvKc4NkbpXouCw8j6lD7ADD6c
	 0z8CPlLmdb+nqpGjYNQJn53/f9SJJFXVz+pOYz9E95j1WpRr5KyrTbyuk/hzDJNr3Kxqo
	 b2ECojdiqZPQTO9JK14ICl+HXmVYR0B0BnHa6gPScggXpn75xwNwLuYpl/tzrAKNk9f9g
	 Oy2AP5ggy2qwee6rk3szzYsj64SVsmsRgzIonzG4plPZe+YoQKrjK9hqcW1e2dyEnSD9Q
	 olaHVwhhJB/v7gjIzR/jgmIz6/Q1qh0//9a8TMDtCtRsolVs/ENk1VJLFqHjO38miHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KWevsIiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F898606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F898606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KWevsIiT
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86473d9d91eso255207a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332547; cv=none;
        d=google.com; s=arc-20260327;
        b=msNX7v7miTY5deIpd6PemEoAuMhCsnAkdzLiC8l3Sj0VRwN0aG1J3q9udHYaGd1tgq
         5EMq0L5jT/N90iBNta0jTxVqwus2hORtSoLqB89OY1+M4Sdv9Vw8aRG8Qh7sbMTTkYMl
         Kf9CK2w4ugpX3ASWSVkLUOpxcEixvsbV8BW5MmXjBP8SDsfIiWBD8aKWifOrroMI6SQF
         q7rAQm2Ucrqaaw8qwBCK4BGKpSUBrGiaXxrRsGiGfvRNRGVkIvaGqueeQUvsvNTnIn+3
         piFNyAZdiDNK0CqW1a0WU1/+6fIvPrAwZCzVp6HmsnINf+sTqGnOemUmKattzA52fpXp
         ap+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        fh=YKwOzArzQmlOYFBXNUwyho74QWCxz5yU6v+4L02w8DM=;
        b=R0HzDsdRWBN16gLo9CMTjeRRPph5UJzm6pKe534IVNZuBaBPdTjLiGtU0P5LgUq7oJ
         HIpL2IwfPt5trG55EI4XFTOJDGlDmuY4Pqk2ThGbu566ybMSBT6Ai9ycuEhRpDKnHFq4
         pyFHBcfcKSRiTo2Oe0adnREDz9jqXSUDuMMAKJmnGJwm661gOt1OOhziz9PYW3NLHikI
         ZueFDMrL7U/FvRfI8xBC1DzECDsAz194UI5nVBnxpSQp0Yfe8+VLkOkebIKuwQnsuVgk
         Ko/pxIy4xMw1574WWN0M3RNYk+ieBkDI1dMTdFo8klXn/d0Cj0Vrh4q/IOUpnj1dL5oF
         SNjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797332547; x=1797937347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        b=KWevsIiTazbG+qQc0cmwnCcFEI4tGaRkMBFogQOfGiZBpQ0FPZ0rpVDhygXNSzmcOP
         fW+fQK/Si5rPb+EdoRcOW1XBClsTtmzd5QF9gk354DKBVneyyMiERpkZeWgglDNuyx82
         Nq5H3ncmFkNYImDeez7ly2YwHMBLArNwYQxFS+02lzH39HEQ1HAk3XTmlyUwhgqdfu62
         xKIsQfzTIbtIXH/Cw4rcCfIAUx6lDCxN8ujE9i/VPPTaKThRinCVQXrxeE5+vzAMAcrU
         WyqWHefmf3KYn2ddcLfjLTVeSvFXa8o61YjgaUOSiql1Dylh6CZ1tp2SaYPMpdXNXJQH
         y7+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332547; x=1797937347;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        b=oO8uMypYRojRBiJgVP3b1f7pjhXiVfLo08gubFvrwI6UOOogcrr49JuEJGmy0ILD0h
         ihaVBI0HKYoxfpjATMc97MG7MclpWy3D/mTE61FU7birDpNDGmC3XWqRCshPHocSo/yL
         +Z76DPKGk9oCo+IH9v3SSxyP+D1/iwShCzAIs57aQcS4FaimKg7IsfJjjpXDOYVemUQ/
         ZGalIapWNBpicltsViPccXeTBOOel+4Tb9PxasNwkyPeKrqeBPpf+I+RrXJ3Scp53Q6K
         Kt3qlEPG1ZKJFPxw8GIE/5fS5mGMmsdXctpBstHpwb289PumzTZB6G7Zzxp48Q5qLOKP
         vjmA==
X-Forwarded-Encrypted: i=1; AL+hErGL6YQmNQwOHax/66SdGXmpucfcVPlpcoIV1mBLGMoVzo8k1qqi82K9owRy667nulZpL1OiVfuBbWzJSTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+DucEhneNCFUnkrSEpCsrIKtyyKQ3HdtxgrnObigWiqphjV24
	PMbyuDS0NrmIPXST11IqCKzDvU1lXHAgP/DJIHiF6QMdgrT3V6V6qQkLioYZEni48ovHxrKupC2
	LVBvqaOczMbijOIn35xaNLRyv6ed24dILu1X2ZG18IA==
X-Gm-Gg: AZFdTZc695Uk8rgpW5/ZpA3ALbM8aSxMAWQR26N2pODR4PbOnVE4fKDL6pwr6px84C5
	x39SGlw0DsLpfarlHoiZGSGhyTCaiaPlPfNV3F8Yvgg/cH8vYSecwoadfGxZjT6iEf2v19izH1U
	BlXIXiVsa/IRbjp8pLVmDhSi10pWgvMwoG4t0x+NKcKV9R/QmXmxaWN8pgIGSQraltOzhhIUaWd
	P+4ylUXb4FCHJ42CeT/XZ/CztWBxSH1HiNotcfBtaHMU+oDmid4sB78ANQ+u76/c+C2ZGxgFEZx
	3bm9LsJm1p04Z1GlLamQ+7e+h+YXQmt3djfobeCcDm8NnHljlyv6MVfLM2x3pVpNtUt4Z8yrWzu
	s67ujH0+9uvK9MSN24KnP3trDM56IDIlJeMW2V1v9mfn3
X-Received: by 2002:a05:6830:84d6:b0:864:c57b:1a59 with SMTP id
 46e09a7af769-864c57b287amr1719197a34.8.1797332547109; Tue, 15 Dec 2026
 03:02:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1794437052.git.babu.moger@amd.com> <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
In-Reply-To: <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 15 Dec 2026 19:02:15 +0800
X-Gm-Features: Aa3M54p03GwtqKS0uun0KL62WJ31fqP_a6pC5vqh2FPaBoxAA89Ag7soMawBYu0
Message-ID: <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, x86@kernel.org, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com, 
	dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com, 
	jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com, 
	binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com, 
	peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com, 
	prathyushi.nangia@amd.com, kim.phillips@amd.com, 
	ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Babu,

On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Babu Moger <babu.moger@amd.com> wro=
te:
>
> Hi Yunhui,
>
>
> On 11/26/26 06:33, yunhui cui wrote:
> > Hi Babu,
> >
> > On Thu, Nov 12, 2026 at 6:56=E2=80=AFAM Babu Moger <babu.moger@amd.com>=
 wrote:
> >>
> >>
> >> Hi All,
> >>
> >> This series adds support for AMD's Privilege-Level Zero Association (P=
LZA),
> >> which allows the CPU to use a different CLOSID and/or RMID association
> >> while executing in kernel mode than it does in user mode.
> >>
> >> The implementation is integrated through a generic kernel mode ("kmode=
")
> >> framework in fs/resctrl, enabling future architectures to support simi=
lar
> >> functionality without requiring changes to the core resctrl code. The
> >> intent is to provide a common infrastructure that architecture-specifi=
c
> >> implementations can hook into, minimizing future resctrl core
> >> modifications.
> >>
> >> The features are documented in:
> >>
> >>     AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
> >>     Publication # 69193 Revision 1.00, Issue Date March 2026
> >>
> >> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
> >>
> >> The patches are based on top of commit (tip/master):
> >>
> >>    c6279551a44c Merge branch into tip/master: 'x86/sev'
> >>
> >> Any feedback is appreciated.
> >>
> >> Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> When memory bandwidth associated with a CLOSID is aggressively throttl=
ed,
> >> and a task with that CLOSID moves into kernel mode, the kernel operati=
ons
> >> are also aggressively throttled. This can stall forward progress and
> >> eventually degrade overall system performance.
> >>
> >> Privilege-Level Zero Association (PLZA) allows the user to specify a C=
LOSID
> >> and/or RMID for execution at Privilege Level Zero. When PLZA is enable=
d on
> >> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> >> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_A=
SSOC.
> >
> > Could you please share any available performance data on the benefits
> > of enabling PLZA on your platform?
>
>
> This feature helps prevent priority inversions in certain cases.
>
> Here is the text from PATCH 1.
> "When memory bandwidth associated with a CLOSID is aggressively
> throttled, and a task with that CLOSID moves into kernel mode, the
> kernel operations are also aggressively throttled. This can stall
> forward progress and eventually degrade overall system performance."
>
> Sorry, I don't have any performance data for this feature.

In the RFC thread you mentioned "We have seen this happening in certain
workloads" -- a throttled thread holding a global kernel lock, stalling
a high-priority thread -- and earlier cover letters mentioned a
customer-identified issue with QoS bandwidth control.

Could you describe what that workload or scenario was, and what was
observed after enabling PLZA? Even a qualitative before/after (workload
type, symptom, whether the stall disappeared) is fine.

Thanks,
Yunhui

>
> Thanks
> Babu
>
