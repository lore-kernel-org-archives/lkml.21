Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797065308;
	b=1YN9FYoxUzvt/62Rcw/H3vR3EO4hLR1Q0w6a4FGwBc4FavOMmEwIwTWYW8hCYW+vrskm
	 Z+CZ4pli8nvOEawJOsoBXLQ27otIGhXnZMEpVmq3LBKglAfmpZDboSFqOEhzZIbyeNv37
	 Sgq7TFz/nfRSSUwZUg8HdlTA1Pm7H+REuyvoRcP/S2nl58G6sr0arb1PYv57rAl+JEKuV
	 TeMZjbSbY0UoOAkzHNpC82asR8dmxIxX51SntJdHoXj0h4iFYIEbzTQfV+dypO+dOQcTo
	 ubd/6ODygleRechJjiAUPiMI8MgfaF7TfED16dFYK21hMcQChKq2oGtPtOmndgQSofg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065308;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=3n9veUOaa922wI2CpFNwShzmSRMqCF1H6Msrd0ZIsm81xZ2Qg5G91JttTZdoBqrQo9qg
	 AG1oY88ATnsqunhMj01xjeqHOzpq46THPGWGeIT7dFN4mkQdNEih8kWlslTedxM7WlThx
	 a6GT9Ok+ZLMfDL7IQDfC+GCDUhZU5kRKp+wMYYTzF8hMhdHa2gpznB8amQpgaFUJOfoYq
	 P6ntBEiUSPeZIITZzQFHuaEOmpklDUeliSM1ctZL+yQ8lwpEbMrnOYrWEYS1GCZ3J8Pbv
	 taj1o+m2Y+7TV8QcfjplBVRpJikkog/btBRVrgn8ybWClAWe/ekojI5K1i/JK90o1fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dt4rLosJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TaQTUg7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8396606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8396606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dt4rLosJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TaQTUg7+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797065306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=Dt4rLosJMfDAYk9qrwo95NFfBrF4fjQYPhQTY99YDc6i1sb7MwfqGsKQLa/mpetoST4Jzz
	cJcjcCmN28JB0D2jbF/mGrBqb5/gmJIbc/rKV88WHR7W/hC3cD+EaGx7uZuk/yQATvi1us
	Owq1VbZvDkE9wylzJOXKq8LfmIp8V9w=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-118-TnMHEnrMPX2eFc42p3MPbA-1; Sat, 12 Dec 2026 08:48:25 +0000
