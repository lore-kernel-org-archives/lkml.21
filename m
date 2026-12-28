Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479859;
	b=PHtKAUpfI2rH0xBXMWBHrkRPbDd6uPWrEHUgnh9hUXlHsa5YR5QKZa5t948cWoMse776
	 M7dD8smUhgzgx9B+32MhIxjaHkPiMJ1CaWgbDkbq4Pv3YkREpMNWrVYT0aLBmlK6icZPa
	 lzCeZ05mIjmo4Z5xbmetvpH1tsMKClVprUx33RkGnH5FORZxy0YWOUtFgO6428a57Ifl/
	 2NyqDefPh9oDG0T7csGwatMsIfsbWJqdRfaCDf4QT9XzdYP0AplQrieuFmBFQA7lozPqs
	 ilpfyh0rUj4SJtJE6sQ9g2lvq4Bcgl/iGDXo/A5H86mMtsAa+8FXJJe/FB5NfryNSgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
	b=FdZvHxynMAuRrIn5o9ZFL+Ld6o8QLTKSbMnmTI65+0e5sBLdK7Deb8rQvp6aMZJmvv3H
	 XiBBQrM8k8uQaAy/be4sSn6J5ZCtl61xyar1EnWSDQp1+J73+57gsx/iz6diBISdQ9Jy0
	 AkXqAyjXY6KHiVPziCDO48zS62AzwZS8enQ/dZ16L35rS0vy0ek41azQ0hZVnZ9j0fTfe
	 UZ2dlU0NT+hj8M+8No1tvs/mMh9NRFz3v+UOniDHbheM3SG3Umky8N8ixyfh7+PqyzxkE
	 N/Oi/iFcvIahozEI0FNyrpNMlYkgXSJ0qL8AvQo1YDQ8xNifNXXsyY2f09FADK8ArMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gb/blMYc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1B3606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1B3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gb/blMYc
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b9217a01f6so42137657b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:44:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798479857; cv=none;
        d=google.com; s=arc-20260327;
        b=jGXvhSHrRY/LOk2dIP0kHShZ2yjXwdBfAUr58yyAAa/iqUBZg1iY0U59+iG0eFuTIP
         2ROgsawazwwQQWMtPdhiqPBx8z6PY3ztmH0F8VuSc8MqsVO8ZMvS0fPrMj5i3Xpa6zbR
         gglw9yPHOuAJ0IMZVYXFxrDPjyVIzWR2GR8cVLB2wbkIf7LU2VmwZbn/87NsOZ6jvbSN
         sTelQdQo/19ciK5d2/WbTHkMgob0iIGgy9/tNSWPgFbvGF9QZ8f3xiDbjuX7n7KuMxOv
         PY7Yxir6SJLYs0izHLjVukHERitZ1oyI+seOafGr06SmzlqJklgWju2roN6NCpHnCupA
         1O0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        fh=wQUnr9o10iQyRQVuY32FW4hJlT7V+R/5XdFIrvgxlCs=;
        b=qCAn30jnlVjeuovGzfgHT4EZPtN78pZYnekNI9QzStfHN227fI+nkzibzw6Qlo718/
         r8Mx6ED7P6FDVliJRaWBK5TH1jkJ0itPkzZyKorqEz6a+nPs8SnhXGWIz3BTbda0lqKB
         gQU7RIXF/4aLkIiVKqAQbvM7xUUeMZRFpWai/497Em9Aq0eaR3exVDYoVqnBa95XBUjY
         iHcDitQbFq2pW2uoaUWGIls55b3Jg33wYbEFSFRgbwMN4dmkQLdZUF/cRaDzZJCVxrrW
         92KpPb4HD3NYFm52IsC5/OVyeljdZ8Ap/HmaI1L3jpHCkcCcA1UwyrXnfqIjYMyqfPHs
         zbYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479857; x=1799084657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=gb/blMYc4RuYbMXl98okdEZR1TYjyyrh6N3WeHracZNpJDY4AKv66TlWTmOebEAANi
         0+zwi1kRdP8VwuLv9FCq8DB4T+LypNe21j7/yZEHj3XHOvokNFhbwTZP4QBZ7Fhx5G3t
         NEJp7Kb+fsARtLA8RTndp01sRpLsE2B4WxwWj3YgWYwEmv34bkyGyUiZnsPWM6rXZCzH
         7P1F5+Hs0Mpil89oRK1iDmTG/yi/W2tv9vJkE7Dq5fPjECcgvQuOiZGnaITtCUHKpUUu
         2rEBDlzJXwTOwTUn/L9XIIknfX7+dg6qXpgGyUQaBdQdh5rhKGxC/UNB09wkpwE/W+J5
         7azQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479857; x=1799084657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=W5mJNkNkaxePirRjym/BHLsISwGsDOAlqfPuC5ymSl4Q8z3nk+mbLbFy8rEedvl9Pt
         CthyMxUNF+HkRNvojrat4rgr1/wmEF/kJV/AyTrhLjjRr75XDOGmWr4b/Zd5lQJuYzFU
         rArJqat73KMFfm/oQcNgXVfd4QTxa58oMokU2f4XA9P1+VmETz0c0R8ITw/ORp97gXPY
         R3EQqaeDX0LqD5XPOWLlSk21NdRHRY0SV4/XMjcmVXImU/tMZUXTgDjM/bnd3IxIT4SI
         SrygfQ+aIL+Uii8SRwPS60pCZ6Qu67cWPkl9H+1EHiy431GbmPs/X2+26SnGXu/mZGjO
         C0jQ==
