Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798563460;
	b=Am4xb616CKQS4qyx3UKQkuFQzBxfalr7vXXFXTVq6wMyKtttdFcP4sdLmhuPsruzmJz+
	 svzrZDJN8KGLindom5A/dhHDFr2so4uFp5+gF45gdSI5GqbbiGtWIEMekmqj7Gzi5ndaB
	 bB0hIOn90MKohDK+3fhrfThztCf1+Tt2OoGn22ux61AY0gcb1MQKOcHQUjqkpFSlv2Mws
	 sw5VKy7rnpvDOpTa1G/m78cFlRzC4djvd4HkQ33hmg3wPm+9AaBCKnk+nyCoaanxtkVrr
	 IjVNI5/1gFgn3tqUqtq+Flcudy4tDUS6B5Kl2atAVK7RlYHfWx5DPfxQNiuS5hjSWjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
	b=utLNwTKq47aZuE7iMtSuoSNS5Kc401vgo41micPBSMMH60Qw8oz2jrLVPQ9Lnz9Mv41g
	 4U5bB6z0SChM1UJm5LFvRyc2+6czTpzg9QZm9/3GkH1dpuPRX7Xr4SBc9+rJaPmP/u8LE
	 rTqSdMeXOKG4OdPCK/Mpxm6AbCZvo7NYKjWIt6DviyU+3sEBTTOTfYiNbb6pXHDHEQLzq
	 YncvNlHicpI9NfcKt0P+YmSpnCj4wvbHB2i0EDsfqCOvx+mDrL+KmJXb7EscAKf+5vmzl
	 zQH94r2/QFxC7O32LenbZgETM4r9sSsjEG2dbViwwhP3frhahLtsNw5kg6sYUtTaqVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks+rCq4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32339606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32339606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks+rCq4Q
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso59691887b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798563459; cv=none;
        d=google.com; s=arc-20260327;
        b=UL5hJqOcduq0cyxKrYRNobyz8wy4jOA+mzZvI7J8ORG13qerZuE5S5Dadg6/MmXk0t
         aZKN5H3x8/EIEOZ7ddl8+hMs43/7rO1GReRU9rbcyw0Pc4TvUEi9nTA0spbdDrmUDRrH
         OfuBetfezgUknfBxzwg26WSjqHKe/Ymwve8AduwwhfU0W1vBsslX7IAC5i/5i6/UTApw
         txOvDtBXfVWJ3PEX7SJKuf60zgr3HhdhGOUX2jBEzKAoTSP3Sk5KKMh818ebbFCzJGy7
         mz4AXrrpp/rqfekddtopxP6JoD7CrbUyG6IC25+aw/NdNoptNOVNCjj5eVHut1t3lWjR
         I5nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        fh=YJ36kxFBC9NeoFApOULcV81TMhL+7xaRty6bl8hpj70=;
        b=nxly4llumEW1Af77DgjPVXXP+Q5uCn6QaGLvsqXoMkbkFkGmFez+Qiohzt5GVdGkuE
         ln/X6q5wCDU6gLjuTozwUTL2XPOFT7hsI4RirtwiI4cK5HiY5+Dh49/LS55mj7QZZQIc
         X6Gr1VEvi0BEI+oFuF1+OcAzTilMARw95SDHdr7QYqacoUGOBspQ+xNZ4xq2QBbdF991
         75zSJlxFJL9UcJnAax7nlwG3UIcKLPTWuwP97iarz2nn05TdZeqUKHJZ/4qtjpUEOSEz
         9Mv1D59VGkTxUV8BZL2qtscLGbeBGcXx7WRC1k1kcZmjqMUFAYOICfFZBZY2wfpD/SJg
         N7Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563459; x=1799168259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=ks+rCq4QEwoSDz3zjRnfoBBU3aGgc6L/nnTEQ1zXD2aarA4uL+9MTiHZd26ahqvLEi
         uY/OafZ0w+wzv5sZfwLU3OHouiQC8tyBKXlQrq6Q7s4sWvhHWJqVdfBI7VKOitU5V34A
         Y2gB8+7lNW2rPDalSgXUJ7IywOxieszjHjvIEf59+h+MsVALXUo3iXk5fNB3sYfuDiek
         CXwZUCu3qdm9rhIC1YLvG+CvQx28DvklqaJl7v17Cqhvj6TxXv8I3zG2fXUhbeUvcp+K
         OYMLv3KSTunwSLC961DSICMdDLDbZB9YcwPSSi4uCrQ6D417ySbJTdg1H3XdEl0JsYYg
         cmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563459; x=1799168259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=bwM00b2JucUP1mj5lCbE24xaciLl2CeAl0DPppLGY7Hqs1hR9gOi5nkxtMQsEIYxGW
         WGU3gmdttnOlimzTDmCD6JjFRBRmbld9Zt8RnXb7MrOgcu+gK/bP5Df4vxRvOQVLfa+z
         a3yVSrqTQLhUv6iQ0u7Jz1yA7bB/PBhZrIGTPHeah2UMGOGLGfPulU7Gy4X1ZshFdXZQ
         PbpmuE0fkSjHyMhGka+fGfiKLrAMIgOq8SHPygGWlDOslkq0KqZrrznhrqp6gSTBLWQF
         Ovys109b3a8caH0yhyL3u8g9PZqQpy12S3b6tdvkIfPEOy78UFT10LJdaygP5uHS13Rg
         FsTg==
