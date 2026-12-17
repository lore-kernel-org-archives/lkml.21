Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514814;
	b=qa8we7V1cejLf+8E+YwMDUKpzcn/Q1mYwl0+sMzJWgbxejrCwNTfUZMlGy9IU2rS80ms
	 x2G6OEnL3PIxgK7iK8Ie457/p5pEhDKPTo4n4Z8yjZC8J/vBM1AHcoWyoODGlgL43q5jO
	 Ep328eXlM6Q4z2864k6rRQTMpo+qH05eVbwHE6n2/hTFdwPVqNp50QTS+B0mblS5krnui
	 FVrZGJlJCGqYzMFR91YYkUf4nTV/68eMM/54JjiQff9wHiYuMD3xtDLo9duK/VNUatdwx
	 H/nMVYn8edLPX9GL+Rb42XBSUHdBEO7X6IhE6eRJ25xo5DAdB5ryaySU+E5Dor9TTug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
	b=eKR60dhLxI/toPFRsAShyYvX7iwt60WH7N61KZUFbugc0Tl2WzCya7cA1VRQMfgZHMr1
	 hnb9J6OF1N8bvaSkKaIZ2iMd/aOq/lqVs+tnXMhgGMJ1jCdsPnUgwCZfgISEuB66qR3vl
	 Irm2dcNq/BSTc1JBGW0l6iJiQLH3EMRX0aJ85o54JMaBOPXdm/QLwxVl7/GMXUvnsR39F
	 BSu5bUKrnzRTChohELuOp1NI/CCOoCqXPjUwjcWL88qXq/qbpSfUv+tSsAkmXzNTV71uE
	 jzZkJYgk87pRmgYdnjICyGmd6HJWFWKnKculuL6x/MZo5eUH79VCyzODTiYDVXam4fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74218606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74218606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54492d8a988so314001cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=lhp+3V+HfFGDUAyzzJE1UkxHd6vx9gbJIOxaCizL4AwPapcpQprovVi1lQrv0RBz5g
         IkcF1+3iMgwBOubT1XLvNbq2ph+AkCYFpGsvI+KyZooJav6giHu5MIcfruWJ0xc9vwGQ
         P7Q2LyZHrSmg7CbRUNEp4b0J59AQekxl8ghRBvTrb5LSlJ97fhhW+h35NBuylII8vq4n
         Pj0cz2R53RTiqOmlc1gwFBlrFqnk6ZTQsmFzIPp8s0ef3AJ4x5wKYgH7Z9DrDsdkB9PH
         3tYjUhIRTl5cdcUNkXc8lbJVbErUqYl0DEGvJy6EGYBCIrO1PmzyzBbLxOUALf94t6C2
         nz7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=ZCFR+RohiaYFAYyrTwgDgNdUK5V4Ye00fuVlwl7A/Vg=;
        b=LnYge8pwTztY1x6z6a8Isvd79ss1Xy+ExLAVVGGe/XV018ptXzSht7mfbjAOBYt3ka
         Gz2ZeG/gta/8jcXvY4miVZySdvBssqTvle+aJMatcDEOWHxQxIl828YkPudKXIs1heQO
         4kQkIrmxfgYgHY9xpwZwe4X2CCWwMCIXn3UJxgJ2lAX1J6OrS3nKGtzOPeXRoNJXD5nZ
         t0le7XFf+x323chaukEmAk2pxX9ZRpHBZYlR2RPC4UI/hktOIGbw/7wDct/HxepClCQf
         HJZBHfsqSoSau8ERh706X1au3oHCcY3fJf/e+9efPI4bD4oW7rg/QnHd3h1xD/dYGi7j
         WlNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=PzDw0G0KUYS2ZoqUaSFBpIOgtuc03dO79PYcs/nLtvIGuRwvL0Ov3hLUcJVLarxve6
         mbX1icl+OPuqt3OjfRxj2d/Z8hEYuaCtPZ+O98Xaq7cdEC72wsEcca8grDyz028/LLpg
         3K5Uz67WW6Nuk4eT+2oE+L7QBboHecSWvP/iDCFAQnHNRPjPYrhhU19dfFHXZR/osaNL
         tSUp9gF22M/u2dguZoNPmfiL7WpBrYo+VQVxI7vWcBZHc+Uaa1K1CrRa5JDMncTJsgIc
         up5UaZqvXEFCtUfuxa6pMFyUXH9urjxGZsnvCWudL0/U+2yR7uNJbS5yYzblLXSg045V
         sGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=0tlUcFZ86ui487/h6HbOxQB6i6Qc6vd1QZ20QFAo7f86434jUxRZq6Aew1X9/NDn7f
         rAtHfeD8QOMk2pYA6kEZuQg07iuPtJzpYj8kS6GT6v4Wp4irz6tC6u60yC88UmHG8Lx6
         sYGKuLvVoPgdDsuLj5WBme5A2xwLHZmD+aSXb7YDQC+cHL4RdNqKTg1ZEmn1cN9qswo7
         Wd/+gcqzZOWk+KRGBhjFW6+PKkfcJvWrGqW1zenwo5WUwpN6nfELXGN3UHKixPjusjSR
         7xZVp+FKrZ5HJ6IKmSOi44O7T+wa1GzyTLw9hSeQMsZad8uiFh5Tty1WERWtm5v81GFL
         acMQ==
