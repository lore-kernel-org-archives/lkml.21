Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797787407;
	b=hv9IFdUuvL7ZNVcPZKtylhNVPnQsMvrLQV5wmLfUkX+eZ9a0Mo9q6zUZrRyI2bkqr771
	 kdkdfpy1KbK6FO4V+KkdT3+mX0XXG9DyXOX9ZjA477v4F7fg7cfkjMBwRLIJMo9o8lIdY
	 piwmUh9lVzbc2ZkhbLA5yHiQXllmnvR5MsALe0PxlOqSpX/lD7+PMi3Gdi/4pfJzn01fY
	 40oocgYwQM/aurlMMyLSTW5dafqttt/qyLyvQNfRlceMHwegGIXE1KQZni8lo41W6vO4R
	 bgi5bIo4W58nT9KAHjTMsAa+3jGKIiWH1pV2W4Qn3MUXqO1THmLXGFZV0Yv/47J9lNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
	b=0qgI27TfCjGMNzILpLHB5zk7hrH27UH5f5G5evKaHnGaf0kXQMhD9YSTyq4DDq3uVovR
	 3VQc8HWsbsbwjBaDLqdYPOnebCyQYBDtJtlVWCAG3ukfP3RFfL+4ManiEOOa+D7pCTPyb
	 BMC42EAgoO0TyaGqfBLq2QqfT5NZs4Uu4S26qdDwRIqe70FjjGXvyWiZ2H5Stucq0wAIa
	 IRLyQ5dzbEn8BupRteNhWAa4SzsOSFLQMGw0MJ4jkIMhI+n3rUjkm9HeSlFHXX1vlrWWy
	 9EUdSgcx0R9SRTHMf8qAoMakVbzkkcEWFxZLsAgNEcKGxhDafGqHO6o8tIjAzzXJi5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OgA0ceUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B1A606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B1A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OgA0ceUv
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so562924a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:23:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797787406; cv=none;
        d=google.com; s=arc-20260327;
        b=DXhnUjZbmzKAV9cAl2UdyWqjhurEds/ExLB2yYoybfYZHt9Vcx9BWxAnj4sGWUKyMY
         Pv8tjk4/XZaVgwniNd/5Vmhvt9HTUApuYtDUvNfm3kEcsNUV6kenziLAr2Vpo5mLDA2A
         4VdKab6EWykJl0frO5qbpI4iN2n0eJZseN/Oa9fXG+Qr7il+a4aMItXLCGEMzjodjOsp
         eoUoGkKmZgZuHAs4zIAxSKlgpobLZXgBvuXMRpLsQxrYanNlEOxrP0esIoKPjef7uYS3
         nfTwLPaKXctbn/jsDP2a3foKP4H6aUz8i4pQ/vSJg7SP0Z+55PUEEPkv1DNy2uEv7jTy
         ERQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
        fh=XlBlJfZffJrQ01YdhAC6N5pmcioxemdnxVGxaUqZdVk=;
        b=FDVZbIf3AkxcESYaYs0d1G76U92fTsegC354e7Bq0eTr8sXLzaBrzi+CvZnPDVOuYI
         tYavPxqGhKgPYBlVBdijM3ncUD81/oHqZtXJl3NkxfewT4ndEdGdX7JqPrHJXKDxpTfR
         sCZSIC+NA2omrWJ+soLUpIN3eHavg2S4bjPAFQAeylzEsiSkIr8jNgByK+3Go0RDe1Ra
         llI9Q3V9W0bMx5ku0mCpq4+0zQquFrfgIWrbZ+hL9TgiyVLOB/7Lg9hjcvEAe8+Jf0ko
         UyWThNf6LrWflu04Jxw8DIzRDJS/iBBsh+uIk3FVTHET+IrvDtpCrC1qQu4kcQfjH2qE
         kWVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797787406; x=1798392206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
        b=OgA0ceUv0oSJir4qVZxpPC1vWPv7BDryNaY8LeIcauJk63RmWbJQPGGkwsSeHYQ7jg
         1ALgfp5yyFpAd8cyBY+SVSkKbGKdYvwVugrrdhiGcg3xSZQA6/ICUVRCOhVTq8nVpsu0
         w3L0KGUOQ7UEzqB5ch49LEaDgBfvDn9ue/H1H6aQ2BaZYP4lODvgqndyNOBSTcJZBHpm
         3DljAPMtDZSAQ//QiJKxBkkGHX1vniqLaYt203ZzMU0bvNm9uSu1cPT2SeoUGY8a7NG5
         f7t2NwEEGlg79zchNhNL6v86PFMKeUpbFxzf+BkIVvVChaGeNCMO9PZOcP4W/s82VTve
         lXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787406; x=1798392206;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GA0Jc7zFIyjeFdXFpZsN6omUNMtjf80MwuGuOHOrfvQ=;
        b=Ll+2zlX7YBx6PcJH82TZtZEogLc1VhEppuY6dABFQSBAerGTZssPRTZkebfV7aOY0Y
         JnF6stP+f5CjypcNpQHkTL31ZOUk48rKAr2bXB4p8HDxWmP3d2yGBMe1IsC3aW/C7jzu
         uRm3Vtb0uXfXg1c6SSP1Vo1+K0RVIpPAoj/MGjmUN9V3e/b+k4IhdPwqMg+u3LElDnR5
         4cxZvw0KdRlZLRZVt9aVaK0KaBtGy4CJqNbLSZelBIq3YfCDL7nZLZZyDz/9vpXlHKZh
         B4RCDg3mOSmOVpehs/aGu1aa0h8QlJiJMYIUVxFWyKXE5371tkwpprD1/Gpri61lV3Mt
         T7ig==
