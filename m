Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136529;
	b=uK/zVt/hT7KkZD+v2wrLsEnYbmbptTrj/ABOsKkoKDCX44DZ/TqXnZi9efX53dBmvd1P
	 esihANq/v3Pw/P/V/QWJ4Ka4PwJ6hz/VkR0sfbfZfH0QwWI5ra/j/N+gQ1/qyDt8hNM4/
	 eAgoLZ37sp0AYgtxe6c3BQZOwgOMgIVTpNKW9odqdTep8xeaG0yLr0E1kkW2zBJ5UyaU6
	 cc0W1SzgX0nXsusw8Bj9GU5Jvid7oARUmD2azK6aNUjyzVekT46JMkEDldS7pVHOoOwXA
	 Z+KpEpjKxYCB+54cX3Kwg8goGZntZtcdmVM929n/9lCJ24xcx3WadJx0wHKW1RO3F1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
	b=euoKKQdiQcEzzURNhcy+mQKH7kPq4c5qfDXL7po38r75yMNc8o9zboMjtAbFahQasJcq
	 z/7a9yF1lpTfoqKVqeYYKYUgvythcd9bMTfsqHO8cM0UG2f6GKTtJ1wsyCQETRK9TUVB1
	 eyozJY/kO3uaOPwTJCUmoCDA2Jfi3aIApNoguM5liYSirn49A048z7buvDt9jJzcaw4pc
	 RTSDBW1+PSsHvrdcYYaxBOGpAzn+G0GMETVpJ6vo5k6jLaEUKDssspUuWDrAgXWoFnK+n
	 TpCEIJit1ftKlvxnhkNmOIzsmxHLW8mi+ie7CG4IWZ1eWMTtwsh01M8m1M3UgGYQaNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Shzfk6fl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0458606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0458606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Shzfk6fl
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70bf1671c21so6784281eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:48:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136528; cv=none;
        d=google.com; s=arc-20260327;
        b=ow85XBGAItcCvItV5Q/m/MAwiKU+6gpb/bMf5oSA14lvwM3jPca/oy5KEjEQH7egcA
         pMG2SJPRUtR4Nc1OenRlS8ipgNRxoSaBSBwiIeGoftd1q8Txta5ymidOC7oiQFBq3Ing
         b4M8E2FkFw9jC/BxU1xoMte9eV+Yt40S4hqubIT2Ksfe6pxM+qop2QEAN0nNuImYbpbq
         SpQP1Hl25xpMCxVSwDIuFCLck71ZfHPEiLribfpoN0NsNpLQa4eANVEN7Smium1rQsrK
         KQ7E64K4PaA1Dhs9dkd783MbixMIU9rUlsT2o+8jZOLVVk8aEZqUxTJ7goUlWjr1e0eF
         w4JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
        fh=Fcz2ayefY1jx4bmXzuyyY8m3AI/+88PtMvNXuK07gcY=;
        b=IyNwkf8mM/2t5T+XkA3vOmfzIqqwVghDqQAFMHZyC6Epq6XIk88riFOzuydl4q1ycx
         a0sqN+nkpHEVEwM1Uhh/wJePayvXWMkuAgWbdBduYfAEDMtQzj1MxwApSQWXIT0q1bIK
         eDJ7Kb+eEHvVxKEaGve6zHAcejP/lxiDFiwuWK88+DPq6wwT3Zobh2bcEpXNNnWC1ZY+
         hhdH3k0KNy8sFFzZrfVmixgJZuXp4ncvmsUylmUP+iMF/L9coIVD67S1sGKSkclzwcrM
         h7fxSGHtgenPY5jNnfCFN4LalK25Qxsz/awxhMPbMjBg9NhPTWuKXb0JEzyst98aRtWo
         yDUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136528; x=1796741328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
        b=Shzfk6flNoZ4p3Lk6K0l7FCZKbHb0BCFQKXwg+2LyB2Wx1msCldLNFUKrvMZuVBqfY
         Ip91nw0SMD00LtIslVubrt4JzNsz0iVhHDAFgz41655D7XPvCVgSSvcthSFRLV05ixKk
         MIE5obv/aOA8i91DHrVaawz/E2hzcwcoPmIJa/EKLtQOwL0/OO0p3stcC6PV0tJVQQ5/
         BjXeFIUsb2UScTMEYXxXbFGGH7uP4ktbQs+zSDvtBowCIQS2U5yeyTwa9g3skCZXOasO
         5pwVCi7WTOcYKMn7+WyiwzoxtbVMn4CiC/pw4lxa6vKDltvtfinzB/jaUPdWK6NMdEDM
         yG/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136528; x=1796741328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
        b=FxcyPYFaT1RNza1bfV8Bm7BfC3LHRADgch7Gwmh8j0ikSu1EZhPv67EJruNLW4Kggh
         e01xjyZ4G9KtKk5iKQEfZGXWGBgHVaIs1HV3JBZtxAv1SXqBRERbVsr1qn+kKNCZucS4
         0pszsbQZXprU6J89Ly6SF6TxngcuAuXpPYygcnlKMJAgTT2aSAuw7dmDlFQtQmyoXNcC
         P/eRNtsuYosbolHMUpSjjcHXSr8OQDkvgdOgUygboT9fAOJCgjGQ3fKIqIkb5Qa1HA/B
         En36yEfB7nJ5SuSY+mlw064GUoZHQXx2Q3iUpH+/++MpDmBap9NAvHEFCsOeTHDB2cWK
         7Faw==
