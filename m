Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043650;
	b=rAlO1+lYACgG4QVn+Oq1/3V6UO+rs9PHHtNuNWGKHO6/qPbayXOOHjUjkPI70sqAP41F
	 Da6+lrWOSpIWL0VMb+RzLeFI0YTIaPojSToKNSPRf1eGFlie6lxlV+gCgXUfydB0qZ03Q
	 aIvr0+nsdxp3g9aSZezYasuHJcbLqeLJ2LSYuEKQqx+uaIGfJsDt3oPidJUr0sk3hicDg
	 y/TL6M9Xdu/GRVKLPso786PmTOhre/pM2BzGGpk6u64jdGhpiC3dtDcJ9RL1y21LScU7e
	 lRBjGrkIdIBxX0+aQ/Bo4M7nMc9TAxn3Ab38ND/1pWuLb4AqAnLfv2UjhrrBeVhf2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043650;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=s7V+j7bNJs5ySvqqWRXzDeJmbOO59apX7neOt2StHOM=;
	b=PB/2d4iz9412/AzN0EUW6oG8IczmB8fnvVmxlLxrrTu8gyu3ly+TYS9YlglWam46Jh0g
	 2O/nhPD+DiRPNp2RW+aaRhXbgPKJmAIfSbE7QXBixKnpLb3k/VY6WMHHOfeTp1LBtl53w
	 XmzqXXguU/Blsy3Y2I67/qLVYvyXtzuv6FMKSoNjYi6EiakNsHXJFiCRv6ajbWjoDFY9V
	 kq3xWFDADMUSbDqHSPCaGigv7RUp0Ho/U4O8u0zaoLw7kvY/+J9RxIz+d3O7wK16II413
	 JVODaQN24aStXWRZj+8YCHZEx7NadY4qwW8jtkkASVOas++W+tfFro4DpRC6aXqfCwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NeNk+bXV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ruitLhh1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E61606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E61606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NeNk+bXV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ruitLhh1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796043649;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s7V+j7bNJs5ySvqqWRXzDeJmbOO59apX7neOt2StHOM=;
	b=NeNk+bXV54ugD+DiGeSG4mjK01EpnZ9WN7hi+mFd/Z8TDn5ZWs9qbpWcpmYMkgDuBind8L
	IeKi0hVv2djsfYBhIXUNbWjLAyD9yv3H80aTlm6Jznwf1c8hobS/CbEB8tDsF7VVc5v9f3
	E8Thxw0mx+R/5JJYufGg23MfE7copO8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-148-HC4T9vbDNEaQB_fM_SjNpQ-1; Mon, 30 Nov 2026 13:00:45 +0000
X-MC-Unique: HC4T9vbDNEaQB_fM_SjNpQ-1
X-Mimecast-MFC-AGG-ID: HC4T9vbDNEaQB_fM_SjNpQ_1796043645
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so3391050f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796043645; x=1796648445; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s7V+j7bNJs5ySvqqWRXzDeJmbOO59apX7neOt2StHOM=;
        b=ruitLhh1P8iMy8pvkZEgnSRVmQIBtbzKn0gMKUxXynQloCznym7Jyt008x9HnlSPCA
         3EmjWT8e5zTeSp5spHeWKSLqRyT0TDogSbKRUu8xuS/rwBU3MQLxIqHSPiDCXZ6SrAXX
         O8oBUT9yIMWbfKx2DZsE98HGzhakfBCWs8BbCKo2CqEFN0NOZAf4JZTDMn0RIkA/aNay
         J8Hx2d0GXal7lXuqODT95+9xZh6YK3bK4FUl+oPWZDalOyNgNbV0PZeHqZLyGUTGtJV6
         g/Axq4F5lmVSdRL/7YaMNwy6tJONFJbUITj+YcsNCvYg+xVxzmgDd4C18teO3lUPd3BV
         24kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043645; x=1796648445;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s7V+j7bNJs5ySvqqWRXzDeJmbOO59apX7neOt2StHOM=;
        b=0cWFI2zTm84a+L66kjBTXupVUi9G/7L8IztQ8I2to1zXMe44JAaTmdYcEOCCoDhY3r
         /ChP0OjRt32S4EN3WjNmgdkRso+ts5VlN9qXRynDJ1YMXcFPYfMwc4yZTLHyQ5YpEu4C
         Yk13Zkzoq5t+aeMnyC9rxHvTHwKDoT79g7ijbKDWJ9xvMhLX+3XxNtRhoqtFOvlTBkoZ
         nCLO+8OWOazzrScs+8LbavcQgygNbhfMb6tuicxv59beEeNtqQmYv6J2ZmM3E873jCE2
         dmjTx75+x1RECNAtY29kIVPr2zSDco7JNrVudodtV9s/RMyeYzkZFeE/b9VGXCbtVF0y
         sS1g==
X-Forwarded-Encrypted: i=1; AL+hErEe8ehu+erNYpzlKORHhK2hNyzscJvIYKgGNr3jqFHlP/eIZ0ACwIx6Dbh4M+oZV6q29Vgv6YT+9L6jF9o=@vger.kernel.org
X-Gm-Message-State: APuU4Z83OEdI8OAJCZ6LCXZAjQ/9c+qMEoirefGhldWySAKMpgfYLrtL
	oErPf7RD2yPMD7dp8e68e/nH+8pRLc0blYiZD80Mu38hRN+qhdaFOBmLry6qLXPWYz3l78D0VqQ
	ht7CUELybLy89qsfRviAhj7M4i+rD85qhQXQRSpazRVbqwanhmNfQxjReR8Ded0Bzxg==
