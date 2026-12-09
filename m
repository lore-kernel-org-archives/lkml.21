Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840551;
	b=UCFYvYX3gmHgsZ43pNPZIWx+w6Zf8Occq1ZqareXbv7hoCQtWWiJDwM740/5MsfruVyU
	 Fcy5dz4oAva5s6fL80kqnHwtFiB33gD26Oq3hl0MK/4shRnBTvoiiiuRL9cjBtCdtGHoR
	 T4BFkjbCFgCclWKIqx5WQOgZNvEXgCrPNpRrjP1Ya3zAPm6kTxFBFI9PAF6H/UCm+7oGE
	 fkBfx/fQaapPcFtRFDDKWuq4wy6QW/MPhhSgEM9ztZseR50wI9Su2s6o8bGE6yHqpO+/9
	 yfeOYVAxTDHL/g8jHrmSwaLB+b+Tq+qf5u8wPgljc3wVxuBANQvD1hXrPuUilAe9jNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
	b=kZ+A1DyFJfoiC22I0oXIobRboi8IkrisbofO95mINpPy7MwngwkGlCXPBgcigeV71w+3
	 asQwdjnB/iByq8eGaa2iWa+P6Ox6uqPyVBnr85P/9Mkx+V9sz6EkvlT/yA32QTRTXT8t3
	 lZ59Af4YpAi/4yOHpcfkXyrvjEddxVj+Jkz/3IpNKsmJ4GLf0RvT2eQTV3BdM8FUeHyg1
	 wli+EfRj24cIzECNWu+iEdZfvQcolpp+gWmDlZTXrQ7kKhbsfY1OlEW7PQc0rtfQG7MBS
	 VngBTJd7/kJZOHDe29g60gfp46eY/gDYFzF4f6sC/3ORe3XLRd63/nYXwtq8JQDvxrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ynkk3uAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FB3606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FB3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ynkk3uAE
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55df91cf1e0so14291cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:22:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840550; cv=none;
        d=google.com; s=arc-20260327;
        b=SqhJ6kUplPDL9+1Uv2hYUJsYpWdGH2DQ7uWnprbIb6Sna/3aKYSKGXvf9llO7vhfKC
         SR/XcLCDzZCkEVBLUj2ph0L83CUT71u6aTz5HQxRCCkem3v5EOXS0ev7/I17H+JlTCUQ
         rv6vW4cxmsNxb7RgZxP04n1g1PeyERaTmiykEYzKG5AeuIIhb+3DtJVoPZG10G+v/pIM
         DDHH9EROriE/FPBY9ls4f7pgpERAsZx2o/pXMzK2/ev/VVe5nglyFp0VwxV9V0UO32a6
         rbQ0X0qNNtdZXB4WaIlqC+c/TsZcnlab2sFVIIZrMrjgpwr0NQMGUFYLGh33USteTGSP
         lg8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
        fh=DipdBFZAdvZ224Lph28RrBqkI/43RKPaqlBzXVkJXEw=;
        b=V0ewtpKWYG9OeuGdKNit9cPlb3vnl4cs5tTvrd1+SPOJsr9NlBP5cdcT/sdHxx5xL8
         8sGwZY1cf/YjYAHgTR1/4tZZdd/bCJF5fh1aztSanUFyzYMEcYSXhiZ+J79cmGZIHlWW
         lZTnKY5HlxId4hjMgc45h5QhrBjjY7ww3Y5qh0AuHclBHuw393a7XNRmgFgJss/uq5dp
         ooqhKs2R90SG0KLjPsVz9U1uPzKEp6/f5/1b2KUBNzLOLaWmrmSM4V2kYQnOoHWrLX5r
         6qQSZ608ReWz09X+7pZlaCx1b/q23jArvTXmHenQWXXoK4IfB+3trWiVC/8AH9nanUHc
         3Z3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796840550; x=1797445350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
        b=Ynkk3uAEHqB5+XLMhCJm6sXI2crTOdLB9ZL9/JHtsngzTfc0cKm/8kstf9kJTjvvK1
         Nofjr9lsY4O7VzXBh9BUYRyrelS21Wbt7Y6pVcxxeSvBux9V5umoDkEW2uPkp8AwFnOu
         jnismlnMA9WGl9a1ddsjjbv+HNfUMuihzfWC7YlYUZx1/YMA5SG1t5xg/BDzavZcPGH2
         sQ0UOSsnw7WReyQ0O2MC0wA3tgCp1Dv7ba99krpfxVN+7iVrmxMZ+FzSnVLWS/tClqoC
         +hNOJ6flM6WO0D1zTTpF4no0Mm45JkJV/h0jFnQsppfhqqktbpVef7DTmKztRFMyf01w
         omww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840550; x=1797445350;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
        b=UC3LEvKaG61w+8K8OdTI27EljNWBUTHhom2UpqgJPDfbhh7xx61BZ/rCWjpWDrAq3Y
         nrFQL07ULMc2g7jd3SQzvGnB1LXpVm7ESKuaelO07Hz31H9zAZFrtLnodbeDB+T4GzRe
         +DQ1/9/MFktqCi/dHinV5ReZrYtzUVyNB7RmoQiGCpdHEYbm7YlvTI4h2Tsh6FWpYk8Q
         8UmkswoOcnwIhMN0wzKOXXpt8iwGCstxMltteLfhyuy2749cdvDj2E7Q5jtmSEHpKyIA
         t/RWX4eIYxzgXT+qIPDThiJaLpmirKa0PAFlL1CzsJRnrAjkndzMO3/bTRjk6mVrpYTz
         /CAg==