X-Forwarded-Encrypted: i=1; AL+hErHDB3YJz83BYyJSfcO4BgGjSoL6z3ggkwo0SlBadOOSha+G7wWswfaRVMCIqjgfTsP7NPCeOWxbo63cazQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz4iV3ASIy+J4DtG7u9/5YDb2K4I8L1GuF6CA8Gek0MaEfpz0Y
	qWyGs33dj66uUfsWvTVfEhFrTiCGDciYuhWJ91AQtKODjsl0FlLZ6zLfYOuQoWbTnOvrUyW8mJh
	7Za7FX+o6oGTHxynY60FE8/hj7wFT3z4=
X-Gm-Gg: AZFdTZeoaNk8XJeJGsWNXhewI3UZA2vMKqeKSq4cw88GsG0aVHIL/ezRV0eznbBlmsm
	5r9aD6bjPqJF5/69YB21Z2ZU2vIlIsx9M+xFwA35rqAxdCvZ9luARrzK1Bv4CcATdmUm4LLjnqz
	Li4bWXDDGDeRdDKQBreCvRluNty8ppPpx9QEJsvKLMutfQu/Vo17oDqdIr4vFIwKfvaaAqSVCpE
	yMn/7IWzPN7ss7931844q2euy2PtXHe6GbnEtaNZsWk+Jz77bxb5v0bMb702ifiVtzQFqwFwmrC
	Doy6fGUFxyDUzc1bnwk6B+dVLFXEOQsv6BkFsfTAejkzZGq8czbnKhA46IecTWP4saAEL8e5bH7
	zTDYp0ONsFd3TjgbGbfzDVnM5nDgJaQGyz4CZVviaqEUPe2Y6GflWA3CyCDyj/TPg3gtVObOFoK
	L+nrae3z6KZOdX220=
X-Received: by 2002:a05:690c:c511:b0:8b9:3d8c:bc07 with SMTP id
 00721157ae682-8b93d8cbd1amr44397957b3.8.1798479856866; Mon, 28 Dec 2026
 09:44:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217184504.3315792-3-bestswngs@gmail.com> <ayrdK_V5BGsc-SIc@kernel.org>
In-Reply-To: <ayrdK_V5BGsc-SIc@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:43:39 +0800
X-Gm-Features: Aa3M54oGiPwYhZ_QmcCYR7fcw-whFeIXKpDpJZ06zJu96K3d3d7d1zLHDaGVeG4
Message-ID: <CANgPUi3oqeszj2o6E49E6nxWPTtrU4222yX2Kfa=QFc92_dzBA@mail.gmail.com>
Subject: Re: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:27=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Thu, Dec 17, 2026 at 10:45:06AM -0800, Weiming Shi wrote:
> > tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), an=
d
> > calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
> > VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
> > completion after ibmvtpm_reset_crq() re-registers the queue across
> > kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:
> >
> >   BUG: Kernel NULL pointer dereference on read at 0x00000000
> >   Oops: Kernel access of bad area, sig: 11 [#1]
> >   NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kerne=
l/sched/wait.c:153)
> >   Call Trace:
> >    ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/t=
pm/tpm_ibmvtpm.c:579)
>
> I guess this would be enough, or?
>
> >    __handle_irq_event_percpu (kernel/irq/handle.c:209)
> >    handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
> >    handle_fasteoi_irq (kernel/irq/chip.c:768)
> >    generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c=
:687 kernel/irq/irqdesc.c:702)
> >    __do_irq (arch/powerpc/kernel/irq.c:259)
> >    do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 =
arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
> >    hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S=
:1652)
> >    ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/ps=
eries/hvCall.S:126)
> >    LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712=
)
> >    tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
> >    vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
> >    really_probe (drivers/base/dd.c:707)
> >    __driver_probe_device (drivers/base/dd.c:869)
> >    device_driver_attach (drivers/base/dd.c:1211)
> >    bind_store (drivers/base/bus.c:267)
> >    drv_attr_store (drivers/base/bus.c:125)
> >    sysfs_kf_write (fs/sysfs/file.c:145)
> >    kernfs_fop_write_iter (fs/kernfs/file.c:351)
> >    vfs_write (fs/read_write.c:575 fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    system_call_exception (arch/powerpc/kernel/syscall.c:42)
> >    system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
> >   Kernel panic - not syncing: Aiee, killing interrupt handler!
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > Cc: stable@vger.kernel.org
> > ---
> >  drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
> >  1 file changed, 2 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmv=
tpm.c
> > index 51c7e2add3d2..08efc48a5a5c 100644
> > --- a/drivers/char/tpm/tpm_ibmvtpm.c
> > +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> > @@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_de=
v,
> >       }
> >
> >       crq_q->num_entry =3D CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
> > +     crq_q->index =3D 0;
> >       init_waitqueue_head(&crq_q->wq);
> > +     init_waitqueue_head(&ibmvtpm->wq);
> >       ibmvtpm->crq_dma_handle =3D dma_map_single(dev, crq_q->crq_addr,
> >                                                CRQ_RES_BUF_SIZE,
> >                                                DMA_BIDIRECTIONAL);
> > @@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_d=
ev,
> >               goto init_irq_cleanup;
> >       }
> >
> > -     init_waitqueue_head(&ibmvtpm->wq);
> > -
> > -     crq_q->index =3D 0;
> > -
> >       dev_set_drvdata(&chip->dev, ibmvtpm);
> >
> >       spin_lock_init(&ibmvtpm->rtce_lock);
> >
> > base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> > --
> > 2.56.1
> >
>
> Br, Jarkko"

Hi Jarkko,

It looks good and should be enough.
Sorry, too late. I'll send v2.

Best regards,
Weiming Shi
