Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946025;
	b=XoTmwBoC6nXT9m4HCsjCuuODrLtnVDWkGSoHAwo09nCWfLOxqAVxgW2K4h8LhUmgSgek
	 iCjfjCmHdv/i2EhJcMngoUGSJEDmP/Z4C1bxLW6iJrB6DTl+LVbtmHSlYeTcxsVxu5Lf/
	 15MqIRxCT2i7DkizPldWK1BRTyexP5vW9Fl3+Zh/lhsrvOwOZzKgE1Zss0+EgHr8j7l1u
	 6Wal3eqr30rjfne2442J0Jha6tT6T1rX2YWDUnZ1UlW4dKPi6iASCQUbVALAX7SjlREgS
	 oCDkvhUJ82Ex85/kDBMBVuoC6JCdDQx8zqHpDo04jcLCtN2PV6zAurjevVJjz91A8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946025;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=tnlpvaapyUf/ZQoFWXv2+BkZ/Ostlx9/MCFRj6KsPKc=;
	b=BdTzwEKsmOAX9Y6zdHKTK3a/YW1qaL7IbfZErGNAKndUKjcVMEo0WcVlmIpbxkE/NPX2
	 K4n6FKhTaywJQicneICKYsZDLFUiIqSihyHwEKrs5zCIBkOBHZ74P/z28yv2js1lGKTqr
	 VwWSrUEn1qJXPvFo/iYB6tIzDtgxQdh0ih3Et2GH0LaR9dSAqMewXerKi9f7MvsssIPyN
	 cw3aDDV4YiQMjbJEYuEm5dJKZrddD3x/qJvxMTBnAvw1VUmFmSSXSbxcIi50ND1v0slXU
	 O+vRW04Qgi0sWdei3jYwV33pCjYHwvgXsWa7XOOXFYyVqbaojnnOVcvy/wLmUxjL7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V84kv9ME;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=E8j7mQcQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304B2606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V84kv9ME;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=E8j7mQcQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797946024;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tnlpvaapyUf/ZQoFWXv2+BkZ/Ostlx9/MCFRj6KsPKc=;
	b=V84kv9ME42pID2mXpJSvw8HHmu0hX6av1hibjjWGWPZHP4xgPmhS8Nifxp/DMMUQhFMhtK
	WCcMX91Omquh0l8mqrCCjHUyNjuqcRC8xGMGJz82MuslcyUizsbjDvawQ1IkSIxT3taWO2
	LXYIjb7voXw7+e37wIsqj2xukNXE5gs=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-68-G0pLt6rHNh2V5dfBe4BPww-1; Tue, 22 Dec 2026 13:27:02 +0000
X-MC-Unique: G0pLt6rHNh2V5dfBe4BPww-1
X-Mimecast-MFC-AGG-ID: G0pLt6rHNh2V5dfBe4BPww_1797946022
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92483bd9ba5so10259306d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797946022; x=1798550822; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tnlpvaapyUf/ZQoFWXv2+BkZ/Ostlx9/MCFRj6KsPKc=;
        b=E8j7mQcQbGAhWh9pkK5GJ9lN9PczhhbYrcDyUv0AdCwvtdzcBx9EPcMs7LYAb5QTxH
         CmKvZc32UojmW86vwApVMcpE1m7o65VRYcSyS5CnUM9zkcm0yRNCPCXlgxTJynMrySeO
         x1XkGgCkhoIeYscsupmbM6r6jJ3Bg6kZXSIsqnSTKj9NJv0HEAbre0Ocp0VL0uKWMnwN
         5bzF4jxe1rx6gQC7rKW/aGiZ5n5qd4JukgGHunzS/M10lLVChLhmrz/Ffb9tD1UZ4gg0
         eIeyIb2EiXqYBg5M6OqpPDW+sDukmn3c7xcwW28gQsjd6+DnoXUpDCHIuz32c4n0gVYe
         ILXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946022; x=1798550822;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tnlpvaapyUf/ZQoFWXv2+BkZ/Ostlx9/MCFRj6KsPKc=;
        b=M/xGhFho0YbEaqCMqFjYurUa0A/VtOReqluyrKaEpKarCSDmJ2rU3x9wg0ijZdVbKX
         aH4tIUohBm1nPBF0ezC3SoWf7G0zyBkBD+KGiWp22/Zt48fO2etn4OKe2yrb+IBrRof/
         BZODDwXXM6D+y1qc6Ftrx5Ml4CI9kiRBQhaye2Qicf8kn4LlGTGX1I2t40mBprEsvvxj
         wLwqVPC5wR+QiEdLDOJajGv4QNKsKBPc9n5eeH/j0EnU+vPxtXwHU6ZjE6wNLvGzfkmN
         toXsIM8eaqGoz27qen7Nx+jF7TuAB/Y/w+bCqdeoD5NVwX27Uy7MspICMH43Is6g+nXp
         1mMQ==
X-Forwarded-Encrypted: i=1; AL+hErFoVVj17mvONh+ePXMrggJUDMYptyIVZ5cgYqIg9M6mV8WvbvMWjIRF357uoXwpOy9tEhyQu70xUK11068=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVXN5yb8pSEqhYUYiLCac7AOEznFoGYVoQ43S5i5XkccIu89e8
	Ig+8W+oh9vnyimfx6w6XBuJNrbHltI3pB8KZ0VcfckR6zgNpX6dbGQc0HiGr3WIPPirlh5zius5
	LwC3MGaFwlcqEIMuOi/1YKFx7smxrRrk7rErdq/jv18lQyZA63fRr5utgyO7arSi2fA==
