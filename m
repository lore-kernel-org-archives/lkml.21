Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218059;
	b=P/bWUps9xsgBXXk8tm0zqyYQY096TJA4R5M31c/2OpuPIRcL+L5OYg8NEiL0ZBsAOGjz
	 jpqLJXFJYLy2EY8n9LII2xVQDETZsBY1jMmPvB3bnl8Be3supVbc3+CmDx4mcW35+T9C3
	 1/YKi7D/ZSr17nqGQFz1XdYeAjT8dDm2J+v6VtFqdewfe1dsUk0zon3J4dKuEu7+lXzc1
	 S6j5EWgsXaVKzTG4l1rnEQAUZ4nEXwIqIfnyninri1Tmb5z2osjozrRKMPWkAxEOjA6pi
	 7EX7shQkIGRcaURRUxZNXjwzkfTuxBU6RMCJYZnDWs+otdhcYjBViMjelqYlxE2F09A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
	b=efutTl7fOXL3tZvJKsmnGQKhuTcLqrEMOLHy7O5sW9uwqgseQuIVZvxfRQIgVoClTMRl
	 U/8txx4G2nAzovth0r5nlsm+XAoAbGpk4OJuddDLNdld4LuHUk+AImQVatnsyGnfJR0Om
	 Q2GX0a99TGBhU5QfXS5Gcl72f36XpBVJBzE9eaSEw3d6dE06zVS7AdqFwOkWmTi6UF/qc
	 Tb9K/KMmv/foFP1J2zFeE8HdJ+I9+kgoOoVIRtpUthNL3SWW/NzyXkVTffrMeQDEJW11+
	 FzelTRKe32pLPqa8QtfbZEZlvDxdvpyMuSLTL3yto/QFodPkqJb9F3nIKABHw0nseKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=S9PNhCok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62830606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62830606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=S9PNhCok
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1164082a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:14:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218059; cv=none;
        d=google.com; s=arc-20260327;
        b=fcTWyDcokzH1uZr6BNa+IWfzEnX6e+7o35Yv7E8SGw7hEuT1EnLkWDphNIDWiBIII6
         suSBgqjIzsdvnTVhbzjXjJB4g7vYv/tcaLe0p+jsmDcK/iEVAHFYEGDzowBkHctxB/QF
         89AFUNCY24CyftKeBoeLT+UI2NJtzL5FZOZlid59tvOOC0OGnFsci7ibxzftP4QvrRyW
         EH78mzz/6VP9lEPcclAo5+X8wayxpLr7G+c6eS0uX78vdeguErP205K/r6UUOBlETYK+
         ybI+8HNRYRWqmkL/B8sPUnZSa+FxM5qO7ei9qZp21j9UbiLItCg97/xbpQn/MWNUrJ5w
         HEPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        fh=67C3zdzEij3DxlPOMGq5+nAqqeFXJjRjDp0F53RelPE=;
        b=rh+RH1ORkuuWyNB4g9eiLl05+KvsXCOlSuVu91HP2NBYbNawUJVoDD4RM1AfmJWYg/
         2XtcP3nKEnUUMAIKmUUEo9p6VCnY5yK9Bxi+EU2QSr0Ev3n1Gayk5kWTmFdwibdZvq3H
         2fqVpFaJCM0qcZBdj5jYIaqkoN33lpqsmDUVf+HW8kaxD74DmiWo5fxrRypvcv7b7oRD
         Hx1RczLRhO7oTC3k0O1MFMLwkwoK5vp0n6tho6V0Z3DninCIIODuLqiK3Y4hlB2YWrxa
         U3Gl2ZNfnoQRV8AphpbJslM/kH3vj+X0fYhMzN0KLHfmtzw2tibTLy2CZwi7YsXwNWLy
         bpng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797218059; x=1797822859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        b=S9PNhCokfnhj6vXk6VYFOQ66uE5Z3lLkI4QhZ+tXdn/fYsCpTIMe37Z384f9b47iJr
         ieyL6MxBSW7hgowuYmqS4CuEY1heBZzMRw5oIFenkZCI/jmuHXp6pZHUR+RMt9n7+3Dr
         rtlz4hRtcJronSyYG/meJKaWYavwv2aI4mXr2NhWl8vAUICehkKXRGXixInGrin9c/nG
         zX41/cM1CQ3hWZh4r4DgmqvJ9QJw1N/y3Rg7WJhrTlltbb2uHpa1H6QAWcKekHNS4Pee
         JTkd3TMMiuLZ/1bnVwm+k54UoZp4q3+hAjCx9J8bdXwir1WhbCGafmJ4fXTqnulLg2ji
         8jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218059; x=1797822859;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        b=FLE0gkhvXl8Tlmjm+CDab/qfAi/fP0aGHkMebbxNJ2iTyfUp6MRGMDhc3kOVhfAapL
         MvjcdGPIx1kqVRe/UESqVcfbdS9+1dQPney5t2lDYLu2+vE3FD1CSO3xl5cKgduaGzlY
         Gb7Q+D0MXV6twVnEumMymytVO/7j88ft8izgW4kMs19np6xxYTiZlp1R41twmG+AlJBa
         RRKnYyLxE2NiHc1q7W8qKYvzO5nC1g+P7xlex3cVzKoCw/K/f3aKLqxwHKOjvIvn+zWf
         aMkDmzqfRhwGUHil35ySPMuAP3Q7sMjKRfZ5qcvFkNyya3TS3wUV03y2jA+RgwqaNc70
         ofKg==