X-MC-Unique: TnMHEnrMPX2eFc42p3MPbA-1
X-Mimecast-MFC-AGG-ID: TnMHEnrMPX2eFc42p3MPbA_1797065304
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138f05715so2006620a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797065304; cv=none;
        d=google.com; s=arc-20260327;
        b=iUO0iDVfHoZHbH76wpd8oTzgibGnSIuNZ3rl9YKmbnx7Jl+5FbK7X1AANPdUimHFN6
         jSSHFR4/xlUBFpV2KAwxJOFWRTJnvMh0NyGhUGOeMTqtL73aMc11ZZ9y5kexYuGtSj3A
         XcCxpXQnGvITyfFtVU2dIW05FOWUlwLAhGF0L/nMWyV9N2k1yEJ6Gl3301Zthd+ddFNX
         96yLiATjrlnnDkQhb6qCod0cqg7ZK8EqUFhUnt9e8HvnAn4NOxwLHJQ3i8gS4VBLRdSO
         mLx8YKzVfoK+jx+2tzAvkDvCLd2hk53BB9BGC3Xr4sQ/+59wsTtdbFxB2Vq6JRJksJoS
         qw5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        fh=e5AVc6i4pxEQr3QnuTPKvg3chzYe1nVjdoEWGZXw8EU=;
        b=NQT1RD/QAFiGahafBYWQOCy7El4Q6iflMVRsTD7RUi/Dwq/Szh4J1B5jFQqf7H6INO
         DAlA3PXKoT533XRHaciDwxiWPg3y41Ghu2hVhuRfrHHEXtyHZNq32KDqPVQNGea5jc4q
         lr0RwoAkm7qbws+hNxhaxJTuahZGW0CSzw0G9JKDvGLIYDOZC352WILsYHuxv0dh/p5T
         rd9uBKcVkKsrAUulCPwU82TnLHNFMk7Fg20dfOmdhwJ/sgP18ro70fYWPS8fa+VReqa7
         koWHbsS6JTTbE6d2khuOTv77pJfN5FrLjsw4OtAJUUbDK11ynT9gte98mpBcVbq4XdQT
         JxZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797065304; x=1797670104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=TaQTUg7+JCj+MJ0obiq/UpfRgZqx5Tduy9mUNLuiMwkm1wPGrrWwGAXq8bla41Cv+b
         isnWlEp+oIIsMfSk0Mg78CSljXF3MvEPVAwXj1pi+Drj/sTNKxd2mRqsA+h96YvP7O9b
         Jz+7CeJLLyRTfU8M6f7cPgt3YgBkWfELXPNjd5t9L+w1qkgK4kyYfonhq9ay2Pm3SuMM
         9rD5yzS4Gylt6OYP5bIttLwnZ5qtqzV8gSlgrNfn1N5leaEGtURmpj3Z2HH3c01TiP3J
         IjhzV1sX5tsmdtrRuUjxNZqvqQkGQlFT+KMFm7+Z5fWJ2qZj8WtC4aGfXYawfDGG38Ft
         4TBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065304; x=1797670104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=jvUJh94Am57Erh7p40JWO82EvOAQ2aXdR0LUHXs+flDHPFleOYMEQr59ONebGgvZse
         3YmgM+H8p+fXIZ5rQKhdsJ+c8tlfkED/ZFEQ/ZWhiT2GxnQ93Dsx+krh2n0c8XhSJ+6F
         UprNt5rLgnsOjhkhbIi6FpF4hKjruudUt9lIBf7fpvJO8scbJYh/wb6bep1AMxBaIpDq
         2qv3vnmqzAu0bx0WXyxU/FBkg9/3p9Ol/AHbeU13RjEb78Pt5zI+JFTz8pRSH6yzei+F
         HAIXhSp2/EEBDiVfxVWMkJletDyqAFZNWrV4axhNyEHa9aGsU8dNtlPnaDKOVMnbE/XS
         iVAQ==
X-Forwarded-Encrypted: i=1; AL+hErE6wDk56Z1cHDa9/9EO+bfAX2CBHeMqbEDqlV+kdZC53QRPLsvZGzpD0xTnQ4vDnyztDbaFsRwPggNfB/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M4v3n7VtLTOHIqZrlj4bY4uvtPLnQpWTkhZv2rVHN6UEtb7WB
	ttrwctY5fEYthZ0n52DSsZ2eciGT5rjKEI5WzorMUvkwZWfRrquPQbgRGsWmsmgK0vzoi5+cGbe
	bML1Ma+1HJwp5dDdde+rYGb4SJfuqliWQf1dEHEsFWBXzqNceGjfiOfC/SZJDPiclie+0cTxeBZ
	qlXTeW/qeXUgLUs85IlfWGFcdZ13iW0JTW0oxaLRbi
X-Gm-Gg: AZFdTZc5KCWcwk0Va2PuVdRr8CEdM5r21OsHoFZihE+i2dOTactIGYSof9HbaCYm2od
	MYl6eRi7X5GtM/zjVkoFm4SXiTNn0bmduCblGygoyHtfccGFo1SuAfFpBb4nNWhb3s69q8EpkPe
	wgAvN5kv9D7ZMbw7pPb4JNNlzxlxAxk6ssjcoyr8sdUW7R1IVSnvvU9jHPEqNpN5KJ9sNtyM067
	NuHbO2LWb+jgVi7lurO6IEs27VDKtZkLDhg1D9UOyLpewslQMkSKtOBmkxutvZrR74HU2eaYHYp
	3H7AGwqBZPWMruTowOne
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id adf61e73a8af0-422f4568144mr882912637.46.1797065303858;
        Sat, 12 Dec 2026 00:48:23 -0800 (PST)
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id
 adf61e73a8af0-422f4568144mr882876637.46.1797065303328; Sat, 12 Dec 2026
 00:48:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261211233048.1287415-1-pbonzini@redhat.com>
 <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
