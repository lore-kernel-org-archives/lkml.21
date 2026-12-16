Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386384;
	b=hwKZINH3cWgWG0cUcUbZ66Z4g7DMLG/0vylSe+duxg1NzGgAN+qc1GuvQA6z4K6rF9cu
	 YO+BRMzSu0dJwq3coafl/hdseMSV3WUkrkaeyRFJX81dg2rnmDb0t9IEzSFn+a4CMJpf6
	 tiOfP/gGav3KV/htgsRVNBmgMq4m5xrLvPrYRoADCozYDkzxzu8jSJRb5HXL7/odAxWhY
	 ZfmVpP1muJeX/3mL1c+ohLClsFnhvwwaQEi9cwHTecHCpHfK4oujPS6nmGt6DGqerXrki
	 IJ++yasdLWuSgMnAL1emi6JM17IeROUe9i+SbbUv+ik6L6tUZplFEi4FXombmoZXpJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
	b=GWpQaMC3bgMDj+7vou0R0KT4A8XSpRngR5HIgqgh5je61hJXh5ttggdxcW2f9CVROZt2
	 +F8fdV/COwCmGwpZk1aOvrbxjZMYMDzVru1kXnWrMesRom7puCPSEe7mVKWOpTHtBm0iL
	 jfqTWeduls0jApAfq2ZBScch14V++hNUNntlDuCjV5y5yM3v7xu/7qC7/WY5YWXcck895
	 JC69WgjEpzkYg3QJm6QPgMvdhgVKHU2WyvWfbzOme9fa4Xm4kqzFe6b47pAhwhDr9bwAo
	 t5J/LT/W8JgcmCkVtfxwsr1nlkxS5RFcSadAK1QCg/+NVH60UOmkDGUmZ2Hggf2zFXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ea0TOBKX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F69606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ea0TOBKX
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5578d07096so276804266b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:59:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386382; cv=none;
        d=google.com; s=arc-20260327;
        b=Y+nF5GM8aZRybt5HyRj9wVp3nhPrZJRNrPPVz8Lgj5ev0ni7FlVCeilxqsEpEKKnkp
         FLE+UEmAe34TM7k+OGaFEF0vWopiXK6OG5iEYkNyfqjtjjAv02OTOiAFkDRFCRaYXq3U
         IlE2OKaaUQG2cG/tmG5zw/XrBqCxJoodvt/5hnb5f/3SvAbcTats40tG2Z6EC5R7ZZ0O
         e0NucJ3uHr8GjYcC9WygR/T/yQvYBezIRA+FnbigH1aqx03T1lSrgg8gV9E0Q5h1SdnD
         UU8H05GogpbtizcXI72n8y8inUAXV/JEd1kng1X6v6Lm+wzlIXtCLHoJOr95Fmoc1bfY
         0v5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        fh=vcuImyLR6BcHRyno/Y06yd7Lw2k9strp2WaQMRZ5jYY=;
        b=APq/zhckuzzqSDYCcDJT75tw+/fYr70aOrd+cC7aeJzKtWG6FJKaDKLdhTx5nJ5A/N
         NW3G72+2QXgwsY/x15esusZtwIuKr5LDO0XO4OZJ2xjQ3lKloHiZ/8F+Wn+1/Z559Gj4
         SIKifC1+kligOjdVcyYvv0b8GExmUtVWlUWGxgtgEc2ED816a2tQNeQa6cPMqX9azEMr
         xmGM1eV9N8Nfty5pmLzr+CDgWxDrh8YxYYLF4q6sTdhRX8BO6/20jciWM8t73ED1BL+4
         k91Lnqe2PWr6FzsSC9lPp/pul8rkb0XicoV5IzGzN4pCAoPlt7+z38hgZhrZNbFG4qUk
         xcug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797386382; x=1797991182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        b=Ea0TOBKXYtBO7KdK8GmF28vgUu2hQ0RZM+HobQQfXJwfWjVxQcaaEtzkvWBh9LYOpK
         POpiYD6YBeG8GRVpBoKCrO67/A528e7Jd5NgiIDddws3S8dgvWZuVfZQWFyGCoSd6d7Z
         C5QmCam+MgDet9a7EBSDPbIiDGg4JErSFgxzUw+rbzVed8a/eyseZ5vwzRukTmyN/aH4
         DIHvz8rWVIZ7o+9TqHltrKkn1qvOWyUVLSRSf/nY2+wE+25aqSfqMt4tBjUt1N/P+23Q
         qY4rQ1X6jBPPz34aMXW96ijjLWeWJIvPMWjI2zdfpVjPS6tEdCYkiMIlL89vr/ddF3Cz
         eLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386382; x=1797991182;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        b=EuXQImAUlPogp90WouROUyevqT8t/dBVMzhFmgMmpiZvxKgWgPbOjzH3xeSu4SG4Kz
         fjiXdG+lj7EYP8B7Wb9dPwAXmUjSabVdsl+/GPVlj6Yuxc4wtq9j0/Bye1n+BCEN/xxN
         4j098A//wvI6gzNOT54Djv04s0qHozPqoWYob0myXmkoGS/Y25y6IfNsTmjeCMX27mai
         uJ1wTakmWPq2V1HScfHxAVqYhhH1jTqQtnyPOz3dT8ueMeu3RBq3x7Tyy64rbU9w35sI
         +RKjkarWbFziICAktTiglfCahBCztE69bME1s5Ut5qyeB13Y9O8NTtgguo9gwT0bV4Mi
         mKHA==