X-Forwarded-Encrypted: i=1; AL+hErG8w1j1DRxujJmfqGEbXMkCzp+ZF8W0tVRPFfaHSbjlSeAfueqYV4gdGgery2g74C0TTKpPVgtphAJVpCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4Y2m6vcfB74dQMYe0OE0HxAd940wRXOB2U/CCf07IeWoeP9By
	ItoLZvSAxRaz8r3eCqqlt2zY+C8NU+XOJ+SaPtoS9FsBA0hsYX7tqOVKJ4gzOFHGgiOW2njy0oA
	czrXmGhnxOH4tQr3Szwhr6Ew9mOH7c4Bb8PGUEIRBTkEhqSVrpgRDJ+Fk
X-Gm-Gg: AZFdTZc3KoouCzjISa8gok5mJfWIxmG0uvOiqphSWih6BQaPDi5zXriVgVV0oEh+PRH
	LIpirrbtOcn6u/M1kOqbWaT9NFnn+tENZctASjgWbwildK32YxnNBM0mtSCxvnFzD4O+CcjtZJF
	w0Du6gsF8zR0OkXa0gt/rTnb2irENA8zG0NdQT5CcOMLgegCYgsMz06nzSwduPp1bb3anMf3Hco
	M+qcBzf7vBIlIorgyNdGqlSsxHT0eT+awffNuX4qF/L/aZ78xzi6jZ+FB0mYuE7OSwpn3Apl5wT
	cRpUO8vT4ndYBtAS8mkgt4hFqQ4RiWuYIG7EV/o7xb/NdQRFwybQ3ZnDPvKik2D+x+gGmGWsTKc
	mEKGopasRsyVt7/BHPAozovmVsDqnhuNa6ACfvnBBxUo4raZdLewtOYJP9qM/fOdFCiRd6kZI0K
	Qe650RVE9yQ7CtrTTNrMjIOwkk8IdF
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr3435601a91.58.1797218058683; Sun, 13 Dec 2026
 19:14:18 -0800 (PST)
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
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com> <axwoL9x/q2WJSkvN@hallyn.com>
In-Reply-To: <axwoL9x/q2WJSkvN@hallyn.com>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 13 Dec 2026 22:14:05 -0500
X-Gm-Features: Aa3M54rUax5GgyRil617B-7fzA9zaNXjMBE4yAhFf7WnrkFumgowA9xi0hfX-4Q
Message-ID: <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hallyn.com>=
 wrote:
> On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.co=
m> wrote:
> > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic=
@digikod.net> wrote:
> > > >
> > > > AppArmor, Smack and SELinux check the capabilities that guard their=
 own
> > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > > > Smack's ptrace rule) with cap_capable(), usually followed by their =
own
> > > > internal check.  They use cap_capable() instead of capable() on pur=
pose:
> > > > other stacked LSMs should not have to authorize these capabilities,
> > > > which may mean something else for their security model.  This also =
hides
> > > > these capability uses from LSMs that restrict capability use in gen=
eral:
> > > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a proc=
ess
> > > > from managing AppArmor policy.
> > > >
> > > > Add security_capable_lsm() for these checks, and a capable_lsm hook=
 that
> > > > it calls after cap_capable().  Only LSMs that implement this new ho=
ok
> > > > see these checks, so LSMs that only implement the capable hook are =
still
> > > > not asked about another LSM's policy, and the calling LSM's own cap=
able
> > > > hook is not called.  The hook gets the LSM_ID_* of the LSM whose po=
licy
> > > > the capability guards, so that BPF LSM programs can tell these chec=
ks
> > > > apart, and so that an LSM calling the helper can recognize its own
> > > > checks.  Landlock implements this hook in the next commit.
> > > >
> > > > The new hook changes nothing for current users of the capable hook,=
 and
> > > > only adds a new BPF LSM attach point.  Calling every capable hook e=
xcept
> > > > the caller's would not keep this property: BPF LSM programs attache=
d to
> > > > the capable hook would start seeing, and could deny, these checks a=
fter
> > > > a kernel update, and the other MAC LSMs would be asked about anothe=
r
> > > > LSM's policy again.  A new CAP_OPT_* flag for these checks would ha=
ve
> > > > the same effect on BPF LSM programs, and would require every MAC LS=
M to
> > > > explicitly ignore the flagged checks.
> > > >
> > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > ---
> > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > >  include/linux/security.h      |  9 +++++++
> > > >  security/security.c           | 47 +++++++++++++++++++++++++++++++=
++++
> > > >  3 files changed, 58 insertions(+)
> > >
> > > My apologies, you had a couple of patchsets in flight with similar
> > > names and when I was clearing out my review queue I mistakenly though=
t
> > > this was superseeded by the patchset below (based solely on the name)=
.
> > > I'll try to get to this today, this weekend, or early next week.
> > >
> > > https://lore.kernel.org/linux-security-module/20261118145217.2551053-=
1-mic@digikod.net
> >
> > I'm quickly skimming the code and descriptions and I thought I would
> > put this out for a quick sanity check: this patchset allows any LSM
> > that registers a security_capable_lsm() to enforce policy on other
> > LSMs when those LSMs call security_capable_lsm()?  Is that correct?
>
> Yes.
>
> I was wondering whether there would be objections on those grounds.  But
> it's what landmark needs (well, wants).

Yeah, to be honest I'm kinda surprised this was even proposed, but I
guess it doesn't hurt to toss an idea out to see if there is any
interest.  However, in this particular case I'm not convinced the new
security_capable_lsm() hook has much value as it is currently
implemented (patch 1/6), and I don't want to change the CAP_MAC_ADMIN
behavior in SELinux at this moment (patch 5/6).

Looking at patch 1/6 and patch 2/6, we see that security_capable_lsm()
is being introduced as a way of enforcing a capability check on a
specific LSM.  Unfortunately, the only LSM to register a callback in
this patchset is Landlock, and it ignores the LSM parameter, removing
the only thing that makes this hook unique, effectively turning this
into another security_capable() hook.  This is not a very convincing
argument for the new hook.

Even if Landlock incorporated the specified LSM into the capability
check, I'm not convinced this is a good idea, or even in keeping with
the basic concept of capabilities.  If Landlock wants to enfoce
capability restrictions on other LSMs, LSMs that have explicitly
avoided this in the past, I think Landlock first needs to convince
those other LSMs to use security_capable().

--=20
paul-moore.com
