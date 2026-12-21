Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865160;
	b=NAaHSRL1P1L8osl75rHy9KAa2874Hbq+5M9SMkgOIBhUuaWwID6uriV594d6dvlMk25+
	 ILOCMGL4adgXesy7PP3xvcNsotbzb9/MsjCNTpHhlkeq5fCDKhERPLZkapTcFch4iH7lm
	 G4PUjQE0mSOSGEq+ftfsJAgvQ0g116McalCpPzTPvUSRqAR+XfFZZB8PYUvZppLY7Qok/
	 oYJw2sKVxefoFylIS8IPvEijEUX8+3JEG0xruVEXqGsWalMCQZincvrwyvuvacQCKgMmK
	 tY3ZceMJsnByX1TVzhw9KjdNWlJ7TOHGYj5MeykCl9L8w57zYpny7fNKQDJjGK4LLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865160;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=VeO9gcQJrZUISQTbYxW+XaBpCtE7IYOIzofTiHdOIpE=;
	b=iG4t8zC01d+W1gGUVfoqCR7e3PmlEjwLe3p/XdQJdsBGPX77e9P+ZvdpGFXToUmnRpWh
	 4s+09yIKIt8RHdU/A/fsjmM4zdNPTeXsFhDUPKyj6weBknTsmhLQHPGBsCHBxN5hkp4cx
	 6uV92W8phw7apK1A6ukKrVgC10QgQOIpUfs+aIfOrlcBLFY5dcJZP1dMShp4em4j1+V3O
	 LZjtKue59PzEEZOJC77DOubWYIhE0PPIhsrnY2zfkFBUHaqPEVX5Cj1u66K7DJoFBZBE6
	 4USmKvqUgRQRI+Dlnxqh+yYVWk2yTxv52dYSh2ZqbKbgLUXdQUs1No88l12KPVYJYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XgCbxKs0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ORHry2DV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1A1606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XgCbxKs0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ORHry2DV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797865159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VeO9gcQJrZUISQTbYxW+XaBpCtE7IYOIzofTiHdOIpE=;
	b=XgCbxKs00UKlGupkslNiMvBWSNDy4gQ5i+heFET0kJqDE5VbAGnTRmpVVL3gUcJp33B14q
	pyFtEhzh8tuih8Ni7IzvTnyT8ErWpUCvkRjuKwiUzKdQWvDFY7jfByjN/cJ1g5ROZN1YCi
	ud52tiNzuZs2hOYt4G7vsXnSeDGtOwI=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-696-pVsTNLWBOzOqvmae2Wr7Og-1; Mon, 21 Dec 2026 14:59:17 +0000
X-MC-Unique: pVsTNLWBOzOqvmae2Wr7Og-1
X-Mimecast-MFC-AGG-ID: pVsTNLWBOzOqvmae2Wr7Og_1797865157
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so242152885a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797865157; x=1798469957; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VeO9gcQJrZUISQTbYxW+XaBpCtE7IYOIzofTiHdOIpE=;
        b=ORHry2DVZIyoJc0OHXNjsI92elf2L/2hnB02pm3p2lKU2Um/YJBSHk+ICIrBOat1cJ
         ecFH+jzYfbJFJeGSAwBIZfwr57D0IeqdvjzByPBk74VGmzN3tUzoc6tScUTOtoxarsPr
         dFa50fmjfvIhPNSxYPex2vWGkv20ww+L4Vv8GGwU8bdSlLOU2THypBzbUq7lZBwkId28
         /B2lRHeguPXkQhYJldGWZMNe1X7Zp0ibtshTX7DsM29/cdVTcX1GZGlf6/PvfG4TL38m
         hOjKkrQgPjktoZ25AFxtBq9G1UyMuU9HhDnLsbnz7Rm8g55X0JCY3qD/Zw/ZrYdvfqtW
         md+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865157; x=1798469957;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeO9gcQJrZUISQTbYxW+XaBpCtE7IYOIzofTiHdOIpE=;
        b=UksqcxVKBu1RRNs516afwrUcM9k1g1aCJvOgJyJVGsLrOpqIT84+mYzpQqtSuwUaOk
         KxwxD1O4+IoQDfvxsHQLa23oAamO2JLmww8e9jMKS/g0tK5UfEWKBQSpk6gNC5wFyVfa
         7KDXoTsnwLqWHg3dxFAmj97nDlX4g06lVOSvrSPJksG3cKV8FekDxlxK9gUjsUtBeuOD
         NkZ2bMwrXm5pac7zQuTwes026Y1qngt4hBqmBU3Vu36QBdrRrJ63kRErGR8tD46thX25
         F2nW9ZccUNPSb65sJidQZfOp/e6rYFEbV0jXAZ+eQ+4d1HkTcJw163MFP+Y6M8FvuIWm
         B8cA==
