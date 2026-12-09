Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801672;
	b=mlmipGqKB5AJyLW4u2Si9PkhCLnA5s39rLNesL88eWxW1M1MuZacTpEHVboweAOEzxuv
	 GINWBoOJNzMt3Tp/P1wwtNV2/Fv+nudiMD0L8YKsHt+y7CEb+TWDCi9Q6YLW4BIMoWuVC
	 hNFP/vtUjveKAoTu+A6Zn5df4jUk8fOqwhWKbYqVMFUw3FLZoLRLvGmLhAX1szBSzBvqY
	 BrFXRY+sFquN/Jz8R1Ac4MI7gaFlJkl0qG/GmWQ5f/GYLTISKB0bNGN5BxPV1uIwNvh+A
	 56Dq+Knsh1TR7zOnZkVBKUSOR1YBofbGhk63PrgvicFoYv8aeNKhHlu27YQJa7SApAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1xYt359h8hitFO86A0rI7T1klbP4YJTJ6yi37PJAdBc=;
	b=jGFyS92E5vuyBTtyCfpHUPh2LI9Fv9FnYfOEN3vCBLWyquAr6AUtrwCk/Oet4MyClFgJ
	 OHS7TB5Ll3PRfO32FRvjuRvbdqJVIdI5zxcPNPdIFl/lJfVKfQ3xSbs8NURT1VDzIE9Di
	 cfYAAJ/94qda24s1+6tCTe++UWuANQMqKUIMPFBJFkyN+Zvq5VEtWGrfNB94qS5lZlsCt
	 b7tdtXnt/07PuU5S0GiJtXZwHKjGoydo3sITw37ARmzSZLfKlTVoZZCRjz5owvu2tdszM
	 QLayLjAhNz1mNDDAnJDt72TDwp9x0ep/fNQvbcsTimDW/QV2vjJlFobQdF0vUi79B1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nearthlab.com;
	spf=pass smtp.mailfrom=nearthlab.com;
	dkim=pass header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=V8fbFvJD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BEA606A6A6
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BEA606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=V8fbFvJD
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso198055a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:34:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796801671; cv=none;
        d=google.com; s=arc-20260327;
        b=nz69XzSNnnxaR4pcYFTJry2Zjqard4FcRjS01A94oybn4v/6A0KJ9+w5uRI00k6M1e
         p+rzWhNTt1+nn3B/8gxDAv0eztVdYOdUJFS9MxXQYImLmEf380nMnumwBsFdlbDuW2Kq
         y9aut2d54vBJqYmV5IfTQT2rdmnKK8r0Pr9ZgpNMDD5KXyITKxH4V1jFrTb1G3q9GA6U
         mWssZD8AVqwE6o1i2ASeAogbAtBQ3i2OIfm8GgtokzmNSHr1EWqfCNNUSSO55r38G5iO
         pAF1Y56XFlCg8sTXgeE8dLTMmYZWciG1KmsJh3UwpBZY80hzEfblahK9ILWsWf3NYwUL
         puUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1xYt359h8hitFO86A0rI7T1klbP4YJTJ6yi37PJAdBc=;
        fh=Z0NGz4vUnXItqoaiSRoAoeSv2U/wk8YHD7c7BViax10=;
        b=kpMEf419Rr2RnJsw8O83lIx1jUT1mYqKWsHEwPXj118OMdVmmz24e20mE9OP/ZMIMd
         aZHG6BOtirYft7ARuZ8f6D93h8KrLfaO0jgx4JkbBBTd5iF8wx+q87YAySYfluqYTC7X
         HK2ToM8OvuHVn5byc8Y+0+ld+5wHWP/vtxxESrrU1DJAUYsDjUDKj3vfX7O0XNpd0KrW
         Os0hJBUvpVP7JtBdYVkkU570hTQX0bbUhyw4DHOOMOJG48Qw4swoIrbdK37dB6dUpYNu
         eQXP4WiaS78C4drrG7arbYsYCJidVDcOUjenq5SiwOv2bw6TITQ9Pr4iE/C+KvcrFK76
         a7Ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nearthlab.com; s=google; t=1796801671; x=1797406471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xYt359h8hitFO86A0rI7T1klbP4YJTJ6yi37PJAdBc=;
        b=V8fbFvJDDXr0axe+DO9dohwGudrBpv9xQ6VEvwHThVHLx+Pyj31yPGSHNHh9dx4aH/
         duQLyE1kVtE/aOfTZ6qoWGJRp4TVxkHK2S8nkbfpuD+hpzuIK76K6qsurnz677/yCBrW
         rYVE/wCejs1IjqrRY/F1Y5X1JdcLPKHzh8OV0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801671; x=1797406471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xYt359h8hitFO86A0rI7T1klbP4YJTJ6yi37PJAdBc=;
        b=i+PkG++DElMgN6AbVoOB0fz/OKNSRJLnLlaQYScHPSiC06BguMbjiceLUWuK5qdoWU
         NHL2aLDF/7upOO/EeCGHQ8/vjBfHdfclM7ta4hoorXpvM0pBRPVcckPAwm0qi8BeUs4j
         QFy8j0lfSkT/WsCio2L/hMkIE8T1ImjfGk8GpEOMiNCNGdiOnXp8J6ww+AUW9Sg/aChN
         9PqzPJ5Al8ReHFyy9f7Fw5l+vB53KzjmP2CpcNtl0a6mybYZ7AJJGwugTLeV3BWTfqvG
         BNTzJefpqrbELW1eM139PARB3RTVPRVAb2Vgqs+iv5n4o0RFCvZHrgWEFwEjyNCWKFnu
         QPnA==
