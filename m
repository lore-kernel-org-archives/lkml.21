Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797776610;
	b=PpGwDGZBmT2rXc3bBp+eYgyVfg3XzcFgnNh/JJwu9HGlM74ekHqgiauMWcHN1vTg6RJ+
	 DZ6GlZ7tdNbiZnaCHOGOxwUwn2G1FkI4krezfO5Q9bCWtw47IKChBjoVqE77d8wLUsyH+
	 /CrLIxkFyR7lL1Oecuog0f5NjeQOhvGPn1DsV+r/6HS3RiYmaDf7aKUeQ2l5wg1jVwsFM
	 PkcqJHQ+rXFY6a8UIOIhuNAjlC065tCRj51irRe43pKM2Qq/ARo3k6ywZzoutpB8j74eS
	 OSVeIp+0BXzs2LbAIDPR7Bgi70t1YM36mu+m/vioLnq82qy08nz7R9+msKNTgdFOb3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
	b=SYhM3b193jaI+3N0sLGoVC7rfthQxQVkrp6vbjD7UKLqJvqG+ExNMPiL/AiOgNG7Jw8G
	 oPXoFGqkHfDrAf6lpSka3lFHMfn3T+zttX7yQdig4090tlrx3OVPhRPqxycMjg5wOpuTT
	 duYdzcYio+ZCj0TevniR8fsD2dfO6h2/Bv45AHfP5cN69ELAuGQ5PTsdymPFd3CypY1ED
	 FpnmIVAZBC9SH5rjB+6a7lYASb+bVq7G+zllFXERtJFlwkNLUdIJOK3D6pb96yNKbx0LZ
	 t47ioVEkvdSRxkkHr9VwIyaIWKSgwlnFbkTGiiaePXWCYsb8PW3Qhg2WRg9i16QSgGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS2A9qRo;
	arc=fail smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B28B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B28B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS2A9qRo
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56077e737d8so5189421cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797776609; cv=none;
        d=google.com; s=arc-20260327;
        b=KzTwon+E05MZvbnzzug9sFLQdkVAFhcByHwj8PL1RFU6nc1BMxPU47L2S7QdVZOrv0
         kr1R90umAAZIlHbCe8MVzqrUKMO7vtpzh5bU0OhpfFL2MeSaTpqkG7VAjv0e6Ls8i6z1
         ofrdg/tnk948Pd/iSXNsfhjljOmiyiXhCGPut18NV8keyIyZULeB1dcOtO4Ji6A+fTBR
         2l5HB0DsYqG7l3LEVmsrDsVH+znr6XlDhIRVr/SmZKTetWlVgarDqivMThZRN40IRs01
         3hMEfBuau7JHs25RaX5PQm5decfveqJC06SGm6N+ubI6BL0b6C9fDVj58FQFFuB5ZATq
         268A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
        fh=H9jJFQTM6TwqZW65hmt6H+IK5fw4oATm/ncndlckfkk=;
        b=ak8k20klZnHFujUXoZIWs0hdsQ8ecVHGT5Sg3EenCcS1Rlj3lBkc1iaYo7AtiXK0p1
         O7H71LpaoKtTQwi0F1iAAfbArwFfIa3ha1+fJAuPj65I9ubG5+Q9g8ONx8EqPTDH1Xnm
         iq7QPGGbDQdQbEYQZvwZyc6Rbei3LHhn8dWcdaACeTDxBufe9Z0L35FRqbIdtMq3pTL7
         rM+VqCjgvSGBJ+CgS6Uk9xDe6HCmz8ljQcoZdOQZNLkcC4xyVNkejEVLxCvxwBeb4VhS
         yF6dNfCqTqx5I0l9HG2kZKnZ618dffqUnsGfl6yUyTH8vs8aD0+8Mu2eQUSX+eVjWl04
         W8jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776609; x=1798381409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
        b=tS2A9qRo2SBu0YHbarlvC2tQdOS9ECNOanJiHr1rUdQte1e7meUnfaYF+ATV7PhvlT
         5cRq5SC7ffHVGywYTUDfDUdF3EVXJfNMvS0EypgM7ghIEP9By00gY5PDBWz05tHQLT4c
         +WwCeS8UYu7ZX9NGs137Ok18oHZy+T5H3FGjqBtHpXDxHyM9caInFN8kS9JQdMoQkeNM
         yrwpvZcZHCYPuamkX1fgX0qZhVkaTIpARNJ+Js91ac5n/2CTH5fILX/98fKBMLuMNvbj
         pjAxvqn5pfRUJANJ+8GQvBGAT5rVAlw3ZiM8V4tmIBN6iGfxzjHUX4qMr8KDWAkCR0LL
         JO/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776609; x=1798381409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
        b=stgLUs6u8lUuHdQ/kXx37x0joJjX+U46gwmrk2sZBrcFoRsucFNyZeOJH4nTZZKgIt
         a4DbE97FE7gXw7HZmRfmdrtD1bQgxJPKnTT1jx+a3vbdRxNtdDQbu0O6qWYz0Gv1xPm9
         qUR4fQ26GYPYPa14a8yZQfMGe3ePVhMUNB3m+fnRLzxJg/5ytPeOWFwtWkGO/kp97mE2
         bW6O6LjczfPnkeNJH+FBOuzFhGMiKZXnUx40zxdyUs1w6reRg5YBgsQEjb98um4ncPRH
         z+NEhHkExyrZn9M3BAWJGr0JAj/St/iG5n/aAZUBEhWkjEZx4WnBelL4nqGV6F2aPih9
         fSWQ==
