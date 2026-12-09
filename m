Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837114;
	b=isIygYoS++5RWitJwmCXsWxmODO97RmHnVL7r9TDp67xq13JJUziWW3JvKuD0hDpkdea
	 YSSPllnWz8myadd5nESsr9PuqHhyru/l6imXX3LI4cviwu4Bi4SsjzOx4peYoX0pIFbYc
	 PiFA222B09haavYYTgqV1JCpmFypd4RVLVk7jxp57Fja60Ov2V51ZX3lZHOQh+YBApFN7
	 prkw8DPVMJGh0wq2rik9w2w6OquucDj55lcWRNSFeO+rwqQ1aowFpehDF+QdlaC5Y0ORO
	 4TpwPsbEH+ODyw7tvHU5rRkXIoVptGdo53gbjlSkG3E+1tj+rxl//I2xCt7MruNVjGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837114;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=NgOrU/OL0ZdDQy2baGUj9Ixy0fSEWt4xAQpIHfX2jT4=;
	b=i1+zT+CmAXXL7vshRYBvsAV1mcAF+wKZvhEi2Mp3oIFFzFzEVkHqWdPH7cIDJLz1BAO+
	 /3W6kJPz4eK0O1DRlvGv+zkdCmTf6ZtJlIzdv0VOtHzZLg/inKLaE4X0KL3scmGk29xS8
	 6voIY8a2wzVXV9RIrH36rpF39/R7KGzfowHEEDCr3PqTuYF1gYgi95EA/vbywMe3h5bza
	 DgBFRHJhxMMKyGm5UyyUQy+67lL0QIVCuEpPVgQiHteGkE5VJhwm+OI4fchAEmOonYNg1
	 9rW9USOp2ZcU00voiYpEADh7aXi+zYW4LSC4U0DEYq5V7a53hBMX+7lMPZ/6pq4/eLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PMNoILn2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Zdqks5bs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42070606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42070606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PMNoILn2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Zdqks5bs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796837112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NgOrU/OL0ZdDQy2baGUj9Ixy0fSEWt4xAQpIHfX2jT4=;
	b=PMNoILn251Hy4V5qLxdIXHeTZnee4kzmlTVkG7+SPYnyoBYBUytIGM34EIRzWYwKIa4Tzy
	YAI9qGPMVl3YoYpiHxKCN8XN5vbMtu9s+0hLwIoqERw/ztW8bap+uZLPktgs+5W3/8fr/x
	2NBsobO4el+zGj8BI4vbJdB+Ny9ybzo=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-368-RHHY3IR5Mo-sxU-hKXiVkw-1; Wed, 9 Dec 2026 17:25:10 +0000
X-MC-Unique: RHHY3IR5Mo-sxU-hKXiVkw-1
X-Mimecast-MFC-AGG-ID: RHHY3IR5Mo-sxU-hKXiVkw_1796837110
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c5cbc838aso21543821cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796837110; x=1797441910; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NgOrU/OL0ZdDQy2baGUj9Ixy0fSEWt4xAQpIHfX2jT4=;
        b=Zdqks5bsO6OTYwQjcGYB9hOfEs1vxgLx3uv7kEfEH2cWkYD3WQOPNEuABFQOj2GVpz
         jD6V7pgL7De3OsD59L26YXCIlO+Cag0oaD+LkNjMSnbDj7/iFu6TOpLANBjI1yxEtB+o
         fg9HG+zILSqtpJPnDLSCUPagYFsnVzxe7XMel8CdHeA2oL1GVTyAhzgYzHzDb4ygUAlB
         Huv3AhU7eu71WF6d9S2qbEWxIR0x88KcixslamPo7kmky6OhPJLMMLbUDanDzikS9Act
         IfS2cQ2XSObpzt4tQib/D+L3WUub3J5UkYobLZx7Baz477Q6RKTPhMl2CBUV+3imZSL5
         Vz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837110; x=1797441910;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgOrU/OL0ZdDQy2baGUj9Ixy0fSEWt4xAQpIHfX2jT4=;
        b=dOs8L8QASom0Wab7k8wnAqLjU+W1U8+8Z3Bpzf2mUhsWaaGIGuRpseJGZ0cWbbIGxJ
         pDZ/P3JC4zo76SBEnVO31tOXLjoQuCwpw+UDvvkUo0Ia61k2eTzCnaGD7e2AJmeZQhSD
         PokCnk6pZmg9m+YCMjD/Yh7+bU377c1PvrKsxTniibBtxviiFUHFzYaoCzv5cFaRxXu3
         CaTEttKvluuSlXilKqpzPtCrBLPGmneG570UPFbBwafmXPCDeba0Su+8y1GX2AOKRd6O
         BdBijFAH1N13XvpKuVPvA4EAI6cfWX3OV1E7FQtK6RfGjg44AmrYuxUcbIJF/5ieJX0j
         yMug==
