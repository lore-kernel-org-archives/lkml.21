Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797617466;
	b=maS9MVzJMNPN8k7jrkF2OAu6Sc7zhowPSpF/d3wJNrOcIUyFckRtIUDAOD5HNU2QGyBx
	 ZPneodgXbAne4hY7cTvTdSQvuE8yXFeO+DGv2tKVnYNHNDhOj9MO96thkcLWdO0Z094YD
	 WQ7/txZlVRJ7R1YeQqPe9kMtZhkwNEQdO/MzmSL85sWqGIdN7Zg3+GZt2ZxxWOI/T8VPL
	 iz3e7e25sXyE4M//i1Fsw7wPTHYE8u0Tzb+txFDG17T4yaGjLHpW5WHnaBJ1lzCgojG47
	 hR2yzcJ7Z/FuyIaa0t8qnTVVqplLnvTfb1z/5iIx6rytQcnAiE7QA9of9SQ2tWOH9CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=DUHnR2wztkxc3xrLux0UbeIPl7XbHXqryRdIrxeU1942qlH+5uQN2V3k7g7y9NO3PFRB
	 VQA0I93nXWeRFoUdfMZF2peXcUMj0zM8yir854/4/5FPexNHTfE3V0g9kHK6/DT4AcuVZ
	 WfKylzUQIYyIUK7VGAx5kbBdH4COzGPsMMvee2K95c9hYXE+APpex/ISe5nA4vryLJK04
	 J5sn5tW3Ee7eno8APju/0uqDRp3j3GsQrlwWVSkJb/iDwWYnfdTMjaKHPuFEK8fAK0inL
	 x2TRIFx0Q+UD4s8/5qzmC7o60BgZcXbXppoowl+dVBhzB74tnvc9f2Pmtl6KC9H+1aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4;
	arc=fail smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23F6606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23F6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1946081e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=Wbx4v6s4j4P9XyHVGKbhMaeOTmnIqAFOynhojmahWCKEijI3nixr9dlnPjAg62CLuJ
         sD01ti97ZMp2Ddl9poemjukESWuAUSARvwbdD1+wSFpQJ5aZtHK0ls35LpB0qXcRMtW4
         RXOHvBzU61XT+wyvb5uIfKo+c4AMvKPfMM1qtxUo4E3aBR3TEe+w/C0d2DgJb6ahkavW
         neOvdrownm9xbcBlyt40blFEv7XBaNmgTN53u8IKXd1JlJ7z5vrRP3v0HB84ZTHDBSVR
         XfM88RpbfQRh1cmYLAJAmCEdMF0dcxgpEGa3W9FLEmVOs+IaxTPsMPdmZMvUCscsAG0C
         H84w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=7QJVcipaxw85s05FyKkQlr2+p+PZ+WRbYib3bmI+B6s=;
        b=D0rGpxcU1TC4cUPheVYqf3sszVygO8R/q49qOY0JYxKaIM1LbYAmtUOrYwtNsYvBcm
         P4zBvHnxUuWrOVuv01BKbZQVUH2c9ukAQOlSGCAeHyQHDqqWrnVyf0CuIn6LAGSikpnR
         uqne2Rf75BENJtMOcA8dfLc/G3vfnRchMSA9wDHGBjUQfpoR8qvDdoaiTG3mxRGFYMSh
         4xRSKsEbPS0iwkjjvhQ4GqRxK7YLra+1Afg+2KXnMrXb8fcQOflRT5tNGqfkgQ3aUz+U
         mdMCi26tKwP+O89LVcxvDv0Mzu5o4A/BNgwApIBYUAl5D4qmwuSm2IquY4hhGBh/M07W
         JZDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=a54mOCL40CMb7juMpuxsH0jbf+p7rnuE0D/bqJIfo/WfCHmAoH9SHyqopPaTtJVfrJ
         /MoVS+R25O4ZKX0tRF01Q84Xd5Lr486mQB260MOjsybZ/k2SBAyAc2DoOzyFxLSaVdTw
         QWYFpSMF/K9tAJOIp+GvYoI5P2TZmmrqAmRsCnUPyg7BGwFyVQOH3+tjMBvNoeed0eg8
         +kyj1vrt7wZuaPw6yRTH6kR9lM9C+j+Jqdk9Hsdpactloi8ZxtNRsLUl4QphgoSUzgJK
         BmYXnRT+LxYPuXr2/WmI+ShYvlXqjaqoOmdOgJIlg3Rug8QoVe3vDucyNaOZves5R2oB
         UnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=kNN78LK1ecbvNm3zuu3CWiGxYlgwsju1e/JDGdRXzCM3hRrYdKJicSDQ5GaBaZNA5Q
         Kh8c08CvrrUz0dO9ikqdr0i21OtZq6aEjxrmjEkyfedkJWoWLSA8wZFLIYT6ELgkmkWw
         2bq3j8sotMt1CtbCOZ5UWQNB0BAyHQRkOPY9n0xw/jO2/hCwVOEWxhmvqtHAsyqgL+Ft
         9oDMJ9Rh4sOwTtVLjB1iTaxEt0LlPKwLt+Shx0qsmAHUoL76HMUSS7L1W9jojH5HE1bT
         RY2m1FDGQR9i0A4aXmkVw7OuCHkJf7wdlyxOqI5HIJQmoWjcVSaQf4lCE9AxBGhqxY6M
         zo9w==
X-Forwarded-Encrypted: i=1; AL+hErHtgAuJgBi2c9d44i5txigPwa5cEkuMJ9prNOWNj4BqOyaSTU3p96aCK7mEgYiA2agNekR6fe6EWvhoDDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjsuU6XkiB5tEFHJNUvK2IF9WUT55mcUD73mmhwEh/vJSyvlpj
	QRm4+UHf7GZ30v210kWxfz2qC5ntn17J/c/W5g7616JjZRkc3dBK3h+hJNrPt0ep4CCsA3Ndp7T
	XNmZtqN3YgKkeb1UHTQdSJWmnb54ujbO0Vsvc5Yxp
X-Gm-Gg: AZFdTZdexWPFh9okiP6IfNsYJu4wQsmORe92VtIQz3OnfpLf5oYh2fpJCgf3VzgTZy/
	ckqfbUQWbASWhm7g35Q7UCVq39X7638lvF4nVD4cfCAsJeeBKRvkdDF8Z7P5ahVyX8dweAaGLan
	j42xL9bwgj1Ej0DoJk6LQ857fxeLHpIatfvarEesgQaJCqxZc+MdooWOCDbBOqK7ndgkPuEwztd
	mEZZusDQ4joXtY5denUIz/Fi0OfspuWqHKH8YfRDl9yHVMo+bszz4MOJ/kVjvvEWG9afIjujZBN
	bxz7Y/RojEg9A3GHWeflfNocZlSJudJRVFS6Jcx1UOduSlC7R9/ogegfMC6lLH83mFp8JQLk9Wc
	6PlK90yzcCvuRxuhAhYGmpIwErjlytOiN2cKGKo85osfRxaE1VDtiTyAY
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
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

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