X-Forwarded-Encrypted: i=1; AL+hErHrzLHuD0QByen0L6FI2pVNA0AuibYOuQ99zAaDY1wFD2agtGQaFt67skHbQnfwglqfDkOp3/1V02ZyX9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmM8wxidohbmz7b0NT2JSp6b4a/1j/H9ng11QMPdTFA/qU/Z9L
	LZKH8Ew1dKIJAbxJVoUl4qn9aCFDcyRLPMU33Tr1GhrI47fCu+urYvvMEdp3nx9XnZEWyTwzMFd
	v0/3J/OLhQ2kRXjdi7XZoMIraGR9hqto=
X-Gm-Gg: AZFdTZecRZtyHYmVftYT0YRxuxS4Uf5I0EzjI/LOdo4Ndyv28DAFq3UMgHg1vTl4DFX
	4CUDkouw0J9cisQtqNhppgbSS8S6DmP2Gktih0D8sCYh+aGr68uV+RsPykiP2cmdyiRIorsGWYj
	VB+QPBMvaQkLvOMxiyrADfkwCQBTzfb1n6bLT/K4aryeQz1COkuE5gvbEbitrNtkAGabCZmPBSN
	vReryHq3CpXLi2f+Z24RtQY9gRuBhDrUgxft213HMgHaLdxj/Y3Y4leCiv2O46cZsOwOacCNa9J
	vgu9E8SxzoKotuCQO33YRd/7kOG4L5vtQKi7dCOAf4NKsAc7A7rFsvsErQ08bf7buaF2Pj9lKf6
	2WZaBjqCIYJtryBuS+XZl2zzz8nUISzhpvQQa3iOoLVoPzKhYri3/qq+tefFVLDIrnXK6rLO273
	jCjDGxZFoTZmQJhhb6LKTaq7DhsICJ7if04G7rN96EfYSLnwbSYBBH9MYLOamlLgchuidqTDUfQ
	+cooldMa7zTMPZRsNxNO+n4J4slfTUYfepMu91zma15jdXgkke10vRNGcrszqZXyaFk+Sk/ZWUN
	OfpXD3DCw2EhE/O/ybHL
X-Received: by 2002:a05:6214:5f12:b0:924:693d:4e50 with SMTP id
 6a1803df08f44-9246eb937damr76567476d6.16.1797776609259; Sun, 20 Dec 2026
 06:23:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217031405.39730-1-lucasadramalho@gmail.com> <20261217031405.39730-2-lucasadramalho@gmail.com>
In-Reply-To: <20261217031405.39730-2-lucasadramalho@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sun, 20 Dec 2026 11:23:17 -0300
X-Gm-Features: Aa3M54o1G8rrkfy8KMNFeESE1C7qAasZtV4LlqMyf8J1-XG05ctpBL48nHmwFhU
Message-ID: <CAMAsx6cAzRaY1xU+PWq1KC6+xkrZa3NaFEGBe_D-a=fudUU2Gg@mail.gmail.com>
Subject: Re: [PATCH 1/3] docs: translations: pt_BR: wrap long lines at 80 columns
To: lucasadramalho@gmail.com
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em qui., 17 de dez. de 2026 =C3=A0s 00:14, Lucas Adryell Ramalho
<lucasadramalho@gmail.com> escreveu:
>
Hi Lucas,

> +++ b/Documentation/translations/pt_BR/admin-guide/bootconfig.rst
> - [bootconfig params][cmdline params] -- [bootconfig init params][cmdline=
 init params]
[...]
> + [bootconfig params][cmdline params] -- [bootconfig init params][cmdline=
 init
> + params]

Why wrap this one? It is a single line in the English text, and now it
is split in the middle of "[cmdline init params]".

> +++ b/Documentation/translations/pt_BR/admin-guide/perf-security.rst
> -  uid=3D1003(capsh_test) gid=3D1004(capsh_test) groups=3D1004(capsh_test=
),1000(perf_users) context=3Dunconfined_u:unconfined_r:unconfined_t:s0-s0:c=
0.c1023
> +  uid=3D1003(capsh_test) gid=3D1004(capsh_test)
> +  groups=3D1004(capsh_test),1000(perf_users)
> +  context=3Dunconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023

Same here: this is the output of "id", which prints a single line.

> +++ b/Documentation/translations/pt_BR/process/maintainer-tip.rst
> -    x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante=
 hotplug de CPU
> +    x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante=
 hotplug
> +    de CPU

This is an example of a commit subject, which must be a single line.

Thanks,
Daniel
