Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921676;
	b=tgCXIhwvWF8Tc6lx7SuRbSzsVH6vNAQv0wtbQ2DQJpN9RPwSCSAoidS3H1/fGqrsela/
	 U35JleQfoMEaWFdtjBkZXTYpMLc/bjNzCrMAmkzpXqEyWe/X5Hhd88ecfpr1KQa3QZAvp
	 xOefYP7nwY0rM1+RzoqtUkI9Wj4hgbbavif4wrnpWEhZYmn6vGyknyx3JGTgRqv+aBQKD
	 vkLNuxV+biYkHyjOUNs7VusENMLirq6wEsAVCm1gLgxY5giU567Sqt3m5jOLc9PxSMvrn
	 YQGdj7x5UPv2zmbc7JFfxd5UX3rpQTppb8Btnry76ab50cz6IkENIwbLOUQn/kFNPJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
	b=D8XK78oKo6nuF635qfi6Nru0b5tmwVL2J6SxNKHyxBXBuCqmzEMPFGEmAniCN7Vu7YxA
	 wGQ/y5Tf0v7t77N1TT8jwpKn3qwIBRAHoG55cJl3nCW8PZW4Oz6SiS7GI32iDom6p7h54
	 bshEC7nXrCjf2scjOwIzEZIcgYfIVQqzmcZa/utYTBBrF5D43gjY/ezZAvxBMkYokz/yG
	 s3MNwMx0OEL5ebmJHQzyb0jnmvzq8nMkemDZX06FFwWHtYw+/3DSlGQ88yEHXcLNxjRxV
	 skjlcUH0MqZGjpM0c9emyKRbtinC6GbctbumcjvZI9KjpDUqwVkikGHl7sSPNibbmIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A3F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A3F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso1839349e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921674; cv=none;
        d=google.com; s=arc-20260327;
        b=VvYSY8PedkPgVFmAARIsFFRODoeLhPaVuNrLsvylOrE9exjDT+raA2uwfH8S6/bdT2
         QQLhyZNr/CC1M4wdeDeQq+9Bbi9dR5spMEATa8RIrfD6yG1TYOIr55jLAM3t2N2PwzUL
         e0zs5zqOjD5YonWa2MLiLbT8I11CFKSuBeo0Njx3hH6DTxmBWlWT1vQ4/t6B1tjqhxdZ
         XSa4btKZpg7ezovWOvzoRKj1mzNJroMraKSomSrXYD+c7T9kJ0ZwTDxstNem4QWanXji
         Ky9JbFATjSJBa75T5InAp9uw/b05OKsFHH7EiVMv3ovu762Gw1HPCjjK3ro4Hi6sIPAX
         9CYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        fh=7ev4aKLziKQEdF6ord88qM3Z0bB0SaPLJchM1yHi5C8=;
        b=MJJYLUqDpuCErSwGviiySuhyclaGeQtN+dm6STMEflQIwBak581UAUQMReXlbd1LF2
         xN8cH2Ws6iwgaXKGKo7E+HzNCdQubT+ZMgP6FlNhQNaK8NSi0kFDbL/ja0glqNTz61HE
         BR/RgZyxBS2swsYgzLsm5IS+G4yQsJoyAWnAdhqw1/sqhKSSBGHpTpfy+aq9ZP1aeRIr
         ri4TlfT95Rh1ByXGHZM3Qvw+1gM4Xex1wOuePhpGJCWNUpzchv7O+1R3ZsvfNHLsvq8B
         9npq9hy3tFmAVDfm6mLAF+09Yrtb7qV1roPoVJ7UwWPGJicUG1EsgaWFMbZdQZgiLHvs
         qheg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796921674; x=1797526474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=FmFRJt3sySgtozFs0Xke2BDo9f4VXv8R6B+eAbvbCqazxkX3h8Ss9rVntYizB3J0zt
         AF7iHzeQwegvMgv3juCDTxL/uzyyn2WybwigDzk8BojgfAwIsqPPuetA1INioE0xuILZ
         sieYojQ970QuMZd0kgvl7N8lVI2PErUbCLZBZQ3Wu1P3b3wzK7d48oTlAdmPE9noJyL7
         eWa1ldXvZp4GwkdtO7Jp61O33bM+BI7pvVIn1X/uC8f59WMCaab1im/nPIHhDRzxo6P9
         6qr3nQJOgwtMtq5MSi/eDoRZx9A5dCCvGMcolcW9rY1nicigTUj82A1Zpa5wLropCO0f
         5Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921674; x=1797526474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=afWxmpnAxoxnwqh4BCIAIFqeyC+y76FlKiCQB/WbOp0GbUlePPQdDa0lkV8EIY+Nua
         PSpDdYf+NhyXozCOSacm6XKxdUxSZMtnc/Z/eknLf3p3kEW0GaGH9GC8fQX++9fAY93E
         Pxip2a9wLkfwfJLYGNPlRakY5LFltNKuBEsZxRU9hvfoUaeh6RR/TdRaUTuQoak5Hkgp
         fdlXW0LWPb3+TEzFNZb+JV5UAUIwpkokJ3QqG/kd+eiHmeSWU2PpFoGalN4EeuglQlWA
         yzzmfmExre+mt+lCPmjHHGaT7fI06nBcO4v+UnHAV6NU55YXnYouB05ZRGStlXOgouZp
         QRVw==
