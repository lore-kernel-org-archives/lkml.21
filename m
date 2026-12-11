Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014481;
	b=SSTpERLhznM+G3jBg2g2seAlonfjxktMH/haG6nAReT7eqyq/ihwITQxK6K5txdYpnoU
	 V9e7EFuHOB++RCHtxnJWmUIH6Vlo7EYGoEQ+Vho/9M8sgFIMYw3lFZ9CbTS1NC5oGIUOu
	 OWSt446Ry7ZSIuclqcsazIA9wiPuvpNmz+pi7TbVxEA1LZ/2hE8ewVQ9Q7dwaAKoK2pGJ
	 58ZQD0j9g9cBwF18sJQGq2FKmbVU+R+4W34M3TgWyhzo0X8KEu6RSVOPgBD0LrI68M0la
	 mcdhyUIk5zHT6oggREWix7YFprS/cY2yAuti9yg/Ld91KytWczzmxH9Z1t3na7iQtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
	b=f9MSimWXqKLQ9gY5/vIQmQjjem+D2EIn84DIURLq3Wn82V7rKMdr5//zt9p0gxYx/gPZ
	 455A7eJjFQMY/1pa5K62kgfRViqm0hx9Fiwt3aFJBc0dWo1aXDLCDZb3JjUP5rnpFsbqI
	 3+a5xVcyAf3igAXyDc7YD4QSaj+mFfxqO2+SaeTdOEBPA9DZXMX0JiZ1PqqMnKeqZOXQc
	 jPrZWMjET13WQA+nuy1PgOc/BtUsGuM0Nz7vC6L9CsbZ7BWDv3kNX0YL1/ThOPPqxddAT
	 /s6DvwB21mUXUUo7r5UbV8rt6/8RrNvrA/RIYvhEQ1S07WzYYB5psK1ODZOHDSV0LbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=DqW8IwTh;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE69A606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE69A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=DqW8IwTh
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b3a39d0dso702195a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014480; x=1797619280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
        b=DqW8IwTh4pv89g3fqQj1qOV2qTL8o4nrBVrDsGseqUuYSE6uqDPPM3R0usuKqvvVc1
         +IIfdHOpog+UVRd3AK113+lXQDPqbq0AwSIvldNAXYaW/MGC/ksoIH9wF24oYhSUBxYK
         DbAbqVW+Qsn1vha4xNHKrFgLWbcF651luNUVuUrFgnKPwGSNOVIZAWyghzA08x7K2m/o
         AmCI5IkuyifkirNdnWYvxv8w7UR+mKYQ2k0uAUK03tj+JLeIRzjUyMLOm2Hjy/yugbrX
         9vAGP0lry/jcrDlWZrc1/zfshUu+uP17ui5Un/3aMSZXCLneI/Hq7tf/no46NBvZvW+p
         LtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014480; x=1797619280;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
        b=O68CUptnQGS0QyfWbhkf4n021Yypuewd+GVRzN63zgut/jhSsnsdfwZq5AodDfJpm/
         V6Qjx0aIc1pKgF4VIjaGw2CDpibxBjAq2FPaTKItpV9vnKoFmHB95p0sXJVExZ6g5WNF
         ZJr3tPCB8qE66RVeSboPJuNN+lw2yDpfXpPMfFf43kC3DSK8lIuK28ucUqVSdMfQtqLw
         azGmCTUQDnctk8BL6cse5au+31aImu8y1RCkDfLYFaJpKwl6pYT+1cpaQly1+AYG4VFj
         MXFLGew3isapQhyPRNb0i93QnU2WUTACQRxKpn4F3b6Av6WU1Y0PJT6hte0/9XmtQoMf
         3oQA==
X-Forwarded-Encrypted: i=1; AL+hErGCRKXZtFLWROfx+k46kpMpgCHPoIYg7DaqR6NiRIRz0B6wIGVtCycjVivKwUK6cvjhJ9FEacyvACTPPbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zsusmGaLnsqFcFGVgjgvvzyty1xdTw3Pw/IrIEENkSDZBC7t1
	NCzmzt9EqWIVpc6qxMag8uNW0r9SWiP2WA1uhMu1VL5NXm1M2g4jBfCgm7Jy4j6c5f0=
