Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121824;
	b=kWM3xz8dkgJ6/uDkFNC3+xmo7MTyWxDyQqveF0PjcHCjSgd2P2EFr36PMzb7u1ncA8V1
	 9dAnmc6Ppp9Q0fUBi72UGmHt4irmwcH2zIJKTETIr7Ghh6M+qQt2USdAG3QSWaigRX618
	 MIRWIbgNdOWW+VKOvSS0xLzFcPLsBfceHfmoN/7YaAIZxelsdOC56RY5VhbgvW1Fhnq/v
	 /C4/HZU/lxORP5KqEjJQptPi1q6P6fxJIpXcQeiYBegune7D2zYvDKhoCINL+B1EBJ7/C
	 QIED1kOz1Lnr8ZvXlPRmpAXv2+FFqZig3w7MHIjQByq+uycTc6dA3OY0rCawqsJeBLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
	b=PmrDud1b2l2UWtN/Zwu7toGDJKmGcS57oMwx8WpIdb0oOUeQUtZHGPLoaqnK0jzBQ0fc
	 71jVCfwMk4ZnSBz/fyLhJka8l3Npl3zQ2B0MUYH+Z8puv+yhtABqHdBV7J2wZuq19FeRq
	 9/GwzdEJEi1uJyJ2DoLSppTGSZv6we+HzIRk3293apChvPDTHpndA2R2zedWDxzgK4a5L
	 XMOh1S7MUvEZttGrAgyrV6QHKqA+H85PAioNPmwtIGBkq7839s4Zpwmx65/kRHRe5EXyU
	 pI0RfQUTrjxhzMemo4RdnEAN0AgEK5cQerH8PZbdF9pk+f47VFgLmZBkC4EheDrEvhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nearthlab.com;
	spf=pass smtp.mailfrom=nearthlab.com;
	dkim=pass header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=SSApTwMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67368606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67368606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=SSApTwMY
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso4643106a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121822; cv=none;
        d=google.com; s=arc-20260327;
        b=JfrPZ+u5Abb5ubYY/KFw6oCnd9ntxNRNELC2wbfWqMC5nepVzeu27tgq7PIJQdOOHg
         4ODbkSToiKqx2HN9LFbC2l9eG4+MGeGMFhX0p22Nw1DR8pm6+k+GBzKSOf+Q8Ld5UOvW
         Gf9sbMeFeJa0shGieQQtD1btZdxeW4a1jBmytGNO2y5yq3oY4dPgE31NOExvxtrfzSGs
         RMY/3zXtUXDBDFdt6rHe5p1P8jsCmHjRS3Y5FekgdPKhjf+WtdcVnxax9llsQJotNIzX
         bY0swiWxhFzw7mSM16ukK0ms1IoXtXbRk+DuYiDL1S0qREXLUvIQSSz28NGcRERfTVX7
         dJjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        fh=T35nqxY4GgnTJcgb0L1XZ+uPASI8O/3TJ+mmuVLP6SM=;
        b=QemRh6cZn2xvoUZclc+prIZT0aaaA+5K7MsHCXYk4dbaZcecSiXjIANLhy+XOypZgN
         o1m0yEnl+lG3Lf38oQFgkgPHoKY/lJ/ApIptOAh6qMwovYe0g9EF7B2gY1SQktj63c7Y
         saOgPEcUiVB4Yrh1e2WDDyXVZZWClkRlR/Lr00vs383I7aIQ1YwJ0vLxiPDlzMPyelA9
         x9AgeBSo2qZUm4NDWILifLwGfh4JAvzgqVe+4DNqrb5wZV3+ItmxomL1K0Ko6ykj75FY
         lgH77oA/Jhr7CvUf9Ar7q/xpMGlH5ouksTs+pBjb/fBaopKDOabdoUPQQqUUHtSqN4/t
         dnKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nearthlab.com; s=google; t=1796121822; x=1796726622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        b=SSApTwMYuFRFOHrirCe9SQckoP0bVDK6SP56lqaf2jJ9DKliddQhsiEJAqyCW+uSCV
         7xAOVkmEUWmjvkzA01t1RWh/afiWne7lktRmCA1hfmjDPA3R9rdkwnLD6NU5/BBz0F86
         qJTW6BtVg5WxBnFi5RmM8Us+0Mokkm59M/ZHU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121822; x=1796726622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        b=bHhXUWz7kJbv4CcLmwYalV1htU83Z/9EvZuGPDYy4l1eZcEiRpHVbMLz2WxuwvW2PJ
         ZOaeMa6pozu6ZuxiZThDBCYNjBEWxrzdy+bdZdt3k1Cg8W7NJoFkw0Ub93w/NBq2OW+p
         YkDPQQpFZzUoy6AErCty0wYqeSFND3I+fNEgEgb8rzSCmhyMmTKdIfK4ddxmrfCW/5a9
         FEJWA5F7TnW03swGDzFJujkjavlVNWuUZuJlN4U0HdwjILfF+Zpu+p/EW31lm6f6LMfW
         RiPH2kan1up1hBNCXg4PWzyuQn9gkmBt78C3kwv+zq5RfGbg2D+HSD/vY02tLyn6QZu6
         P+rQ==
