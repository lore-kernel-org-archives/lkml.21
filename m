Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008283;
	b=eNJmWgwOk5NekgW/NmGhjZHOB8cpgFu/Ne8mQSphG9YS4RICLxqkUnYtyLJ0XTBMiElB
	 QAidIEIajaAog7an3kMsf583z336QdHjavGItTVfC9KeoW29PMTQ22eza1muEPgi0l4CP
	 JIV5I0kybsJbUDfspHL0+DUj5ZbaCdysxb5UrlI+dYfJbFsbOPszyiJFRjE5D0bfXdOAN
	 JwxaNoIJvvf7FcRpB/OVNHeUGdr2nRtr8x93A10Fe8j01k+G3IYOHZWcjkq/GT9VNRUCh
	 XvFirfYNgmcC9+FNiZV7hjXfQbQ877AdvBpIp9nv366fkCEzupJ/s4q9LbW9x1ByJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Disposition-Notification-To:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=XI9RSL5EBHmrdOM+rHSKAvQONy3YQlc6X2604SLH4ms=;
	b=0sy0Lx4MleEfxktcws8OxUxVGFDwlvvL2PYnyjuJ4JCyLPy42xQdEb1+Djfb6t5NWcll
	 roGOmIhzKwYlISZNzQ9hHqaa5tevfbk2kX9p1v563HImnqWTfQGvamC1zXMeXzo5/EPYh
	 iKIJyz6ogGRjJWign01G2wdga+WZmxQBASJzzcy5jTxCnLzY1gQSrIN1x8CA1oapeAPEK
	 tUUTsS876skQiK4kJbaEDP2cl/lrC15xredJSKJriDGDvZr60KgLVSoi6N1RsyymLpCFb
	 VwVH95rxuOgVqamaeTz2/lfDUXnZCzt6DnxgCV3XiWjvWE2yeyrbBnBhqnDdVDFHizA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfdLt499;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56030606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56030606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfdLt499
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso871091fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008282; x=1797613082; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:cc:to:from
         :subject:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XI9RSL5EBHmrdOM+rHSKAvQONy3YQlc6X2604SLH4ms=;
        b=TfdLt4996Tw44+Q5G8FlVGutCXIf5zEmFu/98i0P4nEDBvROA0c5IKSyHJmuJdgxKE
         bKFEmpaZRa0EpZ0RrxR9C9K9b85UxmIUE03h0I1+7MIH04iQld/8xS3gUQiGkQzA14b6
         HY4GwbhdtRtnLD38pFbtiAFKkNBuXVyr28vn1fZdzNSoVO9X0O5Y0neiGaM1ohnXp0M0
         esp3uYbNdXc1seyl9qAn+0Lyc3gAKArg7BNEbcxuC7CQX3l+CAzXmjr91Tx5YYOC7EFd
         gdD0lR8/olFRxbraK2A49mdpS/ccuctV9+sdS3rfbgzds1I6POiwyEArrUsuUuvC8edY
         zDig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008282; x=1797613082;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:cc:to:from
         :subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XI9RSL5EBHmrdOM+rHSKAvQONy3YQlc6X2604SLH4ms=;
        b=21ASDObu74vEWRr+oTzSCnDEMeEtrb6txkDhwcdFMJQ8ucP3n/rC05UlfEE79wXmXu
         7P8xcRYrEekl3iidAKDBkYw0z7cKVJ4x+Wx74z2XVNQqJcaSLKzJjS4RK/xjh4SwoP40
         QeUoZuRUwfq4bh+0mlrqQZWlP2wLUMHRuzmnzP0Ya1xLBwGV8bHPWZ0FGm1j4BEUoQ2p
         UoR+KCl7mwlDxWw/oW/6SDQtnUTqs6tTuDVHrdLV0bGv01AA4WGExRajwpjbXvpkF9vm
         fIrfwAqFWORrQ5wyuoHFragDjLrxmCDBgKd9f50029i5bFk2QjZ6e0+AeR31aIZ6Xqu4
         JbCA==
