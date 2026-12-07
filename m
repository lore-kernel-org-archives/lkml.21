Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615527;
	b=fFzYNEKMa7cRB581aIyoi9kZIMkKkas5+8KdKjn3RELlEbJeRwDcskXaGAlgvTLiI2C0
	 3Hszge6nGaWrcnV3UPSVutFsutwHPzw6YLMfanvzB4ASz6JWaBfgUuXT77vsR5BFmNuCv
	 lNJUcXYqpDZ4+R3gQuVQ7uk2yE6kRJ7sLv+8cD5EX/sKlk0+GTnGEoeua+BwtPwW1yJX/
	 U1lou8aP/11eA72SkA5dY5278g9ZKp60iJ+Y1aIi34I7Np+KuKsH6TvfJZlEgaKjZlII+
	 C9dVOzhRYVQB1uhr5lLSx444Vmj9BGkErockaO57gXhbL8ahgkgk3WXl3W1KRTlKSCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8EEBDNwc13DOwnL+rno/pZlcIZMTujnvrnLYC1b3/5g=;
	b=XJeTsktsU7XkibEq+GjbRXNz5oHT3eEwZXSMVEt7bc8cF7MT1H166JyKvxusiJFYr3MG
	 1Yo/J0nJYxyLqvOMKeeQf4T6M+MbACrkE9CS6Dvwq2vMVLppVrVY2v/4QDnF2QoXsD0th
	 2USiyytDZoxBD2n1FZPvtUZt4x2tRDceqy2L8fGb0h8Lsc5Zd6K4FgZQ9k+PRNWWztc3Y
	 PoDDnvXJe5MswK+3Xo8dOj7h0IpSiHmmaiJjyu0cKOeFwU2fn5cb6KKnKLZtEN7327X3K
	 u1EZszNYJ2OFQg98Jds98P0XFo9Wrp67ajhGPqunhoj/MMd/uxHpytbtxcDuqJSnm4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yROKSaM1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF94606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yROKSaM1
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5329af5fa7so223741066b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:52:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796615525; cv=none;
        d=google.com; s=arc-20260327;
        b=POL71Mong+mfgZFiXhLAT9/6Z9rOBy8CwIco6spIXHHeVsO3pysuFmsrgeFcFn7szr
         M0eyf4UDInZC4ckNun+Y/Ln/e77LtgS1x8oSA5NxY4Ix1ZgN4fu4UAedXmi/pJi4WPGb
         +hkh6yZeiWpsefJ7J3y2Yct+/H6Bus1T//WxHMaOVPHQO0kCtDZslnTBTPadTl2k1Cl+
         2Wd+1/owHnS+ASxsc0S6SIVbonAZn3nAbFfp8okHqlZYo63OE/qUjQznGsfA+x33pY0g
         pXGnfU1iLsywcx4qx3kOui0RQmioFn+mzWKpzdGL70b/kSGakhBaPA9pPArl7rnyKw4c
         b/Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8EEBDNwc13DOwnL+rno/pZlcIZMTujnvrnLYC1b3/5g=;
        fh=SIZPO/PJ/7kP1YjDX2R2FoaSEHkim0hv/KV6KhYtGP4=;
        b=Y6IK5xTHRb9fy8ijPIHlz8v0iTeBMk8XYJMHiI5217BUvt4poGFBOEdKbk75C2O2UF
         SjcOdhZA2+5CLO6VMrehfN/aQrmQatr4P84qDzeOgWBKcJLlRHlggzNc55n11rO+QxX7
         O28lDO5OX/PSKjDbEz8v7pbY5UUTd2JWBaWyx7on9tv1rJYD4LT3A/SvRe0m4Z7zg2EM
         cJg0n441VleW1lEi00V5zWoL33Qkl6lOsGfrBSOdLyTpdTQAbrXZXOIuEwav4G7X/9yY
         ZlJd2E2RWCZm0aJUpIQZzaGmmLLqJROECT5ug92u7tliEBf+FflzZ4z96h6Z0rU3pIGK
         ChIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615525; x=1797220325; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8EEBDNwc13DOwnL+rno/pZlcIZMTujnvrnLYC1b3/5g=;
        b=yROKSaM1ujPCYD4MgsS0bxpeqxSHctO0jfZ6KqsGoHaTWYUwnsZILA0kOO2hg38jUp
         2A8+PX3AwqyVsJ+OU7PMXIO76vVCQ5xl8LrFlxxq0UmKToSIabgX8JENfMyObVzk9paq
         /7CucO6MxrTtt2VaXl9kfkzk+jlC3h+E23FTATScqfZo6ydy9ZzrXCT2wZHPeMsXc+1v
         zCXwgfbtw3RnBD/VZSJSGtAGLqGyHSQ7TN/A5y5RVHOEksBtmoFLTOPYkzabdcgSKdeJ
         X2zodM6CEEKfjnjzBQb7PGZ6JGF7oShsV3Y5bU5+LsiH+8jNaMBaSuCJeap+B0XtysFG
         inlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615525; x=1797220325;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8EEBDNwc13DOwnL+rno/pZlcIZMTujnvrnLYC1b3/5g=;
        b=SAhhQhaSbR27aY0Ibj2r+w55Uhf/Ot66ljNwtrq0mxIlhAk9W34JrCybaaERoP8a7R
         WXsIM0Lqsebll+an5FMsAkpg0nrRVn4uMkyu3pxrxUiVxzN51R1YVy444YmOi5cvhopE
         yrm9XPXwECH80ws36E1cSuwk1FyUWjXQV3oL/GUcaN5OWQGk7CAe/urJeC/zNrFipQqI
         zV1SdNAlvx33LmNPqrwZb6vX1P9K/TIr1GLcb5dHg7uK/ub49+8PBx9Hba9qHrDePuIl
         871hdcb10bbUNBpKG62LiQawMRdhK/MoyreXOKwqoFl+OuxIAV6nQipFJxy10w3MV8b7
         iIXQ==