X-Forwarded-Encrypted: i=1; AL+hErGBKh07CZaqhpNGdg/6qSRTlGrCgCUCdYShvakPQElD1FMIeQzYGk3jU92WbOVTkvIVgeBrIg3aZjoC69I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ2RgOetwxW7jDEU59/ozie8eUkHx6+zeAhl7NP3rAThDHVkKe
	pnGX6CidjcoW0+Pn1hiyfhl2b6hdYx1WCGJ6DA5a6FTVBZo3LqM19pSIFXXRZIFDucBiG0A6A6L
	32lR6jBRjaE6F7kV9u/zYR+CflgZQG238O1NT+kw7Sw==
X-Gm-Gg: AZFdTZemDeUBQ44YZXoxWTX6EJxLPLsCY+sVi9bp4gr6o8aaZjuyNydy2LrstwEylDq
	Be87o8/5eYjysEoBgi2jN/tYp+Jq3AvMvSMq/F6wENy0tK7/iZDJGRrBG1s6rvoiiy7KgBhDj2x
	aSXHlxTV8FGXIHTp9s/6LvL55C2oj/1yjEsJwzmlYcUluQMeU/4kFUfS5v6oN0RjAqAN/HwJW3X
	tJ5YKWm0vhsy20dvp1Und1nYy4tfrnRkuP1/I24Se+toWThptMaOmK9J0GzXB+SppN0PSlgjGDK
	ytg0cTMOkOBdNgRzfg3KkaUQAvZ8qvrIheo1iJR0LxzvJhsHYUgpYVftc4o3jBWb5z3cIFaZJ0d
	CWPIQfgWWF4e7j9DPKEWByj7AwQh5sBGrzRGX/PPn+M43OhwEdfQnLQoE9hWEN323u9SHQW/y0p
	9c9XVQGecbFg==
X-Received: by 2002:a17:906:4fce:b0:c55:5ed1:4583 with SMTP id
 a640c23a62f3a-c5674bb5557mr43913666b.7.1797386382073; Tue, 15 Dec 2026
 17:59:42 -0800 (PST)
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
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com> <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
 <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
In-Reply-To: <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 09:59:26 +0800
X-Gm-Features: Aa3M54rJC-G4zWh6Jyhoe91j3oaUoKCHwKNu4VAS6rUYEwnxD3eJIn6sLLKcSCo
Message-ID: <CAEEQ3wkZoifo938XQnARQ2+zO9KXJnk1rRfzV6Eo-UxH4SZpUg@mail.gmail.com>
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: "Moger, Babu" <bmoger@amd.com>
Cc: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, reinette.chatre@intel.com, 
	ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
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