X-Forwarded-Encrypted: i=1; AL+hErHObUFZpXu3Gpub8Uz7Lqp9fF08WAd18G/ukWdm71NAKsHVLBdAhiu9fkkyx+I3PIoDlFUCWIAXO5K5pSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIK5u7s4hUKW6skqO7VvK4bDVQrTK4YB1G19hYFSbW5qlDNx6R
	QYTwBVRkxOS8zR8pfktkCmQj64/rPpDRpaWqKo4t3RYw26zjHnDsWrbhiL12HlnWv8XnEpwe24y
	ApnYtLbWAs+KIdWQQMQNWehq+GaTpwnD55kpwv+vrFQ==
X-Gm-Gg: AZFdTZdAr96BJUU+3qZd7/7ZwHUBmkqjmOA8lRTyDUS5EjzC/E+Jcb8DdzgHsmzoJkX
	0s+W9EHeT3aKfa1hDHDfxd0dP2+8nJvOXrmv0HKNJXWwFM/5i6dSJ/jyehX/lNjbQHl2vJz1Gac
	9CD1WNRLObXXcmFI48y5sgVIVcuvXwfoouQJVlHby4JXBrC6moudZtk7Sib5E8QuiCgAEbSbnoU
	K/2YsLZ4VPI5gy3EQMcLhsknmsvdD2uixZ4TYLh2fKnLC1eWiOB40Q2fS0vmN72fHs1r8ylIMvs
	aGPAkRf4yDpENyh5rcdWxMAaAvn7l3LARt4qk0svah7cDMJPFJ+Kyevoboje3mTeLYTka9OQjOq
	V6Zw0CCnOkwBtAdC/MckZ1clzJoYCrIpDdDKPggXHMG46xWSL0ES6IcCe2IFTBv4NeP6/sPvfKw
	==
X-Received: by 2002:a17:90b:2710:b0:3b4:1bf1:988a with SMTP id
 98e67ed59e1d1-3b86f752a8fmr2016054a91.55.1796801670624; Tue, 08 Dec 2026
 23:34:30 -0800 (PST)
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
 <87qzg2r6vg.ffs@fw13> <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13> <87o6awkdw7.ffs@fw13> <87ik14kdrf.ffs@fw13>