X-Forwarded-Encrypted: i=1; AL+hErF1s1djAMuwtUtbktM8X/C/oPp45MwEX6Fzw7etfqHSWm62RNkGYfoG61xzDKPiLmdiv/+zU1SkK1TGRYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPvVzlA+paTn0b5n0aajUEeue8TvGAgGOEOr4p4NXvpqzkzSRK
	QYXvwtnWxh3B9DSFXXb9oBpCdVrBl/tn/9+LwjdrMLswaG6MUzW+zbdTK00ybHdOwD6Y4Yunl4M
	uRnc6TIwZTchOwCL7zGF1b8t5QqBk6ZteuvENORg5
X-Gm-Gg: AZFdTZeJUrvzJJUp0rfWoSU2H2Hnhli3ittqsL+FeTeaQps0w8rDVV/YuSqAfvaskiv
	PY0GEICinShQj2mdLbQaWEl6JVQv6U55PqsRV/isPB571BCSCD/MUGLciuEY1cTiz59mwbYym3e
	VukxpI6XlDyblpAmv50MXu1AVsvuFrhr8oSd8oFv3Z0vl+P2VNAo7QYNy7nDhCwSdj46KwTH7yu
	hyZUqaRRFBhze/4AL9+xwDnPjcZ+8+gErBvBJyM9TD+0AkDWcijuhCI88EAwZvf190KlAClPfPS
	bykaDUI41NxcM9W+NbpaoflaLNJt3wyTSodyiWSvuUpn+6vkfDnCZ7Mf0Kk4UcsZ1daDMUhxh9/
	neuOxLFL4CT8CZzja823DDlWQQyWuI/Cw5eN3BEG4B4xIi9n7A6oUwQrYSE7GLq9y5llv98lqSs
	/rgmu7t6E0brw5xH0i/2KouX7cNrz2y4RieXT5QY/8eE3+c/RfaQ==
X-Received: by 2002:a17:90b:380a:b0:3b9:c457:2c98 with SMTP id
 98e67ed59e1d1-3b9c4573abdmr2717474a91.5.1797787405555; Sun, 20 Dec 2026
 09:23:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117101845.2523770-1-mic@digikod.net> <20261117101845.2523770-2-mic@digikod.net>
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
 <axwoL9x/q2WJSkvN@hallyn.com> <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
 <20261219.phepheiYa2ih@digikod.net>
In-Reply-To: <20261219.phepheiYa2ih@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 20 Dec 2026 12:23:14 -0500
X-Gm-Features: Aa3M54oiGFpFoHe1KWt_G32H6_F-mYls4dAzIn7SPa5COJHcZnAL7wtxKgeADF8
Message-ID: <CAHC9VhQz0q5i_hBAmsc7V4Pn92wnsaR7LBZfCgVAaUHyWad57A@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:34=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
> On Sun, Dec 13, 2026 at 10:14:05PM -0500, Paul Moore wrote:
> > On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hallyn.=
com> wrote:
> > > On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > > > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moor=
e.com> wrote:
> > > > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn =
<mic@digikod.net> wrote:
> > > > > >
> > > > > > AppArmor, Smack and SELinux check the capabilities that guard t=
heir own
> > > > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE=
 for
> > > > > > Smack's ptrace rule) with cap_capable(), usually followed by th=
eir own
> > > > > > internal check.  They use cap_capable() instead of capable() on=
 purpose:
> > > > > > other stacked LSMs should not have to authorize these capabilit=
ies,
> > > > > > which may mean something else for their security model.  This a=
lso hides
> > > > > > these capability uses from LSMs that restrict capability use in=
 general:
> > > > > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a =
process
> > > > > > from managing AppArmor policy.
> > > > > >
> > > > > > Add security_capable_lsm() for these checks, and a capable_lsm =
hook that
> > > > > > it calls after cap_capable().  Only LSMs that implement this ne=
w hook
> > > > > > see these checks, so LSMs that only implement the capable hook =
are still
> > > > > > not asked about another LSM's policy, and the calling LSM's own=
 capable