X-Forwarded-Encrypted: i=1; AL+hErFkXw0+q0a6i2jxSjCAav7uZsN3DqlahIx75uyAqocrG6nnObdK/uOc46Vfb1cAluJLm5Ira5HyatRFL5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZB9JfC4L0OvPVWwPogF6nBDlkvWEa+ohP4g2HrqjSG3zIAC3U
	8jJD353hilzgA/V35gVx81uUUQbxnPnZFjrvxubUF2N6aonXETEhXL6SgG2XqIEPFx+tMg7JCW1
	2PfVd8SOrxFGsVReZi1mk/7BclkKABa8=
X-Gm-Gg: AZFdTZfj/2NcJbu0b+tXwKIdM+H/r4Qk8HRf6i00+PV6aPULsRWGtf2SzCPzPr4dK42
	1lzuBFgaGGWlo8EmwgT1WF8g16A4yLuzVFQ1pjRyhEcWbJo+tTqZa4OqwJs+dHvX3LXpvG3yJZl
	5DizXUrdQjlfkDCg0dM67XpvyUfXErCUOgSSFqzB47tMNCWe69Ph8OE5uo3aSBTvSIUmaY7oEXC
	vrixUfOxqHSP8DbjKTJVzvqeZvYtf49kIJyvxlBG6FhEKCNwaZkSjArO5ngdRJxwwuu6RDxzgbK
	stJyjhaNOC8CR2iWQ6PQynJWb9gEb9vFQ2kxZCQfiOCcvyhrQwkRRCapKNhrEXPEgWClqQn4M+t
	7+HWONCHNyeb9qD/LQ2KNs8PzJ2uE5oTWRJSkzj5gslu7BPRDJsu0VjyWU1ZebKgw3Ta/ZGvj7x
	iI8XabSt46Hr9LaFewUXWwIpSVQ58YKU8=
X-Received: by 2002:a05:6820:a00a:b0:6cd:3fdc:5ff6 with SMTP id
 006d021491bc7-71b395c20b3mr24316333eaf.71.1796136527427; Tue, 01 Dec 2026
 06:48:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com> <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
In-Reply-To: <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 1 Dec 2026 22:48:10 +0800
X-Gm-Features: Aa3M54ofKnE-aDUG5QwzvbMt6NMLM81HRn97fhcLKh8DIv5iRg-aSLGIsBmOw38
Message-ID: <CABOQOSVMBQHnZRzr38pe8we9QReYgPvx5v3=JgxGwy4LyeJAGA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: Linus Walleij <linusw@kernel.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 21:49, Linus Walleij <linusw@kernel.org> wrote:
>
> Hi Jie,
>
> On Thu, Nov 26, 2026 at 4:06=E2=80=AFAM Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> > This is obtained from the vendor source code where there is also a hold=
ing pen:
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-hea=
dsmp.S
> (...)
> > > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int c=
pu, struct task_struct *idle)
> > > >         /*
> > > >          * The CFE stub reads GPIO GeneralPurpose after an interrup=
t and
> > > >          * branches to it in ARM state. Clear any Thumb function po=
inter
> > > > -        * tag and complete the MMIO write before sending the wakeu=
p IPI.
> > > > +        * tag and complete the MMIO write before opening the pen a=
nd
> > > > +        * sending the wakeup IPI.
> > > >          */
> > > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbox)=
;
> > > >         dsb(sy);
> > > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> > >
> > > Have you actually tested *not* changing this code and see if
> > > all CPUs just come up? It should just send each CPU in order to
> > > secondary_startup_arm like we want?
> > I traced the code to drivers/irqchip/irq-gic.c, since
> > arch_send_wakeup_ipi_mask will eventually end up there.
>
> Yes? And it wakes up the secondary core targeted by that IPI,
> right?
And all the other secondary cores too. arch_send_wakeup_ipi_mask(CPU1)
wakes up CPU2 and CPU3. I tested what you had suggested, write
secondary_startup_arm into the mailbox before the IPI and the router
crashed on boot up.
The reason is because irq-gic's gic_cpu_map is 0xff, so IPIs get sent
to all CPUs. I am not sure how to solve this without a holding pen, or
bypassing irq-gic directly writing to the GIC registers.

> > Since this platform is booted by the CFE and not using PSCI, I decided
> > to use the vendor source code since it looks like the safest option.
>
> Don't trust the vendor code. The vendor code has signs of cargo-cult
> programming, and you are carrying it further.
> https://en.wikipedia.org/wiki/Cargo_cult_programming
>
> Try my approach instead.
Keeping writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
crashes the router immediately, because all secondary cores get out of
the WFI loop and run secondary_startup_arm immediately.
> If you don't understand what I want you to try I can send
> a patch for you to test.
Sure thing.
> Yours,
> Linus Walleij
