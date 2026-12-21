Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867928;
	b=w463MUXsAoG6FS+DZ0lPEI3cOUG4B+vhgXNZOnZMi1gUmb+6/tAWVri5u18J3i5OS0DH
	 1JHxtMUY7OS8a0GIFrAK2dnbsJSzb4UGNBLktsrJwDX493A7Do10EWc9aJ0C3u/HeQ5dk
	 Mf4Xfb0CqvVEWPm8NKBl9Z5QCytYYeuV8jIXCrDaBMvSUeNeIB8E/SZvRQfloLkPdp1S3
	 sIumDcv3Te8IW+9v7Mv/LaaOr8iNLCSPxP3FyrxSnjU72ROOB6HMjImrWmnYkifLORwQF
	 t2U99EjWhBpdtFHlfYAwqRKWQdv9M6suiCdfq8Cu8Ohl9GwwQne2pD9U7694HoIURCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867928;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
	b=ZDnLuWWziDjBF5rVRlottOVWXLwkQyve2VjIItAOkdkBRi59OctBT7Sj97DTNcHJIyDO
	 WsDLisMUjUlhJ5/5LBK7wdOvk+VchcEwcItakO8ReFX/ACsg7WCwYvYHTb3PrAnexT589
	 Je3RtNRzFFlhHg51LcuIeh+8cYy6XMWlxulCHYUY1FXyRsgj6q5NKPEsjONMT1UGJXWyz
	 enLksnM0C5cB0N8+DYFs3PrFs6naL0ByKf8PmGX+LFcZOQKt+Cdnam1snOMNmnXhDF3px
	 O4tE4m38+mf12Ciog0rcxVoR1gpbbb6Zsr6h8evEakb0AWe4uvwTzoGgTbbFCZsgyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fi6cMs8Z;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Kv05kazo;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B01606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fi6cMs8Z;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Kv05kazo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797867927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
	b=Fi6cMs8Z5pwQFhJGkWLdocbcheQhwhbmxCuRvEW/uQvJi0uGo6YrK8sVdDrGISvjpxE8Li
	d1hB1JPW1H38bo8ciuHgdGLNlcNbyeNZIIu/vG7wsWKebRxCt8C4RkdCa0mIQ+Es/4R+O4
	RfYY1Smk/5uvvKYY/3FGrWVdApvJAZQ=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-wmG7y11MMUOci3IziXysqw-1; Mon, 21 Dec 2026 15:45:25 +0000
X-MC-Unique: wmG7y11MMUOci3IziXysqw-1
X-Mimecast-MFC-AGG-ID: wmG7y11MMUOci3IziXysqw_1797867924
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-924766feb7bso14271136d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797867924; x=1798472724; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
        b=Kv05kazo7sXV9Et3R3nRNhN3jWh5xQUP9Wsovm+lzy5DrmURU59sGW6PTaUJNCd3mZ
         bdEynZdEmU6+1zpR0dtjyPD08DfVumvgWB06vuCquxaFIF6u3WYb94rXCsA3FPvaelom
         HclYfHd+c1F63pXhm0tZArM68wE/kQd0IsbJ3xYdUisQPX7WV2Tbk7ymWFty/1VFHXMy
         F9dWazWdTmZsTg7EZEj3peSlKv1bs1y8OwSu6+RiHWKAkwYzQ9MgrfFG9n8uAQ+mfxHd
         qlCWFcXpeyK4YwzZCg768ehGlfriigzMkmQJZQBohs5B2tCuyFXKoMjurTI7gpkgYtSV
         IKjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867924; x=1798472724;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
        b=lLChTxpXIYKfxv8uTQfDf9R2FnlzRWOURJNmpfkO1xgcmm6I66Dh8GDdJOx72xIYAT
         aeYu2tY91lL04eUmJ+YMz/UKXKnGwde19KrEzVAsFV+dAiewpgHHp6YsulKZ4zViCHGi
         4IUZSL0S1tZF538pFSYJ5gSvIW4MjHCvQdjn7dpMu+X/gRRmLu1wY4tj0A6OeHc+aMJi
         GYrOAH0cFgSKDY0VXUUnS9KND8QgURUl+OonJSw/GCyOE/lFcQeJ1ap6MDzP0jGXfTzr
         6mojqsO7BWFjr2sIdBqnr102z3Ln6GkMblcrfEgZjIeBI/AQfhK25YEB2TDhce/K5tVE
         g36A==
X-Forwarded-Encrypted: i=1; AL+hErHZKzgfoP/g44zVHkWcrUqDUVrUB/fHIRuusrMHqhMZn4iA5djWl3/dqCxP6/sx63z9blUAYghOHRinDeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw+GOqIjT4d7kg7sfEJN7PxvCvUNc6wdKTzMhV2TZxpYfsMkd/
	sgwHmpgUt6tUfKFspFFE+G11/wwZKozy4JISVNgrkxwa/etV2xTNdsVnNyzIpSjRY77/ncfDKBV
	b1ZIk3Afnt8OaK6GQkTiFIplN9QAd+I397XtQ5KMqdfNBBFyL0muAK2XIzgOZJ6b36Q==
