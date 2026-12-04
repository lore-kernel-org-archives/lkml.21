Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383308;
	b=wcabR5SWE/cwdEdEmwDMjYcarErhrCs3qotkWC+Czzc3uu4EI2fELRHJLBrWAcAjll0k
	 AczWOQhR+Ifaf2FKZUJ1qVzBQcPf8lxynMQSjSgHmi74YBh6hVrKfDhXR3v0MfE4rL6ub
	 3CGH0qKHJXqskinGirEPo1q3CRjBK7LuwFR2i8uuVJKHhOEECv6BChn6/mJoM33NcHPYu
	 KDCZrGW/Hv1gJQoEjN6ghy4PdcFpTXqyqvmc5VBwFqGP6yq+voqxJQG57HohxtFaJ7QIP
	 jNDYZ9t7sPaJkfo4TdPrXVtUptBfRg7xbb1Da5uPamLjrj1nvwKf1nQkA/ZVEcwFSQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383308;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
	b=I5RtzS2rdqRdYJeaZAU1I44b7lrGsVRd2/gkQMM0vge0zWtFVHmST/zWiLRG8mo7zxRM
	 CzMI5f4NQD+HtWiCdKsF7zZUI0Up54uMrQpyJvKkASln4NQf0udqc9hP51EYMEs+B8uK7
	 VB+HXN2jW255YhCMB3rhIS7aPNY6OsMNwfyOZHILv288TGoxdPJFT7JJLN94iuKNk2YFQ
	 c/7OBV44JBxrSmQAvJZ+fHTs7MJcEmBVDdcwRsnmuE08Xe5hgarI5LtuI6zZhx9w8bjKp
	 yNrwq9T+dPI9Igvaz/HZO9Zw754g6wzBCSzDWb77vh3cBxqnT3/KW2JIJizVYh5zsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a/9Yi8KD";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=msWctkBT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E252606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E252606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a/9Yi8KD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=msWctkBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
	b=a/9Yi8KDeTpy1cpFAXIXd3UaPEfUGcvUMd+X+Vhy8NTshC5u+CcrfzTvdY1r91aCvuzlVf
	i+ahHKgf2JuUkld6vk61gO6um88UY0iqpE/BeHA1IKHrEIbWyi5PTRoz1R6mKpLMkui2D2
	krGEv+DgGth9vUW5IkqX3Yu1hVG0kJc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-197-0UuM2y1DNIGjPLfUDr0pbg-1; Fri, 4 Dec 2026 11:21:45 +0000
X-MC-Unique: 0UuM2y1DNIGjPLfUDr0pbg-1
X-Mimecast-MFC-AGG-ID: 0UuM2y1DNIGjPLfUDr0pbg_1796383305
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a799d93bc3so529207f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383305; x=1796988105; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
        b=msWctkBTXVWi7qDiOuJACWdgzDlZWcggCT6qpqWzRibLW7E2Obfh6FX+HersxrTGxY
         TXLu7n0P/6cy+5G4VBYeae2WX7TOUXevfYK2ClOD0cTTs5N1hziT36ysCkiDt89pVE/j
         xnU8XRp2BiMOP7/hauvui7IYxL/8JmOfz23Xs8qyq19sxux9UGMCmlE5FJYGqwzl4onk
         MyvyjrGonPKzGFW6ohoawoa6uDeNHcnCk2WjaS7o5c3Nxf49Hv4EZ+pQIY+Iyut3//5p
         Wx3bkgBuCk7SmQHQXD5CGBhuZjXxSSYXL5tWMiIwCePwVQp0AcyxTdpg9pHbvuvoWfTl
         xJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383305; x=1796988105;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
        b=UVDkty2ryovxCcj59WBIzov5eRi1GP6pX+lrSIkVrPccIF0siJBnEj7zGNslSwipZn
         KKBk4i1PNNriBkX2X544fBJsMwXsmXLhKenSrF2PWkBbM5gqFmfy/gRuBGSTLRDhld0Z
         WKzUWkkxTQsvNHZLZtfODTbWuhl74EL3isfXVRwaPcAbqLNUaYCm+UDwA0SWfwyG1Jvo
         502te2PMdh9AxodmRE9VLqOL/aj2e5LN2VizBXn3+bfg/exReH9OOMicDFA/J1jXimQa
         8OkGNct3skMFgGLuJ/Ncx3UhDtjDSIiSnYb456h3l0NWopo1S0C1d3lcunWLexrRbc61
         aisg==
X-Forwarded-Encrypted: i=1; AL+hErExn9GgQyg7uisfUDFCV9cUGGjoFQ8uCQTEwaAeGeTXSKxgS2lug9dflZ0IbEeNMP/2qqRVKhW7zLgEYdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KGVl/cH/nO2JW7yfDpDMpcJJV47fd3g+x+zXShvWUhWmEGavt
	mt8o2HUz0ZzW3/0mi3mXyIdGGb8uEVO74VXJxBDQw2mfZgQbDT7vFGxDIgObcDpx5DjTCqw/DA1
	3sB3lhwHgtM6Q1VopjMr4AX2kXR9Iq/ulvrXfJhzUgsDC+GgTMrPyRCLCoKf81HBi/Q==
