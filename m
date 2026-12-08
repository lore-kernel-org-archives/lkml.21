Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738164;
	b=B+Je1+/6LJsdAk6KYDz6DGLv0f6+wPMq7jY2/dWP/2ioHeNyjBLqspixdMNTWilzRAsU
	 aVspHG4JYez7e5dWHHyYbNIf4Nq10FgbWKjJ5YF2flGM22Fa/Gn0WjChC+mpsiAMftvGO
	 7Zww+YoCGHiBqb2wfZmrc7/LJcZASMN10ndPL8vkBOLylsVHK1/nXL6nWkEW8NUI4Znik
	 ZDibpOmgPbG433O/L6T81SpRojLxzagkoH6BdlQEKfP4kBwq4+06XFxbNXFkhiRsKQHCQ
	 LtICVG2JItnbRyMXWA8VoxNs7RDjlaAg1uukAYKe5NXWpRE6e2GpQRclsDtDtME1H+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
	b=dXnjA9ZMOVhhjqqGCPy0KPZxRzZDRrmoW7Nhw8wr6SnRRUw9/N91iKrfTnRRQtRZ+sYg
	 vl92WX5dVI3HV7z4NFsjGbEeIiEi49txCGc6JC4t8r0byViF9lg6MEzhfDvIPNAkajLLI
	 Iv27pE8I6PYfMiCCX739h/YxQCCkX3vhm1EjbgwFSmwaDrskV9jMAbpyt5adQo3EgS8Lb
	 FVfwxN17NBXdedQe1CeyRS5vZ0iii5r84iZK6yiNgArduFUGA7XF6u6jtBcFsbvPQxU0W
	 pakcO55CinHYvdMtv+H7tyRYxgIBj07NvoCIbZKFrjcTQlmSWXE1w0NPt7lzYhhkA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="Vjq7B/Nc";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A248606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A248606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Vjq7B/Nc
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so35968375e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796738161; x=1797342961; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
        b=Vjq7B/NceijlYRHzodXk3iiwhraBa4IVweWu8G94PcsB477FlfL6vTUihorxVycQah
         syVXsfC5O18ZwHOqIN3I9LWTKBypF9KiBuSVZJAsOOKdFyLOJBERpqwSAvuboDwXjxRc
         etGTMGvWbEmHm7vhWhfFKbiHZ9qM/MzAnQAdkvw04hh9/tRugA+4R2veRYxtWDGXvSKv
         0zwTxFrDj2FeOMH5tDQGHIDp4uAtIQMnqvn7NeNUr6v/8QHyuZT3uqMpJUNlctOgPAZM
         Pvdv+nMy9B1Bt3SMZDfo83xf4RB82NcVZ4ey5OHjA/V4JLN2yKeXk6AYZTNkg00vOmBC
         ZSRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738161; x=1797342961;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
        b=0xSNljGplc6w+rpCV/45aDz328Rfjvh6tQDFhwyHyU1txEjoLULdcPc3yBXnJKA1sh
         FGfO0W9XdMKlgOVjWmcTv9Ryp7x0OU7n1NDk7yKbSXKw4bf9/+cVzp8wx6oemld77GHS
         X/rD9Ttfu+r9Ody7tGFis2P9E0Lb7gWrZdfvGZPZ07WMFBJPbC1sjBtDZQKZytUCFU9b
         AXwtlz0KhJw06/jIX6WiD02kFYLjpRSqRZvIdlflxM/9evV5iAw5lLm34wTxSr86Z2xV
         hpPdT2MaIisGJOuKcLOwkwwTsThcw10qgwC0r24gyq+pUVvS0u6tPhRSuDAJ/ry/z3/o
         9vNA==
X-Forwarded-Encrypted: i=1; AL+hErH1YzlEJN1ou4U9uc3zwPTPixGjVELcwsYKtEaV+NOiLVkOF3GXtTffMjkwTahhguD8OlnSQZOFN1qMYBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EnhEw0BOmQ87tJkjtGGIVLa1UqKCwAtL+tSOVX4suIJbWS0au
	9sZnUU5xvfq7mgNaP3SK4liysswA8NEQYkGdrm/l+U6h2FEfuzEngQz+CkU3lfrcFB0=