X-Forwarded-Encrypted: i=1; AL+hErH+w5B2PGX5w7ELZiLRR7HanEuYeeMrzvp+eMzZhQoAICcIKw0wGgF5viaGqY+8uYEc7gK9gITvPJkFcr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUQt5CpLbe4StExxfla1F4UkBFZPgB3codirrD5P9mtSRkG4Ls
	g6g7cq3JTvFQW2cUnDoiwOvxKq3FGicv+nUMJYRWO2i9RQfWGrUTmRiGdyJv6fNXmz2lFZqETkf
	dqwtqlR/IspuQ1JDZ84lvaWXYoVT2k5ebSA6KIUWFYh7HR/CMZogRjg==
X-Gm-Gg: AZFdTZcv2wcAvi/C8yj3GrWgj6ZJLWtn0CymvBKuuu4Eci2SQvPFHSu/a2jKF+5fyUT
	ojo3XX0mPk5on52wnUYlmlx+2RWe6OgCmd4mluf22r1NpHm7PxKttEjX7XV+q4ONrgWTIJ1+Ncy
	QndGlEyBZM28FdSRJGBD2NQ05HufqJ9ux2OuGjhDmBnUppgboszzTtsA5rFWzN8MHDpcImZ9vYO
	yRfTyvfl4LPXyGVMAlm/OhEpZj55rLsLdYGe2XD3D50Xqfzwg9Q7tjW+QRn6Q1JvHRHeEqhBtr3
	eY3PGkIK5zZSN6gnpVW9S80NyVWthsO16eNnBUTDrLmYZuYVffZmM24aV5J2u/s+L14RX/fS8vX
	FO5fQ9ZEpeTaiwH0xNDBVLnXMd7NU9MlP4kcyq+dOySr4cYcFpbbzSAo=
X-Received: by 2002:a05:6512:39c1:b0:5c3:5382:e57d with SMTP id
 2adb3069b0e04-5c3b4baba56mr1861780e87.60.1796921674191; Thu, 10 Dec 2026
 08:54:34 -0800 (PST)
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
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner> <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
 <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
In-Reply-To: <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 08:54:22 -0800
X-Gm-Features: Aa3M54qtDjlj5hSih-09BfoYjzGEPlAsx74bAoIYhEFO6y9h8U-5arXBrcNEZUQ
Message-ID: <CALCETrV1q7_3cWhjcCVxXQYYn72NPytHrkxeL9-AnB92Ap=ayA@mail.gmail.com>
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Dec 10, 2026, at 6:19=E2=80=AFAM, Christian Brauner <brauner@kernel.or=
g> wrote:
>
> =EF=BB=BFOn Mon, Nov 30, 2026 at 10:59:47AM -0800, Andy Lutomirski wrote:
>> I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
>> new bit using the existing capability system is straightforward.  I
>> suppose we could say that CAP_SYS_ADMIN also grants it, but then we
>> have sort of the same issue as with NNP: there is lots of existing
>> code, including things that will live in containers, that wants
>> CAP_SYS_ADMIN and won't know how to handle having only a subset of
>> that subset does not involve having the literal CAP_SYS_ADMIN bit set.
>
> Hm, it is what we did for CAP_BPF, CAP_PERFMON and CAP_CHECKPOINT_RESTORE
> though. CAP_SYS_ADMIN keeps granting everything it grants today and the n=
ew
> capability grants only the subset.
>
> This means nothing that runs with CAP_SYS_ADMIN now changes. And code tha=
t
> insists the CAP_SYS_ADMIN bit only breaks if someone hands it the new
> capability instead of CAP_SYS_ADMIN. That's an opt-in by whoever sets up =
the
> container and it's on them to make sure their workload copes?

One issue is that some items in the list are things that currently
work without capabilities.  Very notably on my list is unshare itself.
But also ptrace and maybe clone_tree some day.  There is a whole lot
of software that assumes that all capabilities cleared is an
appropriate state for unprivileged software that should nonetheless be
able to access most of the subset of hopefully-harmless things that
Linux can do.

>
> And don't eprivs have the same problem, just worse? With eprivs a task
> has CAP_SYS_ADMIN and the operation still fails because some EPRIV_* bit
> is off. And since nothing looks at the capability sets yet can tell why.
> So with a split capability the task at least sees that it doesn't have
> CAP_SYS_ADMIN.
>
>> (Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
>> confused.  I even have a script that does that for reasons that I
>> consider to be utterly ludicrous.)
>
> --cap-add=3DCAP_SYS_ADMIN keeps doing exactly what it does today though?

I see it as a recursion issue. Today, I can do --cap-add=3DCAP_SYS_ADMIN
to do my one absurd Dockerfile line that needs it for nonsense
reasons.  But if the caller is running in a container whose host has
given it the split-off capabilities instead of full
--cap-add=3DCAP_SYS_ADMIN in whatever new bounding set we add, then the
code in that container can't use --cap-add=3DCAP_SYS_ADMIN, even if what
it's trying to do with it is something that would be allowed.

This is a little bit analogous to no_new_privs.  Right now a host can
run itself with no_new_privs if all its software knows how to work
correctly in that environment, but then no_new_privs leaks into all
containers, which is a problem and is what my other patchset is trying
to solve.  If we split CAP_SYS_ADMIN and fully disallow CAP_SYS_ADMIN
itself in containers, then those containers are forcibly operated in
an environment without the it they're familiar with set.

This isn't a fully fair analogy -- the host isn't trying to constrain
the container by using no_new_privs on itself, whereas the host really
is trying to constrain the container by removing, say, permission to
mount proc non-pidonly.  But with eprov the restriction only affects
container code that actually tries to do a non-pidonly mount but with
a capability split the restriction also affects container code that
uses pidonly but is unaware of the capability split.

--Andy

>
> --