In-Reply-To: <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Sat, 12 Dec 2026 09:48:10 +0100
X-Gm-Features: Aa3M54rbXNu6wLwbYSWXSyZWEQTQ2qfJH5lZnNH4FrMUYvu3mqKIrAHUc79IQ-I
Message-ID: <CABgObfb=cFqWzf4=k7SNJJ0tg_b9S-UZdYPUNm+kS0V55_ua4Q@mail.gmail.com>
Subject: Re: [PATCH v13 00/26] KVM: x86: Cleaning up the KVM clock mess, part 2
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	xen-devel@lists.xenproject.org, x86@kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paul Durrant <paul@xen.org>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Juergen Gross <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	Jonathan Cameron <jic23@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>, Jack Allister <jalliste@amazon.com>, 
	Dongli Zhang <dongli.zhang@oracle.com>, joe.jin@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.

 I am absolutely not against Unicode in general, but '=E2=80=94' in monospa=
ce
font looks more like an en-dash, which is why it is often styled with
spaces on the side for material destined to terminals. That looks
weird=E2=80=94the convention is to leave no spaces on the side).

Oh wait. I just learnt that in the UK it's common to use spaced *en*
dashes, sometimes with a thinner space on the side. The origin lies in
narrow newspaper columns but it is used everywhere. Maybe that is it,
as the dash would look right to you in monospace font as well.

Either way, I'll be more constructive and reply to individual patches.

Paolo

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
>
> On Sat, 2026-12-12 at 00:30 +0100, Paolo Bonzini wrote:
> > On Wed, 11 Nov 2026 10:08:56 -0800, David Woodhouse wrote:
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > This is the second half of the KVM clock series which has been churni=
ng
> > > since about 2024. The first half=C2=B9 is upstream as of 7.4-rc1 (yay=
!).  This is
> > > the remainder =E2=80=94 the masterclock overhaul, and new API for fix=
ing migration.
> > >
> > > Sashiko is helping by finding lots of things which have been fairly h=
osed
> > > in kvmclock since its inception, as well as things I've managed to sc=
rew
> > > up for myself along the way.
> > >
> > > As of v12, a guest can no longer force the KVM clock out of masterclo=
ck
> > > mode at all. Even the old SYSTEM_TIME MSR (and that SUSE kernel from =
2006)
> > > is satisfied by updating the master clock when the MSR is rewritten.
> > >
> > > Tree: https://git.infradead.org/users/dwmw2/linux.git/shortlog/refs/h=
eads/kvmclock13
> > >
> > > v13 follows one more on-list sashiko round, a second 0day report=E2=
=81=B4, and
> > > eleven rounds of review-and-fixup with sashiko locally. Two
> > > pre-existing bugs the review flushed out are split out as standalone
> > > fixes with Fixes: tags (new patches 7 and 9), so the series is now 26
> > > patches. In detail:
> >
> > I would say Reviewed-by, but honestly the amount of asinine comments in
> > the code is preventing me from doing that.
> >
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.
>
> As for '---', we don't use trigraphs in C any more, and I don't see why
> we should use '---' or '(C)' either when we have perfectly serviceable
> '=C2=A9' and '=E2=80=94' right there easily accessible on the keyboard =
=E2=98=BA.
>
> But sure, I'll do another pass. You'll pry my emdashes out of my cold
> dead (meat) fingers though.
>
> > This is what I have:
>
> I pointed it at years of my commit comments and mailing list messages,
> and a handful of other documents I've written, and told it to build a
> 'dwmw2-voice' skill. It kind of helps, and I'll see if your additions
> make it do a better job. But again, I don't really think it wrote most
> of these. I've been writing like AI since before AI existed :)