X-Gm-Gg: AZFdTZfwplswlyShK+w9341TF1t+YVNNB6E2B9VthV94NbigaTMtiAXUC/xaArEXngP
	KoOGn0yThzXDd1nmomt1xtZmN0hEVYJ8RRv6gha+7UjUVy/M4jJse+rBXdYBMPHZB9SBGOXFWrV
	SkLWZHEcbBfoJn3uxP5tJgsDHXPS1F5jVyQopSSryFTgdzeAMUzWoFXtwhpyMMMldCwtCAmULvg
	0wtCNxk7uoYpt2H+JRYXYhhiTCMQWhDF6de2qDbFQI33GA6pReRqUVrrB3wdAQxIwUMcRmDP+RZ
	eDclqWIGUtfQnmxTbIvYaWyGoVSooa1xkmDOgCJH97xU5Y6oWnxnslipthuNw1sHR+ko7RdQ0Ls
	T81sUO43iWefqQwpCuuFOG9N2PPuXttqH6seglDSLmNfkFHTKmpdh80skrdPgbtHLf/QKmXP72q
	Y9bisiFnMCo628dXdjh+ek/IJnk/V/41HU56UyRvMXYKHL5YPY7bdURFfk9fRddH4aUWnULaoom
	NcLY4WKXDnElk1XNq7Kpg1JxxINt3CYYUJx5F1Srd9N6iYgTlrEXZW0504/jFZeaf3j1nU7ftR1
	c9sTU3AD4pabzcYG2LLtMZA37fC0340wVOe2Te8=
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bbeb8be3e7mr281764185e9.11.1796738161050;
        Tue, 08 Dec 2026 05:56:01 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2796sm30517325e9.0.2026.12.08.05.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:56:00 -0800 (PST)
Date: Tue, 8 Dec 2026 14:55:55 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <axgK--TrFI3uaL-w@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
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
In-Reply-To: <yq5awlpp1nre.fsf@kernel.org>

Fri, Dec 04, 2026 at 08:57:41AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add provider validation, instance registration and lifecycle management
>> for the attestation family. Each instance is a device of the attestation
>> class, with a node under /dev/attestation/, and embeds its CTLV
>> instance and node.
>>
>> The provider descriptor is one immutable evidence and MR contract; MR
>> state follows in the next patch. The core object can be compile-checked
>> here. CONFIG_ATTESTATION remains unwired until the CTLV handlers land.
>>
>
> [ ... 444 lines skipped ... ] 
>
>> +/**
>> + * attestation_register - Make an allocated device reachable.
>> + * @att: device from attestation_alloc()
>> + *
>> + * Return: 0, or a negative errno with @att still to be put.
>> + */
>> +int attestation_register(struct attestation_dev *att)
>> +{
>> +	int ret;
>> +
>> +	ret = attestation_registry_insert(att);
>> +	if (ret)
>> +		return ret;
>> +	ctlv_publish(&att->ctlv);
>> +	xa_lock(&attestation_instances);
>> +	__xa_set_mark(&attestation_instances, att->index, ATTESTATION_REGISTERED);
>> +	xa_unlock(&attestation_instances);
>> +
>> +	ret = ctlv_device_add(&att->node);
>> +	if (ret)
>> +		goto err_withdraw;
>> +	return 0;
>> +
>> +err_withdraw:
>> +	attestation_withdraw(att);
>> +	ctlv_unpublish(&att->ctlv);
>> +	attestation_registry_remove(att);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(attestation_register, "ATTESTATION");
>>
>
>I ran into this while implementing SPDM attestation. We should keep
>ctlv->registered false until all registration steps, including
>ctlv_device_add(), have succeeded. Enabling callbacks should be the
>final step in attestation_register().

It is the final step already, only not by that flag. A callback runs
for an ioctl, an ioctl needs an open file and a file needs the node.
The node is added by ctlv_device_add(), which is the last thing
attestation_register() does, so no provider callback can run before
everything else succeeded.

The instance is published before the node is added on purpose. The
node can be opened the moment cdev_device_add() returns, and it sends
the uevent, so udev or a tool waiting for the device may open it right
away. An open of an instance that is not published fails with -ENODEV.
With the order swapped, there would be a window where the device is
announced and every open of it fails.

The order also keeps the error path simple. If ctlv_device_add()
fails, what is unpublished is an instance nobody could reach. The
other way around, a failure after the node was added would have to
take back a node userspace may have opened already.

What did you see running too early? If it is a callback that runs
before attestation_register() returned to your driver, that can happen
with either order, as callbacks become possible at the last step
inside it. The driver has to be ready for its callbacks before it
calls attestation_register().

The naming does not help here, I admit: ctlv_publish() sets a flag
called "registered". I'm renaming that for RFCv3.

[..]
