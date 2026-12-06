Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575850;
	b=VKsLML5YL2r5C7xX+W8wmS1SX/pdXdmwOJ3gwOf4VI4StmVR3vYTrNa+OMHNANxvDTEm
	 vts8OYc7NMlRmPK0j+WaztyiJ0F1p7ZYqLxRdDViINz3Tjh3OypoRh6mzdJOdS1POI5sE
	 QoG+KYrfRDf3hKeSyeOs51l2OTuJQkh+4be9rIESYd1aF4VSyQKRBoqIaaqBoJgsOZtA7
	 v54i2UJEXJEEK51vtCBbt1xcT1o7c4SQ7VLC5DxrZ+OM5Cr78jEHDq7YtFzBRFz6S4u6K
	 u0WZtHNCD9o0p+LTMQfalG33OHqWsKVGq9fwN1u3TnoMOb7hwT6aExxcSadhAFtf4Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
	b=Vwkb1xXZ9b/usoQUNMa6qzy3jDGooTfpPV9Nf3I1k78NqREI/75karJHrAhxkiG+uVNv
	 vnDkOPSaLlerImqpeu/alS8gxArnayOm9Np76pENWZDj/XbwC2HWN3xJW1TQ3N2Pv6yJN
	 0U7wRtJ7H/D8/SWRaNxEVsumC74f5FhYaxhfvnAWZl5/u/d4g+IX+oysvkC99HWDLyYzZ
	 v7DjxKqquvjvVBJBS2fDlaP1+pg7M0jskI/zae1xcWyocenJPgFg1m6uaKtEHm3ZXzLFg
	 pi1OBJXkkQg0jYDcQwfc1/v59VJErHE5hSstMry/MRvFY/3+EOr0Htcpu9zbp/pJROQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfSVqd6t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE32606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfSVqd6t
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55429585ecso123738066b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:50:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796575848; cv=none;
        d=google.com; s=arc-20260327;
        b=Y9t3ENQyz1a7XL26FUXvFk7wL9vZ3bFunqjAM2WFCf4FztvfgKp/5Yp23WrVShq/qJ
         FiOi+XASEUykBfvU4N3f4jZzDKAZKnWR/igqVu6Dk3GyjuIJhN9ET4sYm+xOQCK/THRz
         vxgct775WeXDuOol/WvEykvuHYqDhdFOuDQh0i1JqwcrpP9zXOo93U8s3Kk/XZiAmnTZ
         wuU7uAPmHZAX3KyTJDLhj/L/VAVFO6JtCTwjZud9DuzJmGKvS1wZvGpNfZbN7vtqYo4W
         l0ILevBTrFSjt+mubqMc4S+f3u6R8ai25mISdX4epsgDLe1JRYqcGBJw4RJS3AdwWIzO
         e43Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
        fh=z5fBt2OzI/2xPOufhTx8vJq2h3LLZYDc/u+U5+v0XiU=;
        b=ZjhFL8j+iCbCnew6qIhYpZStn31HaUxYRHXzv18j/wbVU0ioUzcKkxA0g8fJXdHEi4
         NQaF1menJ8IiFc2WICYjqRZPfsyoxN+DOsRKxLVHQoq9/PkcGsIUnEVp8HmT5B7u/SXm
         EE2nhqnkQX0NAEVnB0Y9r8bmM0oQFJTGfH9v7yboIcg0Lvr/zl5UX0iR5w0sdZElHWBU
         /o5dszK8NzOrj0HAUxa4xVeooyNbbWMo80lie5hQHz1IVT9r2DjuhozMN71vzFA/c2Ki
         Nj6GYaeJEZQo/wgdA1ELV962LskQ8ps1QhZliCfPJytTvRPlfRwKV67nfDu0I82FJw2O
         tpaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575848; x=1797180648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
        b=CfSVqd6tucRLfaVWkAjASc7FhvO8ZBzdoh3VqJPNFapqBbE6Gm7LjRGw/j1TI5XcTh
         z+YVZlULKHxZqyjhU5zlYzJ1UkULMkW2uTVurEdrGPvWh9uzP1IIYbz+r6FrRiwlIBlI
         fNUxuZI9p/JMdE5oQ4CjIRT68YzL4kViaRkjbSkrr9AywI+Cc5KC8abZAIPhq9SMN+hT
         jn5xAPSChymWgkLfpQOE/wVYP7rQQnyPvjwpZOfiuKtQERGzR/utxsAOGZb0GmpViyp0
         ylAgJlH3LOIs18pK0iTiEBlZAg6llgzeL8zNHhKm2qmNbfKDx0DynsWANLKDRJYEb7V+
         YzwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575848; x=1797180648;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
        b=kri9gPWQtjbdDfmeRWdPSRuUv187LfsvQ1e7Z9dQlUCND8r+l0BbM6dl/cQxdUOKF+
         TSxt4LsNumCyfE191abJXwpqEpiTL7yqwtwbwY25mSrZjGGdBYIKIwngJh2b9NcSt/1i
         JKApnXozKJmqa0I634TMQ0tzAhKXuFJKXWAuGDGbNgqY+2fZBqRhz8KkbpNExGHzBrqf
         wsbPM2TCbw9MeH1SYbwF0kdbSxMaLdwMnMV/utdLtSIirVNpKOdZ0YpHBZnRRfsgBDvH
         N14k6K/2TkpnJIxO/w8bHk7USxe5n1P4v9sncWpxwYxZIFZQg5OrRjW542DC+SWJPiRy
         H7Eg==
