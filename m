Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164074;
	b=mEaZvLj/9Ag/W5F3vhtC+OYLcDDaDeoVnGaUDbRHENuOxVdf0aJLnfFcHiCfQfcCSJ0C
	 MbMFTF3IMJpajuwQbxnQ0FzTT6lGHwpmj2O2vQCF8JtmKrEdFnkZp23zw2HZNfI1Jj3MW
	 /bcCoeW54kgbNUNnwfqjgNIjA0kn9+RqVXaKsGCwmKfRFT7Qt5AOqEcrhqF/BX7iVJc9H
	 9lUJOWSSmmTbduwOnMHrKE/qkwORtSqe7fX8UNCRcRN6Q5DFgWNf1loZxySIv2JW5tuJU
	 TqL+kWZNcq2c6Ow7MYGKe0cki1tMYcQZ++8y1tfmrpKe3Un/g7Ljf8v49XmtIYkBosA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
	b=3HCNI3s1NCVJvh+AjNcJlF3knqMMIkT26MIft8qnrmLrKcagRcU3eCRyrOPdPxqFgNCY
	 4Av5Lzzr+VRWXP4SNzgMC/AAK4qzlv9AvPnQ9i7PLBLrohFL2EPIZsHCk8gwg4K/cuGbk
	 Zpm1x8yL5X4RlmdsBHf1S2L4JCThrxA5dd5IOdtc8hXdEFVt2U3bStNkggz8IUEZT8b5X
	 EjsOGzF7G8eFuuaonm30OV2jieEnLc7wEy6+23sds+0ryO9yuVut7Cd6C831RQeNAsQIR
	 bKDIMXL726AcP20zLSDW/wdWjk8Pzxrl5mEu4thIJtbx7eGTdSRNyHEmMzKIIvDpkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3FE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so10720933f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=W7ateiUw/FUsAdT4l8ZZDCo6yXOsUnbWw9sScsflcQXdy1sXI0letnYUT7YeUybec1
         Qis0kb6FLlE/+GAWEycv0ioDDrXdFY0UpG3LElk6bwC7910ksLvreHaubkJ/4WGte4Td
         Odj197C/Hpt3p0bbl1hkHwmizw53c9YAhaWlBfexxrbc+mCN0TimiVQC6XYxNW6c3T3m
         KFpRUSOmZPrGnMDl2hieKFxPRMsYIoDxSB3xRqAF+afmdAoyDx6aw1XYCWsra//o+154
         Oy0x559mw4xf/2Ywll3B6MnRmdW274rFzZN4jTfEZOiQyQngkcRbTRB3yD7NGRgjcaUq
         8Wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=VXZR/B894IaDPiBfWNYgQpT/cN/ayFhnK6v6GTm05Fp+kt70HnensEuWpUL2WJi4Nf
         zSux2nwzBCKEhqNNny8Uhnv4mSm36nmY2Hp75uS6C2XNcQHIl8Ithb9hOLoeTER2aR9S
         TwFwtvZwD8p5dVwR9kGmYNQ6vawvC5K4b+kPJ0ErAPeZi76Zjr34eRTbjJNPyqjMAMKb
         nP1ccfWsBgfz6JQ3fICVpdlXPC1oZKz+DSDuthnEkRIJKhF4kAvBad8MBSR5wuu57bD5
         sQZfne2Qup+ducZY07TKlkaYVoeAuzTNxYWFAlgdqnITCORaifD36n/H0SA+zYOSdJ2n
         xQQQ==
X-Forwarded-Encrypted: i=1; AL+hErGbM+Q+6YvXfcWYxD2ORslVOdzqMVsWpYQEVRpujfbPplFu46PLA18V0K7HzmH7ndAQ4pzPZepooZ6v/cY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b16IzmAlK+aFWoyqjaOCrYqnT2GRJoXgbJrHQoNYdR6OlbVeS
	kE3ghwIzcri3NPuewl+VzaBEhu5aQQY7hOGdChtIR13an2EkTrUl34+N
X-Gm-Gg: AZFdTZe4flbakQ7PWbhB2CXZZZiE4dj742xMzdCNUekxTPCYVPc1PUa1NlWnQicTGd5
	EK4F1H14yllh37ZMhpby14VxPe7RuZf9lokSO/90Yklg8rQiIva6eHOsaJxRPLOGzGwAypFA0SA
	/+SLIZGDfKnsLWFDxdY9E4pW4STUeCJG7UWyubttA4vFL62bRhVLlpVny/2+fLLwEHv8UuU+Gcl
	B5taKJ9wSNBuu07S4yM9Pn+V8ii1hc+2rWQ7UtvPzQnhEomSjnoxgbH1mcqDlPgf7vfG45VxIod
	nlBprhjcSiAvQD/xadLHhg0VuppJ5cytb12qMbIoqqV18u16px26VIWm5UeTNJ+r/9i89duRUUk
	DFws1NXQhNl0Tl4ZiC5IP3hSLSC5BkCk8cHOvp45iJQlKIubgRLhLIwE8lx33FEC/Ek4VUKhfel
	mC0zpHk1l7t8SYrsRkGNs5GTS43ZTixpahj6RTlOMFkS4tiBmcs4JTeA3dYydmJHpk9q+kFchil
	ag5LZXedEOaRzqS6E8MrKOT2CHeK+oJAPKkGVmkHcut/5fymocFLcJhD7JQ8vVHh9sVpBqulaW9
	koQoWGhM3WigjIdYgYaQ+CH5M7pLHluAfwMuT2Vz3Qmn5NVlfNL9zdrQZ/X0eAUp
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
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

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe

