Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162157;
	b=BcB8l845Nn0zNbZrXZM2mkvsBDBtfWhyqDME5n4DEyQwk1ofSV7ycv2rOsP3/LkB5nGO
	 H9rh/6rUS6odHeiGwGBkUXhIahLxXn8Sq+O+UYBWh968rMVVzLmBbXmkVvV5MrOD1DerZ
	 9Hfod4I+m9SqLvRxKJWqX+mj0pL+mDvEmoLiqtUUng+jhrI8hA8kNtNUzeLXIlv3RD9EO
	 +DH2nWJ6yJfyGjQ6qngoLMoWbvOxEf9wSeZv3Qb0JxlvaDl2Nsvob7sXYJRmNbiLQ3nA1
	 MzG4LMNSBj6M7ZZ+xCr1ylljQJbGMLkBvaT01WTq0/WuieEv96Oa6/kttUJXhaJU2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7Fu4Zs8AKqAfOcOdLIdYUJ61WIr3NQ8QejM06oT6qw0=;
	b=sTdyvlIQ6BMSIQN1/8GnkOCR73t+f/SLpgcPSgIfG/SOY24KRl/kHsX2pxVPfZwwI1gN
	 /xgS8Oyu3hwrxpNbi+Uq9h7QV1AKE/NlKK5GnmAMSPG4Tb9ShhFQExt5WG8UY22oAvEjQ
	 FOAfP3Bj6MGIc3T/EwZzNTWXNDwbL4GX0RdtIxwbhBs2qYBVyMp7icdXwj2equT0Xeebg
	 rgAMI5MWmE8hZpgquCGZIpJmkTYBw4m5ufjtSeZvzmV2dkfWTpoAheGWXq9P6852Y6ES3
	 mphocLa/F2/3JuybzQTP03FrEFoWkewrV3LuPL3gs+ungSGdPKTrQ5ixkOP3zn5vbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=philpotter.co.uk;
	spf=pass smtp.mailfrom=philpotter.co.uk;
	dkim=pass header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Vj0Uvob1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4194F606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4194F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Vj0Uvob1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so127053885e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=philpotter-co-uk.20260707.gappssmtp.com; s=20260707; t=1796162156; x=1796766956; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Fu4Zs8AKqAfOcOdLIdYUJ61WIr3NQ8QejM06oT6qw0=;
        b=Vj0Uvob1CJgTvK81/mU9q0RK9/RR2CYa8MMFEQoD1zjyowycXQGptXzevvoO0HrPSU
         p+BFrcuIJpG09Y65nRA3Zw3fcbtTtlch7JjGbcdgmWEikB/3UjPYEVDEtugeh4EGWB+1
         yxtgn0uDOe70BMjNqObv/4nq4IpErPKCE0GQ9Qe7bgF4Vc/cPFKNZj9xAkgnH1uPA2zb
         BLNcDRgLe1tIHjwMrv2hjFRkcO2HyL5x6xbmcRD413ZFS7t1ZtEueVgtamiMoY+W0+Wb
         exixJeYalh66uE7ta2dyDQY5StIZKlQ+vgI80W95y1LGFdJPnJmrLbDc6wgrGQ58NjZ5
         yhkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162156; x=1796766956;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Fu4Zs8AKqAfOcOdLIdYUJ61WIr3NQ8QejM06oT6qw0=;
        b=zISilon0OpvsxPFMg2grWhP7ddq8972NpmWbYpgLNZJZrZFRTiJ3F3JnGcAr5/tBnO
         xKGhLKwL2fL66G3v9YpNf9GbrcMjfMAsPh0w9CqR/uz4UmUFhL3lWvc65/v4gI/Dg8bX
         6DorkfGiamvROpKCwC0gT0c4Y7W1xdL/FPHbsRp0IOQs3kXHqELUgyLYLsg9CWYaw9O+
         V4J2c/5uTaxF45DN6ds+ujaDTtSgwCoz4liMpG3cYwNXFETJoPVvyjgy1HwFuGwHLMwD
         j7gHhSJBeBY8Gru8za7fnqMTOqSJh5liMY+t4xQWtzUQ90xbA/yZMtEjnIWq6uE7VT0o
         LiGg==