X-Forwarded-Encrypted: i=1; AL+hErGNFyHPMDFWGGU/QFv59p1EBi4zUchknZmSpqYHrIqeMwT9UwqiUaDEM6qC4lkXIXE4qzv7AHV37WhPMOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LWRhiQpGlNs6r11El5Xtl59o1aqbwXxYjCG/kcVLcRiPcWw3p
	OBvbnFywIuFX9jiHKYkMmxekmbmmOzOkacuZzoKDPOCDD39Bdp7O3QuxqZP29WNYu5A64qRaAll
	w/Y56A9/HWYEAkvaGlTvzf5Q5amtrwJM=
X-Gm-Gg: AZFdTZfN82GZKJ4Uz7/+PLu7BBJxxZB5YnH9HsBR7boVDmZiUdNwQg5E2jqlzRIUmG4
	aUIb5Cm3+KZzn0HRpyTIGKiD+dsbs0PK44WIQM7K31M2THrEvfMZXyqX9F82/oQsBK0ia1OyiwD
	m3r/Nl9gP8A0sVtGVl3TKBmtz4xqf4ugnrMg75UpFs5WJRNBGqotBKndYHm3XCCx28BHfoVhxit
	CRfaLV6vYw5oCKcNcUSg7okUttXW2TiKDIQOYFmS5UArlfGsMDHupA5p3ZwMzf1cRdtdHkxRNqx
	IGGAyNcG+BNWv/nvzWB3KYBf8jxsnV82zWlB0VVPqEkmMIIK+kiwrdlOa8VWCdlHLDlMEuVjFmT
	mPi3mOqgcijgHIy4WxQOPlK7vaqpdy1rc3Ig+hDRQrgnyZcrrUPmNZLZUHBI=
X-Received: by 2002:a17:907:1b1d:b0:c50:f08a:eed5 with SMTP id
 a640c23a62f3a-c5262545197mr515368466b.34.1796575848171; Sun, 06 Dec 2026
 08:50:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206045505.4051381-1-r772577952@gmail.com>
 <20261206052026.GA2051@sol> <20261206053049.GB2051@sol>
