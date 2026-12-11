Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004072;
	b=yCoeM/hiDJEVIeKzUeMR9IwNTpB7kDMsty/n2ZI3hD6GZEnjJnj5nHBNndij2eF/aVZ7
	 H94AXQAUYqL20QaoX8lUATPtmYWDnY+EZMxoKxRDS0nsqtDG23wUuj8XykdMyQikBCiSr
	 yHLziTBeZWwkkcF70skke9kQyhqOn1s8A8etcyP93J1GzZVC2HucGjRAu7t5pEWD0HYgs
	 33EA2RX8dOZibRsKbz/Ri4sFyE0i97pEp1qu9Ck0Cl15OiB2IEjE5LP7bHT5WNIlX+dA1
	 nC4yKPq1tjbrE0lWJ8VM4b67iMY4hNwYpZoPnLJ+yYLIxvftzr1bmA87HCgMM8CyBGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
	b=km8SKeq59WVPVbqqOtD6Q4SWJJUlH7kHsvTrxCzXIe0Wv7rlowCPm5v+mnBHUMW1arfi
	 yLroB39JaRqcRG1xNdklyyUBTHwAPpvJEvWD4VppVWG8/ikIxGjG8OHl4hyMhkxpoYJlX
	 qdWHzVzDUlIgkUdxH8Wsq296Wzfx6bPONmmIV8Ws4lzzASxpnot1AGQuCaMtfsQ91VVhF
	 gzepxBPOh/lcNNn9Ip2lnJ0b2KxaPF4JK3mmpQJUJn5ISWhVqWuQGlTSfe7MFQCs33rqa
	 StNPVybJHnWWgCh6SKsmaw/IrWO4b1K+kkGP/1gaNxvw9qRM4YdLVSrMFrcEeB6lO9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DC8606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DC8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d1aec63541so618213b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004070; cv=none;
        d=google.com; s=arc-20260327;
        b=AViJYVfHYcG3lkzkG06KSM2iAxLT0OWO47+wcMKZtMDYpsv/pXMi59Q6jL+jLQSYsy
         5HHk1R/U1L6yYho6QkVQ2buoVFqj6CNQ+J3S0WKBJmgOZBG7sZ6DfdsY/aMVr4vKZgUk
         3BXzruf4fzwk7ZGO1NuGbSu9YUFtp1mRpI3wAY+GTOb8Wc4qyTndxieVhx0EwzR34hAX
         uGgxG5r8hs1aWde/rOIk561M245nfpv0kWYWTfg+fQ+NvUkDoGytEWaxLbJK3uxypfVI
         +hrjDS6SXP1Y0uaiSoaZzyIS2xrkr3AGa06j7//1wFgKPgFKBb/DWo+6PxK8TJbWiApf
         q38w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        fh=Pq6jRSyOxfsQ9ITWu7/4qAHeXnaxBMFBZv+dSAX7Ta0=;
        b=ni4+EfBokkRJK3pJfRMoG0zDJLPEMYHpr5aCHj9ZyUg7k1q7oy2rUI35tfwpVktCma
         NcSgHbXoI60dhUrBu9rCRzZaqbMFG/61twCfU1qdBXCUmSpKWjQHbUKajnHPJm+5XKIO
         OVpNPifnt0zsAkbNXVs7gfxxcDiHrvb0o/qrxgkbNPkBTVeJC9whA50tUIuByD3GL0FX
         wVoxasAuZnfU6Cdk89bOQPtTNJv+dSeKWS2hk7koG8AxFuNxyfz+b1qru4fzQ9bQu5KS
         HhxQX6TuIuQ5Zw16CrjgS5Y4Gqe+cGnzDeS9LFz6TdvRVrHWAW8u5hlzpjbb9q6rND0r
         Cc2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004070; x=1797608870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=IxPDTmShBv+GgAZQ5iVVIfaoYlEbXtl57A9mleB491YoW+luUBlaAsmfJpSMb0oB3d
         DpE8OcmPqBUP+31/YqohL0hKMpva9ij6i8PLWs06COGpuxu1QmgR1KuXpcE8M9ZyOrHH
         5fss6wHWvgTLUccG3FRoLHhqu6dSLBA6poNAnaJGP145f3J16bVC0jjaOTzJoW5IsQTw
         ejZvEjuJOW/EFTiqBIuucJwsw9JhP62e3wwiYFAl2oKiKVDrQ3KnZLkoTn97lSVs4H6D
         bZY1oOc17nTkdXiXK0Z4gsv3CF9/nlb/UFpfP2WR5NEfZ/ugFKNMU2CBjkixrWmNfCPr
         ynOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004070; x=1797608870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=I8GA7Cwe9T/LVLDw2mldd5GrKpS9Arf9YADPkledVJK/MeNLpFt/dtEmSDgsE44EL9
         ZPYHuIsR4gJA/v8yyfS0oI6Jfx37X58NC4fLJiw2rfA6wjEy32YuILvMxFJvij/B68AP
         J4ms26yeHqnywPzZ8sIu4S/BSKC5xXriThMtFGh5DVKsdCZkmfHLVhMXEl1N9uiuVaSN
         9tjOHqMIOH9/PeOfiMpi5tFQAa7AbfWOFYh9fkY9MtXPjpxnHZ4Ovl5gVfAUBbWHQ5S4
         sfibipjmBjUgMXpXPJ6ICKKuvAZT+PM4sSZ7+Zll8ej6l2RsSOFfisyqSOBfn6SDoLgu
         IBjw==