On Wed, Dec 16, 2026 at 6:20=E2=80=AFAM Moger, Babu <bmoger@amd.com> wrote:
>
> Hi Yunhui,
>
> On 12/15/2026 5:02 AM, yunhui cui wrote:
> > Hi Babu,
> >
> > On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Babu Moger <babu.moger@amd.com>=
 wrote:
> >>
> >> Hi Yunhui,
> >>
> >>
> >> On 11/26/26 06:33, yunhui cui wrote:
> >>> Hi Babu,
> >>>
> >>> On Thu, Nov 12, 2026 at 6:56=E2=80=AFAM Babu Moger <babu.moger@amd.co=
m> wrote:
> >>>>
> >>>>
> >>>> Hi All,
> >>>>
> >>>> This series adds support for AMD's Privilege-Level Zero Association =
(PLZA),
> >>>> which allows the CPU to use a different CLOSID and/or RMID associati=
on
> >>>> while executing in kernel mode than it does in user mode.
> >>>>
> >>>> The implementation is integrated through a generic kernel mode ("kmo=
de")
> >>>> framework in fs/resctrl, enabling future architectures to support si=
milar
> >>>> functionality without requiring changes to the core resctrl code. Th=
e
> >>>> intent is to provide a common infrastructure that architecture-speci=
fic
> >>>> implementations can hook into, minimizing future resctrl core
> >>>> modifications.
> >>>>
> >>>> The features are documented in:
> >>>>
> >>>>      AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
> >>>>      Publication # 69193 Revision 1.00, Issue Date March 2026
> >>>>
> >>>> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
> >>>>
> >>>> The patches are based on top of commit (tip/master):
> >>>>
> >>>>     c6279551a44c Merge branch into tip/master: 'x86/sev'
> >>>>
> >>>> Any feedback is appreciated.
> >>>>
> >>>> Background
> >>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>>>
> >>>> When memory bandwidth associated with a CLOSID is aggressively throt=
tled,
> >>>> and a task with that CLOSID moves into kernel mode, the kernel opera=
tions
> >>>> are also aggressively throttled. This can stall forward progress and
> >>>> eventually degrade overall system performance.
> >>>>
> >>>> Privilege-Level Zero Association (PLZA) allows the user to specify a=
 CLOSID
> >>>> and/or RMID for execution at Privilege Level Zero. When PLZA is enab=
led on
> >>>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> >>>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR=
_ASSOC.
> >>>
> >>> Could you please share any available performance data on the benefits
> >>> of enabling PLZA on your platform?
> >>
> >>
> >> This feature helps prevent priority inversions in certain cases.
> >>
> >> Here is the text from PATCH 1.
> >> "When memory bandwidth associated with a CLOSID is aggressively
> >> throttled, and a task with that CLOSID moves into kernel mode, the
> >> kernel operations are also aggressively throttled. This can stall
> >> forward progress and eventually degrade overall system performance."
> >>
> >> Sorry, I don't have any performance data for this feature.
> >
> > In the RFC thread you mentioned "We have seen this happening in certain
> > workloads" -- a throttled thread holding a global kernel lock, stalling
> > a high-priority thread -- and earlier cover letters mentioned a
> > customer-identified issue with QoS bandwidth control.
> >
> > Could you describe what that workload or scenario was, and what was
> > observed after enabling PLZA? Even a qualitative before/after (workload
> > type, symptom, whether the stall disappeared) is fine.
>
> Here is the generic scenario:
>
> While ago, a customer reported significant increase in softirq CPU
> utilization was observed on AMD  systems when memory bandwidth limits
> were applied using PQoS. A network-intensive online workload was running
> alongside a bandwidth-limited offline workload. Softirq utilization
> increased from approximately 10% to 30%.
>
> We identified this as a priority inversion issue, where the
> bandwidth-limited offline workload negatively impacted the performance
> of the higher-priority online workload. The issue was resolved by
> applying the same maximum memory bandwidth limit to both workloads.

Thanks for sharing the customer example. Could you include it in the
cover letter for the next revision, along with any logs or
measurements you can share? The increase in softirq CPU utilization
from about 10% to 30% and the workaround you described give readers a
concrete example of the problem that motivates the series.

Thanks,
Yunhui

>
> Thanks
> Babu
