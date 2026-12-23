Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039051;
	b=Se0XkIQDzkdMttklmwmCUCfIXaBgyeSjwpiPt1LjlvmcNEPxevVvhc+G+FL9tRAvGoNW
	 LB7MydPVyybXnIYXVPp2Qn4uSv2DAVmV0Fiu8WG5xE2KGBCj5KO365Btr4tw8PLP9FKVq
	 BCpwbSPcw8FgwEo/oNnIJdWVr1U84uI+R0fWIgBi1ojNJHI3Q32Lu6Kj8Uty3aoFW9ahD
	 JzC91BvJpWO52Hjio/0LUCOCvC6I2JEmowLNr0F4vbvxIfkv5rK6vxVOVRyTAPv/mZNEk
	 mMFvIyI34dcI8ATdcbERHLiP15VPlPH39Dwu7xv/9LC+BOGyrZNFMCzeTJmVSet4Y0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
	b=oJcOUfi4vlq5KwbyvqYBwpYxUpgYAOHIIzX2oKD3AfOPAGeKrQQKJ8WyM7Vgv0oCBOmk
	 wzGckenw5JmNSzDB33aJaAPQr+dMKyGSjOXj8S+pbGA7Fc4NfVLPz2ledxp3+U0CQrRsc
	 njEoy02ianngiGf+f0B0wJFVDy1LUpawp+XMqkgZ4Ij0+kpc8rdpK7KC68wC9eqAvVpEH
	 FEgYZaTuUgjLYU4MLQS3uU0RxnGZouJMB+20g6JCiO49s6PAPDWDLjAM4a3R9HJawiT/T
	 WINZCWDyV02QJTon729mnZphZGsO2w2BJPGZ/rzvgqdOkEnRbjnlLh2Q5r1Tp0tdAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n2RXlMpl;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2A5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n2RXlMpl
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so15538685e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798039049; x=1798643849; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
        b=n2RXlMplIbeg/D+BJnBVAA92eAfthcq0M5b6jc1ap/wR/ia6do21lhW2VzTFeSBwCb
         9MeblKzHO5iIAIVHKesI2GYTLXKyT/8dB/Rzot1X9Pa/MM2cEzcdFgL4Vao6Z6+5JRJd
         7lwd8bBCvfVzY1etDPh4tOFPmiH8TPvNIVrgl0jN9b494G9OeKlYyZ/0lVSBrSuMdWfS
         eq575OtOmPWmW5fSBnsHp6WHP4eBHd2qZL20sS+ke/Y1UlevLYZtRpeIDM4tgPa1tP6b
         /cmKxv0lcQuBDWXR4aAgXhMy9xmN2ZrVRQtnwFpGDf4SAabdD03zfF6Uguw7s4nWDFSE
         FVdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039049; x=1798643849;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
        b=v0bueHlyXndatGnN8ZxYkHE3TGryIGdI2tdPfRy4RMldDfxOXzGBPA67V47ppyTjtx
         cl9WhjslbdZhOz2gugfCB9/EqXSKoAaZaKnQOkxQ07wHEzaDKWqkFIbbfi/ovcQcfN+V
         EMarJp2Fd2LdXf3FngWDgDRsK0nKG+IOx00r95zE6F+kvFIGY3OQ/SSym4LoXZKzBSwz
         3RNc0VwbN/7++I7k280zweumhBNbg3AtgLpXmc+M/SRDufZyZNwOA70kG+wrn0cQdW4n
         HK7vjWzDzMJ9Fj2QASVQ8tEhDonqa2CnJz6+MouEbYGEyiqNuY2x7PZSITkLklttV85F
         8qCg==
X-Forwarded-Encrypted: i=1; AL+hErGFnYydEc7uFw2Nzmpur28tiEZwqy/cNwltiMJuRhi/xu/srcfVOSuXWd8x8gScKbOppEo0nG51MCyL7EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuxiVF0HXxzMlwwM8f+H2pMTX/iZtFEIDlRo+ls7XJ9IVLy8Fa
	d5pcRVoMMeVbIJbnjcrL37IP8r1g/bNSgYEIEZS/tx4lMsKNXAMt1+Gie0CWYeYUAs3axxprlN9
	nG9kCHmad
