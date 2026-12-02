Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224189;
	b=jOLaoYmvOIHna3o0VKoScxDfF6kEBnaaiAkMWTeuc4/dT+ughOQHgA3+sEKvE1dPQgPH
	 sbzrChYWTX/8n3xXhBVn/0foIWQziW1fPuNzmkCK/05WSfs2nDAaRcUEc4MmhA/Z0NOfQ
	 ife9ff15bbDrSZARr6m2Tqc0gjBErQwUCVoIQSiS13+V40+ql0vq02XC4fEDVl0QJo+DG
	 NHUi447KMjK+SrJyLfRECI0kTlfddN7oGBXiQYwdCHjCvp/WZt6+e71nfPaT3TS8FM6aI
	 s1/0J9junYRyNj9cCp5UKRbsnKrICfStvn+EgD82NMCzbksU6vszqqn0bncxHH2rwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lhl7Elybel+Rg1H4QW5gQHMwnwJEIDje4ikbDfyFrCI=;
	b=ezbl/Y0v5kimeAX1xRuRkDqbJWiIxWH/+0/OSv4jAKappXWVZggh/Z2KTiwhh3T9ey6M
	 VNxMVmTx58akDBq2GYbMrVtpYgCdjnddAsUOAqqe49tk4MnIiGqIUu+3u4z/Lj9UmkvmK
	 PtAC6KWsjeS0BNkVVFH3kqoJCvn8IaGF9GBF2bAhQMDHIqG+cpZkI/Dx2DyjMMhUcvhLG
	 Gw4Z97Z9BfoGBOxY745Ekhp6DYtPok01l0gxB1zYrgp6LQy/5UkqXm0xiNnCfWAJiHSVU
	 y8iqBKv4SvUa0pb5ozbKmm62U5BLvPTgbCCYAvkKh2bYZfVsW+6Nf8R9VWLjMckLZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=iKfPHzyP;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CD3606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CD3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=iKfPHzyP
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365d725440so113717881cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796224186; x=1796828986; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lhl7Elybel+Rg1H4QW5gQHMwnwJEIDje4ikbDfyFrCI=;
        b=iKfPHzyPlE8wT2lY3MX+lqMMqFDcngckNkSaIDyWPSLih8oPlSELDHiiDSb7l0BerW
         6xJMk1sSVq6dZNvVX4nnRcRTwGaZ6jZSH/JMTtJL+DqMkTR7becW347hmhCyXVSkad0Z
         braIyJDWcgBz/ovaSzsNVRpbGrKtOXxFBHAvmZeoehNNu68PjYS4kGs7S94w6QyclMK7
         mgf7Zx2290Phk9Ir43neT7K+b0oQw+q3cCUII1QcLB/oc6LcbI7K3G7/joOwCEgWufN+
         cjsNhW2eAQnX6T2XoitydvBAzS2Z3JzaJTUQA4VKl+QJA/pjSsgTV5rskDLiuju2xYKh
         YfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224186; x=1796828986;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhl7Elybel+Rg1H4QW5gQHMwnwJEIDje4ikbDfyFrCI=;
        b=jBtoOCtQrUD7blP1WUyVC5PERjIed3A6XyotqyGlzbfm7f04z4UcH23Qo0o4O7PY39
         8dTjFtl2MGbUoefdyecENLqYIrY7noK8vK6Hvsaody/H83IZgYrZgRDNOLDJF+wxnoar
         hJgsd+Wo/k1h+DLeDzggzzmDgGpiy7APrr94jiSauKn9x1RS2orUFSSXXA/EPkRHbR7Z
         aVdh4C/HzW7OqwijWNia8Fsc8HGZY9xKmqEKkSJaM+HXF3lLbI9x+Ak27nVTshpMERW8
         4hzQMjvXAYuGxluopeDg+1TKbsPGvWIAfdauXlzuAP/u27mps/lJB+sDIOfqU6uBl3ad
         So+Q==
X-Forwarded-Encrypted: i=1; AL+hErGQvkMwZs4ytx+5syUSOe8VHrnc9JdB+1TTcY8ijqLDJxmPPoJZyZDvD0U/QRVpWVNxWvbbxM9mkupLLRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z995aqJgrLFNRV1qEWmlC0gROMlIDuJqaG6cnzKeBJilxizOZc4
	xHOlPgIBYBPvuD0NvS8M6F4O/P45gPymCXCN6CMaezI5jORdD7rzKas/+CPJ6+2NLljoMG7DQcZ
	eM3k=
