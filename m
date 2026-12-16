Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451291;
	b=yJV1hD2En55IOcaGCof+IOmOzB1bij+cVNwz6Xl5N2ESv9oQVVd3Izmbv6QTlZKAosVv
	 8L55LMD+Bt+r+aE/h/hDM+vkthCe8luS3mwPMjha+v0iynQlDPZbhFBuUeX/7/yyySah3
	 BohaOG4xUC5MewOmXPC8ycejTscpiDz9PfpOSN8mpY87mA8ihDxt48xuDIin/iDnJ5EDy
	 A877czzA6rKOGe7m3N43ZIwj+/ugLROW7BOtoCuQtG7TyIN4KvjaAn62qek5hUZro9UVX
	 KhGB+us+r0bTdHg+Naxl/yfgMa46N/DY1BLZvGSLy80oyTAPu7t+Lf0ogv8ikzDcYbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
	b=a6I5RUwuJ/XJYuevQKG4trlmJjtXDUgki596gqRoPTXGj2Mj/sz8cYlYvI3oS3HScJX/
	 iU53B8uSE3oZ4kAagwgzqZjbvU7o7wogz3IlPVpx/zfD3/KEj/1Ke130p35XnfuUE7aJI
	 EBDxptlFZgo7r4lN9xusu7xj2C+xvuyp5mjTKIQqLZ4zr0URTQVKdHQvXd7YW2n2jdj3d
	 9aNJtNc33BnoDOzg+JDgQMCQns5Zzp3JQ/4RFQwO7RhItIK+mPs5331vBMpeioAlEFB/Y
	 eIoCo703eUMU/wR2SsozOv/dzeluyg8P5+KbDneJzKh2CKffkrc/73WHaElCWycW71A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8mwraxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55BB606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55BB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8mwraxZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1872105f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451289; cv=none;
        d=google.com; s=arc-20260327;
        b=ZpXr7dSG6MLUNjcrEd2VuTYRhvvKaXCHdmiRIo6wuvUC32AOFAK865q6mlpXVEba0l
         TmK/rXRAGC6qkit5dmqCDATP2hJwep8/q6OiQSeGb5qQlawBcMdPx0Wp1B3kQu2TPipS
         s+BcCKtXuFZnTZl/gwswnxF/vA0cPVIPdwnsdwmJrvV0fUD+q5nAVbmmNhAUdkeofi2i
         yqlUG3T5o7RQqavJIDYZktIIDac38j57oDg2v8bXv25zQUMvq0x3eo9pVWGTt4BMjr8E
         EY4+cuWjFiYTMwMH1KJvhCIGR7pFir0o72cbdcoAz+2AFhxyFh5osRcodUi8tC+i1ezd
         Wsrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        fh=ioHg1CbfEaWLZMxKDXp7LqSUUqFp5KzgLFYCZ3EncEg=;
        b=XF0qL5vmBF9f73hQd6a2ErcvC9o0sWOnnyY67c1/dzqVaSDlwlm/UsVT7WE4KWEeyF
         Qt/JvOcl8NB9LhBRjeGNkTvAHc9ww0Mm3Mu0yWvy3Tz++dY0MDBR5D+wUaDevhvMmOeG
         iXHB3B6I56hV531BmlvAjW7p4wECX3dEROK2DG+DBwwgsiqqvcvrXrlVMPd9P5UlNep0
         HRcS9pVoz68HjOnklQc0OcFcxUO6yFxq5uIJ1pDMX9x+cCsXOcUjXvaYVeXaSeEXyTE7
         x+0fpGOKePBkR5iOUii0Wj5h75BlCEBFdoIQZJgYNCU9mmxabZ1fyDoB4FGgq0BVd08Y
         BPzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797451289; x=1798056089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=S8mwraxZjScF5L+ZsVijudhWWmwhdZFfY1EhZLiRFlMve2YBz/EqPHJA8VYgPkl4Fe
         n65DcwqnQthu6zQ+1MHA0uscXw0UsFP9NHHd47PSijuv3OHfJRZ1NafFqb1XkXMOeBwq
         98T0v/c2Y1KeH3C3xWacm0UhUFT7GeqvtZmdEG2a3+SotJKFavHFUQB+EimM45jie5yx
         /IVtjdR+echb1eno43P4OUHKUCgyUgw1vdQde/iUq22pdqt6a23KV+rzaWclr1XcD5Cp
         qibtsaDIyZM/G0Q4PcdbKsEj2oEWxecyz+9t1r5NCLn9ZbHDleU0W6ck91obXXO4N4q4
         vgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451289; x=1798056089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=t5bkkthz57xLyGWNzJgBpWU+B1zi3orumYdxyO2FDSh0iMFfyx4nWcuf1qjHl/nysg
         wTSehaEFBl3yO9vhiRKxZw6GyjYfNEZTLqQ/MjFBODbp2zj9/6VQy09SVxGOZEzwfjJK
         ihSoBoN2xz6trXOUnfpwIlpSlek/qF2UvhAWEq3rabBT4rb+8aTpeGPQSOptcb/heVa3
         zqz+5nl+NEczbuuyFWnl9PeZ4eEUGANHAc/4eSRuek9tK2AgTa34Za0jvB44ezqoqPzr
         rZ9nywT6/k+Puu4a3uEBrNHNp+qFIFPTbNVdan69AQLSSccfTB4x139BXcnGug4AvAwt
         zH2g==
