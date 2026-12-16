Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446053;
	b=EnbgNTlMPwVKzXMM0qaJLWQc+eb2QJCQHZWq0MrzS+cDjL1lPQ0nDzCthWXoBlXbKkvS
	 PwR9qBK09APes1g+y8wqJtVrqKiztOEnnr8kg8qgBqc+sGwoYr9+nah1YlHJubRvAPUOE
	 qwSykx6R+Z4hb+ObXHXLmHRRltltgR8rq0U/hTMYfi4qZJSh7SRd94SkC/mSuO4+38KBc
	 b5K+O9e9cEDu0aVMNslym71HxMZWjOplabKaIgaMRu2JH5coocLjNlLGpjU0nEw7DTky8
	 wfNDnVo+dKQysfnW9RtTRixXNr30oQU+/uwBq5FxAaXzMLLPPfEXST5etrWjcwpAx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EyhBwJwAfIS03H2n28E2JMNyEiCCZumWMxBvDty0W4o=;
	b=Pq1d4Ovc4bww1FN0yARzn8UAqHZ1vxrFJZgKHAmU+W7bNKBjxbzUa69qS4eD8s1zke02
	 5a9vALOXrCjkqaRmu/5SRXj8ZaqqGspO7OfPMrrOKYFI2SEBcsEBQgilQ/7Fze0FWI7Uo
	 Io9hf/7fwgveNsJxCcv6VESDipLj8rlJBQ9qYv8SeaRnojar2ObMIUR52xYWXnUUFrFOk
	 5IlBXosehprlgcFmHmcvecRg8VkqR2TxfR93pjWpQFwHKATObwcCsFUoepL1aOi9fS5XS
	 nISJLmJGbDaeg0/pVBLX3UcWBoQj+i9UHF7T/AFwB5hqvRyACKzKIbJFmMHysXxyoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpQTbqch;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBB7606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBB7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpQTbqch
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so634280f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446051; x=1798050851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyhBwJwAfIS03H2n28E2JMNyEiCCZumWMxBvDty0W4o=;
        b=GpQTbqchfZUF0pxJ04CaXkSKsw/LEPb2LV4ZmfoWQZKAhjpj9dhSCNZljY1Z/1H+3P
         8WF2CkiYIuvcRxQ3JDq/jXC73N0U0OMJOQtzQL4+R48FMMWQN7E9qGTIzoNxiJSiJZIc
         neE6W6vy/KkxRmog8ESTMXjo4mwUiYfEIxAnfgmqITCDm8SPDH+K6liEhZ/ZadRdy48g
         h8aVZ5sbasfMN/gxomPk7R3Wf+gNQnkwdASgy9SFaCKItmFCY8Q/bBci6oZPjxdA+2jC
         mo5V0YtpdXpQ6E6BNJ0iSu4fT6xhXidLEqkt3eZtngaSajtcdoOk/g8G1oFTCRK9C213
         DRHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446051; x=1798050851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyhBwJwAfIS03H2n28E2JMNyEiCCZumWMxBvDty0W4o=;
        b=XFLzzrEc5kNTBfk8JQzd5JFIMCwis35VNQ6h8S+jLs9cczQSfLrm0fftbr6tZbMCA4
         I5AxgxpBo+SQvYs58GlsSSwRoNVSE7MmJJXTzo8Qtr/APp0N43GYVpahHTZ1ZOVjGx+w
         8UvGX0m78P+HoIISPZsgEKgt0KWia80ohmIHK/DE+blmGLtXdbu8ZSrTuKigcqwMAU3f
         tLntequt18uP0NE3v3PEyJJMBBzvm0hI9DJr1niubXjxbTMxtMJqbkKh4zuJM3jyBmRe
         EkyDzCG7+0VjHtdgJhVjg9sva/pBCn5+fb6Dzjowb7+EvtMQ1r4cjeWRtqdVvPjNj+Kl
         zUGQ==
