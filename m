Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014487;
	b=l4hkNCT9nGlrUDqKWusr5008tqxx/zCXO4dYuju4BRZFjOXF69jG3ZHu3MJ0gb7V0sgA
	 KT4EStFtBN4pXtyAmigon+8wZEuRhntVg0gtoU9MYTyW4UVtqJhili1VHnNKPIqDiTlej
	 c0Xju07J+Q67rECyKV/HgjLNsuKPFNusGr6aWPkJikw4uYfvc9oUFAfV1d47IoZSvVCaM
	 V+5p1cG488gtP/apADj8RgGtCX4038CbbERur1jKTfxY7OM6eymL74oQ+69IC1ghME1+4
	 PDwhinzr7VXhNvkBW8IaSqBXpAw38T7CAw9ViNzXmsrxtkpzmclC54Odn4Hhb/sRYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=quFUWZuz9P16XzS4RCxGNzEZL9674tfdSkJuxtdguJU=;
	b=5WGUAENnFMEJi5hxKuTXl2zKxoBk04zOgU6BKm7AJ2Ht+hN4rndr0fk0zWADgIiPMz/9
	 EhRXkLxA4uz2UgbHyvGyOn5xIs9u8ldQ6ITrvRtgNCfo4l2sOG34qtKQliub6ZRnqr/+v
	 UK+0MiFSpLCR3W5u+kqJ8FkDdJEd/Ofca9P0gX0iZdFPGWHirykSkVSKkvpoCFTrehyKI
	 byQgvJlOlScB96TGnlLtQFueBgBhhTp0cK2SUR+U54oRu0ywZZ/INPFKfWLPY+srGppVI
	 Iicb0foIc6zZX2TeKh4OatO5ktdP/DF9/akLebEz5THIjvYf/eVtMCdBD3JhSpu9uYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="qnw/IEiU";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C9F606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C9F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=qnw/IEiU
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862b3a39d0dso702265a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014485; x=1797619285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quFUWZuz9P16XzS4RCxGNzEZL9674tfdSkJuxtdguJU=;
        b=qnw/IEiUkBXZEzRUyCuIcN5lRc0puUQKNxWN/slY7XFsIckvZRrjEfH/GT9/a3/IvS
         4biyjBhwdcXOFR25/Sa2MJrduoyBn4BHHc3QQm1F5Zwo2Q4oxCFapUgxeuwv06sT9LFm
         fV3L5Nn0x0C1CzRO8iXUXUmoptwJUKCC4aJcGzV6tuQpwhvFes/uTZK269AVtQCdIe7K
         rOqWRld5ovK365YY88m+B+3LdDy1FlcvGTMtOYT/H9W29C1XYwn/qZPmqx5yoy5xoSup
         +jqt++6b+VKtTocRTR1soL6htMwLKp5LbT9KMVjUI0wzftpA/n40bU5KQr8yO3UCHI/p
         zfEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014485; x=1797619285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quFUWZuz9P16XzS4RCxGNzEZL9674tfdSkJuxtdguJU=;
        b=bc7WiTHLIIHmTlte7/jyGD5pQBHh+wDYjkx3c31cd+WNSMK3GqYHGZMQyupHgcY3dr
         542gd2pDrrqeGMw1hza3zgm/bdpNPd75e4+LzLtn+pGIGpVQFoGmsnwPVgs6L9SKudeF
         QhUm+4TPFlvUlz8Bom189t0SVMvBZ7LAwp2WxcOQbDpGCPQPjkeZIULI89rPj/mKi764
         3EVIz4PEJxgV7R81cAoYl7lkrsYofRYFOBtQh1k1MVAUv/V3IXF1XRgMKNswufm6Q6L2
         Rl/p+FCZprtyy7ZhsBm5En5ZOxRFBSyE8u0J1S3blRLg1Wip9ERv9iigxCiYYi9v/U2a
         /APw==
X-Forwarded-Encrypted: i=1; AL+hErGDRi9BEIhRPjARIjmERZnSwv8kxp0mmzPD+4qX0AQBIyWJ5E8AoSvFMNlsVitz3Pw3ABjedO5keFXWOWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z862sNfSDAt6d7WV0OCg6kjUvu2BNNPWBAT/io8/xG9bDak3acI
	2mn3PNU/FTkeOXWiJNeGMWT6v21INATDeLqSZo4UD+5l+u5vyOdhwt7B5u1jjQmkAY4=