In-Reply-To: <20261206053049.GB2051@sol>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 00:50:11 +0800
X-Gm-Features: Aa3M54rLifniMjI2CZGzZiDk9RXDR4EFInFTEq9rW9RfrHzOJ6Dshm1Eo09v730
Message-ID: <CANypQFZMXra6GnUGkyTDpLuw+QBESLKz=Avfq21M1jLSLiwo-A@mail.gmail.com>
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
To: Eric Biggers <ebiggers@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, Andrei Vagin <avagin@google.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Eric Biggers <ebiggers@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=
=A5=E5=91=A8=E6=97=A5 13:30=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 05, 2026 at 09:20:26PM -0800, Eric Biggers wrote:
> > On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> > > On x86-64, user shadow stacks keep their settings and stack pointer i=
n
> > > supervisor registers saved across context switches via XSAVES under t=
he
> > > XFEATURE_CET_USER xstate component.  Callers reading that state, such=
 as
> > > ssp_get() on core dump or ptrace(), expect XFEATURE_CET_USER to be
> > > enabled whenever a task has shadow stacks on, and call get_xsave_addr=
():
> > >
> > >     if (WARN_ON_ONCE(!xfeature_enabled(xfeature_nr)))
> > >             return NULL;
> > >
> > > During boot, however, identify_boot_cpu() runs before
> > > fpu__init_system().  Since commit 0dc2a76092d9 ("x86/cpufeatures: Ena=
ble
> > > CET CR4 bit for shadow stack"), setup_cet() sets X86_FEATURE_USER_SHS=
TK
> > > from X86_FEATURE_SHSTK before fpu__init_system_xstate() reads the CPU=
's
> > > XSAVE state mask from CPUID leaf 0xD.
> > >
> > > When fpu__init_system_xstate() checks that mask, it disables AVX and
> > > AVX-512 if their xstate bits are missing, but leaves X86_FEATURE_SHST=
K
> > > set when XSAVES or XFEATURE_MASK_CET_USER is absent.  Also, cpuid_dep=
s[]
> > > lacks a dependency from X86_FEATURE_USER_SHSTK to X86_FEATURE_SHSTK, =
so
> > > clearing SHSTK or XSAVE later leaves X86_FEATURE_USER_SHSTK enabled.
> > >
> > > On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> > > or XSAVES, any unprivileged 64-bit task can turn on shadow stacks via
> > > arch_prctl().  Context switches then neither save nor restore the
> > > shadow-stack MSRs, leaking them to other tasks, while core dumps, thr=
ead
> > > clones, or ptrace() hit the warning in get_xsave_addr().
> > >
> > > Record X86_FEATURE_USER_SHSTK as depending on X86_FEATURE_SHSTK in
> > > cpuid_deps[], and clear X86_FEATURE_SHSTK in fpu__init_system_xstate(=
)
> > > when XSAVES or XFEATURE_MASK_CET_USER is missing, matching the AVX an=
d
> > > AVX-512 checks.  Placing this check before the xsave_cpuid_features[]
> > > loop also masks out XFEATURE_CET_KERNEL if present.
> > >
> > > Fixes: 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for shadow =
stack")
> > > Closes: https://lore.kernel.org/lkml/CANypQFbh+s+dORvfGnJ=3DWp-2VDQPC=
J7_wFWiVkVacdJA_U=3D6Ww@mail.gmail.com/
> > > Cc: stable@vger.kernel.org
> > > Assisted-by: Antigravity:Gemini
> > > Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
> >
> > I already had an almost identical diff in a stack of patches that I
> > hadn't had a chance to send out yet.  I've gone ahead and done so:
> > https://lore.kernel.org/all/20261206051225.298193-1-ebiggers@kernel.org=
/
> > I updated the commit message of the first one to include your
> > Reported-by and the scenario you mentioned, though I had written the
> > diff earlier before seeing your report since it was needed anyway.
> >
> > Fixes and Cc stable may be debatable, as this would be a hypervisor bug=
.
>
> Note: I didn't check for the X86_FEATURE_XSAVES dependency not being met
> in mine, since it's already listed as a dependency in cpuid_deps[].
> Yes, cpuid_deps[] is non-enforcing, but that's the x86 kernel policy.
>
> - Eric

Got it, thanks for your series!