X-Forwarded-Encrypted: i=1; AL+hErGZXnFnLLYOxkCVajrhtl/g4rjdEzAe38mr3MVdEVYy0ICtaLAqqo07EfsAHXUB2L2xh4JoPa5F/G64ud4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LKrGT72hDpVhB5uVwXHOG4HRDTrXJmHLwSQYY1jUqYIp1ETW+
	ns/f7TJ4qZCrVBwkVWye9JdRVftra5/OSaLUbUngh9RvhStI9663YXSmeprqekJdGU0cgqdpVZA
	O6aYFkRwrdkHo/CiI538/Y3vraQkqgM7D9UEB7XH4xIoqTuWiWw==
X-Gm-Gg: AZFdTZe1vJlF9Rd1S66Kz2I2+vw7i5nYvZh6fFn9217SgOZfL15Rasths2heGlXE2eh
	7goH9ruH7glZlCGMzvcYMP8c2Ns09O6s5fsRBRi5tVcF/z23WGa6Y8IbEBXPZLJzktqbErXR6a4
	+BZojb5wBeKczlGfnN9HRWQuQv1qc59iR/EIEu8Jn6Hgau7gu9XOVRBAnFOAQeUIfHAcDztJnQP
	9jtcNDrObe/X2Na+11P7VX00C5srNmZITG+iPqDnAX8inHB5pvNB9Bj7VFyDt+F+wePrJ2WtV25
	dl8u0v1ETCj8YeGLkymOgpakGKvEEPqwUvNYyyaKKrEBE55cCVaAdS2oz3r4cPuvtSQhmIMmg+/
	cHHCbbffqr0+4VWd2omHOdGG/WcCIzjeAXp6fzg==
X-Received: by 2002:a17:906:c45a:b0:c52:75a6:1640 with SMTP id
 a640c23a62f3a-c5275a61d78mr312094266b.36.1796615524882; Sun, 06 Dec 2026
 19:52:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206045505.4051381-1-r772577952@gmail.com>
 <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local> <CANypQFZLOLsk0Y+SHmMvnD1gxNJvHa09mpkMqpb+DrVFU0y1oQ@mail.gmail.com>
 <20261206180811.GAaxWki8-41P9FTJ68@fat_crate.local>
In-Reply-To: <20261206180811.GAaxWki8-41P9FTJ68@fat_crate.local>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 11:51:26 +0800
X-Gm-Features: Aa3M54phzB6CGL-hwVBeht87qs40fc3QKvW1DjpLGWzwvy3r-i11_TckiJdSaf0
Message-ID: <CANypQFY4bPTxMNTQZce-bTeqVmPyeCc59gumuKYMLdQBYp9ZZw@mail.gmail.com>
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Eric Biggers <ebiggers@kernel.org>, "Chang S. Bae" <chang.seok.bae@intel.com>, 
	Andrei Vagin <avagin@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 10:08:11AM -0800, Borislav Petkov wrote:
> Can you trigger this on baremetal?

I think it cannot be triggered on the baremetal (at least mine).  On
my baremetal CPU, CET_U/CET_S and SHSTK are properly enumerated.  This
triggers with QEMU < 11.0 on a Linux >= 6.18 KVM host (with "-cpu
host,migratable=off").  As Eric said, it would be a hypervisor issue.
Please drop my patch in favor of Eric's series since his patch already
covers this.
