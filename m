Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004493;
	b=PR9gMc6YsHH6VcYgmCn8PUfLRBjDxH2/c1i3NMAcxJd9MwLdFZ3eNvMKn7sOz5w3T20O
	 WZ4zs0hbn+FZfSctigXOjClU0QoDwwbt4ELbTqVEas+niTs+bS6OktSXAZQDQdHDKXUvr
	 1TJgJw9mR2LkD0KBt2gH4oOFPyR0HxVJ/DDGHJgSIfpjtubJg+wdRkJVb/Ivp7ZoBHLW8
	 Ad/GYsohZ1h+EaKKiY5mzvN9YODhpAMmL5E+VbrYH95+iSbk6JAEmR8x9yX8y11wcDDRK
	 OF0i0Qld4YLNDLOD3B0JKpH1h2ErUK1NyjlEUv64Qfqo66yvlifMlRCyHEbopy0N8jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
	b=ojDcwdvsCX4dgIqimVL11AgFUza14MlI9DEEXJFFOJwPYzZPUjOE0znUkgqPy/c3lGOP
	 VfNpw+MG4HytPwgezdxBx1JCWjaj4T3cb4oKpIMUQdh2bm9j6QxgHNTs5iEyNYbGeKm/1
	 LF5Y8c0zP1Hhal1xjZhkiuEws7ylYFoYLdZGmycDYZ7EvRXzta4mdVsYpPeUZuEo2enqU
	 tdgjcQKVxV83BK/XRs0/AmKyhOq03wF7c1jSVBqmkAu7WUIOC3bwy2ajiQjRj3s9SUmeJ
	 IDpjIZ3spNhfhJLYX8MBscey+dQ5oQaDIB70/0xXXmfmIH4AAOFSDYhsvuJde2syN/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28DC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f07a960666so9964285ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004492; cv=none;
        d=google.com; s=arc-20260327;
        b=PI5wpf3Oppb+cYMdnTLB2658k7j3MnfQruft3ssP2fzcypaSJYdNfLVvcWphuH8QUw
         t8h9KiaBYjc8uvxAGiykob0iCSI11Yvz+vtZabBTHEpQiI1szxFYSJQnSW3cZRivvM8a
         Kywyfv9Hr/WTKyE2UmxQdUdenqv6+sK5cKr6T2jh7vbi7NaMMlBciR5HVqf/VXFzCVlc
         0Ve8994h3E5LPITpz6ADTOEi8GVfDg5mZ0moT/cxE6WKA5QqZr1ePAHEyaNm4BRjENNC
         r8tqQC+pn06cMq/9NuVWjEuxm9Stq+eWA5ZMajMqz/94ZvtrKI/3z+vMggyJ/Wbt+rWq
         02Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        fh=Pb1aSDy/h367CQLutcO08PeMRU2nVzMu8NzmxUxSKcM=;
        b=NqpnM+frJc037oZGcGmjwnRoKvsD5DLqELkUQtnmdoocnRlDMH7OwLA7HGCLRv6Bw7
         6Z5K53pXpr9Vn3efzru6Cwd8ZNpOdwa5vNQxAKLKirujhHN3ZDUZ5KpRJoprArpOz7Ou
         icAxkw0FidBoSjmetixXbrIgWBahjhoeQxXJB15A36h06R3TsMMl/wupgcSSf3+dtcI/
         Tf8W2L8p/MrH9rbI0RIz/EhicCCZyGNeTURkaoIZnKZSydiTzEUX8HR9QzDUSILlEPbP
         IVbQbdo3x7szHqBB2W3TaLKqyz9eHshJhPOUZIUVQFtlIe0wa/2PvzVukbwZZScmT0YF
         wasw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004492; x=1797609292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=H5XszBH1pIaE6Xl56U4HUIcoGNvtPrb8nVQckIkKqkCXL2JSc7nX1maLgZI6MCAJ2k
         dhBnjNkCaolw72wn/O9tCfVFwPDFOD6VLaG1qeQUFFBXWxENsDjVpLsJCRRRr+Ulg7DY
         mbkZjvc2e2UR+UGxyfiADkfn+dJHfAsRvk0GaCI5b4xQRK7LTRJwNB4Lz8zh6UXAE1il
         h3tTveFrGSHET5dDLq53X4sKaJtxl9hoJ2kUc66R9xU0mWA0NQypw3hP07Z1ovB+evor
         UkLjQ9HU1KC0+FKzW6jswElQbiOhPHK4jyjB82ScVA5Drh/5vCmwHHKTGrTRSwX24pxh
         aU1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004492; x=1797609292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=de/QUl9lvERsWmsnyOZUrHo4sfrXwAT+ORNsL4yaQMrqGS4ecWHxMw6Ubr061ZHzrX
         4GUCnSBqiGc0DKCf6etrmzqiH+w38aiPqX0M8cLc4gXVcrW6nvkP6Z1rXMDxLAabz0Tu
         aHy8yqE0ShUCS4XnDPN8/6w9kZ6uMA6eNMTB3b+S3x7FE/c4e4vGMkC6yY+JKu2nBK9X
         d8NjXutXFIjDDGksFc+unQNtuMRZBE2TPMMX0lM+nsMFFTYd4K6tWt6NaLLG6UAGMGvD
         DyboiGRLAdZu7drqkYl/vPrmGJ5wrXU93naKZSaxv3XCftTfzX5u3UAkPGzww5yMdQ9u
         DYNA==
