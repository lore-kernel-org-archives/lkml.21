Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947655;
	b=z4xgV/VmKSu6z4JXZOzqV7eVYbSVuDD3gs5Bu/RkzcCyRTkf2UDmY+Oj2UnBRqykB+XT
	 adX6sm4IDfjz3ZsJUZeTjBYqN4nX5Z5gQfCuXCjgNwFja2vY2Wzf7Wn3fY7fz8Mn2an9v
	 anJ+qHc4yH6+sXPPK/k7EncHiWqJG4szkvMN2nWTKcj/wal8w/2gEaRq8104ouxz+B3j3
	 fX/MOABXxkpmfttih4mc8+Wi3nVjGmwTUJIBDk76t4cG5MIOfaGNRaWolmEJ0yOBILB+K
	 p0R2B0sP2Pg4zJqmQxKpteO5riGvFKZ49ehtzfN9nJA90VU2Faq+6BR3qLO6NnUFAyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
	b=exQhsNUD+zWyYSAIccaCM1bhaXWfW9uA8M3pJL45El/Zp4tNtXXL74lJuPFOytaCkbBu
	 GprFA7WnoWsl27JcuyClvG8LpdRIZwCSyo/iGI0FeYYzpm10z+qIr1Y/enrwvCk3APdqe
	 xnkaXuvtpA3uebFsWrSE8BBbchRpNozBFjjjkNihdh2R57Aj4vOg/xb24NmVA0WayFsjQ
	 7dSQVRgE/zd8J3hJ1qpXknq1rlhGao0hUKFeXgJkM3kUI4g4C5+uY3ucKjyGVm26qeXol
	 O9fssnlrMKBtcQuBURRwJ1dyPLGj0iIZCyTWmymVatw2W2G/PUUIsXKl743ldTIJ7hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hu00zCCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D945606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D945606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hu00zCCz
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7bf894fecso12739417b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947654; cv=none;
        d=google.com; s=arc-20260327;
        b=fP1S5AQ2pcCNCa4Bgqwml360ciFSV1UPZrrrjmEFvYcDI+o4Ke5GeDsm45a451BTq7
         T0gGeYfvk9e/NdqOw/ZfwoW97lUkXoExBEJ3faFvLCCjB8JT5q+hIZDVyu7wO9OLiO/Q
         u4ALpTPtx5mgm4PIqRtDU1G70szQ1DDLfH8J+fPr9vmJ7lzjEVorzMgLB6d/YeS8kT91
         ptj3bz8VPuvKsiFmiRAJkaenJ5DWa63pUuS+KOvHMLHS1/kZVygF36KFIDK9sA5VSsp1
         R+1t9lnlcR/QIYplqEmWUvZyF5/nL9/L+OGmMmk0dOlfbDvwaVf7WfQiwesz2L4jD2ov
         2Cjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        fh=2BspRtrVyv8PFWrqr9QQFKeyLGryZU9HTfj3HIAnIZ4=;
        b=TecnWiGimhjkP9HZiFlUyBckQFEJZG91h/pQXsLxCMTU0wYOcmUchW3xKoN5DFS5kA
         GsjlF7IrNTtXY07+atNCfcW1HCQ/r2fF20A1JvyGyZzpWXV6sgsCqrorH2hqxEuMazCZ
         9Bfl1XvXBawt8/XdIvweLzGpRRPnUSPnhB+7iTdh+I1zAK8H0j4tXUfm+hzFCTc42mqn
         JPqoBjLdh8EktfZiKR5qQ52oaH7M7caDchnvG3W7M+4jpsJfeoxPmomuZHL0yHm/Q4EW
         to3nloktx0A2mfMvm5ZK0YtH3+rP8d1+G36d6xUI8Nfndewe1Ek0SACwDxqpGwSM9djU
         pepg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947654; x=1798552454; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        b=Hu00zCCzQPvWNmv7PEBlqRkEUZF4pj5rbQWbJMyshy8zuo04i4MYja4xiCj8oRqjz3
         nmJWMqjp2Aek+bQ2GCrqaXAWgxUZrXSNWIqQSnL0hB7DcMKxH165Brn7lAHfBvlp02DA
         QcY+7t8HFiclS0Ql6SBtIlRufj/vQiNwFjZxSLijiLiyWnReJTst55oTqPwbdmUfWJjt
         IlDVAKMNv+64XGe8m1G6jPU5R0H8gikj74H229aIhZi6T0202afTJGeDjF5j64cKVg5h
         CahRGXxQYn/dFvu2GycUuOBhB8mJmyPtCF3iD/7r0utdIp+mpvFIP23lp/gzVWevj3Jv
         vvmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947654; x=1798552454;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        b=cqxHqK2ETwnlkvuTMgrOE5buz256da4JsyUoEh0kC7pIrDDUw/6QV816Q927jO6CLX
         /JdximrDKztIz0ecLzV8OEWB7dJorvPZ8PWR8u4z1EfX+8zWAPfqZpaCIQsgPsu/0kEv
         bv3L3FXyRbVQR8isKVJ2h0urDgprQnLH+JSUt9j67PLKEtEfZtqZFUCiXxyuWHDu6oFp
         3HS3WJmR1Paz5kL9ohWGeYRqGYayJ3+x0RqT/NQ1zt84tvXBXJ+LaCxSyS/UFm8EWx6L
         AjV3Kdw4fMF8sJ7ND7CbQL8AHbK1CamOf1LnLQ2kEE7cdOAoXmpMK0gAGpR7rue7jkk1
         bDZQ==
