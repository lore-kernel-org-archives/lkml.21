Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065201;
	b=TwVnQofBOUgG9oaAVqEYzzLnQajS8ZxwwuaOxBRa64feAbTL+qHPbdLnUU5jBg1KyT3C
	 DcEXN/lSJxARshV0i6e5Cltcg6zl8Fpdz0ieQwAv7L5yrVv/Qq36q+5IaWs/ijaDuY/Je
	 jSbXLqjX0h4THrfvL7SqxVPeotXX9LOG8lyoBiDhJ7imd8ZDO2dSy4rTuqvYKDWXq99ex
	 q1oFUhYe6GXJZk0XBe3URU/sqVB0XPvRRMu6NXVRgx+H6fhD/LfZFwHlKFMYMBw+UV/Gq
	 hRzyqpJbp2uTdHRiFQhjcsvvMhfqX89PCL4r+BM7eQTffdSCa33jSz01gadj4GodlDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
	b=LvMr7kfv3x2rmJkeQRNfsXJ0J5SsKikjijn515pvFP99ApfdGd4zciTkyERWwiTCZSxe
	 PyPfGIx4jAB/U0jy7HZqs2+PvO//fdsdIYAaEIyv9q3rsoKFA7Et6Tx9sH1zqRpghzcHK
	 Y/3tB91EfOxsozlxlrMf6CGjsNXZoZ2z/KHdeChFaGUb5p/B38XcQQI9C+31ByIvE77Q7
	 Bq0w6aHgeVC23ahwmcNEg8z8ZpaznKKIp/89EWoq4+Q2+Yf7LiXlzf8nxfLJWGlY0kR82
	 rsbObSXTBXwOlAnsODZNi81Br/L1pVf9FZqXL1RZwuWZKbcpJ6VIiVzqi1DCzrl2Npw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CE2606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CE2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso9391220e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065200; cv=none;
        d=google.com; s=arc-20260327;
        b=Su6SjFamVZ8z6dZCUPKj1U2LW5cIN+zCyJPAmQoOl/fdPcaNLHeB3b3iXFvQ53Oo5s
         D+ryR5Xik+LiE5BZc1H6/SAzOuMyY6HCvCFFlJC4zrRf3CE22H6XXvcAPknEO3/lDgVE
         B8hzKFzpQbkDverG49LQnm7/KYpSCZ8kId5ga626e2xxSNMz6ADab/t4RjWwJTlRgT94
         K9HjpUEi0C1l/BlPfYJ98gKmouVxJhMFj4dBVad/tIdHrY/dfOLJlWv1ZU68lvELbKye
         oBrMBaKgmeo7Ja30nj9IWzrCRU6ukTJBzn6qMSMxTdbs+xs8olhl4dXhtvOXpxgoV6HB
         MB4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        fh=0l6HHI3TIn69+40lX0xsQV+M5yvAo6FkCXa//YBi6p0=;
        b=qpDRvqVDpcO+0VJy6cpzmeGj/6eeIuK2Pdr2jcBXCrMaCWG89Mqo6xQ9STA3WDQ31I
         KDep0FPT5oFQNNYk2PMcfrLy+VmvPvgHQU+Kz7VqDqHhbB0nQpcblMPvqvevu35LeCCF
         ydnwUaPUKw6VUltCmchV6+LeGUroW1jOK9WQFfW4aLBFrJPp98JbIMPyuZT4sZoU46Ap
         CcGgUAoxfr79/lGyxGe0QFED4TwhT1f/kb5xthVp/gxTVcZZ7iCsqkqknDomDhBW++/j
         nPU7HoaBWKQMDe8KRDL2wO2ILWFMj+gsL0RuqQx3cAY7cxpikOHzFsl8GXGTk1a4dHnk
         MdqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796065200; x=1796670000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=Bje+soTQMePnj9u2UBgEDCOMV8On8oeM/tsP4OqG8CL6Iue1K/eM9AkbXspN+lQJZ3
         QW9nAxsO57Pk/Pndj985fkyg6u9YusEvfAfIIYe6YmJE7YAfBONQF4RMfvob98E4sGEt
         thRGmIRQhVqNpQFpUk76Rh+nqiYB/0jNlTyZGPcmSW/bg7isMsRqBmNhnl4S8v5LFeDG
         7eiCf1irzm1L7P103YrZdiWQeFzShoX9sFnfhrL4J0JMu0SzjcUAKuVsUZAoYNVlUKin
         QX3eHwsBn3kA9N1KD2Mx2qfbAobl1dsefmiMUhyqrIxm8J0YTZmg78AGE6BnhEA03Grq
         N/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065200; x=1796670000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=rHn1HiPkmUrHcafbFeNXReGJXAEVRWG2gyS/s8AFChqU1/tgD93yOIkG/hXOZiYYZY
         kPMohS6410kKBX/O33FypKcC8nCJ5QUHnQ9eZ48edef67qWk1POvZb7lo5sUSX5QC0r5
         0xwQHOriwiWtPnV41IBo5QcyY91xDH4SXIemn2RZFMJ9snHO6rDBdSqcjyB5J58O+nCz
         efUujKOI4MyCHJcrKRd9PyCcub/qHle8TvAaQyhtka1AgwCKDLSGngfrczoLlb6JOQzO
         EwSfmW7LW9jg+ZXjRIBhoGl1OJvxAeRTa+BNMfpoemfH6x2/tiHQRSPLayatPMu/nX4G
         9xSw==