X-Forwarded-Encrypted: i=1; AL+hErH7mQzyM92jEBe/4OXMTvX93zb66wpCiqO7LUrJCO9c5JKmh4b2Dgl3zdfhjZAgO9PnoomxWKHiFExXOkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tO4PaiCXyO84UpC+aJXF6W2HJtRDRgzeyhAhxpfpVDioyyDOY
	VpnNVk5etKbj8cChhLAcIcV4bkhRpav5cisGGs9pXW+PrSgiaXC6qzu2/Jeh2q9xlQQ9a8WwvHP
	DE7mggrFf7dMDrAecOzqTdhxsAQpiEdAeFAQb33YCFQ==
X-Gm-Gg: AZFdTZdV1Gup2zM2R54tFgeMHWilCmhc04gADm1MPdcjueHTThSNoXtQivfDcImPjXX
	f4tWT7oeI+Xgqms2xUPtcDwlKM/urji1IBZXtCH9OBKVMxDQw0hs/I8vKwuEHHawp6lTS+mza7N
	4BXWTgTz9QDLJqY86Eo7+aFGOBt4yRMzEaMntGBlnmeEFUQ2gE05OwZEHbNmkDg5oYpufQT1vtC
	xZsPwmijr+RI4PjA45QQqqn0MasGf0W17aTz2ufW1kHVnILpfCiajaD6y+COSMB28fKEbPuv74w
	oa2E21J5G08566yZk4eOpx2MElV68nj8RyuQ/Wb6j7fCBhvj6oSwNUKIsvrpZg2ZfJF1yEkOG1S
	Ad3aWVeFmyPzlaBzr15+xeL4plnowVolIg+vqXg==
X-Received: by 2002:a17:90b:5904:b0:3b5:aa21:c5d2 with SMTP id
 98e67ed59e1d1-3b5aa21c63dmr221479a91.54.1796121822330; Tue, 01 Dec 2026
 02:43:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas> <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13> <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
In-Reply-To: <87qzg2r6vg.ffs@fw13>
From: =?UTF-8?B?SGFuIC8g7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Date: Tue, 1 Dec 2026 19:43:31 +0900
X-Gm-Features: Aa3M54rz4T--aH-FZDu1lW0m5cwn3Q4EhTMxhl_OfnIuZpZKIu_OryPZzuYDMcs
Message-ID: <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
To: Thomas Gleixner <tglx@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com, florian.fainelli@broadcom.com, 
	lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, 
	bhelgaas@google.com, bcm-kernel-feedback-list@broadcom.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Inochi Amaoto <inochiama@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30 2026, Thomas Gleixner wrote:
> Gentle ping. November is almost over. :)

Hi Thomas,

Sorry for the delay. Some time freed up, so I looked into it a bit more.

The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
The Nov 8 patch does not touch msi_alloc_desc(). That function still
copies only nvec entries into desc->affinity (mainline
kernel/irq/msi.c:87):

  desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);

With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
desc->affinity:

  unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
  virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,

The affinity array built by irq_create_affinity_masks() now has
roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
entries, and the allocation reads nvec_aligned entries from that copy.

A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
this function, so it applies on top):