X-Forwarded-Encrypted: i=1; AL+hErFtNjhhlZEYkw6iTzEJ6czlGelkoT+poKftWFsiGC+J64RkAq0gOYzSe//ZaMsCghnDXEF16Kq1XepPooc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc9u8wbQabBJz+jjMvnRGo+WIfdgBbhFmSATViXMj8wyfjiXcF
	E9TPJJ+G1eXmU95py6nxyzqdiy6aOojmhBl/A2kyX8zSXtt0JDBOzIE54We2jn0aurjRMm8CwLx
	8ZkjSvSLjG94NxyTtvvIzTAuFnAi/PMBBTLJ7glHvh5IRw7FtcHTdw3FTjacanVcU+Q==
X-Gm-Gg: AZFdTZfat86hPmwIP8ORXol5cKAw9qbSihblrySeBAOpqy/l3Zk/9g81GBGFNSWJIns
	rZnpneKSJrIJqSXzVxlVLD63r0gLE3KZdwyVoYUfNTTuPNTuhEZRBwTYXJSVIytbVIbrqPXon+F
	vyDH7xXakKdQHEIe4T4RlHzpQl7gu4JoSF1BNKlnN2B2EEUYESwX0KMJmSlrpR4zKz4nCmc2HGk
	kwXWAe9sVdCLXbxDeYOvmnG5lwKXbg4YIPW3iOWNYn2rPPOz1ubxSZXFT+8GeHYHE/WCWxqXr1T
	d016waliGbyJxurQU19Z333EdPLwMadaztejrxUrIndT5g7U0Qw3+1yFxjDs5wOW55b/5x4RgK9
	Q2s3QGkPxtdXyklcClnKMDWeUKzsWaO+gxMhGnpZBteJe2JtXpR3M6q4M59YEHL0gt0hcJw8tOi
	87Tepo1Fqo85apxadXeuHUHvP5Eg9gw7yvwBfpIWTBh1GaWGc/Uee/E8oAxh4UY6cPtPfn+SQ=
X-Received: by 2002:a05:622a:4296:b0:55d:2e32:fea0 with SMTP id d75a77b69052e-55e7da74da0mr51556131cf.67.1796837109363;
        Wed, 09 Dec 2026 09:25:09 -0800 (PST)
X-Received: by 2002:a05:622a:4296:b0:55d:2e32:fea0 with SMTP id d75a77b69052e-55e7da74da0mr51555241cf.67.1796837108664;
        Wed, 09 Dec 2026 09:25:08 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31484fesm22720346d6.19.2026.12.09.09.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:25:07 -0800 (PST)
