Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449623;
	b=LeZTxSllFMv4EV7a7+D+Op+DHMFsksQ75SWb0tFG75Yqp1VYM3WWuLHyvBqwZotD7l7u
	 XgdpfjSaY1PrrphzY3vQfr9zfeUyx9zsTZfA0U6n/X8qcAiFAhiUCjr9JQRaJS3iXBhIq
	 rvNnRT0k5+4ysXLKFhS837y/ysVgMxO0jpo+4W4Cb5auQkGD2QOePhLuBKtMgzvg57BMx
	 jfs/dTGwRVaGJwHYW00v/+fscVnwN52uxE80BrXF1ojQiGWTe4qCJnvbVi29m1Iwv4gq/
	 efrV10yZo2iV2P/W662+xdRbvFnyl+eNLPOXAuQAn/Q7FUVP9G6FX2Ln5fw2y6Kc92w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=0Hz7v+c6qkD42ZqSvKdmz+3qetqcjShfpaSCLHEct75dXYgN+TYhRobdYo5OZDoK96/7
	 IUtAZZDXNKeor+cfbZvAIqMo0VaP0GbA9O573vuzVYzViNN/meTdGrXdJEH+tDihlOV6A
	 aCyMS2uk4537tFuGy62zOO5ZatsIutAaLvw+4K6+HrQG79X5yQozaFm72FQskqCafCc7w
	 /I3oeV49toy2zxw/r3BHItB9vfZwhDWmDRUOJg87g83CXtozkF9HAH1IG4WBzB2HsMw1e
	 eURqbxYriYId/drx9EIs0rGGxtMLrPg+ssrSgRqeYljnO1lkP2R/O7HCYRYGex3GKFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HtNz7Mb6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p9jEoc5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC0C606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC0C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HtNz7Mb6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p9jEoc5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797449622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=HtNz7Mb6UxAjTYCPqmZTMC2Cgh/Q0JUzB+HOsyEH8qicEIwFg8/lD7RiCu28FuLqjHzNui
	osQ8jIy6mvhYov2cEEtzEDUzpDL2+Gq5TRBUfhqoWSVuq68qvB7A1sBsFu+4CKkxqpYsnt
	xiVbsEn/tUl/sOL6dqhj92ZfAlByLCM=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-219-wrYBDJLEPeCCqq8wJ-rXxQ-1; Wed, 16 Dec 2026 19:33:39 +0000
X-MC-Unique: wrYBDJLEPeCCqq8wJ-rXxQ-1
X-Mimecast-MFC-AGG-ID: wrYBDJLEPeCCqq8wJ-rXxQ_1797449619
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so3124805a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797449619; cv=none;
        d=google.com; s=arc-20260327;
        b=JDjz1b9cKxJ1oDfxyDXpCQFlqRQSloixKNuoTVwnP3HRnI3zFSxntoWUkNva41LK3U
         YPlOwGiQs0P5am1rUHHD7G1d7bFXXRviYgxFOXwcGQ7hlU8oGpVlvEZwYtQLgvJ0KETa
         yjL8RCZYTEG0w8kVOsAYGq9dxaljim57Le+5KQKSstjLXCZss5QpCbx86lgpvuI8BU3N
         gzIAvwnV+lJv2gDUaYPdaGDDJMdZB5+ZSmqYVZF1Nzv8vttQig1bqW8NapvnGnWzJ9dC
         ki3PUvTWHXgK3yqw1zOtZ74E0UBeeqQPAD9KCrV+lOcNnoxX6QA0Ek0l8Z5Tr5Og8LIW
         GUxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        fh=8zwDiMMpvtlfD/XQOeVR+crMwhJvHRWLAD5jywfVVQo=;
        b=Jk7j+OWudk8WQWpuxFmFjg6nJlk39pLZchVhPhpjGVri6DR5eHMH4GG4KzqnJWa7P5
         IyAviidLIM6vTu0ME1WWo2sfiZQoTXPM3in7z0Bb12ATOE3VFVKJWV7Kng8L84sPl3bP
         UVg428U22DUM5BnEPf8mGiedM7KG4cm65TTvU4GzeqoF+tMF6lufD65PZtdHFzfsZXjO
         TJ8VuruMRQ6tzcr/fIO1RZpG2wkupwtYJJ4k3ozkQjJe04bHRj/NRC8mn0akYHjq3odD
         gCKoqIs8oBXzTW4trO4uD/62dYt2qNJ8DYgKT1G0sV8NlarxkMz/RDCXgon3xJqUNsx1
         DNcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797449619; x=1798054419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=p9jEoc5y7Eby5teK79Hr68pE6W2GKIhYSlGrSkaGM1a7QOrhH5k19scOeCJVreKfUQ
         cXdmBi4WQfvOm3kkWM7GtUdwTMrZQc3DXxfqCrb882YPKMli3pPOiNVZsSi5JBXKayuU
         O43acjuZ5P43aUYgEnekmIHDz93z9/xm4kebbxujW8gEh4HFJIawPhXL0agmU7O/HEc8
         HL0TvmYN64nZAAa5tTQWJGIvbM8RUD5ucW9jTcjM2aOEmF0WnbQcPwYeXmxv3lt5JcGy
         lKr3hsxUxQ/ZFJIhKBxfcwP+h0+6CVUMycAOaX+QKDi06kj5r9Z81tj3kgcW9S6RY8Ks
         t/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449619; x=1798054419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=q5KbOw3UXszIc81Ql0F83ENQMd8hPbM3KYgd4fNM3DAvgGUUM4y8NgMnCrlNFml3VU
         CgXQ1m8++JR6/2P3zG1DScbKrUIa4bfj8EsoL5r/8/Cz5dTIlhX48YZ4H+lKTFmJ1HmX
         2d6kKfPoeGpAeu3V8LZ4z8m0n5Zq9/d8F4oR3+10IU+QhSfHr+KF9vISS9zLgfCpgTDB
         gbXYqBC55BR6KQ8UIhUQmD5h4hEIfPdJWIGhYwvR71MaQjqD2vSlzk+QTTYuPdI1tRr+
         pt6srd8T71a5TsujZ3iQbRZ52cg8guFBHQwcqnOFYaVaUmv8Kc/HcZnBfer2rEp1BH59
         fwIw==