X-Gm-Gg: AZFdTZerKtIZ1uu92TtgkTTds4XUItPT2wtbO4roVfEAW0FknLHXBSfjbLyKFBmBYab
	cJhHcrqsMv3sghNZF6VzWIWFY4nlBl447GZwAKlHg9LdgIMudzBz3JNTBYe73mMfzCB3TEEuBGh
	Ce+5mgYhVeyBpAf39eke5e5s5ZOyQQXaOpLjGCKF8uviENJM0rpmsB7TN1Tw8Rj4PORBa9i8m5d
	ppDck9MKeZM1K3x0KJqj15GG53ooJieZ3PGThtEnvYlp1EtDojiWwkBYea7RTu4PLZVlDwlTCLt
	CscDE8KPk+urDNXaTiNaeOzmSYaK5T99eQ52w/7jlhNKQ2hSiqCOWWc3U1aYz6mrDV4DzPFEQP7
	LNKTyzKMvqaPtlbi3aC7wfQxRRDcIAP68vUAR+yJSC1Kz98SmKOqOAzPlatz0A/SYP7QkzO6jrE
	EBHuHylzpkuYhMAeF3hUrgmwOj11oTzf19ZQdb3PLYNAZZH2/ITp2C0FNEG/ohx4uxyLuRflIi1
	ld9mLTnCCkPhh0O1TszAeTNgQgtknbrlMAvvFuKrE1QwJ0o3IqINu/nd2YpB4n2NxopbhHnOpNi
	F+ysfZy9r3PY41p2yZnMzR6jn8jbGi6bjk0cgXj6ANNFF3Exi7wZkLCfKA8mG1w0gBkWyrpsF4Z
	PxEOFSd9UL/wV3rYtPAHm9zbBcYHQ4SqUSqADm3czwcRiZgpFsBPT+mn93rMWO558QKis6X9BeT
	AaIyef+DKqlCEYaQq/e/zQiXA=
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr111107715e9.14.1798039049274;
        Wed, 23 Dec 2026 07:17:29 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:93eb:9a9e:51c8:7407? (p200300cf57139e0093eb9a9e51c87407.dip0.t-ipconnect.de. [2003:cf:5713:9e00:93eb:9a9e:51c8:7407])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm293814865e9.2.2026.12.23.07.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:17:28 -0800 (PST)
Message-ID: <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid
 namespace
From: Alexander Mikhalitsyn <alex@amutable.com>
To: soovwv <soovwv@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov	
 <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn
 <alexander@mihalicyn.com>, 	linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, 	stable@vger.kernel.org
Date: Wed, 23 Dec 2026 16:17:27 +0100
In-Reply-To: <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
References: <20261222145312.54636-1-soovwv@gmail.com>
	 <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
	 <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 23:40 +0900, soovwv wrote:
> Hi Alex,
>=20
> Thank you for looking at the patch and for explaining the problem
> with
> it. You are right about the capabilities: the owner of a user
> namespace
> has them there, and that is how it is meant to work.
>=20
> > Imagine somebody privileged but sitting in non-initial pid
> > namespace and
> > holding nsfd fd. With your change it is now blocked.
>=20
> I see your concern, and I should have mentioned it in the changelog.
> As
> far as I can tell, an nsfs fd would still work, because it does not
> go
> through validate_nsset(). But a privileged caller holding a pidfd for
> a
> target that is not visible in its pid namespace would be blocked, as
> you
> say. I do not know of a program that relies on that, but I have not
> surveyed userspace.
>=20
> May I ask one thing, to understand the design better? ee8323fdc827
> and
> 0a5864ad213c return -EREMOTE to such a caller for the namespace
> ioctls
> and pidfd_getfd(). The pidfd_getfd() submission left setns() alone
> because it requires CAP_SYS_ADMIN over the namespaces being joined.
> Are
> the existing checks considered enough for setns(), or should the same
> rule apply there in some form? I would be glad to hear any views on
> this.

yeah, and I've even replied on the pidfd_getfd() one here:
https://lore.kernel.org/all/3e4103cbcf7b76535e2f957762174515ef00f08d.camel@=
amutable.com/

And my philosophy remains the same - pid namespace is not a security
boundary and adding checks like this just limits ways how people can
make use of pidfds. For us it's cheaper just to forbid everything, but
we need to remember about userspace consumers of all this APIs. ;-)

If you have a *real* security argument why we should forbid this -
please give it. But I feel like you just trying to follow an existing
precedent and I'm not even sure if that pidfd_getfd() check won't be
lifted back at some point (if a good use case appears).

Kind regards,
Alex

>=20
> Best regards,
> GeunSoo Son