X-Forwarded-Encrypted: i=1; AL+hErFZIPIuozt9BnwqJze9V7x/cT1JrmB9HA5Anph+eVciPtmUX4z8gKR48Xkt2QDU4RsOURxfs4VNW38T/OU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6OT3bKOAhpeGXqsVf5C2gQeZnAVm0sRcvCvBw9zCnGAvzqBxi
	8hA1gIrIjiyClhSJj8EzrA+fzlLJSwUF4oCEq5ujptIUMEz9mFYs+yAa7nktKTCya7lMiLh/iol
	I1NzgtekrGUeLNrN+qpDY4Z6YGcsKZpVhsZzhO84m
X-Gm-Gg: AZFdTZdp1tgk00SBO0SMMrQLtI+b7mhhC3X1IwdglPKxd3jQubvYPXOxI9qRMiIQnEH
	xgy7M9zSgjZQlEIxLAbUtsgGcAhRMcKMGtgHOpWFwdO+xEpquLHz+5Pv4NX0c4/acMyh20OEpJ6
	qP28OPkbUtLF1slLNWu6CejheemMlWFbZ/AnMpbR40DrlT5BiI11CZUvwXBIW9vkSW1889OXzIa
	Ti+qTXw4MgTgaA+eThzYiGsIxub6skihukaVyJJtRzMvyfT3QmWPDVg7GW/5HCBosgOfaf33rUz
	zOKxdD6Wl+yOWYpPCrZTnnF2MXWl/23mKthFUgae6uO2bH+inSDRVOJq7p2kC1M5YNx/PKBqc7O
	hkFkGa0Y8SqRAonaxDrTe2agwmkBliCMG8lmWoFNJOYuagGdPH9uu+C9dnZlFHGDjDK+T
X-Received: by 2002:a17:90b:4e86:b0:3b8:4e7c:ad7c with SMTP id
 98e67ed59e1d1-3b8ba80dae5mr2424124a91.33.1797004070455; Fri, 11 Dec 2026
 07:47:50 -0800 (PST)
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
In-Reply-To: <20261117101845.2523770-2-mic@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:47:38 -0500
X-Gm-Features: Aa3M54pSaEM3sO4FW6rFY4WC4yu50Ga0-mLL2htDWfsC3VHvWhGDakFkI5vf2G4
Message-ID: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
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

On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
>
> AppArmor, Smack and SELinux check the capabilities that guard their own
> policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> Smack's ptrace rule) with cap_capable(), usually followed by their own
> internal check.  They use cap_capable() instead of capable() on purpose:
> other stacked LSMs should not have to authorize these capabilities,
> which may mean something else for their security model.  This also hides
> these capability uses from LSMs that restrict capability use in general:
> a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> from managing AppArmor policy.
>
> Add security_capable_lsm() for these checks, and a capable_lsm hook that
> it calls after cap_capable().  Only LSMs that implement this new hook
> see these checks, so LSMs that only implement the capable hook are still
> not asked about another LSM's policy, and the calling LSM's own capable
> hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> the capability guards, so that BPF LSM programs can tell these checks
> apart, and so that an LSM calling the helper can recognize its own
> checks.  Landlock implements this hook in the next commit.
>
> The new hook changes nothing for current users of the capable hook, and
> only adds a new BPF LSM attach point.  Calling every capable hook except
> the caller's would not keep this property: BPF LSM programs attached to
> the capable hook would start seeing, and could deny, these checks after
> a kernel update, and the other MAC LSMs would be asked about another
> LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> the same effect on BPF LSM programs, and would require every MAC LSM to
> explicitly ignore the flagged checks.
>
> Cc: Casey Schaufler <casey@schaufler-ca.com>
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: John Johansen <john.johansen@canonical.com>
> Cc: KP Singh <kpsingh@kernel.org>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> ---
>  include/linux/lsm_hook_defs.h |  2 ++
>  include/linux/security.h      |  9 +++++++
>  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
>  3 files changed, 58 insertions(+)

My apologies, you had a couple of patchsets in flight with similar
names and when I was clearing out my review queue I mistakenly thought
this was superseeded by the patchset below (based solely on the name).
I'll try to get to this today, this weekend, or early next week.

https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mic@=
digikod.net

--=20
paul-moore.com