X-Forwarded-Encrypted: i=1; AL+hErH53J8dp7WDz2yG+XTBhrF108cQBoMnC3w/SoHi3oMPFpmuG0B6wlJSKUCrtYnkN7U2S/OGl3Ibqqwtp+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK0cQcaKtWvK+WZdmS5e0Iu7HoN3QtDPdBQQpcXA5cBfXer8Z9
	srkTAU+sIkrK/37yXya2BMXawx2XZBKTI6hkYP7f0ousmlGzNU3+BDMbipZQoQhYKmaq1ml/Ps6
	xmyZFfVKUnyb+VLM7XVE+kIniDIierW/Kq5B3RaxksGGUcX3FDGOqekMsgtlhEBvD9afQYzFwSc
	q0sSILUxpFhMJ18rotfcZiBLFbD8JFheuQOg7Yqd6N
X-Gm-Gg: AZFdTZcUGmCwqeK4PKAXaxAKFJLIZwqeIuMwBQYwUHn8kTo8VRtxNaT8NtJzzzIo4c2
	pZ8zPb565KOsmsG/XQ9iki4klFfaPlTzoznzANNhBwYRiDyJLPRm8BD/PL5q3V/zrrtiLLy/Zfp
	2iRVaXwBLWstI16KUGuubh244XZxrzytWNHuBJDwrMKs52SWlNa8/aRbk/whr87ZUyuZhCG0wGc
	h9yHSDDS2yI5i+NOjEmjUKHn+3fKJIWVgXD7BKtLMIXk1SDf0QjMcwAZP5LhsF4NKVnqaWjCXSD
	L4oEKL0c6sOsMjaLY4rhhEulOk5XPLk=
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b94c9d595dmr2940059a91.48.1797449618612;
        Wed, 16 Dec 2026 11:33:38 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id
 98e67ed59e1d1-3b94c9d595dmr2940017a91.48.1797449618133; Wed, 16 Dec 2026
 11:33:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Wed, 16 Dec 2026 20:33:25 +0100
X-Gm-Features: Aa3M54r3enGaj_BdVc0u7VVAFLisHxCQ7Qdv6ZfHdGhdRMIowI2VWDZaervqO1w
Message-ID: <CABgObfZR9KYHqsFZZ10OQ-LqkL7v45=mmB-sF8iptkcAvSUZdA@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, "the arch/x86 maintainers" <x86@kernel.org>, linux-coco@lists.linux.dev, 
	kvm <kvm@vger.kernel.org>, linux-hyperv@vger.kernel.org, 
	"open list:VIRTIO BLOCK AND SCSI DRIVERS" <virtualization@lists.linux.dev>, 
	"Kernel Mailing List, Linux" <linux-kernel@vger.kernel.org>, 
	"open list:X86" <xen-devel@lists.xenproject.org>, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"

Il mer 16 dic 2026, 20:11 Sean Christopherson <seanjc@google.com> ha scritto:
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.

Well, TDX was more like 150. :)

> I don't care if it takes multiple rounds, but I've been working on this for nearly
> two years, and have heard little more than crickets.  And I put a *lot* of effort
> into ordering the patches such that the more urgent stuff is earlier in the series
> and can be grabbed in stages.

Everything up to "x86/tdx: Force TSC frequency with CPUID-based info
provided by the TDX-Module" (patch 10) perhaps can be split? It's the
SEV/TDX parts so it's a bit different in that it doesn't include many
hypervisor hooks. Most of it is a no brainer.

Then if you want a second split it would be more arbitrary but
probably around patch 36, after all the hypervisor specific stuff is
done.

It is not a perfect split, but it's a start.  However, it would be
better to have a plan to avoid that three parts = three releases.

Paolo

> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time, and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by each supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the resulting mess
> for the 10+ years that we've been piling PV hacks on top, probably precisely because
> trying to properly fix anything requires touching three different types of clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to force the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
> on those types of hacks for *years*, all over the place.  So yeah, disentangling
> that in a way that is remotely reviewable and doesn't break existing setups for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendly and so
> can be taken in chunks, but in my experience, decomposing this into multiple
> independent series is a fool's errand.
>
> E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
> now patch 51).
>