X-Forwarded-Encrypted: i=1; AL+hErFt0VDHmHjSf3ftZNz3agCtd0fw021/n6r8zzIE99uSsv9EysSMowNam6jWbqqiMwvhg8Nx1CTXRSz7ks0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A/wIDU11R0F1C3giaZckY4tNObYFxNXHI2h4pd7peYtslbv7c
	USD4IIS79+euJB7DHmwT2fQVPeZN25LvKhjRWdy5m7mqLHsAwhItb2sb3UUsIFo2GLatyj5R/7L
	tG2Td7MxO0nxoq80Mqa9qBoF11wjjKfPY8GRpYjU5
X-Gm-Gg: AZFdTZed76/RY00XozuTXZ3xKW3nAoQu4q3EvxHdjp5BZFW+9rGPsxphZTAhqwrMfmp
	Ibs9MVnWfzM5gUUbrp7ysi1SN3IHCwpELflzuNkiPBhelrJw2EUK0lJ1c64mrSJi8Nx8tlGzndb
	0a4s7Z6RL2QRh7YI8phsNVh4sBIjbuIUljc3WRPUJyGsNLa1nDOTxbCkR9S1E8AZztRS3P5TW97
	qRIgzzLD1nVssZfQxGFWaLQjMi1pYJ43QZdrrmFycQaro3hP/+7bf2Kcrn3Wh/BMN7QG6nHuxua
	fIqkFW64CDFGjjhydDrDzIgdPXZ+EKt4Sb6MLiLn4Ly/5/15r+pBrH5DpMD1g0ah1XqREpyHkPE
	o9ehxDBrAkLP2PT5C4pcT2Pwo30IcEEORGr2M
X-Received: by 2002:a05:6512:3f0c:b0:5bf:b22d:bf30 with SMTP id
 2adb3069b0e04-5c1bc8466b1mr12059552e87.11.1796065199611; Mon, 30 Nov 2026
 10:59:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
In-Reply-To: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 10:59:47 -0800
X-Gm-Features: Aa3M54r7TqyfX9Nbj1U-RY5BLpaEuHTu_WeFEQqMym5W_iCa_Jm4TZTy_nuPGHs
Message-ID: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[replying twice because this is two different logical threads]

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> > Define a whole new set of privilege bits.  As a
> > poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> > privileges - it's a crappy name but at least it's pronounceable).
> > EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> > CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> > EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> > tmpfs or overlayfs.
> > available, and that my epriv proposal captures much of this but the
> > cap_userns proposal may be too coarse-grained.
>
> I'm rather skeptical about this. It means yet another set of completely
> new bits that will have to be checked all over the tree. Some poor idiot
> (aka me) then has to keep "may use netlink at all" or "may clone a mount
> tree" meaning the same thing while the code behind it gets completely
> rewritten. So especially for the VFS part I'm very very skeptical. I
> would absolutely consider splitting various mount operations off from
> CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
> idea of what they would need to be initially. But new "attack bits"
> don't really do it for me.
>
> I don't think that plumbing a bunch of separate bits on top is going a
> good direction. I remain confused why we would go down that route
> instead of just breaking CAP_* bits into finer pieces and massaging the
> codepaths accordingly.
>

So I think there are two ways that my epriv thing is different from
cap_userns.  On reflection, I think they're actually sort of
orthogonal:

1. My proposal is completely decoupled from userns (aside from the
fact that I suggested a bit that affects userns creation).
Specifically, my bits don't have the complexity of being tied to a
userns and don't have namespace-related evolution rules.  Instead they
are simply a task-based upper bound to the privileges that may be
exercised over *any* namespace.

I like #1 - I think it makes the API simpler and it makes it easier to
reason about them.  The cap_userns proposal could be switched to work
like this, too -- there would be a cap_maximum or something, and
ns_capable would return false *regardless of namespace relationships*
if the requested permission is outside cap_maximum.  (I'm not wedded
to that name.)

2. I'm making finer grained capabilities than we currently have, and
they differ in a couple ways.  First, most of them split existing
capabilities into smaller pieces.  Second, I think it's valid in my
scheme to take an operation that currently does not require a bit,
make it start requiring a bit, and default that bit to on.  I think it
would be confusing if we added a new capability that was default-on
(included in cap_ambient, etc).  Third, I'm actually doing this with
EPRIV_TUNTAP and EPRIV_UNSHARE_USERNS.

If you have a way to deal with #2 that is tidier or more maintainable
than my proposal, I'd love to hear it -- I'm not actually thrilled by
the idea of adding a whole new kind of permission bit.  But I haven't
thought of a better solution yet.

I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
new bit using the existing capability system is straightforward.  I
suppose we could say that CAP_SYS_ADMIN also grants it, but then we
have sort of the same issue as with NNP: there is lots of existing
code, including things that will live in containers, that wants
CAP_SYS_ADMIN and won't know how to handle having only a subset of
that subset does not involve having the literal CAP_SYS_ADMIN bit set.
(Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
confused.  I even have a script that does that for reasons that I
consider to be utterly ludicrous.)