X-Gm-Gg: AZFdTZc6tgTpSaqz9owqbEJZySy18V2qeo/EQmlS0byOD/w/ZyHYtxDu8MxkgcyPyga
	Ni5w1KMjMPXScPAgLd0ZHJ7ZJKSP9lPYxBZcreWGBxM+tHNyd/Kljom6iFafpQMKjC14tV14Gdj
	O+sAXpHUOFqEIhUh2kNk8nZBCmtXWihLJBtRL/ChPWEE1miolKMlPi5av36HayVCIbCnsZTIgSc
	Lt0S17E2MW/xVk83U/0LIfbRse4ZMYvh7ohbGvQtVL7GfFO3BY/7HMLnhd+KWtFD4m17LK9k3ip
	wTCzlmnas8x8543FzY2uyecDEtq5UyKUGaZAmn5TdYunmGlw+F1DByHkw0os9VisQ4/2djxo/0E
	WhvNW8Q96J1uZa9FmrCqmqZacDYwUqtrqYRQmvdw0Z/Y1vIoZrjoymhhIJQmRJuoV0YAbQOeUbo
	h75+Dbx7Pf0dmi4FTKdYq4zCuF3HAcpZHTTbiuCa2ppZhUzf7IIPpfK58diBstM5/uWS5/nPl69
	7+K+dQ0KBT7isdtbc70D4tBYOjjZvaLigS/ia3kispHhkSzWc21oCx1U4MQY1kdEQI8vfJaetXT
	KQU2l0UHJwnmMCv5mkFxs4oR0CJ3M2021KpetB55HVNrQw==
X-Received: by 2002:ac8:5d08:0:b0:536:5c86:cfd8 with SMTP id d75a77b69052e-55d76a27b13mr744304701cf.12.1796224186241;
        Wed, 02 Dec 2026 07:09:46 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm338622981cf.26.2026.12.02.07.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:09:45 -0800 (PST)
Date: Wed, 2 Dec 2026 10:09:43 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: gregkh@linuxfoundation.org, lihaofeng@kylinos.cn, 13266079573@163.com,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: storage: shuttle_usbat: reject oversized
 device-reported read length
Message-ID: <fa628b4b-f1d1-4408-b137-f7592714831a@rowland.harvard.edu>
References: <20261202024441.52639-1-artem@trailofbits.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202024441.52639-1-artem@trailofbits.com>

On Tue, Dec 01, 2026 at 09:44:41PM -0500, 'Artem Dinaburg' via USB Mass Storage on Linux wrote:
> For device-to-host commands other than READ_10 and READ_CD,
> usbat_hp8200e_transport() reads the response length from the device's
> ATA LBA_ME and LBA_HI registers and passes it to usbat_read_block()
> without comparing it to scsi_bufflen(srb). A device that reports more
> data than the command buffer holds makes the transfer run past the end
> of the buffer.
> 
> Fail the command with a transport error in that case instead of reading
> the response.
> 
> Haofeng Li found this first and posted a patch that clamps the length
> instead (see Closes).
> 
> Found and fixed with AI assistance.
> 
> Reported-by: Haofeng Li <lihaofeng@kylinos.cn>
> Closes: https://lore.kernel.org/r/20260822194728.4151923-1-lihaofeng@kylinos.cn
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
> ---
> Sent as a new patch with Alan Stern's go-ahead; Haofeng's has had no
> replies since August:
> https://lore.kernel.org/r/5e690176-2e2c-4166-af06-9a35ff190173@rowland.harvard.edu
> 
> Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN) with an emulated
> HP 8200e: an oversized reported length now fails the command with a
> transport error and no oversized bulk-IN is issued; a well-behaved
> device still answers INQUIRY, TEST UNIT READY and READ CAPACITY. Built
> with W=1 on mainline and usb-next.

Acked-by: Alan Stern <stern@rowland.harvard.edu>

>  drivers/usb/storage/shuttle_usbat.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/usb/storage/shuttle_usbat.c b/drivers/usb/storage/shuttle_usbat.c
> index 563a2beeeb44..35129e82612c 100644
> --- a/drivers/usb/storage/shuttle_usbat.c
> +++ b/drivers/usb/storage/shuttle_usbat.c
> @@ -1673,6 +1673,9 @@ static int usbat_hp8200e_transport(struct scsi_cmnd *srb, struct us_data *us)
>  		else
>  			len = *status;
>  
> +		/* The device reports the length; don't overrun the buffer */
> +		if (len > scsi_bufflen(srb))
> +			return USB_STOR_TRANSPORT_ERROR;
>  
>  		result = usbat_read_block(us, scsi_sglist(srb), len,
>  			                                   scsi_sg_count(srb));
> -- 
> 2.55.0
