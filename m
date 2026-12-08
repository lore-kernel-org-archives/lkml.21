Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745936;
	b=SxFGCYdlYZyw6Vj/M315olAoQGL1ZdVDZYtU3pgdazGPkFYn/b20is1c9kfhsQO2lVlo
	 RO4TpHDeuEZ7LQ2hWlU6WwFgPObTSzs005rJy5QKu6fEMCJczYAoh47pOLv2lkmoHJZui
	 tsdYNesp6firWHt98iuP315hPrQYPBFcuBWOOrF5IARJEu0kh/3SWw5lxuEdUTZyrtCij
	 eeuG8ESRW+UFmQJeuQ28L4/xEjzqBKgBTyR+I/iOCnaM2VngcG4vLVWRvQlnm8JZP9ief
	 brYMPA7GwZk2fmoF369cpIywHtU3zTbX59KgRSm9IMboWtsY73B1/M3CnG+aCotB99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745936;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m6awbEEazH0qkmYx3m6Ja0xYj74PqnOtHcnde4LT9Ks=;
	b=eWHf8YvwdV0U2puiK/49FuCxPLhzRtMcjk0kQ6VPOFP9n4H/2FFMlurIsZHamPoujkkd
	 cCgVTgEDiyfKD/tTya5F69CRF31N0Vg1K264dFYG6HCpaDM8lZ4okMenB5Cm4eYChAe4x
	 rGgcRhay14qrj5P9SLmqK3lkb7YNV+o0vOhZQom9gS7kZjvGSNSEGZzf+x7/iM/OKIIRO
	 gtQf/UydiGcx7tWm4HgNkVaCID6xS/OV9jW3Nhjk2VRGdiHZaV+lftquot9jB8CiodvQz
	 80oJBKxOy4h/1anAit7Zs1BdvuDenBi8IyvhO9DEir1nUkKFV7mc2tFmNjpuJbh1hXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H1qwoVft;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428E3606A31D;
	Tue,  8 Dec 2026 16:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H1qwoVft
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0173140E0279;
	Tue,  8 Dec 2026 16:05:33 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id r9GA33blsidh; Tue,  8 Dec 2026 16:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796745928; bh=m6awbEEazH0qkmYx3m6Ja0xYj74PqnOtHcnde4LT9Ks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H1qwoVftZwwBEaWOTxwu6oHU5n8XumK9bERggrfECjdZXzn70TE+vWAWN66e/1jcl
	 6dX8oqEBdV8utkJ+G/tPQIGCA8lZT9U+UGgNt9+bgGCBdsFMvI0F/gfh6Tk9Bplwgt
	 lI2xYxrYiMhaSmmLLmAvFKgTDgR242wEfzJ3VQGUOcKoCZU+dx0lA0wjaF6RP2OhMN
	 iuWodneRPJgkffrjU5Ki1EBl/v+MW6EHgJ/Mjs32UFSe8ldMOiwO/kaEp0nKwhTPty
	 jNkZCn3wwBd3LfBCGWgXFbq8NMqqfmqQ1U2utX1+G8/NXa6E7rR0VN/Qzn82uQNVa0
	 kd/AYBMnMIN8jcV1j1LXRIjovNv8ma2BqdSXEvx1mgd78laRrLTzwDST/1uPYbB+e8
	 0cJVlg/8Aqzhp7c2t7n75MQJaDqT1d8RIuSUalr9lJXGORl1E8SIkaV/9ZlB+jzYc3
	 PFdeO10nysp2lH0L0rp2SjjG9XcX6Ybjpv5Kait6s6Av6RzLaaXANV+4XUEDfvrqvs
	 ZjYhOPRQ5QMxAxV8rtqyWEa/DXnRAky9R/ZQVk21Wvc8iBlv2RUSz0OgHuZY3Z/lQV
	 0iSsqF+EXG0NTSVtXZVFqL6qjwPQicMZAm1esn3m8ZdVxwUAj6bWO2thZcdmG3W2t6
	 xNEaMG4hR6F7TcJESDpMHz2o=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5034440E026E;
	Tue,  8 Dec 2026 16:05:23 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:05:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Rounak Das <rounakdas2025@gmail.com>
Cc: Dinh Nguyen <dinguyen@kernel.org>, Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/altera: Refactor exit paths in altr_portb_setup()
Message-ID: <20261208160520.GAaxgqwAQEruA7ko_U@fat_crate.local>
References: <20261001171556.57548-1-rounakdas2025@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261001171556.57548-1-rounakdas2025@gmail.com>

On Thu, Oct 01, 2026 at 10:45:56PM +0530, Rounak Das wrote:
> @@ -1534,26 +1526,22 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
>  	dci->dev_name = ecc_name;
>  
>  	/*
> -	 * Update the PortB IRQs - A10 has 4, S10 has 2, Index accordingly
> +	 * Arria10 lists four interrupts (PortA SBE/DBE, PortB SBE/DBE),
> +	 * Stratix10 lists two (PortA, PortB).
>  	 */
> -
> -	/* Using compatibles to determine the IRQ Index */
> -	if (is_s10)
> -		altdev->sb_irq = irq_of_parse_and_map(np, 1);
> -	else
> -		altdev->sb_irq = irq_of_parse_and_map(np, 2);
> +	altdev->sb_irq = irq_of_parse_and_map(np, is_s10 ? 1 : 2);

How is that making it more readable than before?

Are we trying to be slick here so that we can confuse future readers like me?

>  	if (!altdev->sb_irq) {
>  		edac_printk(KERN_ERR, EDAC_DEVICE, "Error PortB SBIRQ alloc\n");
>  		rc = -ENODEV;
> -		goto err_release_group_1;
> +		goto err_release_group;
>  	}
>  	rc = devm_request_irq(device->edac->dev, altdev->sb_irq,
>  			      prv->ecc_irq_handler, IRQF_TRIGGER_HIGH,
>  			      ecc_name, altdev);
>  	if (rc) {
>  		edac_printk(KERN_ERR, EDAC_DEVICE, "PortB SBERR IRQ error\n");
> -		goto err_release_group_1;
> +		goto err_release_group;
>  	}
>  
>  	if (is_s10) {
> @@ -1561,21 +1549,21 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
>  		rc = of_property_read_u32_index(np, "interrupts", 1, &altdev->db_irq);
>  		if (rc) {
>  			edac_printk(KERN_ERR, EDAC_DEVICE, "Error PortB DBIRQ alloc\n");
> -			goto err_release_group_1;
> +			goto err_release_group;
>  		}
>  	} else {
>  		altdev->db_irq = irq_of_parse_and_map(np, 3);
>  		if (!altdev->db_irq) {
>  			edac_printk(KERN_ERR, EDAC_DEVICE, "Error PortB DBIRQ alloc\n");
>  			rc = -ENODEV;
> -			goto err_release_group_1;
> +			goto err_release_group;
>  		}

So here irq_of_parse_and_map() succeeded.

>  		rc = devm_request_irq(device->edac->dev, altdev->db_irq,
>  				      prv->ecc_irq_handler, IRQF_TRIGGER_HIGH,
>  				      ecc_name, altdev);
>  		if (rc) {
>  			edac_printk(KERN_ERR, EDAC_DEVICE, "PortB DBERR IRQ error\n");
> -			goto err_release_group_1;
> +			goto err_release_group;
>  		}

Here you go to release the group but nothing does irq_dispose_mapping().

And looking at that driver, nothing does any IRQ disposing on the error path
so that probably should be the next auditing that needs to happen here to make
sure everything is unwinded properly...

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
