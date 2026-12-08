Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716473;
	b=yc+Qk9iMusPnIHsTQNKqCAG/5+MUSgIMEKlWGiIr43QRF0GH2xIyHhhXhgJUCDQVS0ne
	 SgGYR4XrLfM/3TxNAFkZe9rPExqKP5DQvTqbY+XxcOtoEYwWeS+Z17s+0ili5tfz5PTmJ
	 dBrnZJekIAh+vz9DjEtFu3fg+JX1ISbwBql6950aQdtHy7OUcL0gQFoycbuYwhE2aatTF
	 neaHDqCJGZBE7va3l8qPqHEzKJVdYfnTxOQx7SueQBVKTqvmHkVqIejhERm4T4ZPP3WON
	 gJrYvw/5QF74ngARB12zlTZSA6VYoQbf3Ih4XGjH9IJTM2LaOuIbfS2jb7Zpx9HUdPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
	b=S1h8paP6orEGf/afd/3s/BSFSoPJUlMZArFJl292rIIBYpG6NGlf069urU/mZ8T05lyD
	 h9SHKhTf/YR0HgBTaDsbRMNaqwe/Md27YHLqJK90f8uv2uRBzQC0UoMTMvA+eYPaEzcAj
	 lOT7loSSKf2/ZqG6OmcWhloZzX/ei7s+Rh5jxz3f1GD/Swk8EJFMxuWmbSSCC5HyBosGM
	 jJYaDfxLIADB0rksD46DS0imECauzh8YVKqqoQImlxkODOpgu2ivrFenqLtLn9fbjJEHg
	 pSg0S7dpMj5Ln+4wPN10KR+bBi4DfbxRK4VzQ1H4WwmPZ2SRaGBBnxTCD9nJ9yFVR8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gY98oSMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76762606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76762606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gY98oSMx
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so616771766b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:54:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716472; cv=none;
        d=google.com; s=arc-20260327;
        b=OKLRhzbDTzLnAlexkApR6j2N4fG7EkLkQE63HpO/nfzb9N9ezsMWMYrmoQ8HDzJ2QF
         l/6FmvA8Ynvg2aDKEPvXVnMWC3eLIRJ77pVBRhmQoyrULTvo3faVfv5Q9vyub5o/073h
         bjKhndlrRTuQgFKk01yLfjaQPrMOpAC0BWEsBrYvzvOkN9c/GobAXRyQtCtyM39j0eL8
         whj1XqkdmIvShU2YZwhABdQ3qMgVo8H+BIADuPst0USQuw9o434XIdP05hPTpqGA0dvw
         F2n9H72LMmz0nzCpXBSeSG/nZcBLErKgh9LbPofJ9bpBsC1Vtu1/dfaQfiUx/fghjc2n
         shFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
        fh=AhOzP2mpNa1TlTrxNJXR41bwILFTa5NfmzqXeaT6wvg=;
        b=SARWlgRYEZJtZJ9mFQS9H13aGu66EYTdKNCsToqKCVQgAFH+ZZ2gV3+hfJ75niuIKL
         8Ab9FF5GhCLaZkicyps5kOhLHSbw6fLWGAnx05/wsiMFKKfgvaIQcv5o9/r/CNDq7x5o
         N7qocsmYWfHxiY6O1owqJTMwM+/c7cUlU6MrfraDDVS6GiVMIRkIQXAQ1hYoOmuyfK+e
         kHbndD5Qxeopuq49pb69qZIEe+Trt4/HM02FxEN8kShu6R4kdJ0Jeri9xOnwpACLRJNr
         9zkZfjlFIczOAGHXikHLor6/sl/ldq3t0TJZcSXHpmefMqLGkKMQRjnFGz9MheFZrApi
         F9+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716472; x=1797321272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
        b=gY98oSMxq8uHcWdJAdbUlQLBsavc+g6eJ+wM0kj3uw7Kufjo91ZziUSO+aDXhYwzXH
         +IUUHr55+VOoFyxeJ+oKTC85UuIktloLBAiTdyPAxrq08kZYqQ+0jzBPsz1igtFnYfmV
         0edKKOSTpr806XicKlNfrkub6Qa7ZCsYhaXPt+IWme8Pmh/UyrsTZaXbS5FiHugfJqJZ
         rJMgzNVAlFRwiwZdfd3j5XQJ6MrIrbCDFqukWGQN5PaUnXcc2ZVy7VX/COaupuvt0+t3
         RPOxMkAQhFVmdhjiXWkIQWIj7VwJ2ACH76wSm6gEKb5pIG3g4iAjPvJNoz+svrq45YvB
         Va5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716472; x=1797321272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
        b=nCnYnNbsPHTadVwVeGgfV+aCpZf9r2IeRbKtusb4wDeQvrbFz8IcPAEiJTq0bNpPY5
         hm6R1g9rQrGNaWM6YqQVwDVUlj4X/Qg9zu5Sl2IVHiAFuR+8VEzrT7i5FGyTMgqTp+Sq
         0Q7EwDkKqSLcjc4iazjLAZK5daahfDx/zChzvSDPzLldDhMHqpBjGpDJDOTkWxDcNQBC
         V7DZTbiw26PVggj/Mkg4HzIMGdBVvjcLySoe/wRlSc0HWYOxE2rLgetggQAnK6x4TmNQ
         3OCTU2YULOYLGVoeeFIBkh8OGe45rU25BzhBtRu2sUNH3l8MWoLMyWs3JGdhh6nBQ8lU
         JkYw==