X-Forwarded-Encrypted: i=1; AL+hErGd4bQnufUtnpi5YGbH5GWiRRKmj1xp8kiDS7TlSCnth/Qs3w03e0+9WnxsqT/Z0GHzFxGxBaLsEihODbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRKFhih/SF6vSiWwYolji5zTzQ16nMoXajPPRVgFUVkb8lrqLr
	CbQhVp6zdRR1PAX3IE638qRsd6IW9HzxLQkKLVlZQYJAaLKHA7OvK4SjhQ5RqH4XfxgokQtUw1U
	S2LpuaUm/jPh8Bx2/KCkU287J1ceZqf0=
X-Gm-Gg: AZFdTZcC/L0kpXtYLwoI+NIP+YYQpiQmvih9+IUjH8zWDZq+ksrIrELAx8kVUJcB9Qn
	w+U1/r8kriBrhQabTpb41DM1tvx310kis68kPBxmkGALrzCDaLRx/z2VhJXJldRugDBVLLBZAyy
	Qf1RSFe1Xbn4HiE4PHkwjtpazzjE/YJusN6t+W7xrfThvrwlfJhOmdCe1euTO8O18JFoO70JnZV
	y1qOt1fefseXPoIVVzg9V+8y58jRPX9iV1cTqE2VYw07tyHknL9Ltm+w25q3RwR2dinJtI8OJYc
	FAWG+svw5uvgo6sHp397XOQC27xUSLBQf49HBJw1gbwtqUCQkTNwqrMgiCPOZfn/XWPr43llI/w
	l1TQcQ+dvYrB7p4jqIvGyg99p9+JbK06vuYwlcKmw2jmq3vgVCKDw0NxaUuDKI3pnCrVfs2xCIB
	HE2MqGNzuq9ybh4AE=
X-Received: by 2002:a05:690e:190d:b0:67b:f935:8639 with SMTP id
 956f58d0204a3-6820eb71ab0mr8395052d50.63.1798563459063; Tue, 29 Dec 2026
 08:57:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228174911.1571684-3-bestswngs@gmail.com> <azPNKQGfRZ9D6_0T@kernel.org>
In-Reply-To: <azPNKQGfRZ9D6_0T@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 00:57:02 +0800
X-Gm-Features: Aa3M54q6MGc5TKl35AGj3gjNTAzUrLggjFZQ__JEvgw-hMB2pkXExoAtsN-Lpso
Message-ID: <CANgPUi0BDDOhREfR5MM-giPCOvpQMF826qsHoDAnuKyn4jYprA@mail.gmail.com>
Subject: Re: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:09=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org=
> wrote:
>
> On Mon, Dec 28, 2026 at 09:49:13AM -0800, Weiming Shi wrote:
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
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
>
> What should I make out of this comment and/or take it into account?
>
> You did not read the code?
>
> Br, Jarkko
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > Changes in v2:
> > - Trim the backtrace in the commit message down to ibmvtpm_interrupt()
> >   as suggested by Jarkko.
> >
> > v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.=
com
> >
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

Hi Jarkko,

I did read the code, and reproduced and tested the fix in QEMU.

Because Documentation/process/generated-content.rst asks to disclose
tool assistance, I added that note: an LLM helped spot the init-order
bug and draft the changelog.

Let me know if you prefer I reword or drop that line in v3.

Thanks,
Weiming