X-Gm-Message-State: APuU4Z/e2Rx20W++yjCmvCEHHpBJuvHdpb4hLWzNbwwwGKI9U5SSOaVr
	OUcOwKDcK0NHcXj/q8fBLeTalnGcDM5BwWHbVIUCn3sLze3ls740BzsPUEVIgox5Glw=
X-Gm-Gg: AZFdTZethctxEcAeZpIU8mTrbjFudTVetCscMb+kEs+LZTEMQhZJtrRL8Iqr33TaNMn
	PavrFYzbhN3yTSb3Rn29Xi0J11FG5gh9/gQ1fuuFJS2BnasHOpFTbCssOAWhBbxxcSlAiVN5Upb
	go659DHuV7wvSmEOK4G3LRy0us1bM5c/rFFqQq/VS3fXW8d1M4iI+mvlieOTs2RfjdpwlRGmocX
	OtTiOgC3308LOgK54q0iffft1F7lR13siTl6mXQAJOOTLQ4fRLdYrjHb5dIeYcoMF1B+cSzOSJ1
	+/VEymAXJdO3XiKmdvIdqdHvMDIVovIzEeBF4JEp8mepzgLkxYBqnDKM/ZgloFyI5XiET8GH1rC
	A46W+HvXHXmlHIXC1l+iovpM3xauzkO9aLO26STEga31V2Quvib/ZqpaxWXrjn60kr4yO0DjYBf
	629E0rqht6bikH0v2u3744Uvir96Cb/e8GDtHWS5hTtr4n36T9ZoMjMIaOZ1iwX9AH6rjo/GJlO
	ikYZuPzWxGDRHYydIn1/W0ksG872MoyhBtcMLxJlFVwB25o3EM9jwraxyT9Sm9tVuePe2750g==
X-Received: by 2002:a05:600d:12:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bb88800168mr610486855e9.5.1796162155541;
        Tue, 01 Dec 2026 13:55:55 -0800 (PST)
Received: from equinox ([2001:8b0:df16::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm150783115e9.7.2026.12.01.13.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:55:55 -0800 (PST)
Date: Tue, 1 Dec 2026 21:55:53 +0000
From: Phillip Potter <phil@philpotter.co.uk>
To: Jay Vadayath <jay@artiphishell.com>
Cc: linux-kernel@vger.kernel.org, phil@philpotter.co.uk
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in
 cdrom_mrw_set_lba_space
Message-ID: <aw9CaTzZdtwdrdyk@equinox>
References: <20261111224541.56371-1-jay@artiphishell.com>
 <awX_GewefzBECYaK@equinox>
 <CACd3oYMB_C=-iaNTqBFNRz4fFAL8ZXaGOd+nbFUGmE-7qZA24Q@mail.gmail.com>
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
In-Reply-To: <CACd3oYMB_C=-iaNTqBFNRz4fFAL8ZXaGOd+nbFUGmE-7qZA24Q@mail.gmail.com>

On Tue, Nov 24, 2026 at 03:16:52PM -0700, Jay Vadayath wrote:
> Hi Phillip,
> 
> I apologize for the confusion.
> There was a mixup when creating the attachment.
> 
> I've now confirmed that the poc.c does reproduce correct bug and
> produces the backtrace.
> This poc.c file is attached with this email.
> SHA-256 (poc.c):
> b3310c98ab40145cc137e3c915349154bea178fe62ca6ee6774c2c18e6e936dc
> 
> Please let me know if you encounter any problems when using this
> attachment to reproduce the bug.
> 
> Thank you.
> 

Hi Jay,

Thanks for this, I can confirm the reproducer now reliably triggers the
problem for me. It also (as expected) does not trigger KASAN when your
patch is in place. Looks good for me. I will send on for inclusion
shortly.

Regards,
Phil