In-Reply-To: <87ik14kdrf.ffs@fw13>
From: =?UTF-8?B?SGFuIC8g7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Date: Wed, 9 Dec 2026 16:34:19 +0900
X-Gm-Features: Aa3M54oQb12IAMTVPd705ayqpEX7WKNFVtuUohaPKPe-J7WwfKapXoYf_Q3Fxp8
Message-ID: <CAFg7d9YRORuJUWvscC=RBRxdtZmvRQQE2BcG-L1=WoG1Tg2T4Q@mail.gmail.com>
Subject: Re: [PATCH v3] PCI/MSI: Enforce power of two allocations for MSI
To: tglx@kernel.org
Cc: helgaas@kernel.org, jim2101024@gmail.com, florian.fainelli@broadcom.com, 
	lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, 
	bhelgaas@google.com, bcm-kernel-feedback-list@broadcom.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	inochiama@gmail.com, radu@rendec.net, zhouchaoyong@ruijie.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07 2026 at 22:00, Thomas Gleixner wrote:
> V3: Use the actual correct version of the change

Hi Thomas,

Tested on BCM2712 with rpi-6.12.y (6.12.93) and KASAN, V3
backported. A test module requests 3 MSI vectors; 5 loads with
PCI_IRQ_AFFINITY and 5 without, on each MSI parent:

  MSI parent           report   with affinity   without affinity
  brcmstb              no       5 of 5          5 of 5
  BCM2712 MIP          no       5 of 5          5 of 5

Not tested: bulk free on the brcmstb path. brcmstb on this tree
still uses pci_msi_create_irq_domain(), so the new branch in
irq_domain_free_irqs_hierarchy() is not reached.

Tested-by: Sangwoo Han <sangwoo.han@nearthlab.com>

If you think it's appropriate, please feel free to add:

Suggested-by: Sangwoo Han <sangwoo.han@nearthlab.com>

Thanks,
Sangwoo