X-Forwarded-Encrypted: i=1; AL+hErHIvXOgYG2SX2IrBgZYIYDSzbvTazq1YaPgd7SB7pwtEBY9QCXmde6A3xlsDid8kZtPJuF+Uca+PbEkE24=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF4QtlYhgsaAt2OMC/l1+HBeWOhqqGBPIlzzUd6a3Dz3IXqoh4
	28cOxgbhI8MpXCU7hDVdktywQgmH83Rlc3lsuL/KCcypofQJkp0eQ7/mWiAE9gsVPalbArXQyiF
	6ieAtjTvGTEuIfpZ+ulyvQz1tUh/PDhI=
X-Gm-Gg: AZFdTZdcyEWnDDKpU1ilXeYF2e+BHBvRoJn6jwXfAH04Ib94vu4gVt3R+CPH1gIO33O
	YPkwRu3BA+RwLff1mOUaNKQXZU9UqidboSLOMP5nSak8vkGk0fcIWS6f0YC1PdlkGvnyzlBxZ+z
	7RVEsFmQ/eneWQM1SgermSaNmrNWvzT6tF9X4vzNMS35mmx4s+hjkpgU7k9lNJr/xmfhCniwrkR
	EJ+S6D9tXJDBoY/y5CpguieDv9x/G+FcTOOBFHyWKFrxPLsgsQW5hxeqXm4orGx+oLIDf2lKHXD
	IWweLrzzq9eWSwvHwoQG3LTcXQ197bNa2akToPLjeXnNsrGh+LB2xlLWi9k3ur1ZG2FGiEvRPGa
	b1NP2eMKxPcH4DBywEevv2DWqrEtqikWw4o8bUvlrS2mcM9q7SLSraI14
X-Received: by 2002:a05:690e:47de:20b0:680:46e4:1df with SMTP id
 956f58d0204a3-6820eb2200cmr500756d50.21.1797947653925; Tue, 22 Dec 2026
 05:54:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
 <20261220153856.26124-2-davemadmaxxx@gmail.com> <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
In-Reply-To: <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 10:55:22 -0300
X-Gm-Features: Aa3M54oAj5JAccGyHFx15jhdoPspN-oQ3F4XucbYPsnklSn1z-O8SLu3T0nPlQM
Message-ID: <CADy8qZhQa+Fvhf15q4RfEKDz8Jr2-Z-meTsWocVie=NiQCpULA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values
 in smp_prepare_cpus
To: geert+renesas@glider.be
Cc: magnus.damm@gmail.com, linux@armlinux.org.uk, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Geert,

Thanks for the clarification.

Static analysis flagged the missing ioremap() return value checks.
My intention was simply to improve code robustness.

Other maintainers have pointed out a similar limitation during early
boot. I now understand that if the system is already compromised at
that stage, the patch does not provide a meaningful recovery path.

Please drop this patch.

Sorry for the noise, and thanks for your time.

David.


On Tue, 22 Dec 2026 09:31:21 +0100, Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
> Hi David,
>
> On Sun, Dec 20, 2026, at 16:38, David Maximiliano Hermitte wrote:
> > In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
> > ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
> > both mappings.
> >
> > Check both return values, unmap ap if the second mapping fails, release
> > the requested boot memory region, and return early on failure.
> >
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>
> Thanks for your patch!
>
> > --- a/arch/arm/mach-shmobile/smp-sh73a0.c
> > +++ b/arch/arm/mach-shmobile/smp-sh73a0.c
> > @@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned
> > int max_cpus)
> >
> > /* Map the reset vector (in headsmp.S) */
> > ap = ioremap(AP_BASE, PAGE_SIZE);
> > + if (WARN_ON(!ap)) {
>
> Please do not use WARN_ON().
>
> > + release_mem_region(0, SZ_4K);
> > + return;
> > + }
> > sysc = ioremap(SYSC_BASE, PAGE_SIZE);
> > + if (WARN_ON(!sysc)) {
> > + iounmap(ap);
> > + release_mem_region(0, SZ_4K);
> > + return;
> > + }
> > writel(0, ap + APARMBAREA); /* 4k */
> > writel(__pa(shmobile_boot_vector), sysc + SBAR);
> > iounmap(sysc);
>
> How does this improve the code?
> If any of these ioremap() calls fail, the system is dead anyway, as
> it ran out of memory.
>
> Gr{oetje,eeting}s,
>
> Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
>
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
> -- Linus Torvalds