X-Forwarded-Encrypted: i=1; AL+hErFXY5TTGmF5jn0CX1WYz0ludPSafI6LjKyStNyOwoied6sORolIGbAXIuQUYSpLfpLRQxvG5hUCS+OIkkY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t/XBNqEKQiJUGx+Y1GANxs9CFQJAI7YND6AYK7b88jL+TemhJ
	r6/ID3mCKbQyzrpGqE6uy0wb8x26JclAwg8tcDWPCTfDcx3CRlPdA6eqLtcwEh8VkkgcsBklkCc
	1JDFn3mfrj7tTRLSvjlr48mc/oJu3e3g=
X-Gm-Gg: AZFdTZeet1qiQcA/uwoQn12rrj9KxKbkYK6Tj6mmLPr1gmcY3ScLtq5KNHEUspcy3XI
	TW745h9Ia9l9XBE9bI51+XSP8VbBg42q1FyH6+W7cb9XqxSfG7wiXTlf4LRUGJHosR/bLhCMrHy
	iFat04MZDMpCb6XOX32biHtelaCccDToBqXEmxkswVRgVk6dKL17NmWf9nYpV2F8ralnuV+LJds
	qrsNsIOZ3ymGxLc2Gy8a7T1awrZXyXdDolQ5Hz8NROMsOmlGpd7hYJphfoxCeKDRzV06e9lCC/E
	tHoDV18H2iAkIac4sSJJFT5eql+txfug20lYdhKIwI5/ZMUtFIZrXnizeHPZT/izWoYy6PPFHCC
	4R7oIRQYVEVB9jBqmbIXTxepjpXjP4+lj0flCcxzkK2/3CJioFM0wuipWJNyQtXn8GCxuTJUjNh
	gohoqdmpV9P6tiKBQvzK/ECZ5gU5XjXf1VxW8P4LUYLLci
X-Received: by 2002:a17:907:73c6:b0:c40:80eb:c543 with SMTP id
 a640c23a62f3a-c5261eca96fmr795325866b.4.1796716471678; Mon, 07 Dec 2026
 23:54:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com> <20261207-alpha-rpcc-smp-v2-1-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-1-12c3c524cf34@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 8 Dec 2026 08:54:20 +0100
X-Gm-Features: Aa3M54pnvgMdxJz3-22OUZltahCSqhL6_ax92aUgGuof86WSfkCJC9uoC0z2RZQ
Message-ID: <CA+=Fv5SqRtkoPm-gEa0djT-Lsjs_6zwZO2MJ+msP+uxJGJmzhA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] alpha: Do not oops on WTINT that another CPU has emulated
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> Where the PALcode does not implement CALL_PAL WTINT, the instruction
> fault handler overwrites the call with a no-op and executes an IMB. IMB
> flushes only the local CPU's instruction cache. Another CPU that already
> holds the old instruction in its Icache, or that faults on it at the
> same time, still executes the CALL_PAL and takes the fault. The handler
> then finds the no-op where it expects the CALL_PAL and calls
> die_if_kernel().
>
> Accept the no-op as well: the call has been emulated already, so return
> as for the first fault, and IMB to drop this CPU's stale copy.
>
> Fixes: 7f3bbb82e0c3 ("alpha: Primitive support for CPU power down.")
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/traps.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
> index a4209bca3806..e2d37585cf1d 100644
> --- a/arch/alpha/kernel/traps.c
> +++ b/arch/alpha/kernel/traps.c
> @@ -215,6 +215,9 @@ do_entArith(unsigned long summary, unsigned long writ=
e_mask,
>         irqentry_exit(regs, state);
>  }
>
> +/* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. =
*/
> +#define WTINT_EMULATED 0x47e01400      /* mov 0,$0 */
> +
>  static void
>  handle_entIF(unsigned long type, struct pt_regs *regs)
>  {
> @@ -235,8 +238,16 @@ handle_entIF(unsigned long type, struct pt_regs *reg=
s)
>                            the insn.  */
>                         unsigned int *pinsn
>                           =3D (unsigned int *) regs->pc - 1;
> -                       if (*pinsn =3D=3D PAL_wtint) {
> -                               *pinsn =3D 0x47e01400; /* mov 0,$0 */
> +                       unsigned int insn =3D READ_ONCE(*pinsn);
> +
> +                       /*
> +                        * Another CPU may have overwritten it already, a=
fter
> +                        * this one fetched the CALL_PAL: its IMB flushed=
 only
> +                        * its own Icache.
> +                        */
> +                       if (insn =3D=3D PAL_wtint || insn =3D=3D WTINT_EM=
ULATED) {

This makes sense. A second CPU can trap on the old instruction after
the first CPU has patched it. Doing the IMB on the second CPU covers
that case too.

> +                               if (insn =3D=3D PAL_wtint)
> +                                       WRITE_ONCE(*pinsn, WTINT_EMULATED=
);
>                                 imb();
>                                 regs->r0 =3D 0;
>                                 return;
>
> --
> 2.56.1
>

I confirmed that my ES40 took the WTINT emulation path. I couldn't
tell from that boot whether two CPUs hit the same site concurrently.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>