X-Gm-Gg: AZFdTZemuMV76v1i9QpUivqkCoGwTeQ1t9HKIIZG9zFeu6bqkQGw9vgi6E9lgL/GuoK
	J7Q+0LTDXcJTx4k+DzwFIct6xehAmXi5WSdS1ewuD5S7Vo+Fgzzt53KJ/GIdznWiZvcy3uI2tYG
	g455Ke1DGG+BfDH+7zIjO9dFMq0yAsbXMIDbmC0XqyXbGNBt/4BvFqHR3U9/kDxMDt1laZ//gHv
	J+cCoEj6VSYmpjX0mUjVsxWSLLWFdUT/89GBOvlhlvWhCRczKEkou4/kkrPiBPM9AZt1gHLJ747
	xPyP/IGHc/3Er/6wGYCB26kfnLKcX6f/RDAW+3VJyx6bRvoi184cJN3f571OrnkO41ypobbsly5
	Fdl5o8njM2t3bW+0P6TmimHWl2vzUwlLmOUMhfBFm1y+dqHlKfQSq+5RuMdAw3QVUvgb/yHW49I
	gGF9Hi0E9g2M2nW8K6OHODNJStZUTDkFnzPZ0IMqLBfI8pTYFR3tcg6h8xj9wr/t5j/+Rq8A1k+
	QRHcEya/DSZ8aflV8IldbkMPuq3ua2Qo0nGh58j94aMfJE9TK05M/nAXw7TlOWDwzgm87G/qfrh
	GbjaoYAMhyl0zb7QIELcqIIBts1p3RmL
X-Received: by 2002:a05:6830:4414:b0:862:c089:d895 with SMTP id 46e09a7af769-8645babbe60mr4233955a34.0.1797014485105;
        Fri, 11 Dec 2026 10:41:25 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:24 -0800 (PST)
Message-ID: <e7525dab-d4e3-4c2f-8b60-bd4e67d7312d@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:23 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [patch 4/5] Documentation: irq/irq-domains: Document
 setup/teardown ordering
To: Thomas Gleixner <tglx@kernel.org>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Mark Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261211162752.390735087@kernel.org>
 <20261211163655.911058663@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.911058663@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>

One comment below but this looks OK to me.	-Alex

> ---
>   Documentation/core-api/irq/irq-domain.rst |  211 +++++++++++++++++++++++++++++-
>   1 file changed, 205 insertions(+), 6 deletions(-)
> 
> --- a/Documentation/core-api/irq/irq-domain.rst
> +++ b/Documentation/core-api/irq/irq-domain.rst
> @@ -1,3 +1,5 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
>   ===============================================
>   The irq_domain Interrupt Number Mapping Library
>   ===============================================
> @@ -299,6 +301,209 @@ with the hardware managed by itself and
>   parent irq_chip when needed. So we could achieve a much cleaner
>   software architecture.
>   
> +Domain creation and removal ordering
> +====================================
> +
> +On domain creation all resources, which are required to publish the
> +interrupt domain must be allocated and initialized before the domain is
> +created because the domain is published immediately when the irqdomain core
> +code successfully allocated and initialized it.
> +
> +On teardown the reverse ordering of the setup has to be maintained.
> +
> +That can be easily achieved by using devm_*() functions to allocate the
> +resources before the domain is created with a `devm_` prefixed variant. Then
> +the driver and irq_domain core will take care of the ordering.
> +
> +But in some cases domain creation and teardown requires extra steps
> +specific to the domain, which can't be handled by core code. To aid with
> +that irq_domains provide init() and exit() callbacks at certain points in
> +the setup and teardown flow.
> +
> +Domains with Generic interrupt chips
> +------------------------------------
> +
> +That's in particular required when using generic interrupt chips in a
> +irq_domain as the chips need to be operational before the point where the
> +domain is published.
> +
> +So an initialization order like this::
> +
> +	struct irq_domain_chip_generic_info dgc_info = {
> +		.name		= "chip",
> +		...
> +	};
> +	struct irq_domain_info d_info = {
> +		...
> +		.ops		= &irq_generic_chip_ops,
> +		.dgc_info	= &dgc_info,
> +	};
> +
> +	domain = devm_irq_domain_instantiate(dev, &d_info);
> +	initialize_generic_chip_data(domain);
> +
> +is wrong because drivers can allocate an interrupt in the newly published
> +domain before the chip is initialized, which means any related chip
> +operation will access uninitialized data.
> +
> +That can be avoided by providing init() and exit() callbacks in
> +struct irq_domain_chip_generic_info::
> +
> +	struct irq_domain_chip_generic_info dgc_info = {
> +		.name		= "chip",
> +		...
> +		.init		= chip_init,
> +		.exit		= chip_exit,
> +	};
> +	struct irq_domain_info d_info = {
> +		...
> +		.ops		= &irq_generic_chip_ops,
> +		.dgc_info	= &dgc_info,
> +	};
> +
> +	d_info.init_data = ...; // Optional
> +	d_info.host_data = ...;
> +	domain = devm_irq_domain_instantiate(dev, &d_info);
> +
> +The init() callback takes care of initializing the chip. The domain

I think you should rephrase this so it's clearer that the driver
writer must *ensure* the init callback initializes the chip
so that everything's ready before the interrupt handler is
invoked.

