Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610596;
	b=nhQJdJeW/Cj3KIRLfestkuhRKbplt+GspJ+z/2/qkEWgAXsU4seUCcuIY77GuO18YG95
	 05Q3+j7h6eT8N3evQFSDJYnV3daQXpH1yNyvR60hQbCHS9J/V4fxkCb2gauOoh8l/gmkV
	 9cTOekS+7yvABaPjuaAWXapWusfHYeWSKHv4Ol4jIRLUBT+Sq1tmxp27x6mTojM5XlEd5
	 U3WF0UfS+TU2KLhLbcWVXGszOi7k35BGYVBwQJ5gkO/5NzmrYuwtX9vrVJ5wC6HtXLke5
	 N/G6tps9gETYA7MXIEszQj8qRzPPktxUSLN+kDZ2raYxdtXbUtiyOG8bfeUb2l3y5sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=rMXgPqXyTlXI5aTcRiGKQFj1aJlikDXWvgZ7Na2hcrIDkF2DtVmeP8dAGYq2egZXkNse
	 k9WMldNAvpYnTkqmndEZTO8rcjr8ROSnWR/kgs+iDcoeiF53/POmvYyjFzR+p1kmYIQUk
	 xmemnrKK1mXT9F+Z3ZzuFLJqvPPcb14jYHarTNjpvCwLZlbLtPoLoPNltP4KE4lb4Oyi+
	 Uwfi4IioWM+3CDSxG79RZkxd+90mr/DDD9+qSI7FdDEY0tzZr3pjyAJW5I804Yik9fX2e
	 +XMYNzbub6AyAdOMQl1inMVm7dftAdbkRj2CpLCqJRJ3ydphDj2bOPRdQraENSzLmWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFCB606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFCB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so18609266d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=GXNtJj6eiloU5iUM/a+N8OHMc/VjCMJCxf8ULNuC8qryyRg7/A6VXy4cjDhCPNUDV9
         L1fHVEAwqwXaBZtE0ZUmcLzvlCXxfPhNUyvcGg9AXfZh3Q7annkxiPN4Hz0G66oYgD91
         zWQgVvyVeUAJXr7CwiFHyhSiZ4uAOMAD2ljB/wfAnKUebObC4ZO7bDEUc9CRNzRV9ORD
         KbDL6NpnPb1QNkAYC82M0KOhx3oFIq4iV5NaoG3mca47QPpnU8YsBrBdMYplPZw9S6xV
         dk/b0EY+dWJ4+AkMHa/+I4gFwKYLpNb1Zs8pl8TXeEzw0FFfm92XKOCJvzJDO6mZifY5
         QfKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=BtPaP4mtNIIPcNegZv1m/tjpWuIRdZELo0+/EZ+z/dM=;
        b=S4imbQ/trsSjEGzsmu4IyRBmY8jFGae/oDANfBl0vyDWydnZiWujEibSHT2nBTwGQ8
         MhCHrC/836Syj6N3P3Q4ExiwiR3HW4bSigtvVqLJjySZEnVlGL0J1BNSectI7/UPDHkg
         A0SxMuSaoBH/WsFng2Sn4psAbTDlr8g9nWxt3BAaCCjF1jKHbgLAWTOcTWm0JOPVLJJ5
         ejOXhvVEfVuj5344L6e5MMMT8wIzKq+QWzJQINJOVwHm/ejVkB/qFBwmqD7zs6p3GjSK
         94HDh4vkAf512W9RuV8sk5NknWofLUm1wvkgGf7oKw2UQzf4ll+FlRVNhV7MphSa1Ugt
         V6Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=RKNGaXPTDdE48c3kfnp+6Lsh4ayPe4nUsDLzDQ+hvbnTh2b7OPiMVhd3Y8v42BElIY
         DSIvyw+wl1hIq/GGpn12QFSNHQxxrvftyztIEn8TjziDmc7qIFrw6SRdY2zGUUn920ix
         bpsGIcCBgXhnRl4ZCUphjGWPR8vKKrUZRUYWbux8bfs9I5MyDtZi/RHSyZzsleRJm4gH
         sBwjY15vHEGE93D2vajLeTNT/CLCJsrGouE4n0le9Nh9qCfv+wSS8UesS2/SrS5d9fs3
         g31zhIhoVkwLStO+UahVvmNYz43XiA9TfgVFrJv2gYutpDumwdkO0TtVjfqgBKSIDEp/
         2PvA==
X-Forwarded-Encrypted: i=1; AL+hErHHBBjVjPXVBeaceMZNk0g2WIBK4A/4JEhh5p82aUX2803fvOUow5ZTrWs2DWnugFwogY4jjGZvlASkR24=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMuImMNhPhnUi3jZ+y42VquSRyAumglZ2PuRonlS7HKSYPkrsa
	mWLov9oOpfJzO14RsqrokU3oFFljR8r8J1ZKsrHNU1bB9NzaXBnWETRkfF0xGBhJn0xoiPW+iiU
	hnvUorEE+VYP9WHXDTVy9RkQFESt4K6dgqhLTNFF5
X-Gm-Gg: AZFdTZdOLuWtgqmpbwkNDcJPoCD4ZnR1PmaSvQXuu/U0bUfm9fOUiJJZWNCCVFNeDQ4
	uVLtFv1zlgZmHcPZQZtFGkiJ2G7de5VKxIVcYNmN1AOvpWC/eNqhYSFe5JzDxdcOxRCS8yU+65C
	HS1OTZL75QRUktEyh3avlVFWltj2ie77v6RITCuhN0KqdI0ZaT8oeeWcsPuwWC0YXvF2I9M5OI5
	p5rE/enuyzEak7A1Z8oO3q7pNd0yy5YdUxfpuoj7QXWW2T0dFu5Rf4rNwo4xn5fRFxF8fPRlwpQ
	44RlEGBXMYIQppDWmsMj+EAKcAwMaFf42jbDOHOBCXRz5PZ2l9mOg4Tmig/EBET7Yl5Q6XJmlrc
	otkk22SwJYvrf4U2h7bcX+DzLZnK/d2fBz7px0HpulNC0OjKUpvC5brV6f3H6p4ZiMM8+LUtTYl
	U5
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