X-Forwarded-Encrypted: i=1; AL+hErF40qBl+eOqn6QoPy01J8CCK/NGIbEnHDpfMEXcghl/XLCv05U5wtBMQ/ZbE1bW0WXaux4y4h9sXjDfyKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf9BqOKkDebrtno8HtyANZznEXkWEHsVAuKh12zMNWpYaO3GUt
	FSFAw4IsGQCyJIW0viVOy6+KzjCeX0T0W8Sf5uQ17gIiNGal2yRbm+457WgVC2ZK+RosuxKSzEI
	qTRLbxw9I8RkGDqo+SuK9Orr9xVPn4qrIPaV8y/uQ
X-Gm-Gg: AZFdTZdmyZisvYDo9Q00wXkWgGZVzKlz33jzHHGSkxFq/BM+bjsMaWyZiShmap7cjjg
	dmMVUuZOxjuyXPEqsX9yeykjsH7zesDnAMPW3yQhp4X43jGVqMkuGChG5FyO80SJXLAv1K/J4H+
	oYib8SeBUiz+r5+emfsZrTStyHXnYT1B/EDOfUbRvyeT88yRp99+jqZuazAyGDCBAWtMtWqqVfC
	o9u1F26N/eUcSowMKTLEgvOMIdwFavFTA473spmJdYnu3ooh1NoaGvr2wkvuaSLzyGMA6HB40cF
	FM5V/EKVoidyA6epg27w4OBLDw/UoJQIEnBlV6UnVhgRxgNCPVsdN1LrLzDI2Q3ZVV+7YrMSM3Z
	ZnuocaAeIPOoIuPkemGCTw5NC2ERaBlTX4LuBuWB7oE2PkR2kq2+Ozyth
X-Received: by 2002:a05:622a:2281:b0:55e:3713:54d9 with SMTP id
 d75a77b69052e-55e8075b19amr11406691cf.31.1796840548448; Wed, 09 Dec 2026
 10:22:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com> <20260929232621.3745312-2-avagin@google.com>
 <0131d36a-c5f2-4c3e-8559-998ef25f5efd@intel.com>
In-Reply-To: <0131d36a-c5f2-4c3e-8559-998ef25f5efd@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Wed, 9 Dec 2026 10:22:15 -0800
X-Gm-Features: Aa3M54phRv1yM4kgHhlu48vVdfZh0doMbmS7ihmqaebF1l8hTfKqj0PolKgEgF4
Message-ID: <CAEWA0a5fKDaH1KbxrMTo_4ymyg7TuFgtA1UEzCtqCYJ-70yZNQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:12=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 9/29/2026 4:26 PM, Andrei Vagin wrote:
> > check_xstate_in_sigframe() currently enforces that fx_sw->xstate_size i=
n
> > the signal frame must not exceed the current task's fpstate->user_size.
> > This prevents checkpoint/restore tools (such as CRIU) from migrating a
> > process that was saved on a CPU with a larger set of enabled xstate
> > features to a CPU with fewer features, even if the process did not
> > actively use any of the unsupported features.
> >
> > Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> > buffer") introduced validation in check_xstate_in_sigframe() to
> > calculate the required buffer size from the intersection of
> > fx_sw->xfeatures and fpstate->user_xfeatures, and to shrink
> > fx_sw->xstate_size to that required size.
> >
> > Remove the fx_sw->xstate_size > fpstate->user_size check so that signal
> > frames with a larger xstate_size can be restored when all active
> > features are supported. Because fx_sw->xstate_size is no longer bounded
> > by fpstate->user_size before reading the trailing FP_XSTATE_MAGIC2
> > marker, check for unsigned overflow when comparing fx_sw->xstate_size
> > against fx_sw->extended_size and use get_user() instead of __get_user()
> > when reading FP_XSTATE_MAGIC2.
>