Message-ID: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Wed, 09 Dec 2026 12:25:06 -0500
In-Reply-To: <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 12:27 +0000, Tobias Laas wrote:
> Intel Haswell client processors have two DMAR units, one for the
> integrated graphics (dmar0) and one for all other devices (dmar1).
> While
> the latter supports superpages, they must be disabled when the
> integrated
> graphics is enabled to avoid DMAR faults. According to section 3.1 of
> volume 1 of the Intel Haswell client datasheets (328897-010, 328901-
> 006
> and 329001-007), the BIOS is required to disable superpages in this
> case,
> but unfortunately some implementations don't.
>=20
> This can result in DMAR faults like:
> DMAR: DRHD: handling fault status reg 3
> DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
>=20
> Before v6.13-rc1, the superpage level used was the smallest common
> denominator across all DMAR units. Since the Haswell graphics DMAR
> unit
> reports SLLPS =3D 0, superpages were not used when the integrated
> graphics
> was enabled. In this case, the BIOS exposes two DMAR units; it only
> exposes one DMAR unit when integrated graphics is disabled.
>=20
> Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> changed this by determining the supported superpage level
> independently
> for each DMAR unit. So the non-graphics DMAR unit can now use
> superpage
> mappings even though the graphics DMAR unit does not support them,
> resulting in the faults described above.
>=20
> Various non-graphics devices can trigger these when intel_iommu=3Don,
> including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM
> guest,
> an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device
> 1f.2).
>=20
> The issue becomes easier to trigger with commit 9b8b84879d4a ("block:
> Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the
> default
> max_sectors limit from 2560 to 8192. Since a superpage mapping can be
> used
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers th=
e
> problem
> on my system: the kernel fails to mount the rootfs (XFS) on a SATA
> SSD
> connected to the Intel AHCI controller due to DMAR faults.
>=20
> The issue can also be reproduced with the following commands:
> echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # v6.17-rc1
> echo 64 > /proc/sys/vm/nr_hugepages
> fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> =C2=A0=C2=A0=C2=A0 --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8=
 --ioengine=3Dlibaio
> \
> =C2=A0=C2=A0=C2=A0 --runtime=3D30 --time_based
>=20
> Since passing intel_iommu=3Don,sp_off avoids the problem, disable
> superpages
> early during boot with a PCI fixup when a Haswell integrated graphics
> device is present (with IDs from include/drm/intel/pciids.h ).
>=20
> The issue appears to be limited to Haswell client processors: earlier
> Intel Core generations do not support superpages in their IOMMUs,
> while
> both DMAR units support superpages starting with Broadwell.
>=20
> Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel
> Core
> i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
>=20
> Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> Closes:
> https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.dev
> Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Closes:
> https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.intel.=
com
> Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Reported-by: Aigeus <info@aigeus.net>
> Closes:
> https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Suggested-by: Bart Van Assche <bvanassche@acm.org>
> Suggested-by: Laurence Oberman <loberman@redhat.com>
> Link: https://askubuntu.com/q/1565093
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> Link: https://bugs.debian.org/1112627
> Link: https://github.com/omacom/omarchy/issues/12550
> Assisted-by: LLM
> Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Cc: stable@vger.kernel.org
> ---
> Changes in v2:
> - Fixed a logical error in the description identified by Sashiko AI
> review
> - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> =C2=A0 DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
> =C2=A0 include/drm/intel/pciids.h as suggested by Sashiko AI review
> ---
> =C2=A0drivers/iommu/intel/iommu.c | 28 ++++++++++++++++++++++++++++
> =C2=A01 file changed, 28 insertions(+)
>=20
> diff --git a/drivers/iommu/intel/iommu.c
> b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..7c1ccaea7016 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -23,6 +23,7 @@
> =C2=A0#include <linux/syscore_ops.h>
> =C2=A0#include <linux/tboot.h>
> =C2=A0#include <uapi/linux/iommufd.h>
> +#include <drm/intel/pciids.h>
>=20
> =C2=A0#include "iommu.h"
> =C2=A0#include "../dma-iommu.h"
> @@ -4143,6 +4144,33 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL,
> 0x2e30, quirk_iommu_rwbf);
> =C2=A0DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40,
> quirk_iommu_rwbf);
> =C2=A0DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90,
> quirk_iommu_rwbf);
>=20
> +#define INTEL_DEV_ID(_id, ...) (_id)
> +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> +	INTEL_HSW_IDS(INTEL_DEV_ID)
> +};
> +
> +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> +{
> +	int i;
> +
> +	if (risky_device(dev))
> +		return;
> +	/*
> +	 * Haswell requires superpages to be disabled when
> integrated
> +	 * graphics is enabled
> +	 */
> +	for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++)
> {
> +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> +			pci_info(dev, "Disabling IOMMU
> superpages\n");
> +			intel_iommu_superpage =3D 0;
> +			break;
> +		}
> +	}
> +}
> +
> +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16,
> quirk_iommu_no_superpage);
> +
> =C2=A0#define GGC 0x52
> =C2=A0#define GGC_MEMORY_SIZE_MASK	(0xf << 8)
> =C2=A0#define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
>=20
Hi Tobias,

Reviewed-by: Laurence Oberman <loberman@redhat.com>

Nice simplification using INTEL_HSW_IDS.=20

Regards,
Laurence