X-Gm-Gg: AZFdTZeSDgAcfXCkl8I9yGcCaUOn7XZBE/w7VmjYuWZynUqWGcgYneoW5459680ROsS
	ICYEbaxZvsCszQ8qhxZZhdj9iTCwyMT7ulGHUVj9uSeYlvwt9Q8teB4WGf7jVgihkbb9w4BlrtL
	7at4SfAevmNP8uq3avr+L6Jev8Wwpg3SiY4f9jgRvTvzZqX3W67gvOXFo/sOltmnw7YDYdU5i2n
	4yLjeo0w0PyoG7ReFbbY2CNVUFklF0rH10SbtdexeWQ0WM6dTJp5aGB9VmoDbWRUPty/aQgmNcj
	Tk7jWZsmhYZmz9pZYpv1utouBJ7t/AzBHy3GRQkkWLBaD+Ql+hPUjI0CGLIQ0hBtg83A7fFPfQl
	FUVfyj5aCNCgxZBLOlspcZdNcfqFBwMbeJ7klS640aUPhMolt229aBsbBxpIKwLFmZ3b7kFkyPs
	VHZdxDIx3kunpCBsXpGV2mCjVu4hnhDKfv7oDJEXfkgYuem7VYaDkhP9Ae8xZNqnkCAFCh5BLAD
	CiWEMKM5w==
X-Received: by 2002:a05:6214:5b0d:b0:91e:89d8:a330 with SMTP id 6a1803df08f44-9246eb9de17mr136526166d6.25.1797867924121;
        Mon, 21 Dec 2026 07:45:24 -0800 (PST)
X-Received: by 2002:a05:6214:5b0d:b0:91e:89d8:a330 with SMTP id 6a1803df08f44-9246eb9de17mr136524866d6.25.1797867923258;
        Mon, 21 Dec 2026 07:45:23 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm56659326d6.0.2026.12.21.07.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:45:22 -0800 (PST)
Message-ID: <ac08f72a3ae5780afcbe1b2d1363b20535ed902d.camel@redhat.com>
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
Date: Mon, 21 Dec 2026 10:45:21 -0500
In-Reply-To: <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
References: <20261221140344.4310-1-zhujia.zj@bytedance.com>
	 <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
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

