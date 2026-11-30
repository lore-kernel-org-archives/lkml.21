Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=vB2GH0cJakhidt7IuttZ1xc/VKrLqvrbekZjFUMjT6b50KbjksPjrc97yhyvp/LQzUwo
	 OikgqpwhY+CnbbygVtJz3QeprH5YLXooLco4mApjjVTHou0EbV+RucTF5YjX5QRqg/WbM
	 9BJB3mhJkAlQeggHXIasK4tUqhRsS6E6NKINWENHIBnaWcmT2cxPZSWVDQgrBKDobvGAF
	 rEx5UUlkyeazNrEncEUYVOyUlrHSVm5z3nuz1oLRsQVoUIspyg4fHWwjHZgxeEnnYoud/
	 JGDxr8ZXy8qMDFfxwLFrG60ZYXdCI8UXnCk9ctokZCwgZa13L0RsLU7dsVru/JRMXkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=p91GzRrYTar/+vBq7o+kkGUcwQN6t2ongEYzJ2Ad4AMQ26ifjei1Jo3uX4HTuR3NhP1d
	 KZHDpdpRV822hDFOaATThMWOODzVyMyvJT/dMBWkexyBc3lgQV5RLI5jb7ViogK+u5Dso
	 +qCJrxWeDnBo5BBq7cDmYfkrhFTv8i/dOfdG+auWHCvUhe6KtG+ZRwGGb6w+UiAO8Wdim
	 9l6ojXMtE204NaLqGmDFVD2zKrx1l0W8v4Av1XO5X1W6F5A7ZUTV0H/Gjr3exAzLbXyWR
	 sUoZU3Ho4+3QWCof+6vOiUFkDWYOgrjyk5qp6RV5RT8IrRgnSdc//IBoe3hH+VDcYDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B6C606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B6C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso12919282d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=lZRLRijXH00sOWnBxnfGh5/WYMfy0q9EJ0sazqDrKFOE9N6olw7TxR/WuNCZBENZUF
         fOqytvr2lx6tKuvuoApjTBGyBTHR5ddcQoJBCRhvaZ3HR+gWzQ5D3BDRnXKfiQ5r6eOR
         Mm4ejXruEp6TcyVtJwA1hsqnLSJIU++vB0JTxBsYdXOvvC4H/7ajv5fNHCAL6iEmJmme
         Vc7JBAWsJ8X7tvXl7bkZZ8f+U0fXTNYBUhP366RtxnOPlDtAh+1tEDz2kXWMoRWDfEXy
         aOxtExwoDoZoVFpuBtzNqXptqmmi3GkwvK974qUGtCmvBpNYbATr9GI6GkKjV0BSz8s+
         xx1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=olxlFqKqPX+YEtHhvjmS5/r9yc7YIp2mOPIj/2jat0w=;
        b=nadEArgze8BKPsMIBC83OXyCdK4Ipijg2D/ikcenBhh69yfEWIp5cwZZKAC1LX4bdZ
         u7NyqHlt/uorg2zwgjljOK4JpLmm+1Jt8lWiHwl2G83IKdDYNqqjORp+ZgO2KJvFWieW
         +UBArVGxXY5j6ggquLxsEQ6Y4aOPMENGkEEpL1XuY2zDnkXLLCi+x4FrNiOtBFTAni9H
         ZGDa+Uqh/ortuP0xNg9eKZrAlwcbiWeLQ52e2s4Ydne2k3tk+CKzOPHoxkho4RHOZwUE
         FCXePoN8UIVsyFGTbwLK9z0tpjwG/G2ta4R6dakSJ2oxzUexo4godupIK5kXMHSWgtYP
         XJ9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=1K4gFsb1HsRN6AJ4/DxKsMCTWh8tOo72g8G1ND1/SMUR8KkZQntem8EkqVvdg19HNz
         btVcSAq1mbOUb0ZGrrx0tup8oslUwqk9K4o0tKy5jS3SIHGnykeaFowG9DyaHSnCJOGU
         spcwnSC5ay8x5QYkKSaXmanOJwtWX1ysrdSqcrRXvJOEtYU6y49XJN4XErYgArYdJ0QG
         CGEEyYKilWKS9AzgYoSaJ3X3lrRg7f8o0qNBkeEeuXs3AtUi/licCuvnpyMqxZ6VrF1Y
         7ZRMc4oolPaUI1rAMGhsDlNuID3/5qSlhIU8NFP3vfXKluTeqPnj1hXhgpa1SYLBdRAB
         j3rA==
X-Forwarded-Encrypted: i=1; AL+hErF1dhyUi/OI2g4xHZa3BDiFIN0w7pPhof7iR5ODmdfH0VU4PxR0+vs5Sogfve/Qndwx8GlxG+eE2EUDxvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1yDNHvnwTpVGPx0xzEz+I4m9TOxvZKR9QE6hAm1rHg/kppoR0
	YZ+sgVc5xxLg8z07sksHkoRLrYDfOP2q+Xsn66VWwR2wyxEVk3XYHR7mcGLdp8oNtXQ/Cdjghd2
	/Gve7w3OduJ5hhpxOOcSA8/uxEoBKuuOFGcBZTA5R
X-Gm-Gg: AZFdTZeCjT11R6Y4V2yisf3+QPc/LELbinF3dXRZtrcAp0lL0Syc/IGxSP6uq//jVe7
	GAqc7WWNV6QLhxkZqBuMKc1QsOPobno8NFKrk4VrhGS4D/NevoC1ul1zdqBnRuzab9Qz11dHlfl
	rCjMSsT56EzlALa/hrFS6ODHwZpy0EQ8bqjBdIzHLraDS4/ltOkSrKng0xkDmsPeMIAOU9MM9XK
	5tGHUlsp2Jf0fki0FUnK0UPiW2J2NMmaCU+A99IEkSTq0zWW1Yt6H4eLb3+rSi2ObklVmxwtr2Q
	x6cbpZ6heyA+r1MUiaOtbH1dbYLI0XXLgZGsXAr6QJ1B97n/3ozdDJKW4PadGNf30hH2FNuOplT
	YCk2pr+LnOGcP8pSNfJpMGI7XtekCbhlpjlKO
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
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

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