2026=EB=85=84 12=EC=9B=94 8=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 6:00, T=
homas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> PCI/MSI supports multiple interrupts. The hardware allows to enable up to
> the maximum supported number in power of two steps. Quite some MSI parent
> domains require power of two allocations for that as well.
>
> Device drivers do not necessarily request a power of two aligned number o=
f
> interrupts and on teardown the PCI/MSI domain the core code frees the
> interrupts one by one, which leaves the unused overallocated vectors stal=
e
> and unusable in the MSI parent domain.
>
> PCI/MSI-X is not affected because it allocates vectors one by one and doe=
s
> not have the MSI requirement of consecutive vectors which all are based o=
n
> a single MSI message where the device MSI mechanism indicates in the lowe=
r
> bits which of the consecutive vectors to trigger.
>
> Fix this by enforcing power of two allocations for multi-MSI. This requir=
es
> addinitional changes:
>
>   - The affinity spreading must take the extra unused vectors into accoun=
t
>     and initialize their affinity mask with the default affinity mask.
>     Otherwise the interrupt descriptor allocation which copies the masks
>     would access the mask array out of bounds for the extra allocated
>     vectors. This is handled in msi_alloc_desc() to confine the insanity =
to
>     the MSI internals. The PCI/MSI core still creates the affinity
>     descriptors based on the number of used vectors.
>
>   - Free MSI vectors in bulk and not one by one to ensure that the
>     allocated space is freed in one go.
>
>     That ensures that power of two allocations in the MSI parent domains
>     are freed in one go.
>
> The downside is that this approach uses a bit more memory for the unused
> vectors, but the upside is that these unused interrupts become the target
> for a spurious interrupt on misbehaving hardware instead of triggering an
> adjacent vector which is owned by some other device.
>
> The extra allocations are unlikely to exhaust the vector space on CPUs
> which provide a large space, e.g. the ARM[64] GIC variants. On vector spa=
ce
> constraint CPUs, e.g. x86, this is not a problem either because those do
> not natively support multi-MSI. On such CPUs multi-MSI is only available
> with interrupt remapping. Interrupt remapping itself is a memory table
> which is sized to the maximum supported vectors of a device anyway. The
> actual vector consumption of the overallocated interrupts is not an issue
> because unrequested interrupts are remapped to a catch all spurious vecto=
r.
>
> Fixes: 4615fbc3788d ("genirq/irqdomain: Don't try to free an interrupt th=
at has no mapping")
> Reported-by: Han Sangwoo <sangwoo.han@nearthlab.com>
> Reported-by: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
> V3: Use the actual correct version of the change
> V2: Use nvec and not nvec_alloc for memcpy() and make the
>     affinity allocation depend on CONFIG_SMP. !SMP kernels hand in NULL
>     because irq_calc_affinity_vectors() is a stub so the whole thing
>     can be optimized out. - sashiko
> ---
>  include/linux/msi.h    |   28 +++++++++++++++-------------
>  kernel/irq/irqdomain.c |   13 +++++++++++++
>  kernel/irq/msi.c       |   48 ++++++++++++++++++++++++++++++++++++++----=
------
>  3 files changed, 66 insertions(+), 23 deletions(-)
>
> --- a/include/linux/msi.h
> +++ b/include/linux/msi.h
> @@ -161,29 +161,32 @@ struct msi_desc_data {
>
>  /**
>   * struct msi_desc - Descriptor structure for MSI based interrupts
> - * @irq:       The base interrupt number
> - * @nvec_used: The number of vectors used
> - * @dev:       Pointer to the device which uses this descriptor
> - * @msg:       The last set MSI message cached for reuse
> - * @affinity:  Optional pointer to a cpu affinity mask for this descript=
or
> - * @iommu_msi_iova: Optional shifted IOVA from the IOMMU to override the=
 msi_addr.
> - *                  Only used if iommu_msi_shift !=3D 0
> - * @iommu_msi_shift: Indicates how many bits of the original address sho=
uld be
> - *                   preserved when using iommu_msi_iova.
> + * @irq:               The base interrupt number
> + * @nvec_used:         The number of vectors used
> + * @nvec_alloc:                The number of vectors allocated. pow2(@nv=
ec_used) for PCI Multi-MSI
> + * @msi_index:         Index of the msi descriptor
> + * @dev:               Pointer to the device which uses this descriptor
> + * @msg:               The last set MSI message cached for reuse
> + * @affinity:          Optional pointer to a cpu affinity mask for this =
descriptor
> + * @iommu_msi_iova:    Optional shifted IOVA from the IOMMU to override =
the msi_addr.
> + *                     Only used if iommu_msi_shift !=3D 0
> + * @iommu_msi_shift:   Indicates how many bits of the original address s=
hould be
> + *                     preserved when using iommu_msi_iova.
>   * @sysfs_attrs:       Pointer to sysfs device attribute
>   *
>   * @write_msi_msg:     Callback that may be called when the MSI message
>   *                     address or data changes
>   * @write_msi_msg_data:        Data parameter for the callback.
>   *
> - * @msi_index: Index of the msi descriptor
> - * @pci:       PCI specific msi descriptor data
> - * @data:      Generic MSI descriptor data
> + * @pci:               PCI specific msi descriptor data
> + * @data:              Generic MSI descriptor data
>   */
>  struct msi_desc {
>         /* Shared device/bus type independent data */
>         unsigned int                    irq;
>         unsigned int                    nvec_used;
> +       unsigned int                    nvec_alloc;
> +       u16                             msi_index;
>         struct device                   *dev;
>         struct msi_msg                  msg;
>         struct irq_affinity_desc        *affinity;
> @@ -198,7 +201,6 @@ struct msi_desc {
>         void (*write_msi_msg)(struct msi_desc *entry, void *data);
>         void *write_msi_msg_data;
>
> -       u16                             msi_index;
>         union {
>                 struct pci_msi_desc     pci;
>                 struct msi_desc_data    data;
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -1614,6 +1614,19 @@ static void irq_domain_free_irqs_hierarc
>         if (!domain->ops->free)
>                 return;
>
> +       /*
> +        * MSI free() operations free the interrupts of each assigned MSI
> +        * descriptor. Except for PCI multi-MSI there is only one per MSI
> +        * descriptor. PCI multi-MSI free() can be done in bulk. If the d=
omain
> +        * data exists for the first interrupt, then related interrupts m=
ust
> +        * have domain data as well.
> +        */
> +       if (domain->flags & (IRQ_DOMAIN_FLAG_MSI_PARENT | IRQ_DOMAIN_FLAG=
_MSI_DEVICE)) {
> +               if (irq_domain_get_irq_data(domain, irq_base))
> +                       domain->ops->free(domain, irq_base, nr_irqs);
> +               return;
> +       }
> +
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c
> @@ -62,6 +62,28 @@ static inline int msi_sysfs_create_group
>  static int msi_domain_prepare_irqs(struct irq_domain *domain, struct dev=
ice *dev,
>                                    int nvec, msi_alloc_info_t *arg);
>
> +static bool msi_desc_alloc_affinity(struct msi_desc *desc, const struct =
irq_affinity_desc *affinity)
> +{
> +#ifdef CONFIG_SMP
> +       if (!affinity)
> +               return true;
> +
> +       /*
> +        * The caller initialized @affinity for @desc::nvec, but interrup=
t
> +        * descriptor allocation requires @desc::nvec_alloc size.
> +        */
> +       desc->affinity =3D kcalloc(desc->nvec_alloc, sizeof(*desc->affini=
ty), GFP_KERNEL);
> +       if (!desc->affinity)
> +               return false;
> +
> +       memcpy(desc->affinity, affinity, desc->nvec_used * sizeof(*desc->=
affinity));
> +       /* Set the extra over-allocated affinities to default */
> +       for (unsigned int i =3D desc->nvec_used; i < desc->nvec_alloc; i+=
+)
> +               cpumask_copy(&desc->affinity[i].mask, irq_default_affinit=
y);
> +#endif
> +       return true;
> +}
> +
>  /**
>   * msi_alloc_desc - Allocate an initialized msi_desc
>   * @dev:       Pointer to the device for which this is allocated
> @@ -83,12 +105,13 @@ static struct msi_desc *msi_alloc_desc(s
>
>         desc->dev =3D dev;
>         desc->nvec_used =3D nvec;
> -       if (affinity) {
> -               desc->affinity =3D kmemdup_array(affinity, nvec, sizeof(*=
desc->affinity), GFP_KERNEL);
> -               if (!desc->affinity) {
> -                       kfree(desc);
> -                       return NULL;
> -               }
> +
> +       /* PCI Multi-MSI allocations must be power of two aligned */
> +       desc->nvec_alloc =3D roundup_pow_of_two(nvec);
> +
> +       if (!msi_desc_alloc_affinity(desc, affinity)) {
> +               kfree(desc);
> +               return NULL;
>         }
>         return desc;
>  }
> @@ -1333,20 +1356,25 @@ static int __msi_domain_alloc_irqs(struc
>
>                 ops->set_desc(&arg, desc);
>
> -               virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_u=
sed,
> +               virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_a=
lloc,
>                                                dev_to_node(dev), &arg, fa=
lse,
>                                                desc->affinity);
>                 if (virq < 0)
>                         return msi_handle_pci_fail(domain, desc, allocate=
d);
>
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               for (i =3D 0; i < desc->nvec_alloc; i++) {
>                         irq_set_msi_desc_off(virq, i, desc);
>                         irq_debugfs_copy_devname(virq + i, dev);
>                         ret =3D msi_init_virq(domain, virq + i, vflags);
>                         if (ret)
>                                 return ret;
>                 }
> +
>                 if (info->flags & MSI_FLAG_DEV_SYSFS) {
> +                       /*
> +                        * This only exposes desc->nvec_used and ignores =
the
> +                        * overallocated MULTI-MSI ones.
> +                        */
>                         ret =3D msi_sysfs_populate_desc(dev, desc);
>                         if (ret)
>                                 return ret;
> @@ -1610,13 +1638,13 @@ static void __msi_domain_free_irqs(struc
>                         continue;
>
>                 /* Make sure all interrupts are deactivated */
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               for (i =3D 0; i < desc->nvec_alloc; i++) {
>                         irqd =3D irq_domain_get_irq_data(domain, desc->ir=
q + i);
>                         if (irqd && irqd_is_activated(irqd))
>                                 irq_domain_deactivate_irq(irqd);
>                 }
>
> -               irq_domain_free_irqs(desc->irq, desc->nvec_used);
> +               irq_domain_free_irqs(desc->irq, desc->nvec_alloc);
>                 if (info->flags & MSI_FLAG_DEV_SYSFS)
>                         msi_sysfs_remove_desc(dev, desc);
>                 desc->irq =3D 0;