X-Forwarded-Encrypted: i=1; AL+hErEgl8Fv2PZiMPF4kY44SFo4xCA86Iv4Td/I2lDSdLM7odlYQzmCQ5IiN3zfFJvgsUHBB8m6zhzycIPFVDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk1LnOd1cKsQUchz/l7ZwjhZcMUZizxAtTCeAODBYkdfNPIwTa
	6DlfBuCO7VeIM8ck1SAa5QjZx7Im5e0KQWO17cWsHHVmwvB7SZhQ5ZuwL5r8JInVCoQAC3hlwf+
	Euquwv55jIKX051j3cwMNtlKMU3vi0BzQbmbYxic=
X-Gm-Gg: AZFdTZfOLDBXQfgl09iNC6uNADWpt0IJkueqm4sfTGkYM54msWLZP9N9yNGnQaDSGRP
	Javn8aFjKlIiTDMlE6KSjE5NjuLpF6+whk3A4OZuOCAZPxRS8x8WxZqybCpWul8zrypEUBGqq+/
	STMzYbaK2n/mgvBYgG+8+QAgn25GQ1MKx1+S/qyn7mshsZs21QxHgbGEhcPZAJ3pc9rbm+biPXB
	mWVqdI5P0yW0GN1U0w1ZEc0zE7dK98zXIifYZkeqodXT0oojflaJVfGYl+odaCNnD9tW4eto7o0
	srk902c9RuFOPVShbkbdHnR6e79uu3ZQrcILJqYSmvc0PVxxVe9HgMU9Wh4mcmROp1JJFfVLhNc
	RiaqxpPjmOWUSAv18bXUOKsbcjdNgoPSb4zRs0j2/W7Q2UA5MqTmPSAjyaI9S+3oYQIbqINjpvc
	qxvpo3WFTAo+GCStamspbR9+wa/1NCQA74KN/ZiOika4/3bEGvIfQwq+X1cYWCeNczWlUze0l0K
	dS7M58rnNlhhdG1jRe/728q6iAanEvY07hhD95lSE9LyWtMgf1XXx9/Q9nNYE77MADclO6rjao=
X-Received: by 2002:a05:6000:2510:b0:4ea:2128:dd59 with SMTP id
 ffacd0b85a97d-4ea7a886b5fmr6985570f8f.6.1797451287882; Wed, 16 Dec 2026
 12:01:27 -0800 (PST)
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
From: John Stultz <jstultz@google.com>
Date: Wed, 16 Dec 2026 12:01:15 -0800
X-Gm-Features: Aa3M54rkIHlfUMKV0wLwWaVIYOf88X2CP99RDEjAhuRZf58VFItFavR331KPmUc
Message-ID: <CANDhNCpyzQW_EC-ozoDRXnXuuyQLLqJ6CMXrB8aET1GMnwbhSg@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:11=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Dave Hansen wrote:
> > On 11/4/26 11:37, Sean Christopherson wrote:
> > > Note, this also provides meaningful hardening for SNP and TDX.  /me s=
tares intently
> > > in the direction of Dave and Boris.
> >
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.
>
> I don't care if it takes multiple rounds, but I've been working on this f=
or nearly
> two years, and have heard little more than crickets.  And I put a *lot* o=
f effort
> into ordering the patches such that the more urgent stuff is earlier in t=
he series
> and can be grabbed in stages.
>
> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time,=
 and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by eac=
h supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the result=
ing mess
> for the 10+ years that we've been piling PV hacks on top, probably precis=
ely because
> trying to properly fix anything requires touching three different types o=
f clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to fo=
rce the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively be=
en piling
> on those types of hacks for *years*, all over the place.  So yeah, disent=
angling
> that in a way that is remotely reviewable and doesn't break existing setu=
ps for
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
> I think that's going to fail miserably.  This series is bisection-friendl=
y and so
> can be taken in chunks, but in my experience, decomposing this into multi=
ple
> independent series is a fool's errand.

Hey Sean!

So first, my apologies! As someone who's been maintaining an 80+ patch
patch-series and trying to trickle changes in upstream over multiple
years (and somehow the larger series never seems to shrink!), I can
understand how difficult and tedious that can be.

But since I'm already unfortunately overwhelmed with my own work, when
a 0/50 coverletter shows up, it instantly overflows my review ability.
I can't even pretend to put it on a todo queue. :(
(And that's before I glaze over at SNP and TDX, which I have no
familiarity with - can we maybe point to the LPC discussions - I see
there have been some - on this to help ramp folks up)

Now, I'll admit to my capacity running too thin to properly justify
having my name there in the maintainers list these days (Thomas has
really been carrying all the weight for a long while, and I'd be eager
to promote others, maybe DavidW to help).

But for reviewers' sake, I'd recommend trying to go with much smaller
patch sets (a quick patch or two can often be a really nice break from
whatever of my own troubles I'm currently stumped on).

thanks
-john