X-Forwarded-Encrypted: i=1; AL+hErHC9DBt6YRRac/Vj4Fe9ZlqyYRR9LIbbULjMLUZ9PufW6kteNh6aPjrjh6XPSv2fVf4e6ZbPIVb9JkzDkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9w1pGVdkguHOBLEudvZ5Ny1N7esN77z9VkSnX7jEkoTYsRoFF
	RKzklMfYXVwZOGQJTAJN5gDS5M0O+U8ws5ebIe2zKvYsuK2gkb6L5PlaB55bqS5Scy6I9nhNkys
	UHbdJ1GD4SwvfRsLW+sbTVRXf9hXQ6N+G8jR7FrsK
X-Gm-Gg: AZFdTZcU2HXWcXZXivxsZnrM+xzu/ofXho7Gbl4lMk117pWyUX41oml5bsbvC5KVdGj
	lkM48wLX9Iq8KOK8aJIKcSnHsPLvsztSDAnv8ak3oZMRHK9pIsGzy2Tc/voz3KkzousMIxEWeka
	5LOv0noew9VVelKhu+qa6/TPruFIYAFX5rDljgjPVjGzhKfPXEI0QI4A12wv9RDjDiq/Y3fDY6b
	uqQ82qr45XxBy3UNCzGsplofLkl14tu4JNoOvkvGxYhaMODruS77i4Moa+O9DIEGaM/1BOisun7
	JgcegdSW3/9rc2JFrGLtNnQLZemblF/BZakDhRsQypuNGRWHamemKLdorLHiPBvU7FKhj3XF6Wu
	5r83V0lca2bFtK4wBxxUCrLe6GitWfYM7RZgiGe5qipbfl+VkwZTevC2Tvg==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:22=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> =
wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > > Overview
> > > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > >
> > > Stop spamming!
> > >
> > > You're sending a new version every day!
> >
> > This follows up on today's SFrame meeting and was requested by those
> > attending. I'm happy to drop you from future emails.
>
> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
>
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
>
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
>
> Going forwards, please wait. This is on my queue to look at in January.

Hi Mark,

When you expressed this in the meeting there was general disagreement
with what you said and people said they'd prefer I didn't wait. Given
the limitations for your/linux-arm involvement on this series, I'm
happy to drop those parts of the series going forward, making ARM
support a follow-up item. Let me know.

Thanks,
Ian

> Mark.
>
> >
> > > From: Documentation/process/submitting-patches.rst
> >
> > You are quoting guidance on resubmitting the same series or pinging
> > reviewers about the same series. This isn't the same series as made
> > clear in the cover letter. Indeed, your quote above shows a differing
> > number of patches. Anyway, don't let the content of a series of
> > changes get in the way of wanting to shout at somebody on LKML. You
> > may want to watch the youtube talks from LPC on AI code review where
> > the expectation of slower feedback was called out as being
> > unreasonable.
> >
> > Thanks,
> > Ian
> >
> > > Don't get discouraged - or impatient
> > > ------------------------------------
> > >
> > > After you have submitted your change, be patient and wait.  Reviewers=
 are
> > > busy people and may not get to your patch right away.
> > >
> > > Once upon a time, patches used to disappear into the void without com=
ment,
> > > but the development process works more smoothly than that now.  You s=
hould
> > > receive comments within a week or so; if that does not happen, make s=
ure
> > > that you have sent your patches to the right place.  Wait for a minim=
um of
> > >                                                      ^^^^^^^^^^^^^^^^=
^^^^^
> > >
> > > one week before resubmitting or pinging reviewers - possibly longer d=
uring
> > > ^^^^^^^^
> > >
> > > busy times like merge windows.
> > >
> > > --
> > > Regards/Gruss,
> > >     Boris.
> > >
> > > https://people.kernel.org/tglx/notes-about-netiquette