X-Forwarded-Encrypted: i=1; AL+hErEqlsFN1F4PPQiMQPM5ShYw0lgfpRBCSzurFFEj9XmaUWmpQY4Uinw9m6+vVkpPHWzydboc86n92Ukn7Qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XrYiT2qTzdMDrCVAcUO8YIJEp0bDGA78GiWU8RgRrYEzUKkj
	i7HVb3IbQ/gO9Fi/ynO6NKtALGEMgF+He3k6xhNs1pRg2vhgyFAHVgAY
X-Gm-Gg: AZFdTZf7P+IQTF8/RkFutNw/4Dnb9jC2TXYfZ0MwXczixLO5IBcXniPz4CBQHBR8rDd
	PD+FSidtXlzef0E3rjHrrYyJv3sbR/HAJ9k9U84hkFS32f4BNegcqDonR/qkzypoIoj3FdKY0Vd
	osOpYxCBb9Ym6gZOUmIX9lOXN4CAFmTUlI2DnyHjIVSnpEN7F0iat1W7lFqDfyHbwZkHhk5OvQB
	MePj+bdywP92AEI7R2xkqAqtBwQ9jk6Osikyk8/cyUsbFwX9jzS0WxNXXqcMbui80TjwoV5H4Y+
	9iZfwzIPpcC8KNKJnlZpr2R4uVy77XEPHFVsfq5Q/nxnawHK3jcFOv8vzYwTfMnxdadPekep5fr
	TEBUEJgcwzBVmSMUPMx20XKdQagw6LaDGJiKKJcGz4bRcv6j24UfnjWuhNR0jBDrcf/crF/SeVS
	W3m5N3f78xrj/7OQte8I4JOHR8AurdQbrwrq6+NfBQhAPmZBWG0tXu3jXxX4naC400gniuykNzR
	sSk9PHpZeyYlU3t3OYCfFTXp5jrv4iesfUN7FLcfk8+zBDSZYPf6TCBT2uDl4Fhadi4gnPn5Bi2
	rzVu5R6R9+18mjpBvjNeT4iUE3NUGqvB6F+x8mKMcTaITSOyzbqdABj1JubTpTmrBEHw/C6MKOp
	JnXrrqUEqmTU=
X-Received: by 2002:a5d:5f81:0:b0:4e0:2b75:635c with SMTP id ffacd0b85a97d-4ea7f47ef01mr5993988f8f.16.1797446051392;
        Wed, 16 Dec 2026 10:34:11 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm7990027f8f.56.2026.12.16.10.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:34:11 -0800 (PST)
Date: Wed, 16 Dec 2026 18:34:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Uros Bizjak <ubizjak@gmail.com>, linux-kernel@vger.kernel.org, Ard
 Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, x86@kernel.org, Alexander Potapenko
 <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov
 <dvyukov@google.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments
 to stack
Message-ID: <20261216183410.4e29c3a4@pumpkin>
In-Reply-To: <CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
References: <20261216152913.51fb22c6@pumpkin>
	<CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
	<20261216164631.49f6b255@pumpkin>
	<CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 09:57:07 -0800
Nick Desaulniers <ndesaulniers@google.com> wrote:

> On Wed, Dec 16, 2026 at 8:46=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed, 16 Dec 2026 17:07:15 +0100
> > Uros Bizjak <ubizjak@gmail.com> wrote:
> > =20
> > >
> > > I will submit a GCC PR for the issue. =20
> >
> > Thanks.
> > I looked at doing that but would need to create an account.
> > You'll make a better job of it :-) =20
>=20
> My hope is that one day, kernel developers just start using the issue
> trackers for the toolchain bugs they find (rather than cc'ing folks on
> threads and expecting them to deduce a sensible bug report).  Christ,
> if creating an account is a bridge too far...
>=20
> Is it a matter of "I can't be bothered to leave emacs" kind of thing?
> One wonders...

Automatic account creation for gcc bugs is currently disabled.

David