On Mon, 2026-12-21 at 09:59 -0500, Laurence Oberman wrote:
> On Mon, 2026-12-21 at 22:03 +0800, Jia Zhu wrote:
> > When an HBA drops off the PCIe bus, PCIe hotplug removal (pciehp)
> > and
> > the driver's fault watchdog (_base_fault_reset_work()) trigger at
> > the
> > same time:
> >=20
> > =C2=A0 pciehp=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 fault_reset_work / dead_ioc
> > kthread
> > =C2=A0 ------=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 ---------------------------------
> > --
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 _base_fault_reset_wo=
rk()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* doorb=
ell =3D=3D 0xffffffff */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kthread_=
run(..., ioc, ...)
> > =C2=A0 pciehp_unconfigure_device()
> > =C2=A0=C2=A0=C2=A0 pci_lock_rescan_remove()
> > =C2=A0=C2=A0=C2=A0 pci_stop_and_remove_bus_device()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scsih_remove()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* watchdog still active */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scsi_host_put()=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mpt3sas_remove_dead_ioc_fu=
nc(ioc)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* ioc freed */=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pdev =3D ioc->=
pdev; /* UAF */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_destroy_dev()=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > pci_stop_and_remove_bus_device_locked()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* pdev freed */=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* UAF o=
n pdev */
> > =C2=A0=C2=A0=C2=A0 pci_unlock_rescan_remove()
> >=20
> > If mpt3sas is unloaded right after removal, the detached kthread
> > can
> > also still be executing freed module text.
> >=20
> > Pin pci_dev and THIS_MODULE before spawning the removal kthread,
> > pass
> > pdev instead of ioc, and check device_is_registered() under
> > pci_rescan_remove_lock before removing the device. Also stop the
> > fault
> > watchdog at the start of scsih_remove() and scsih_shutdown().
> >=20
> > Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting
> > 12GB
> > SAS")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> > ---
> > Testing:
> > Verified in QEMU (CONFIG_KASAN=3Dy, CONFIG_PROVE_LOCKING=3Dy) with an
> > out-of-tree virtual SAS2008 harness injecting doorbell 0xffffffff
> > while
> > racing sysfs PCI removal and rmmod against mpt3sas_dead_ioc:
> > - Unpatched: deterministically triggers KASAN use-after-free in
> > =C2=A0 mpt3sas_remove_dead_ioc_func+0x59/0x70 reading freed ioc->pdev,
> > and
> > =C2=A0 kernel panic (Oops: int3) if rmmod completes before the kthread
> > exits.
> > - Patched: 10/10 concurrent remove + rmmod/insmod cycles pass with
> > zero
> > =C2=A0 KASAN, lockdep, or oops warnings.
> >=20
> > =C2=A0drivers/scsi/mpt3sas/mpt3sas_base.c=C2=A0 | 47 ++++++++++++++++++=
------
> > --
> > --
> > =C2=A0drivers/scsi/mpt3sas/mpt3sas_scsih.c |=C2=A0 3 +-
> > =C2=A02 files changed, 32 insertions(+), 18 deletions(-)
> >=20
> > diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c
> > b/drivers/scsi/mpt3sas/mpt3sas_base.c
> > index b33a3e49608dd..ee4716bd2fa90 100644
> > --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> > +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
> > @@ -599,24 +599,21 @@ static void _clone_sg_entries(struct
> > MPT3SAS_ADAPTER *ioc,
> > =C2=A0
> > =C2=A0/**
> > =C2=A0 *=C2=A0 mpt3sas_remove_dead_ioc_func - kthread context to remove=
 dead
> > ioc
> > - * @arg: input argument, used to derive ioc
> > + * @arg: input argument, used to derive pci_dev
> > =C2=A0 *
> > - * Return:
> > - * 0 if controller is removed from pci subsystem.
> > - * -1 for other case.
> > + * Return: 0 on exit.
> > =C2=A0 */
> > =C2=A0static int mpt3sas_remove_dead_ioc_func(void *arg)
> > =C2=A0{
> > -	struct MPT3SAS_ADAPTER *ioc =3D (struct MPT3SAS_ADAPTER
> > *)arg;
> > -	struct pci_dev *pdev;
> > +	struct pci_dev *pdev =3D arg;
> > =C2=A0
> > -	if (!ioc)
> > -		return -1;
> > +	pci_lock_rescan_remove();
> > +	if (device_is_registered(&pdev->dev))
> > +		pci_stop_and_remove_bus_device(pdev);
> > +	pci_unlock_rescan_remove();
> > =C2=A0
> > -	pdev =3D ioc->pdev;
> > -	if (!pdev)
> > -		return -1;
> > -	pci_stop_and_remove_bus_device_locked(pdev);
> > +	pci_dev_put(pdev);
> > +	module_put_and_kthread_exit(0);
> > =C2=A0	return 0;
> > =C2=A0}
> > =C2=A0
> > @@ -703,6 +700,10 @@ _base_fault_reset_work(struct work_struct
> > *work)
> > =C2=A0
> > =C2=A0
> > =C2=A0	spin_lock_irqsave(&ioc->ioc_reset_in_progress_lock,
> > flags);
> > +	if (ioc->remove_host) {
> > +		spin_unlock_irqrestore(&ioc-
> > > ioc_reset_in_progress_lock, flags);
> > +		return;
> > +	}
> > =C2=A0	if ((ioc->shost_recovery && (ioc->ioc_coredump_loop =3D=3D 0))
> > > >=20
> > =C2=A0			ioc->pci_error_recovery)
> > =C2=A0		goto rearm_timer;
> > @@ -710,6 +711,8 @@ _base_fault_reset_work(struct work_struct
> > *work)
> > =C2=A0
> > =C2=A0	doorbell =3D mpt3sas_base_get_iocstate(ioc, 0);
> > =C2=A0	if ((doorbell & MPI2_IOC_STATE_MASK) =3D=3D
> > MPI2_IOC_STATE_MASK)
> > {
> > +		struct pci_dev *pdev;
> > +
> > =C2=A0		ioc_err(ioc, "SAS host is non-operational
> > !!!!\n");
> > =C2=A0
> > =C2=A0		/* It may be possible that EEH recovery can
> > resolve
> > some of
> > @@ -740,15 +743,25 @@ _base_fault_reset_work(struct work_struct
> > *work)
> > =C2=A0		 * take some time to execute.
> > =C2=A0		 */
> > =C2=A0		ioc->remove_host =3D 1;
> > -		/*Remove the Dead Host */
> > -		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
> > -		=C2=A0=C2=A0=C2=A0 "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
> > -		if (IS_ERR(p))
> > +		/* Remove the Dead Host */
> > +		pdev =3D pci_dev_get(ioc->pdev);
> > +		if (!pdev)
> > +			return;
> > +		if (!try_module_get(THIS_MODULE)) {
> > +			pci_dev_put(pdev);
> > +			return;
> > +		}
> > +		p =3D kthread_run(mpt3sas_remove_dead_ioc_func,
> > pdev,
> > +				"%s_dead_ioc_%d", ioc-
> > >driver_name,
> > ioc->id);
> > +		if (IS_ERR(p)) {
> > +			module_put(THIS_MODULE);
> > +			pci_dev_put(pdev);
> > =C2=A0			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc
> > thread failed !!!!\n",
> > =C2=A0				__func__);
> > -		else
> > +		} else {
> > =C2=A0			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc
> > thread success !!!!\n",
> > =C2=A0				__func__);
> > +		}
> > =C2=A0		return; /* don't rearm timer */
> > =C2=A0	}
> > =C2=A0
> > diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > index 04255286a2a69..43d0183abe68c 100644
> > --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > @@ -12559,6 +12559,7 @@ static void scsih_remove(struct pci_dev
> > *pdev)
> > =C2=A0		return;
> > =C2=A0
> > =C2=A0	ioc->remove_host =3D 1;
> > +	mpt3sas_base_stop_watchdog(ioc);
> > =C2=A0
> > =C2=A0	if (!pci_device_is_present(pdev)) {
> > =C2=A0		mpt3sas_base_pause_mq_polling(ioc);
> > @@ -12659,6 +12660,7 @@ scsih_shutdown(struct pci_dev *pdev)
> > =C2=A0		return;
> > =C2=A0
> > =C2=A0	ioc->remove_host =3D 1;
> > +	mpt3sas_base_stop_watchdog(ioc);
> > =C2=A0
> > =C2=A0	if (!pci_device_is_present(pdev)) {
> > =C2=A0		mpt3sas_base_pause_mq_polling(ioc);
> > @@ -12684,7 +12686,6 @@ scsih_shutdown(struct pci_dev *pdev)
> > =C2=A0	_scsih_ir_shutdown(ioc);
> > =C2=A0	_scsih_nvme_shutdown(ioc);
> > =C2=A0	mpt3sas_base_mask_interrupts(ioc);
> > -	mpt3sas_base_stop_watchdog(ioc);
> > =C2=A0	ioc->shost_recovery =3D 1;
> > =C2=A0	mpt3sas_base_make_ioc_ready(ioc, SOFT_RESET);
> > =C2=A0	ioc->shost_recovery =3D 0;
>=20
>=20
> Hi Jia,
>=20
> I was sceptical of this one at first, but I can reproduce it on real
> hardware, without QEMU or doorbell injection.
>=20
> 7.4.0-rc5+ with KASAN, SAS3224 HBA, one disk with write cache
> enabled.
> I set Link Disable on the root port, then removed the HBA via sysfs:
>=20
> =C2=A0 BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x126/0x140
> =C2=A0 Read of size 8 by task mpt3sas_dead_io/948392
> =C2=A0=C2=A0 pci_stop_and_remove_bus_device_locked+0x4a/0x80
> =C2=A0=C2=A0 mpt3sas_remove_dead_ioc_func+0x3d/0x60 [mpt3sas]
> =C2=A0 Freed by task 948197:
> =C2=A0=C2=A0 pci_stop_and_remove_bus_device_locked+0x52/0x80
> =C2=A0=C2=A0 remove_store+0xcd/0xe0
>=20
> The window is not small. scsih_remove() sat in sd_sync_cache() for
> about
> 3 minutes with pci_rescan_remove_lock held, while the dead_ioc
> kthread
> waited on that lock with no reference on pdev.
>=20
> So I agree with the pci_dev and module references, and with passing
> pdev to the kthread. I don't think the watchdog and remove_host
> changes
> are needed. mpt3sas_base_detach() already stops the watchdog and
> waits
> for the work before ioc is freed. Stopping it early means a removal
> during a firmware coredump can leave shost_recovery set, and
> SYNCHRONIZE CACHE then gets HOST_BUSY indefinitely. Dropping the
> later
> stop in scsih_shutdown() also lets _scsih_complete_devices_scanning()
> restart the watchdog.
>=20
> Could you send a v2 without those parts? I will test it here.
>=20
> Thanks
> Laurence
Hi Jia,

Following up on my earlier mail. I tested your patch with only the
pci_dev and module references, passing pdev to the kthread, and the
device_is_registered() check. The watchdog and remove_host changes were
left out. The diff I used is below.

Same hardware and same test: SAS3224, one disk with write cache
enabled,
Link Disable on the root port, then sysfs remove, with KASAN enabled.

Blocked task traces show the same race. The dead_ioc kthread was
waiting
on pci_rescan_remove_lock while scsih_remove() was stuck in
sd_sync_cache() for about 3 minutes. With the references held, there
was
no KASAN report, the kthread exited cleanly and the module use count
went back to 0.

The original failure was on 7.4.0-rc5+ and this run was on 7.4.0-rc1+.

If you send that as v2, you can add:

Tested-by: Laurence Oberman <loberman@redhat.com>

Thanks
Laurence
