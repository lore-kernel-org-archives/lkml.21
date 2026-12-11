Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020871;
	b=qEMWI5GIGUq5mMzKG/CL2B4eHbyMOAy7YM69U0e4Tqi6Ah+SIJSOZ3mst8jO+etAYx2f
	 +jgd1ccTuFiEPKHgrbmYpr7Ar3lSLx5T3fldHLp3AcXRDC4sSP+KGDUdKZGuUwoo9OTpJ
	 DhGHIt5UkKNFjKYubKOj/yZbbY1pgHhiUh72TXHCSDmsilBGfu/6PxFAV/MMZABme6dd/
	 Z2pq/0CEJWrABVmOct4HzYCAwGDDsvH5UMJIyKZKJ8OG6WCWUOxO481XQqFXVTiT79Zze
	 cTSlkgevJO9vfxwVGcruAacLmWIVNzjdTM3zciRS5cs4V1fZQssPmUWZ6IRnCjn2l9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020871;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=xRt74HXb7RqdxSypT0yv7LZ0lC7mMiwO2qQ4JNkD0f4=;
	b=CS+b5ditU2LqFMzfTKyRp5VpRBPePpXApMFZCz/DPd7eTjEhe5Z8fxRA5p84S7FQc2r6
	 Ui7zbpsUQmIe/JtP2z7+xTgZxhGNArpbTjHTTVqVKcci5lYPxKyxsqJUCwNWc03I+I004
	 m9AIqPn9CXzGjVpVfPEnOe0tGB8eDn9OG5xnlih3tqGr0i+JbLpI9M3+b1C96oTP/Yg/B
	 EDc3za+PGFT4uMFFeZmz1ivm1WiBjv3fpMaAM6EEBZdo+geUXysrdhoo/3GWWwCRrBHXa
	 IXCOPlkp7zYgw+j1svabD15LuAIiNjjri0B5OY4Pu6QR4GHymurfq6h/avn9t+omNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=V7xel03B;
	arc=none smtp.remote-ip=209.85.128.225