X-Gm-Gg: AZFdTZc7mRLwp6we2VKCMoQ5Hi5zLqa3wKBPNjlp7Bgow0pWT0rknKKMV6LDUuXW5BG
	+TmPZ/MkBfHZDbhTkTqurBtpj4qIyNR1oT5dSc5V3tVUZ4hSi79kZlb96HULgQ0QB5N7b/KZqCL
	iHQsvq69iyyUSq6X0Unv/eF3i8YozGpcIGf/fXpWxzq8oBCztcqDV686jlYOnHGhRNiBXZObgst
	bdqBQt/Vz23Z5ZtgfsaWYm+nzyq3wIqu8g0EnF8UK6qLjf8p7+00hX+CW4JlXUgcEWSMY+ed7B5
	EX0qJ6+j/Fx/27RL1u888sREzrxX6i5Vlgsii/Rmd2lwpiMvMdgU/2FcSVX/MZKdQONZzejd87S
	ivOyBUeXqmCY8fR5NyqivEPLzTxZGa956RCjdTm1HNLysuosTDg+RBCh8CKKh4NS9kIjn5KCaK/
	9h
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44741647f8f.27.1796043644417;
        Mon, 30 Nov 2026 05:00:44 -0800 (PST)
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44741577f8f.27.1796043643889;
        Mon, 30 Nov 2026 05:00:43 -0800 (PST)
Received: from [10.200.69.177] (nat-pool-muc-u.redhat.com. [149.14.88.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm73726048f8f.55.2026.11.30.05.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:00:43 -0800 (PST)
Message-ID: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on
 PCI resume
From: "pstanner@redhat.com" <pstanner@redhat.com>
To: weidongw@illinois.edu, Damien Le Moal <dlemoal@kernel.org>, Niklas
 Cassel	 <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
 Krzysztof =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 30 Nov 2026 14:00:42 +0100
In-Reply-To: <20261128-kbug-l080-v1-1-90f7309990ea@illinois.edu>
References: <20261128-kbug-l080-v1-1-90f7309990ea@illinois.edu>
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

Hi, thx for the patch.

On Sat, 2026-11-28 at 21:11 -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>=20

[=E2=80=A6]

>=20
> The fix and this changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.

That's evident from the *very* verbose commit message, which I think
should be slimmed down a bit  :)

>=20
> Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The case of a detach while the device is still disabled (failed resume)
> is left out, see the commit message: it would need a pci_is_enabled()
> check in pcim_disable_device(). I can send that as a separate patch if
> the PCI side agrees.

That's not a good idea. This intertwining makes the API inconsistent.

Instead, pcim_disable_device() should not exist / should be deprecated.
See below.

>=20
> pata_mpiix never enables the device at probe but uses these helpers;
> that older imbalance is not touched here.
>=20
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
> =C2=A0 drivers/ata/libata-core.o drivers/ata/pata_cs5520.o; no new warnin=
gs.
> - checkpatch.pl --strict: no errors or warnings.
> ---
> =C2=A0drivers/ata/libata-core.c |=C2=A0 8 +++++++-
> =C2=A0drivers/ata/pata_cs5520.c | 12 ++++++++----
> =C2=A02 files changed, 15 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
> index f41ab71fc9e2..587a393d2753 100644
> --- a/drivers/ata/libata-core.c
> +++ b/drivers/ata/libata-core.c
> @@ -6622,7 +6622,13 @@ int ata_pci_device_do_resume(struct pci_dev *pdev)
> =C2=A0	pci_set_power_state(pdev, PCI_D0);
> =C2=A0	pci_restore_state(pdev);
> =C2=A0
> -	rc =3D pcim_enable_device(pdev);
> +	/*
> +	 * Balance the pci_disable_device() done on suspend. The devres action
> +	 * registered by pcim_enable_device() at probe time is still in place,
> +	 * so do not use pcim_enable_device() here or one more disable action
> +	 * would be added on every resume.
> +	 */
> +	rc =3D pci_enable_device(pdev);

So will pcim_enable_device() still be called somewhere else?

I have thought about the pcim_ API a while ago, and my opinion by now
is that drivers must either fully use pcim_, never undoing the actions,
or should *only* use the pci_ functions.

IOW, who wants unmanaged behavior should not use the managed functions.

Especially, functions like pcim_disable_device() should not exist IMO.
If you want to disable the device at any other point in time than
driver unbind, then use pci_enable_device() + pci_disable_device().

> =C2=A0	if (rc) {
> =C2=A0		dev_err(&pdev->dev,
> =C2=A0			"failed to enable device after resume (%d)\n", rc);
> diff --git a/drivers/ata/pata_cs5520.c b/drivers/ata/pata_cs5520.c
> index 3163c8d9cef5..4337db7f9359 100644
> --- a/drivers/ata/pata_cs5520.c
> +++ b/drivers/ata/pata_cs5520.c


ata_pci_device_do_resume() is used in 28 files. Will the parties other
than cs5520 be affected by this change? That seems quite likely.

> @@ -225,11 +225,15 @@ static int cs5520_reinit_one(struct pci_dev *pdev)
> =C2=A0{
> =C2=A0	struct ata_host *host =3D pci_get_drvdata(pdev);
> =C2=A0	u8 pcicfg;
> -	int rc;
> =C2=A0
> -	rc =3D ata_pci_device_do_resume(pdev);
> -	if (rc)
> -		return rc;
> +	/*
> +	 * The device was not disabled on suspend, so do not enable it again
> +	 * as ata_pci_device_do_resume() would: that would leave the enable
> +	 * count unbalanced.
> +	 */
> +	pci_set_power_state(pdev, PCI_D0);
> +	pci_restore_state(pdev);
> +	pci_set_master(pdev);

That change looks suspicious. I would expect it to be unnecessary if
all that were changed in ATA were replacing the pcim_ functions with
the pci_ ones.


Regards
P.