X-Forwarded-Encrypted: i=1; AL+hErFmzVmScY9unWMgRHWysYxC9dLaac2EqpBqR3vgwVGcHw6UjHmiq/0R9qwoy+FzaRR+NTJ4hPl/SHwE8zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvkHE/8BX3zBbj/mi6QAtzCjwy/VonWtCPzchYg3OS39YSumFZ
	o0kzAhFGsP7CWKCnNYvuGYqdrBJ4NHYAMV7BDS+8YmwYvnjwfjaxYQ4pzPBQKwzFITwrnknxbeh
	M91GYBXtahxEK1kbLv9o1/LFisAIlXmyvp4D4viel
X-Gm-Gg: AZFdTZeNjbE3CjmUnTfx06YYVJC34j2JQMLsHE51J8sei8Bd3UszFoSWhZL8wQzq3R1
	6VRG+yr4qxYL9C2NgiAkj2JTXx+9wOzFtRd8rg60iueHBH7EVTIrpkyMiF5osKI04jC02LsDlxn
	aTWsnJfVVGgAvG3FXli0jhRlwqFLobtozFHfaximsHV5SxAwPGe2jo75O91GVCfDH2XcT4M7i/+
	1HYqNk1oD8zPNdzkmCHaqoxZnPpJU4nu1x9No5ngqr1WbEDtWuwdnLaF8DQ1NG9/IUtXPUGgLYN
	+kwYEfbKpE800CkTXBfctxevV1CBpmhHgGdvd8DqV0+9fESb4DuwRnajN+VWmWkKXGTvLgtvZer
	E+xsfPTmIZtdBWqPP6mt0IhQU1T4s+yVrzsvFwAsDseDO9T+L/6o1hA==
X-Received: by 2002:a17:903:b50:b0:2cc:6018:f030 with SMTP id
 d9443c01a7336-2f47b7e70fdmr32007015ad.14.1797004492208; Fri, 11 Dec 2026
 07:54:52 -0800 (PST)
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
In-Reply-To: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:54:39 -0500
X-Gm-Features: Aa3M54rB_kE_K3_y6EvehvWy0w_IstiAc4Myjs2YnGeI-XM7763lmFwU6JNddMA
Message-ID: <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Serge Hallyn <serge@hallyn.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, bpf@vger.kernel.org, 
	kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.com> w=
rote:
> On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@dig=
ikod.net> wrote:
> >
> > AppArmor, Smack and SELinux check the capabilities that guard their own
> > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > Smack's ptrace rule) with cap_capable(), usually followed by their own
> > internal check.  They use cap_capable() instead of capable() on purpose=
:
> > other stacked LSMs should not have to authorize these capabilities,
> > which may mean something else for their security model.  This also hide=
s
> > these capability uses from LSMs that restrict capability use in general=
:
> > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> > from managing AppArmor policy.
> >
> > Add security_capable_lsm() for these checks, and a capable_lsm hook tha=
t
> > it calls after cap_capable().  Only LSMs that implement this new hook
> > see these checks, so LSMs that only implement the capable hook are stil=
l
> > not asked about another LSM's policy, and the calling LSM's own capable
> > hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> > the capability guards, so that BPF LSM programs can tell these checks
> > apart, and so that an LSM calling the helper can recognize its own
> > checks.  Landlock implements this hook in the next commit.
> >
> > The new hook changes nothing for current users of the capable hook, and
> > only adds a new BPF LSM attach point.  Calling every capable hook excep=
t
> > the caller's would not keep this property: BPF LSM programs attached to
> > the capable hook would start seeing, and could deny, these checks after
> > a kernel update, and the other MAC LSMs would be asked about another
> > LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> > the same effect on BPF LSM programs, and would require every MAC LSM to
> > explicitly ignore the flagged checks.
> >
> > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > Cc: John Johansen <john.johansen@canonical.com>
> > Cc: KP Singh <kpsingh@kernel.org>
> > Cc: Matt Bobrowski <matt@bobrowski.net>
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: Serge Hallyn <serge@hallyn.com>
> > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > ---
> >  include/linux/lsm_hook_defs.h |  2 ++
> >  include/linux/security.h      |  9 +++++++
> >  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
> >  3 files changed, 58 insertions(+)
>
> My apologies, you had a couple of patchsets in flight with similar
> names and when I was clearing out my review queue I mistakenly thought
> this was superseeded by the patchset below (based solely on the name).
> I'll try to get to this today, this weekend, or early next week.
>
> https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mi=
c@digikod.net

I'm quickly skimming the code and descriptions and I thought I would
put this out for a quick sanity check: this patchset allows any LSM
that registers a security_capable_lsm() to enforce policy on other
LSMs when those LSMs call security_capable_lsm()?  Is that correct?

--=20
paul-moore.com