X-Gm-Gg: AZFdTZe5kwLhmK0kk1z66SrxMzOrWxF7vSl5jeqKX4jQZaoD/qkl1g1ZvZcYC4NFHpR
	6R1SCfmRg9GCFvmY3nw0xqH8MsfS5K4K+lmy04mQZZInTuTBWW4XJqav3Dz/xPg3saAnVDrQb5S
	nCI4+jfPJHhKueeCqWOx8nt+J8E/NQ9cPJSyUOlDjXztTVwfzt9wUAQdzfF+Ehwzv6yiMtIBQfm
	tM6CWZedv0XPwMB/6HqvEDyd8AVM7fFqFmWK87KsjjX3K3xeKzdB1l4leQOaX35naZORyzE+6Gc
	BvXPSNw43rmhsGAQlQyUDjrd7XKWVMb+PxSFIsjLiLW1Hopr0EOAXmpVRXlxWbcS/ECR6/v0uW5
	NWvplcqGFdnYNl8oOpAlkL6oVOhDgCR3ZDU5C4ymNmQ==
X-Received: by 2002:a05:6000:18ad:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4d1e909a6c1mr3317300f8f.30.1796383304643;
        Fri, 04 Dec 2026 03:21:44 -0800 (PST)
X-Received: by 2002:a05:6000:18ad:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4d1e909a6c1mr3317241f8f.30.1796383304129;
        Fri, 04 Dec 2026 03:21:44 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm4585850f8f.54.2026.12.04.03.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:21:43 -0800 (PST)
Date: Fri, 4 Dec 2026 06:21:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	linux-kernel@vger.kernel.org, linux-hyperv@vger.kernel.org,
	kvm@vger.kernel.org
Subject: Re: [PATCH v3 08/11] uio: Allow untainted use of driver_override
Message-ID: <20261204062100-mutt-send-email-mst@kernel.org>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
 <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>

On Fri, Dec 04, 2026 at 11:47:26AM +0100, Uwe Kleine-König wrote:
> uio drivers support being matched to devices using the driver_override
> mechanism. Add .support_driver_override = true to continue having
> this mechanism work for them without tainting the kernel.
> 
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>
> Tested-by: Michael Kelley <mhklinux@outlook.com>   # uio_hv_generic.c change only
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>


This patch is just a technicality, if the rest is merged, this part is
ok. Without taking any position on the rest, this one:

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  drivers/uio/uio_dmem_genirq.c | 1 +
>  drivers/uio/uio_hv_generic.c  | 1 +
>  drivers/uio/uio_pci_generic.c | 1 +
>  drivers/uio/uio_pdrv_genirq.c | 1 +
>  4 files changed, 4 insertions(+)
> 
> diff --git a/drivers/uio/uio_dmem_genirq.c b/drivers/uio/uio_dmem_genirq.c
> index 263c1ebc2d57..71992431770e 100644
> --- a/drivers/uio/uio_dmem_genirq.c
> +++ b/drivers/uio/uio_dmem_genirq.c
> @@ -309,6 +309,7 @@ static struct platform_driver uio_dmem_genirq = {
>  	.driver = {
>  		.name = DRIVER_NAME,
>  		.of_match_table = of_match_ptr(uio_of_genirq_match),
> +		.support_driver_override = true,
>  	},
>  };
>  
> diff --git a/drivers/uio/uio_hv_generic.c b/drivers/uio/uio_hv_generic.c
> index dff92dcbb10d..255c2b5730f6 100644
> --- a/drivers/uio/uio_hv_generic.c
> +++ b/drivers/uio/uio_hv_generic.c
> @@ -407,6 +407,7 @@ static struct hv_driver hv_uio_drv = {
>  	.id_table = hv_uio_id_table,
>  	.probe = hv_uio_probe,
>  	.remove = hv_uio_remove,
> +	.driver.support_driver_override = true,
>  };
>  
>  static int __init
> diff --git a/drivers/uio/uio_pci_generic.c b/drivers/uio/uio_pci_generic.c
> index c0cab3adb7b0..9785df9fc5de 100644
> --- a/drivers/uio/uio_pci_generic.c
> +++ b/drivers/uio/uio_pci_generic.c
> @@ -140,6 +140,7 @@ static struct pci_driver uio_pci_driver = {
>  	.name = "uio_pci_generic",
>  	.id_table = NULL, /* only dynamic id's */
>  	.probe = probe,
> +	.driver.support_driver_override = true,
>  };
>  
>  module_pci_driver(uio_pci_driver);
> diff --git a/drivers/uio/uio_pdrv_genirq.c b/drivers/uio/uio_pdrv_genirq.c
> index 87e43821ab0c..022178248962 100644
> --- a/drivers/uio/uio_pdrv_genirq.c
> +++ b/drivers/uio/uio_pdrv_genirq.c
> @@ -261,6 +261,7 @@ static struct platform_driver uio_pdrv_genirq = {
>  	.driver = {
>  		.name = DRIVER_NAME,
>  		.of_match_table = of_match_ptr(uio_of_genirq_match),
> +		.support_driver_override = true,
>  	},
>  };
>  
> -- 
> 2.47.3
> 