X-Forwarded-Encrypted: i=1; AL+hErFo7a7dPovfkCGunbW4V2ajlotobAwUDyvlKnu21XRo1+p7or8wXb3fTWKPlRoQqyDvzBMwMR5dKzmTYWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAwgo9jgidJbuBY+PizXsYbjpPwWyoF4SsAq7ejvIHqA//2AgA
	Ex7I9qmEqCPCr0SEPf7/dlX/re0IxgKhas3Os6P8YvAJwRLzqYFWHPICRkyyFVbNP85TiwjavQt
	i29q2hf8p7AAZ+TYstRonzWroO2qJ/lU6pU7SWNDGO9FTSHGJi2/sWLjhIKg+MpDPrA==
X-Gm-Gg: AZFdTZcLu8YOs+ASO+XdK2SGkUrzhDEo4jdLs4G9irZYLsXrRonims0KrehWOsxzSRn
	x/3wPZJ7Zue5yVBurqui+0x149A0ZMN8+EnxigxaUdlVhr3QedRq/bS7MeJP91QpgwBwfRvwJiT
	TxhIDVhHEkm9Y+HkZ39t/lM0OdeZ5g5GY2vbrQgQxJ/Ef9pFHJISzUMBRQ56J5ecidOQC8TDnjm
	hv2vdkQV4lI80yQL8Q4c+fY/WGfFL6RVf0xDvPI9gBGWfeqNAN9ei3XaReIaOdjbvJRZclxKVQy
	pM6VmIodqEGJwnAEz+eZT6T+OIX9baW6tqyC4Exc1MCRooNv+IQDlt1G2atTVq67y5wDOm1MUWy
	qzXo4Sp8PMJnxerU4dwyNmNBhPWktITOUA4BPGjhjylN43nKtMlUVNFUSjhRTFbMoQf2+Xv3jr2
	ymzNCtsruzHQfu6D0/8fOW7QqXPd69f6F3FyZhPhTidpYNVrJ8Odei3w2WLxHjuLmS5k0Hgz7ro
	sZCekHx1g==
X-Received: by 2002:a05:620a:a409:20b0:947:b201:faba with SMTP id af79cd13be357-951ddf94b63mr950201285a.66.1797865156874;
        Mon, 21 Dec 2026 06:59:16 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:947:b201:faba with SMTP id af79cd13be357-951ddf94b63mr950198285a.66.1797865156376;
        Mon, 21 Dec 2026 06:59:16 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm573978085a.30.2026.12.21.06.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:59:15 -0800 (PST)
Message-ID: <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
Subject: Re: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal
 races with hotplug
From: Laurence Oberman <loberman@redhat.com>
To: Jia Zhu <zhujia.zj@bytedance.com>, Sathya Prakash	
 <sathya.prakash@broadcom.com>, Sreekanth Reddy
 <sreekanth.reddy@broadcom.com>,  Suganath Prabu Subramani
 <suganath-prabu.subramani@broadcom.com>, Ranjan Kumar
 <ranjan.kumar@broadcom.com>, "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K . Petersen"
 <mkp@kernel.org>
Cc: MPT-FusionLinux.pdl@broadcom.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 09:59:14 -0500
In-Reply-To: <20261221140344.4310-1-zhujia.zj@bytedance.com>
References: <20261221140344.4310-1-zhujia.zj@bytedance.com>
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

On Mon, 2026-12-21 at 22:03 +0800, Jia Zhu wrote:
> When an HBA drops off the PCIe bus, PCIe hotplug removal (pciehp) and
> the driver's fault watchdog (_base_fault_reset_work()) trigger at the
> same time:
>=20
> =C2=A0 pciehp=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 fault_reset_work / dead_ioc kthread
> =C2=A0 ------=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 -----------------------------------
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 _base_fault_reset_work(=
)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* doorbell=
 =3D=3D 0xffffffff */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kthread_run=