--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -66,10 +66,7 @@ static int msi_domain_prepare_irqs(struc
  * msi_alloc_desc - Allocate an initialized msi_desc
  * @dev: Pointer to the device for which this is allocated
  * @nvec: The number of vectors used in this entry
- * @affinity: Optional pointer to an affinity mask array size of @nvec
- *
- * If @affinity is not %NULL then an affinity array[@nvec] is allocated
- * and the affinity masks and flags from @affinity are copied.
+ * @affinity: Optional pointer to an affinity mask array
  *
  * Return: pointer to allocated &msi_desc on success or %NULL on failure
  */
@@ -84,7 +81,8 @@ static struct msi_desc *msi_alloc_desc(s
  desc->dev =3D dev;
  desc->nvec_used =3D nvec;
  if (affinity) {
- desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);
+ desc->affinity =3D kmemdup_array(affinity, roundup_pow_of_two(nvec),
+       sizeof(*desc->affinity), GFP_KERNEL);
  if (!desc->affinity) {
  kfree(desc);
  return NULL;

This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
matching what irq_create_affinity_masks() allocates for PCI/MSI with
the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
caller's array, so it relies on the caller passing an array of that
size - which the Nov 8 patch does for PCI/MSI.

I also looked for places where rounding Multi-MSI allocations up could
cause a regression.

With the Nov 8 patch, the MSI core asks the parent domain for the
rounded-up count rather than the requested count. GICv2m reserves
exactly the count it is asked for, so a Multi-MSI device whose vector
count is not a power of two occupies more SPIs than before - 8 instead
of 5 for a device that requests 5. I don't know whether this will turn
into a real issue.

The patch also runs the per-interrupt setup loop over the rounded-up
count, so the interrupts the rounding adds - the ones the driver did not
request - are activated at allocation time alongside the requested ones.
For a device that requests 5 vectors, 8 interrupts are activated instead
of 5. I don't know whether this can become an issue with any real
hardware combination.

Another way to pad the affinity array: instead of adding a totvecs
argument to irq_create_affinity_masks() and updating all its callers,
let msi_alloc_desc() handle the padding itself - allocate
roundup_pow_of_two(nvec) entries, copy the nvec entries from the
caller, and fill the remainder with the default affinity.
irq_create_affinity_masks() keeps its current signature, and
drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
include/linux/interrupt.h and kernel/irq/affinity.c stay as in
mainline.

This does not change the two side effects described above.

Sketch against mainline kernel/irq/msi.c, intended on top of the Nov 8
patch with its totvecs changes dropped:

--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -68,9 +68,6 @@ static int msi_domain_prepare_irqs(struc
  * @nvec: The number of vectors used in this entry
  * @affinity: Optional pointer to an affinity mask array size of @nvec
  *
- * If @affinity is not %NULL then an affinity array[@nvec] is allocated
- * and the affinity masks and flags from @affinity are copied.
- *
  * Return: pointer to allocated &msi_desc on success or %NULL on failure
  */
 static struct msi_desc *msi_alloc_desc(struct device *dev, int nvec,
@@ -84,11 +81,21 @@ static struct msi_desc *msi_alloc_desc(s
  desc->dev =3D dev;
  desc->nvec_used =3D nvec;
  if (affinity) {
- desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);
+ unsigned int i, nvec_alloc =3D roundup_pow_of_two(nvec);
+
+ desc->affinity =3D kcalloc(nvec_alloc, sizeof(*desc->affinity), GFP_KERNE=
L);
  if (!desc->affinity) {
  kfree(desc);
  return NULL;
  }
+ memcpy(desc->affinity, affinity, nvec * sizeof(*desc->affinity));
+ for (i =3D nvec; i < nvec_alloc; i++) {
+#ifdef CONFIG_SMP
+ cpumask_copy(&desc->affinity[i].mask, irq_default_affinity);
+#else
+ cpumask_copy(&desc->affinity[i].mask, cpu_possible_mask);
+#endif
+ }
  }
  return desc;
 }

The #ifdef CONFIG_SMP block in the fill loop above would be better
replaced with a helper or the like.

Thanks,
Sangwoo

2026=EB=85=84 11=EC=9B=94 30=EC=9D=BC (=EC=9B=94) =EC=98=A4=ED=9B=84 6:44, =
Thomas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Nov 17 2026 at 11:39, Han wrote:
> > Hi Thomas,
> >
> > Thank you for the updated patch.
> >
> > I will test it on the BCM2712 with the same setup as before and report
> > back within November.
>
> Gentle ping. November is almost over. :)