Received: from mail-yw1-f225.google.com (mail-yw1-f225.google.com [209.85.128.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67B4606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67B4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=V7xel03B
Received: by mail-yw1-f225.google.com with SMTP id 00721157ae682-8b4efdc8c20so8961097b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020870; x=1797625670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRt74HXb7RqdxSypT0yv7LZ0lC7mMiwO2qQ4JNkD0f4=;
        b=kKnrWjnEoji2jt1CMC68jyRRUmW9AFiMWxV++NYes1NawSqK6cxI/VgOQW0NsnenFS
         MKM8B2nXLH6yFrMS4VowJFOehbAmjVIxziJdHkpmNKNvU+YRBFO0W5kdLHr+aHXN8FU7
         IdJpltjUS0gXSjAnkO75IEXRejMs/Rs+hER60MxCxfFWlgdHB8e+CKDEOyzC6bvy7Fif
         R6kZ8lx230DBi3qkZBngy4M0pTVbRjmfwIBI/TzmXAHHgA7mQh6Eg5isegrsUgS59aK1
         UZDJNwHka9OH3N5X1Yjl4Xrl2DXEkig2Ac2k6gmdeqz300pYqvBEiBVJcHZFzsfJgBc9
         uyFw==
X-Forwarded-Encrypted: i=1; AL+hErEYgD9cH5nQD14/Nk9oV/Vvmto9f8sYZBREQXzevoCIhpWWyIiiYyk8wt/9Hk4xkhj1q6FRk30HEWMQd5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO8RFbqJXjgr8b0epyUvgVUnGsSRzGXjpMOryIonYC1jkZKTrS
	yDcjGaVetBgNQyJRrVzHPS4URLNIK4syrPdGqMp5cEC7lQDXQJTfKSuil/BSyEJ3Fw9bV7mhz2r
	bKuIf0IjoYLBkNOl2fzhlI6fBJJykMKfW7vgpHXtRbf5BOkUcplaSuSGFFt8zL18ZBtQgOcM/mb
	YFTxZV61EgLhikzRpaRGNVik2cWci8weW1HNjGS4ckKZ47uxGmU4N+zfbp5CGbXwsBZPXxNcBiq
	+o6NLzhXs9occFO
X-Gm-Gg: AZFdTZeeYTE+YTDvucER9piJHtIHFsQZkWw+1DMYfNotXCgas7YRP7rmhdkdhdyhho/
	ZCTjkYqRqdMO7a0nOtA0fNSKXjCQiRJvk0EcQsz8uhwdGVjW/70IoQvWc0zlv6dKYfb0e/8ISe5
	pAXfO1fYXBY24P/uBeAAdoba7sSGv8K09MjNj2IeTCtox5vXYz9IPuVRBbR8msiAmn3FVymW4jX
	fGSZVqrswQcRRYn322E9p52USEb2Kpijs/O8su8KnDiWLSlU35h8mXWbFH2yN7+xOQPJrkGhE9Z
	X09D5QKVLHMGMkazj/lamVQ9lu4N+szNbNwbauO4K841wtve9Lj21blx7Xqqwe6UB/x4yNl68vs
	HNOCLNe4hYUVXbHakMK2wJOZjVwuKsEkE156N3+oN681hcpxHZvSjBZPGj6xchxj8DibTvoFajO
	didybz8i7JVx+rCKGQpEUCN1/XfjCCiQ==
X-Received: by 2002:a05:690e:4842:b0:679:9bc4:cc03 with SMTP id 956f58d0204a3-680501bdf49mr1324647d50.69.1797020869307;
        Fri, 11 Dec 2026 12:27:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-68050ab30edsm103930d50.25.2026.12.11.12.27.48
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:27:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4574f1cac98so1389601fac.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797020868; x=1797625668; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRt74HXb7RqdxSypT0yv7LZ0lC7mMiwO2qQ4JNkD0f4=;
        b=V7xel03BJGg/bZ//7dXuLP+WnL6Chd9G3Qu/KeeowFlxLPDm0KUM+WYXApQ7eDMIZw
         W6albhCuUXNwX9GGPK7yZY0LGo8tNow4lIf9sQx8ainfiKkfjQwofNiu5nOJ5S2wu6Ze
         kP7fS1Yf8yW81OHWbfrvC0L7VHFFyTG7Qzc68=
X-Forwarded-Encrypted: i=1; AL+hErGpxo9ApOl4wRfFByAdCkA6xLmhz5R9KAZZa3F3aUt75nIeA01OjzEj//jUGUZoKxdbowjgKwRlldO/h7s=@vger.kernel.org
X-Received: by 2002:a05:6808:1a12:b0:571:58db:418f with SMTP id 5614622812f47-57fc62afb65mr4152361b6e.67.1797020868073;
        Fri, 11 Dec 2026 12:27:48 -0800 (PST)
X-Received: by 2002:a05:6808:1a12:b0:571:58db:418f with SMTP id
 5614622812f47-57fc62afb65mr4152340b6e.67.1797020867598; Fri, 11 Dec 2026
 12:27:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
From: Kamal Dasu <kamal.dasu@broadcom.com>
Date: Fri, 11 Dec 2026 15:27:10 -0500
X-Gm-Features: Aa3M54pjvRdhzmYMNKKo1dIhT0JlMndzmgRokIjepsDG7KHNyFEFdEMntVPRbKw
Message-ID: <CAKekbetDOz4jY5fbkiZUuHJOh0KJopCHos_aM-6gA0wMLg97EQ@mail.gmail.com>
Subject: Re: [PATCH] spi: bcm-qspi: initialize completions and dev_ids before
 requesting IRQs
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000084342e0662618605"

--00000000000084342e0662618605
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:17=E2=80=AFAM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> bcm_qspi_probe() requests the BSPI and MSPI interrupt handlers with
> devm_request_irq() and only afterwards fills qspi->dev_ids[val].dev and
> .irqp and initializes qspi->mspi_done and qspi->bspi_done.  qspi is
> allocated zeroed, so between the request_irq() calls and those stores
> the handlers run with a NULL dev_id dev/irqp pointer:
> bcm_qspi_bspi_lr_l2_isr() reads qspi_dev_id->irqp->mask, and
> bcm_qspi_bspi_lr_err_l2_isr() calls complete() on an all-zero
> completion, which faults in __wake_up_common.
>
> A BSPI session left pending by the bootloader, a kexec or a warm reboot
> makes the interrupt arrive as soon as the L2 handler is enabled, so the
> window is reachable without any driver interaction.
>
> Move the two init_completion() calls and the dev_ids population before
> devm_request_irq().  The values only depend on qspi and the static IRQ
> table, so nothing else needs to move and the failure paths are
> unchanged.
>
> The crash seen when a pending interrupt is delivered during the window:
>
>  BUG: KASAN: null-ptr-deref in bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bc=
m_qspi]
>  Read of size 8 at addr 0000000000000038 by task insmod/78
>  Call Trace:
>   <IRQ>
>   bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bcm_qspi]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   resend_irqs+0xac/0xe0
>   tasklet_action_common+0x187/0x200
>   </IRQ>
>
> Fixes: 4e3b2d236fe0 ("spi: bcm-qspi: Add BSPI spi-nor flash controller dr=
iver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Reviewed-by: Kamal Dasu <kamal.dasu@broadcom.com>


> ---
>  drivers/spi/spi-bcm-qspi.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP) with an out-of-tree
> platform stub that maps a fake MSPI window and six virtual L2
> interrupts, and kprobe_widen on devm_request_threaded_irq.  Before the
> patch three runs crashed in bcm_qspi_bspi_lr_l2_isr (KASAN
> null-ptr-deref followed by a NULL pointer oops); with the patch the
> same run delivered 144 interrupts inside the widened window and the
> probe completed with no splat.  Compile-tested before and after with
> W=3D1 and default options, no new warnings; checkpatch --strict clean.
>
> diff --git a/drivers/spi/spi-bcm-qspi.c b/drivers/spi/spi-bcm-qspi.c
> index 5031b2142479..b2b367ebd21a 100644
> --- a/drivers/spi/spi-bcm-qspi.c
> +++ b/drivers/spi/spi-bcm-qspi.c
> @@ -1605,6 +1605,9 @@ int bcm_qspi_probe(struct platform_device *pdev,
>
>         qspi->max_speed_hz =3D qspi->base_clk / (bcm_qspi_spbr_min(qspi) =
* 2);
>
> +       init_completion(&qspi->mspi_done);
> +       init_completion(&qspi->bspi_done);
> +
>         /*
>          * On SW resets it is possible to have the mask still enabled
>          * Need to disable the mask and clear the status while we init
> @@ -1623,6 +1626,9 @@ int bcm_qspi_probe(struct platform_device *pdev,
>                 }
>
>                 if (irq  >=3D 0) {
> +                       qspi->dev_ids[val].dev =3D qspi;
> +                       qspi->dev_ids[val].irqp =3D &qspi_irq_tab[val];
> +
>                         ret =3D devm_request_irq(&pdev->dev, irq,
>                                                qspi_irq_tab[val].irq_hand=
ler, 0,
>                                                name,
> @@ -1632,8 +1638,6 @@ int bcm_qspi_probe(struct platform_device *pdev,
>                                 goto qspi_unprepare_err;
>                         }
>
> -                       qspi->dev_ids[val].dev =3D qspi;
> -                       qspi->dev_ids[val].irqp =3D &qspi_irq_tab[val];
>                         num_ints++;
>                         dev_dbg(&pdev->dev, "registered IRQ %s %d\n",
>                                 qspi_irq_tab[val].irq_name,
> @@ -1648,8 +1652,6 @@ int bcm_qspi_probe(struct platform_device *pdev,
>         }
>
>         bcm_qspi_hw_init(qspi);
> -       init_completion(&qspi->mspi_done);
> -       init_completion(&qspi->bspi_done);
>         qspi->curr_cs =3D -1;
>
>         platform_set_drvdata(pdev, qspi);
> --
> 2.43.0
>

--00000000000084342e0662618605
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
H0K0rs+X8O45xZIUJlxzf5UZex3BLi1f/H+08rSQULWEtO/ECwkFod2DIzSX7fZdz5RQ1PpziEOp
goo/JZPYIeCmgt3rIyvMuupj8Ymb0J/velhpXfQuYUM52viw2nmqVcxCwBqyM3Iq7eI4xtEOFRmR
wxSizd3MSQMf6GCHA4/B/6ttnxhGAr3utaOU+x/RnzG0gPLTW1XRAQ0+GVc/tGFdI864OG1cyrRl
GvBnHJQSAFOIKwYrUk2oFpgMbafQ6osCAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
a2FtYWwuZGFzdUBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFOV9h+N/T9ZsJ40qRxh7NYYD+N6MMA0GCSqG
SIb3DQEBCwUAA4ICAQAKtKh30wv1/30230mCimgUjMWQE/LImRmyfDgrp2IhBVS6mDun+wH8thEB
WhBHQMz3gsGixU4ZBJG72eWi39IzQ7CGnisJwA0+hsGaGg03AVtFtqo1rXYRZ81MEDOb6BPYLigJ
RsHbNmrUGR+LsGeUwOWUeRXqBrYaYFrkgHKvVK1NEewv+vUY08n4tsezO3jq0HKhVDY46bMbf8vL
oQqqhtcQvu2+5FK2jpUayeubpzPwobjEG61RIhBvM0KivY4CB2s9A7qgjL1XBycAybIvG03BbFoT
t282FqXwk9JU6YihLlt+hpzO9UF7E8GZYlQlVIZOLOvytqilhua+2h77Yy8Jz/FJyIXKuaLPtvb2
SC2shL7jF28kQbP3QUKwAig+cxwbpngnUkd9D9cXSHVq9PPwYm0A4eAO0YQ/80Uq20+gXF++g0sy
NKrrV3i0T1dbCd86miGDKvarGzjh7pdsdwNY15liGP6Orib1tnWkJcbtP1rJty4r/mbbxcK8ILO4
IvTGFG6BfjJ+La0aRt69i1fQmjUWHLwzkLNpw9cJH8/MONZcEJeDkq9WELSyy29bagStk5KHu7NO
TH65sZg+i/4qmj3DEeEGTr/Shzp4YWSNn4W7NEelr0VgDlwa7xqlwZjXxG4MIJqy0SsQlAwEXtqd
nH2FpJfzgAetkuyU6DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDEca
ZUGCu6d0oT1M+zANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg1D+TD8r0xBUOYvp1
xntNZ7zUMYKtI50ObRsqJcfTJ/4wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjExMjAyNzQ4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAr5G0/YWOfDk2FDQvlLUR/PhL5OQu0vMfJVZgdsYGm/IHy/c5Ace5
UWcE4GomfjiRNNFgyfq+vpjXA/2M592OM56V8Oww7OhXBpi2jfMYqvQ4yZ1UQPAJeUacjS00WrQq
yvNkF3lo15TqTUxTw53oUNzNoeCKDWrMgKRSE4tmnoMla8bkf3xQOQZ/sAJMhV3gAI+0SQ+1ZNbK
N19VJ1xnlS8hhoE5uHubO72FYzB7SlsQVs/wJoValTcmC0DjB9Prohhks/5GK8C6Q5msy4/GClNZ
Jp08GxSoA2TC0Bp4McjPWoguKXTt6iJhziqs0ZgYAsTptxSikMcg/Vr054IWzw==
--00000000000084342e0662618605--