X-Gm-Gg: AZFdTZeXcTbzbuJr+Lv8/go5aww2QY4/270g1Dy82oSyJ1MFTQSBLUqQfGRRy/XlBIT
	ABc/GLm9jNwY2kqJ/GfUKwfrHqgpsMpFIPq4RmEGOIq6PZ+Tf9m/CiOuqPQyym6N2/xPPqsoPK+
	1L8z+DH4BsjzSOGmB0hRKS3dQ10HolQXO9uQfQlmiuJhZApuZGtE5XJVduKu009qTUNXT13aJ0C
	etVvtRY/02XsNLfW/8Pqf89chmbH+3IgEE0LSp1kiV0E+DIM0UWG1ofR6X34X37jBk8uZWYkji6
	jWeME2XncXJwTFDoNCYfbnlZgGv4LLqFVzR5GVYaSGqyV3eFUjE3/jV0gauQfPLL7wmpwY2sX3q
	d4F8E0BCGurpknfqhX5XwUgle0sZnVtkuENybNSptyEXL+xcL1PAROOhK2rbfroCg2+ixJqoDYQ
	ipeZMFRlgJAovSuHtBkyj6TlB2xCsWehxQaQnAtLEL3lD4Rx6+CjWWi8uyWPXjDq7TomQewO8pr
	sYb11+vexnGDuwFHnIKivcj32sWWz0rJ67z8G7qs4O//AnZZi8Po7VXXlcWoawTsgc2IzbbkARj
	R4xXyvuThQzvNxd5F4rDRayl+DL2Z/Bg
X-Received: by 2002:a05:6830:411e:b0:862:bb04:b557 with SMTP id 46e09a7af769-8645bf02cf9mr3934136a34.8.1797014479804;
        Fri, 11 Dec 2026 10:41:19 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:19 -0800 (PST)
Message-ID: <7f623110-6f8b-4387-8edd-9a92f52f0892@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:18 -0600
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
Subject: Re: [patch 2/5] genirq/irqdomain: Provide
 irq_domain_info::store_domain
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
 <20261211163655.830278959@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.830278959@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Interrupt domains must be completely set up before publishing. This creates
> a hen and egg problem if the domain requires that the domain pointer is
> stored in a domain specific data structure before publishing, so that
> e.g. interrupt chips can access the domain.
> 
> But that's impossible because the domain pointer is returned to the caller
> after the domain has been published.
> 
> To avoid that drivers have to provide a irq_domain_info::init() callback,

This is confusing.  I'd end the above line with a period, and then
start below text differently; something more like:

   Instead, allow them to provide the address of a pointer within
   their domain-specific data structure, which will be filled with
   the domain pointer by irq_domain_instantiate() before publishing
   the domain.

> allow them to provide a pointer to their data in struct irq_domain_info.
> If the pointer is set then irq_domain_instantiate() stores the domain
> pointer there before publishing the domain.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>   include/linux/irqdomain.h |    3 +++
>   kernel/irq/irqdomain.c    |    8 ++++++++
>   2 files changed, 11 insertions(+)
> 
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -334,6 +334,8 @@ struct irq_domain_chip_generic_info;
>    * @dev:		Device which creates the domain
>    * @dgc_info:		Geneneric chip information structure pointer used to
>    *			create generic chips for the domain if not NULL.
> + * @store_domain:	Optional pointer to store the domain pointer before
> + *			publishing the domain.
>    * @init:		Function called when the domain is created.
>    *			Allow to do some additional domain initialisation.
>    * @exit:		Function called when the domain is destroyed.
> @@ -360,6 +362,7 @@ struct irq_domain_info {
>   	struct irq_domain			*parent;
>   #endif
>   	struct irq_domain_chip_generic_info	*dgc_info;
> +	struct irq_domain			**store_domain;
>   	int					(*init)(struct irq_domain *d);
>   	void					(*exit)(struct irq_domain *d);
>   };
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -356,6 +356,14 @@ static struct irq_domain *__irq_domain_i
>   
>   	/* The temporary data may live on the caller's stack. */
>   	domain->init_data = NULL;
> +	/*
> +	 * If the caller provided storage for the domain pointer to ensure that
> +	 * domain->host_data contains the domain pointer before publishing,
> +	 * then store it now as the last step.
> +	 */
> +	if (info->store_domain)
> +		*(info->store_domain) = domain;

Parentheses not technically needed here.

					-Alex

> +
>   	__irq_domain_publish(domain);
>   
>   	if (cond_alloc_descs && info->virq_base > 0)