> +specific data which is required to do so, is available through the domain
> +pointer in the generic chip. The init() callback is allowed to fail.
> +
> +The exit() callback can be used to reset the chip into a default state. It
> +is copied into the generic chip from gc_info. The only information
> +available in the exit() callback is domain->host_data.
> +
> +The ordering on domain creation is:
> +
> +1) Allocate domain
> +2) Allocate generic chip if irq_domain_info->dgc_info not NULL
> +3) Invoke irq_domain_info->dgc_info.init() if not NULL
> +4) Publish domain
> +
> +The ordering on domain removal is
> +
> +1) Unpublish domain
> +2) Invoke irq_domain->gc->exit() if not NULL
> +3) Remove generic chip if not NULL
> +4) Free domain
> +
> +.. _init_exit_data:
> +
> +Data for init() and exit() callbacks
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +There are two sources of information:
> +
> +1) irq_domain->host_data
> +
> +   The domain specific data, which is available throughout the life time of
> +   the domain.
> +
> +2) irq_domain->init_data
> +
> +   Init time specific data. The pointer is copied from
> +   irq_domain_info->init_data and cleared when the domain is successfully
> +   initialized. irq_domain_info->init_data can point to stack memory or
> +   other init time only memory, so the init() callback must not cache the
> +   pointer.
> +
> +
> +Domain level init() and exit() callbacks
> +----------------------------------------
> +
> +If the domain requires to initialize data or resources before publishing
> +and teardown before removal then init() and or exit() callbacks can be
> +provided in struct irq_domain_info.
> +
> +The init() callback is invoked after all previous initializations including
> +the generic chip have been successful and it is guaranteed to be the last
> +step before the domain is published and available for allocations. The
> +init() callback is allowed to fail.
> +
> +On teardown the exit() callback is invoked first. It's not allowed to
> +fail. The exit() callback pointer is copied from struct irq_domain_info
> +into the domain.
> +
> +The following example illustrates the usage::
> +
> +  	struct irq_domain_info d_info = {
> +		...
> +		.ops		= &irq_generic_chip_ops,
> +		.dgc_info	= &dgc_info,
> +		.init		= domain_init,
> +		.exit		= domain_exit,
> +	};
> +	...
> +	d_info.init_data = ...; // Optional
> +	d_info.host_data = ...;
> +
> +	domain = devm_irq_domain_instantiate(dev, &d_info);
> +
> +The ordering on domain creation is:
> +
> +1) Allocate domain
> +2) Allocate generic chip if irq_domain_info->dgc_info not NULL
> +3) Invoke irq_domain_info->dgc_info.init() if not NULL
> +4) Invoke irq_domain_info->init() if not NULL
> +5) Publish domain
> +
> +The ordering on domain removal is
> +
> +1) Unpublish domain
> +2) Invoke irqdomain->exit() if not NULL
> +3) Invoke irq_domain->gc->exit() if not NULL
> +4) Remove generic chip if not NULL
> +5) Free domain
> +
> +For information about init() and exit() data see :ref:`init_exit_data`.
> +
> +Domain pointer hen and egg problem
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +Many interrupt domain implementations require that the domain pointer is
> +available in the domain specific host_data structure, which is used in
> +interrupt chip callbacks and other places to get access to the domain
> +specific information.
> +
> +This creates a hen and egg problem because the domain pointer can only be
> +stored in the domain data after the domain was created and published. Which
> +violates the ordering and consistency requirements.
> +
> +There are two options to solve this problem:
> +
> +1) Provide a storage pointer in struct irq_domain_info::
> +
> +  	struct irq_domain_info d_info = {
> +		...
> +	};
> +	...
> +	d_info.store_domain = &domdata->domain;
> +
> +    If the pointer is not NULL irq_domain_instantiate() stores the domain
> +    pointer into it right before publishing the domain.
> +
> +2) Use the domain init() callback
> +
> +   When the domain has the requirement to have the domain pointer already
> +   stored for domain specific initialization then the init() callback then
> +   it can do that carefully::
> +
> +     static int domain_init(struct irq_domain *d)
> +     {
> +     	struct domdata *data = d->host_data;
> +
> +	int ret = __domain_init_start(data);
> +	if (ret)
> +		return ret;
> +
> +	data->domain = d;
> +	return __domain_init_final(data);
> +     }
> +
> +    The driver has to ensure that the data and the contained domain pointer
> +    are not propagated or leaked when __domain_init_careful() fails.
> +
> +
>   Debugging
>   =========
>   
> @@ -324,9 +529,3 @@ functions.
>   
>   .. kernel-doc:: kernel/irq/irqdomain.c
>      :internal:
> -
> -Related data structures
> -=======================
> -
> -.. kernel-doc:: include/linux/irqdomain.h
> -   :identifiers: irq_domain_ops