Hi Chang,

Thank you for the review.

> I think this patch does three pieces of things:
>
>   1. __get_user() =3D> get_user()
>      Looks like 22a78a25438d2 ("Merge __{get,put}_user() removal branch")
>      has already made in mainline
>   2. Tighten the validation to reject untouched dynamic states as below
>   3. Then, relax the checker to allow a larger sigframe as explained
>      above
>
> Logically, the stricter validation (2) prepares the ground for the
> relaxation in (3). Would it make sense to split these changes?

I think it makes sense. Will split it.

>
> > When allowing a larger xstate_size, the kernel must still reject the
> > signal frame (resulting in SIGSEGV) if the XSAVE header (xstate_bv)
> > marks any unsupported feature as active. On the direct restore path,
> > XRSTOR raises #GP if any bit in xstate_bv is 1 while the corresponding
> > bit in XCR0 is 0, but this does not cover dynamically enabled features
> > (such as AMX XFEATURE_XTILE_DATA) that are enabled in XCR0 while
> > disabled for the task via MSR_IA32_XFD and fpstate->user_xfeatures.
> > Because __restore_fpregs_from_user() masks xrestore_mask (EDX:EAX) with
> > fpstate->user_xfeatures before executing XRSTOR (as kernel-mode XRSTOR
> > must not trigger an XFD #NM trap), XRSTOR would ignore XFD-disabled
> > components and silently drop their active state.
> >
> > Therefore, explicitly validate in check_xstate_in_sigframe() that
> > xbuf->header.xfeatures (xstate_bv) only contains features present in th=
e
> > intersection of fx_sw->xfeatures and fpstate->user_xfeatures. A
> > concurrent user-space modification of xbuf->header.xfeatures between
> > this check and XRSTOR cannot compromise the kernel: the restore mask
> > (EDX:EAX) is derived from the kernel copy of fx_sw and masked with
> > fpstate->user_xfeatures, so XRSTOR will either fault with #GP (if a bit
> > outside XCR0 is set) or ignore any bit not enabled in the restore mask
> > without touching its memory area or raising a kernel-mode #NM.
> ...
> >
> > +             /*
> > +              * Reject XFD-disabled features present in XCR0 that XRST=
OR
> > +              * would otherwise ignore when masked out of EDX:EAX, as =
well
> > +              * as any other active features not in xfeatures. Concurr=
ent
> > +              * user-space changes after this check cannot affect the =
kernel
> > +              * because XRSTOR is masked with xfeatures.
> > +              */
> > +             if (xstate_bv & ~xfeatures)
> > +                     return false;
>
> I think this makes sense though, let me make sure the implications:
>
> For migration, I remember you mentioned a #GP makes the failure
> explicit. With this change, however, migration could instead fail
> through silent state resetting, without a #GP. Then, this looks like
> effectively establishing silent state loss as the behavior for this type
> of migration failure going forward.
>
> If so, perhaps better to document this limitation when migrating from a
> CPU with more features to one with fewer features, including the
> possibility of state being silently reset instead of #GP.

I think it's the other way around.

When the check fails, check_xstate_in_sigframe() returns false. Then
fpu__restore_sig() fails, and rt_sigreturn() raises SIGSEGV. That's what
the #GP leads to as well: XRSTOR fault other than #PF also makes
fpu__restore_sig() fail. So the failure is still explicit.

The silent reset is what happens today. A frame larger than
fpstate->user_size fails the "xstate_size > user_size" test and goes to
err_setfx, which restores FX/SSE only and returns success. For example,
moving from a CPU with AVX-512 to one without:

  frame                          before               after
  ----------------------------   ------------------   -------------------
  inactive features the target   FX-only restore,     full restore
  lacks                          silently reset

  active feature the target      FX-only restore,     SIGSEGV
  lacks                          silently reset

  XTILE_DATA active, not         FX-only restore,     SIGSEGV
  enabled for the thread         silently reset

So this patch replaces the silent fallback with either a full restore or
SIGSEGV.

Thanks,
Andrei