X-Forwarded-Encrypted: i=1; AL+hErF3tZNpcuqW91hIb2ec7B1Ts2vunj4iVUzMe6vd7VrPZNswuvEeTpRdXd2HehzRu6evyvVh/P2mBZk+iT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhYY+I/c93V3jCV+7RwAGYDHWpVa+80tDasUfeR9Ne16N6ti8g
	g2myX3nESURom6WzY6eK/vZUpODHN+PMWdbKdlBXI3Xnq26texkFTBaW
X-Gm-Gg: AZFdTZcp3MiyJETkCuenZXqcVE5VJ3NDzJ8hvPyjxmTb0ubmPkjU2+uDet2rHpLZwW2
	yOUaXhE1mOxT6gemjTe5wrEOegGf4t0I4EURBNo6+UU92ddpZMCP6+ErtwVLD8bPoUud5suOXgY
	lIKzIFEALcJXxxZSF5tVUASYDoxrb55abmTfhXpcxu/7PVR8S5p4a6u6cgYGGfLfaywCGJdCD78
	ShztJObvvo4hMe19bkyKsS0yQ29ksexRhocL7Owz4PPvivRJXiR4F7Z7i8X6x1wHgL6sWbvaA1s
	UC/9+jm/p/UEyFEtUz3oiEqoAndbm3Kj2vgqCV5FCPSLpYBRgQne8g3VBPc/xsLcOuYClG/P692
	CVTy2fvLpKGmwNcrbyxwCHgLd7N+ZnONTKtZc7nb8p5hYZlAXqkXR+qwUeDu5BaL8I2Hb2rYGbr
	0CpCjHiLGXSjNN4UlCnhcRPeym32Q1kPAmh5CzifS5z/qgLyD/Rj8YHqScH+BnInEZMnR7ebVKt
	HlQHbet7IJM41JlMWJcZVP4dSpHOk94H1ZaoIlq/3mlBkD1wFNZiBSzlx0UMm5w8sCN+cLMIqZf
	xpfV+0FiFEiXhTCrOlBof59uVOZl0H0bCh+Fv36Z2Zk5Du/b8v5pEAePOchVLkrYzv+W855j6ZK
	Lb6J7B8UhiWy/Kw==
X-Received: by 2002:a05:6512:224d:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c5125039d8mr4683e87.2.1797008281350;
        Fri, 11 Dec 2026 08:58:01 -0800 (PST)
Received: from [192.168.1.239] (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a2004asm650127e87.37.2026.12.11.08.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:58:01 -0800 (PST)
Message-ID: <f14e3330c941a78ca5046bb91977a038446a9196.camel@gmail.com>
Subject: Re: [PATCH 00/44] hid-pidff fixes, new devices and refactor
From: Tomasz =?UTF-8?Q?Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: oleg@makarenk.ooo, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yfzhang23@stu.pku.edu.cn, me@cherr.cc, 
	info@w-valzelli.dev, alessandroturnaturi@libero.it, lemon.xah@gmail.com
Date: Fri, 11 Dec 2026 17:57:54 +0100
In-Reply-To: <289n8p77-n648-3988-0s7n-01n3749sr2p7@xreary.bet>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
	 <289n8p77-n648-3988-0s7n-01n3749sr2p7@xreary.bet>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 17:49 +0100, Jiri Kosina wrote:
> On Fri, 11 Dec 2026, Tomasz Paku=C5=82a wrote:
>=20
> > Let me first apologize for the size of the series, but half of it is ju=
st
> > code refactoring without changes to logic. I split code refactors into
> > separate function-by-function commits so it's easier to follow and spot=
 any
> > possible issues, though after testing, there shouldn't be any.
>=20
> It'd indeed make it easier if this wasn't such a huge code dump, but in=
=20
> this case specifically, you are the maintainer of this, so I could have=
=20
> just pulled this via your (potential) tree, and also, given all the=20
> incoming LLM-generated patchfloods left and right, this is a drop in the=
=20
> ocean.
>=20
> Applied, thanks.

Thank you, but I'm a bit surprised. Sashiko discovered quite a few
issues which I'll have to address. I honestly got a bit carried away
with reordering the patches and created some uncompilable commits (at
least not with -Werror).

I'm now looking at running sashiko locally to catch these mistakes
earlier. Sorry for the trouble (like always).