X-Gm-Gg: AZFdTZeLI1RVpWEaC00pppyAu++NlchIOabhAEW1b8lLzm/t90kmcZYSc2EzW8t44Ig
	tRwlxBFm0S9uXBK2vGSTO7+Cw+51eULKrGsdVJd/lOrHTlTG2Zg8Ad+SfyE5J05j/6OQNYYXxeG
	fXkqK7XlEKLOWLzvC0SfI3bgbieXYN9+4qb2UgwfGvQv0xyrq74HG5UJvwoCwRysP8HRIFWjvoX
	NlNgnS+/KvJhxf/4hTz6TeJq0dKWN5IE+3YX8lcak7RXQQmmaDbVlv8V8YDVr0k0xsM6Oh+YXQa
	yHnkpKtpqn5lZb37+qJAM5+ev6xHZFnMLi6OlmZiYYI8aG6KvS7v0g7/WlXiE8KtMF4fiTSyXBg
	SzmmGNGFhcchCA6ywm1n9aSFM+mZVLaYtDNOxsA0Tt4WfvAeBi6nkVWDmtJB/bnrhgp7Fm74xYe
	j5ZQ6qDX69dzjrLTjaMoousex3DyYZMjrCsoPpeMYJrRig3lmt7ilVDcmSehKwIH/L6IJ+wqH09
	OrpEXXnWw==
X-Received: by 2002:ac8:5984:0:b0:560:34b3:37b with SMTP id d75a77b69052e-5608f4c3d01mr31655831cf.14.1797946021860;
        Tue, 22 Dec 2026 05:27:01 -0800 (PST)
X-Received: by 2002:ac8:5984:0:b0:560:34b3:37b with SMTP id d75a77b69052e-5608f4c3d01mr31655301cf.14.1797946021212;
        Tue, 22 Dec 2026 05:27:01 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68425csm87940761cf.25.2026.12.22.05.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:27:00 -0800 (PST)
Message-ID: <4834df65748dac7d05b9e0c35a0fef0bf1e3fb5d.camel@redhat.com>
Subject: Re: [PATCH v2] scsi: mpt3sas: Fix use-after-free when dead IOC
 removal races with hotplug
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
Date: Tue, 22 Dec 2026 08:26:59 -0500
In-Reply-To: <20261222050014.12237-1-zhujia.zj@bytedance.com>
References: <20261222050014.12237-1-zhujia.zj@bytedance.com>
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

On Tue, 2026-12-22 at 13:00 +0800, Jia Zhu wrote:
> The fault watchdog starts a kthread to remove a dead IOC. If PCIe
> hotplug removes the device first, scsih_remove() can free the SCSI
> host
> and its embedded IOC before the kthread uses them. The PCI device can
> also be freed. Module unload can free the driver's text while the
> kthread is still running.
>=20
> Take references to the PCI device and the module before starting the
> kthread, and pass the PCI device as its argument. Check whether the
> device is still registered under the PCI rescan/remove lock before
> removing it. Release the references if thread creation fails or when
> the thread exits.
>=20
> Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB
> SAS")
> Cc: stable@vger.kernel.org
> Tested-by: Laurence Oberman <loberman@redhat.com>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---
> Changes in v2:
> - Drop the unneeded watchdog and remove_host changes (Laurence
> Oberman,
> =C2=A0 Sashiko).
> - Add Laurence Oberman's Tested-by tag from SAS3224 hardware testing.
> - Link to v1:
> https://lore.kernel.org/r/20261221140344.4310-1-zhujia.zj@bytedance.com
>=20
> =C2=A0drivers/scsi/mpt3sas/mpt3sas_base.c | 44 +++++++++++++++++---------=
-
> --
> =C2=A01 file changed, 26 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c
> b/drivers/scsi/mpt3sas/mpt3sas_base.c
> index b33a3e49608dd..7d63511450b46 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
> @@ -599,25 +599,21 @@ static void _clone_sg_entries(struct
> MPT3SAS_ADAPTER *ioc,
> =C2=A0
> =C2=A0/**
> =C2=A0 *=C2=A0 mpt3sas_remove_dead_ioc_func - kthread context to remove d=
ead
> ioc
> - * @arg: input argument, used to derive ioc
> + * @arg: PCI device to remove
> =C2=A0 *
> - * Return:
> - * 0 if controller is removed from pci subsystem.
> - * -1 for other case.
> + * Return: Does not return (the thread exits with status 0).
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
> -	return 0;
> +	pci_dev_put(pdev);
> +	module_put_and_kthread_exit(0);
> =C2=A0}
> =C2=A0
> =C2=A0/**
> @@ -710,6 +706,8 @@ _base_fault_reset_work(struct work_struct *work)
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
> @@ -740,15 +738,25 @@ _base_fault_reset_work(struct work_struct
> *work)
> =C2=A0		 * take some time to execute.
> =C2=A0		 */
> =C2=A0		ioc->remove_host =3D 1;
> -		/*Remove the Dead Host */
> -		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
> -		=C2=A0=C2=A0=C2=A0 "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
> -		if (IS_ERR(p))
> +		pdev =3D pci_dev_get(ioc->pdev);
> +		if (!pdev)
> +			return;
> +		if (!try_module_get(THIS_MODULE)) {
> +			pci_dev_put(pdev);
> +			return;
> +		}
> +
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
>=20
Looks good
This is the same change I tested on SAS3224 hardware, apart from the
dropped return after module_put_and_kthread_exit(), which is
__noreturn.

Reviewed-by: Laurence Oberman <loberman@redhat.com>

Thanks for the quick v2.
Laurence