(..., ioc, ...)
> =C2=A0 pciehp_unconfigure_device()
> =C2=A0=C2=A0=C2=A0 pci_lock_rescan_remove()
> =C2=A0=C2=A0=C2=A0 pci_stop_and_remove_bus_device()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scsih_remove()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* watchdog still active */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scsi_host_put()=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mpt3sas_remove_dead_ioc_func(=
ioc)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* ioc freed */=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pdev =3D ioc->pde=
v; /* UAF */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_destroy_dev()=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> pci_stop_and_remove_bus_device_locked()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* pdev freed */=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* UAF o=
n pdev */
> =C2=A0=C2=A0=C2=A0 pci_unlock_rescan_remove()
>=20
> If mpt3sas is unloaded right after removal, the detached kthread can
> also still be executing freed module text.
>=20
> Pin pci_dev and THIS_MODULE before spawning the removal kthread, pass
> pdev instead of ioc, and check device_is_registered() under
> pci_rescan_remove_lock before removing the device. Also stop the
> fault
> watchdog at the start of scsih_remove() and scsih_shutdown().
>=20
> Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB
> SAS")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---
> Testing:
> Verified in QEMU (CONFIG_KASAN=3Dy, CONFIG_PROVE_LOCKING=3Dy) with an
> out-of-tree virtual SAS2008 harness injecting doorbell 0xffffffff
> while
> racing sysfs PCI removal and rmmod against mpt3sas_dead_ioc:
> - Unpatched: deterministically triggers KASAN use-after-free in
> =C2=A0 mpt3sas_remove_dead_ioc_func+0x59/0x70 reading freed ioc->pdev, an=
d
> =C2=A0 kernel panic (Oops: int3) if rmmod completes before the kthread
> exits.
> - Patched: 10/10 concurrent remove + rmmod/insmod cycles pass with
> zero
> =C2=A0 KASAN, lockdep, or oops warnings.
>=20
> =C2=A0drivers/scsi/mpt3sas/mpt3sas_base.c=C2=A0 | 47 ++++++++++++++++++--=
------
> --
> =C2=A0drivers/scsi/mpt3sas/mpt3sas_scsih.c |=C2=A0 3 +-
> =C2=A02 files changed, 32 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c
> b/drivers/scsi/mpt3sas/mpt3sas_base.c
> index b33a3e49608dd..ee4716bd2fa90 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
> @@ -599,24 +599,21 @@ static void _clone_sg_entries(struct
> MPT3SAS_ADAPTER *ioc,
> =C2=A0
> =C2=A0/**
> =C2=A0 *=C2=A0 mpt3sas_remove_dead_ioc_func - kthread context to remove d=
ead
> ioc
> - * @arg: input argument, used to derive ioc
> + * @arg: input argument, used to derive pci_dev
> =C2=A0 *
> - * Return:
> - * 0 if controller is removed from pci subsystem.
> - * -1 for other case.
> + * Return: 0 on exit.
> =C2=A0 */
> =C2=A0static int mpt3sas_remove_dead_ioc_func(void *arg)
> =C2=A0{
> -	struct MPT3SAS_ADAPTER *ioc =3D (struct MPT3SAS_ADAPTER *)arg;
> -	struct pci_dev *pdev;
> +	struct pci_dev *pdev =3D arg;
> =C2=A0
> -	if (!ioc)
> -		return -1;
> +	pci_lock_rescan_remove();
> +	if (device_is_registered(&pdev->dev))
> +		pci_stop_and_remove_bus_device(pdev);
> +	pci_unlock_rescan_remove();
> =C2=A0
> -	pdev =3D ioc->pdev;
> -	if (!pdev)
> -		return -1;
> -	pci_stop_and_remove_bus_device_locked(pdev);
> +	pci_dev_put(pdev);
> +	module_put_and_kthread_exit(0);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> @@ -703,6 +700,10 @@ _base_fault_reset_work(struct work_struct *work)
> =C2=A0
> =C2=A0
> =C2=A0	spin_lock_irqsave(&ioc->ioc_reset_in_progress_lock, flags);
> +	if (ioc->remove_host) {
> +		spin_unlock_irqrestore(&ioc-
> >ioc_reset_in_progress_lock, flags);
> +		return;
> +	}
> =C2=A0	if ((ioc->shost_recovery && (ioc->ioc_coredump_loop =3D=3D 0))
> ||
> =C2=A0			ioc->pci_error_recovery)
> =C2=A0		goto rearm_timer;
> @@ -710,6 +711,8 @@ _base_fault_reset_work(struct work_struct *work)
> =C2=A0
> =C2=A0	doorbell =3D mpt3sas_base_get_iocstate(ioc, 0);
> =C2=A0	if ((doorbell & MPI2_IOC_STATE_MASK) =3D=3D MPI2_IOC_STATE_MASK)
> {
> +		struct pci_dev *pdev;
> +
> =C2=A0		ioc_err(ioc, "SAS host is non-operational !!!!\n");
> =C2=A0
> =C2=A0		/* It may be possible that EEH recovery can resolve
> some of
> @@ -740,15 +743,25 @@ _base_fault_reset_work(struct work_struct
> *work)
> =C2=A0		 * take some time to execute.
> =C2=A0		 */
> =C2=A0		ioc->remove_host =3D 1;
> -		/*Remove the Dead Host */
> -		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
> -		=C2=A0=C2=A0=C2=A0 "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
> -		if (IS_ERR(p))
> +		/* Remove the Dead Host */
> +		pdev =3D pci_dev_get(ioc->pdev);
> +		if (!pdev)
> +			return;
> +		if (!try_module_get(THIS_MODULE)) {
> +			pci_dev_put(pdev);
> +			return;
> +		}
> +		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, pdev,
> +				"%s_dead_ioc_%d", ioc->driver_name,
> ioc->id);
> +		if (IS_ERR(p)) {
> +			module_put(THIS_MODULE);
> +			pci_dev_put(pdev);
> =C2=A0			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc
> thread failed !!!!\n",
> =C2=A0				__func__);
> -		else
> +		} else {
> =C2=A0			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc
> thread success !!!!\n",
> =C2=A0				__func__);
> +		}
> =C2=A0		return; /* don't rearm timer */
> =C2=A0	}
> =C2=A0
> diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> index 04255286a2a69..43d0183abe68c 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> @@ -12559,6 +12559,7 @@ static void scsih_remove(struct pci_dev
> *pdev)
> =C2=A0		return;
> =C2=A0
> =C2=A0	ioc->remove_host =3D 1;
> +	mpt3sas_base_stop_watchdog(ioc);
> =C2=A0
> =C2=A0	if (!pci_device_is_present(pdev)) {
> =C2=A0		mpt3sas_base_pause_mq_polling(ioc);
> @@ -12659,6 +12660,7 @@ scsih_shutdown(struct pci_dev *pdev)
> =C2=A0		return;
> =C2=A0
> =C2=A0	ioc->remove_host =3D 1;
> +	mpt3sas_base_stop_watchdog(ioc);
> =C2=A0
> =C2=A0	if (!pci_device_is_present(pdev)) {
> =C2=A0		mpt3sas_base_pause_mq_polling(ioc);
> @@ -12684,7 +12686,6 @@ scsih_shutdown(struct pci_dev *pdev)
> =C2=A0	_scsih_ir_shutdown(ioc);
> =C2=A0	_scsih_nvme_shutdown(ioc);
> =C2=A0	mpt3sas_base_mask_interrupts(ioc);
> -	mpt3sas_base_stop_watchdog(ioc);
> =C2=A0	ioc->shost_recovery =3D 1;
> =C2=A0	mpt3sas_base_make_ioc_ready(ioc, SOFT_RESET);
> =C2=A0	ioc->shost_recovery =3D 0;


Hi Jia,

I was sceptical of this one at first, but I can reproduce it on real
hardware, without QEMU or doorbell injection.

7.4.0-rc5+ with KASAN, SAS3224 HBA, one disk with write cache enabled.
I set Link Disable on the root port, then removed the HBA via sysfs:

  BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x126/0x140
  Read of size 8 by task mpt3sas_dead_io/948392
   pci_stop_and_remove_bus_device_locked+0x4a/0x80
   mpt3sas_remove_dead_ioc_func+0x3d/0x60 [mpt3sas]
  Freed by task 948197:
   pci_stop_and_remove_bus_device_locked+0x52/0x80
   remove_store+0xcd/0xe0

The window is not small. scsih_remove() sat in sd_sync_cache() for
about
3 minutes with pci_rescan_remove_lock held, while the dead_ioc kthread
waited on that lock with no reference on pdev.

So I agree with the pci_dev and module references, and with passing
pdev to the kthread. I don't think the watchdog and remove_host changes
are needed. mpt3sas_base_detach() already stops the watchdog and waits
for the work before ioc is freed. Stopping it early means a removal
during a firmware coredump can leave shost_recovery set, and
SYNCHRONIZE CACHE then gets HOST_BUSY indefinitely. Dropping the later
stop in scsih_shutdown() also lets _scsih_complete_devices_scanning()
restart the watchdog.

Could you send a v2 without those parts? I will test it here.

Thanks
Laurence