> > > > > > hook is not called.  The hook gets the LSM_ID_* of the LSM whos=
e policy
> > > > > > the capability guards, so that BPF LSM programs can tell these =
checks
> > > > > > apart, and so that an LSM calling the helper can recognize its =
own
> > > > > > checks.  Landlock implements this hook in the next commit.
> > > > > >
> > > > > > The new hook changes nothing for current users of the capable h=
ook, and
> > > > > > only adds a new BPF LSM attach point.  Calling every capable ho=
ok except
> > > > > > the caller's would not keep this property: BPF LSM programs att=
ached to
> > > > > > the capable hook would start seeing, and could deny, these chec=
ks after
> > > > > > a kernel update, and the other MAC LSMs would be asked about an=
other
> > > > > > LSM's policy again.  A new CAP_OPT_* flag for these checks woul=
d have
> > > > > > the same effect on BPF LSM programs, and would require every MA=
C LSM to
> > > > > > explicitly ignore the flagged checks.
> > > > > >
> > > > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > > > ---
> > > > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > > > >  include/linux/security.h      |  9 +++++++
> > > > > >  security/security.c           | 47 +++++++++++++++++++++++++++=
++++++++
> > > > > >  3 files changed, 58 insertions(+)
> > > > >
> > > > > My apologies, you had a couple of patchsets in flight with simila=
r
> > > > > names and when I was clearing out my review queue I mistakenly th=
ought
> > > > > this was superseeded by the patchset below (based solely on the n=
ame).
> > > > > I'll try to get to this today, this weekend, or early next week.
> > > > >
> > > > > https://lore.kernel.org/linux-security-module/20261118145217.2551=
053-1-mic@digikod.net
> > > >
> > > > I'm quickly skimming the code and descriptions and I thought I woul=
d
> > > > put this out for a quick sanity check: this patchset allows any LSM
> > > > that registers a security_capable_lsm() to enforce policy on other
> > > > LSMs when those LSMs call security_capable_lsm()?  Is that correct?
> > >
> > > Yes.
> > >
> > > I was wondering whether there would be objections on those grounds.  =
But
> > > it's what landmark needs (well, wants).
> >
> > Yeah, to be honest I'm kinda surprised this was even proposed, but I
> > guess it doesn't hurt to toss an idea out to see if there is any
> > interest.  However, in this particular case I'm not convinced the new
> > security_capable_lsm() hook has much value as it is currently
> > implemented (patch 1/6), and I don't want to change the CAP_MAC_ADMIN
> > behavior in SELinux at this moment (patch 5/6).
> >
> > Looking at patch 1/6 and patch 2/6, we see that security_capable_lsm()
> > is being introduced as a way of enforcing a capability check on a
> > specific LSM.  Unfortunately, the only LSM to register a callback in
> > this patchset is Landlock, and it ignores the LSM parameter, removing
> > the only thing that makes this hook unique, effectively turning this
> > into another security_capable() hook.  This is not a very convincing
> > argument for the new hook.
>
> The reason for the separate hook is to preserve what the existing
> capable hook sees. These call sites deliberately use cap_capable() so
> that existing capable consumers aren't asked to authorize capability
> checks that guard another LSM's policy. Changing the call sites to
> security_capable() would expose these checks to those consumers,
> including existing BPF LSM programs. The separate hook keeps the
> commoncap check and lets interested consumers opt in.
>
> Landlock applies the same restriction in both hooks, but the distinction
> is which consumers are called, not how Landlock decides. Landlock
> doesn't need the LSM ID, and I'd leave it out unless there's a concrete
> use for it.

There is no practical distinction in this patchset, and the argument
that this new hook is different from the existing security_capable()
hook simply because no other LSMs (currently) provide a callback
implementation is tenuous at best.

> > Even if Landlock incorporated the specified LSM into the capability
> > check, I'm not convinced this is a good idea, or even in keeping with
> > the basic concept of capabilities.  If Landlock wants to enfoce
> > capability restrictions on other LSMs, LSMs that have explicitly
> > avoided this in the past, I think Landlock first needs to convince
> > those other LSMs to use security_capable().
>
> Wherever the kernel checks a task's capability to authorize an
> operation, that check should be subject to LSM mediation. That includes
> checks made by SELinux. A direct call to cap_capable() checks the
> capability without invoking the LSM capability hooks, so other stacked
> LSMs cannot deny that capability use at this call site.
>
> In the SELinux case, Landlock would enforce the task's restriction on
> using CAP_MAC_ADMIN, not decide what a security context means or
> whether SELinux policy allows the operation. SELinux would still make
> its own policy decision. I'd keep SELinux in scope for the design
> discussion: the goal is to mediate the task's use of the capability
> without changing what existing capable consumers see or how SELinux
> makes its own policy decision.

As I mentioned in my last response, I see no reason to change the
existing SELinux behavior.

--=20
paul-moore.com
