Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852617;
	b=jFl15pPlAi5F1zPryGsHY0ngLe3xn3sRmc3sKwiLned5AxBudfuX9Kx7yBOUiejsSm97
	 705zXTMPYT97Y0UdgOO3gnRjamvK/alEbf5M49w+ul8Ytjtp/jnhdHuhYcgS6v/v++Hr0
	 d8P++zaNFUgUroMtH8rrbYZp6dJlu0HMiuCuZTf5lrb1AgGLRxwPN0CRevvdrNnGl4rV2
	 BFtoN6dNnjQX1Td+UWmO0AEtCOZ2A7y+kyczMuJ1EFyNUXnAzhmprgiYJRmZrbBKEAjU5
	 pinHptd3MPoEyQGhGCPI8THISwk/qnl47GlUEt57Pl6SgvCEiREGMQyJj3XouPK9B3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jnnrZnGYmPatGVWGDA8y74k+tGxKkUrLmzOCDO3gtX0=;
	b=2xsL4Y6GsJVgQWTVOZEhmucIQ/BKvlL2u98EqpaNaXuWyru8JBNUAWPTNRfaH3KLnON2
	 fR6NIHDdLZ+nXcXn2B2CKWOQ++/2Sd26ufgu5XyBp+MO/cEtAYkEXqqf+XDnQnvp73E2R
	 +e4682yVAvWXGdUbubIN5rY/lTlWz72+uK9GYL7ssl8q+pUVGCSL+bLPtENqkFlqPUQDG
	 YDo3NfRYZZWW6qAK2Yg+DwKzot8XuQE1URfyXEQmEZ2QaEauPkOYQinuc+mCzsHodSast
	 rWpE4qauPSAwXoB7uzR241T6uyG8WNd8JYh7N34ohFE7E/9Oa+8npkWmXWmzWO4Xy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Og+dkHan;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76C6606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Og+dkHan
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f154008758so4948487f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798852615; x=1799457415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnnrZnGYmPatGVWGDA8y74k+tGxKkUrLmzOCDO3gtX0=;
        b=Og+dkHanYJvfzAbGx2T9GoTWTQonagI2XdkxrsUnRjNOGp3I3GFDqHKdBJHb5zDqId
         GUgeOPJ0TMCSnbrELkcC+3m8Aqc+hjDvJ2JugR/MoG7E2olR2EnHNbtPADFGmboPJsco
         j+nHd5CIlsrbt9UaoyDZmx3V72a1xieSJB/tsE1u3hBOT/R3GbMZRg6lxC1SGL04A9X7
         fCdoIk+gV9TnUduCULOXGfgdtQzMZbqbz9fyOphGPdU1Z0tIYWwymTy3FUbzFfulECtH
         +w5uU042BElUoMRlnyb6L8HruFUqlt8Z5m9Ps/NCoXMFvGFHF4rVZPp30iYk/FW4gOlo
         fXig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798852615; x=1799457415;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnnrZnGYmPatGVWGDA8y74k+tGxKkUrLmzOCDO3gtX0=;
        b=LjAwPT0Lus2oq6Dxe+esgqL3hdk9/+sY4Fa/s4tXuFbBX9mp3GiuCzFzQUEg2xL0lW
         DG/vanZWKOZ9rKsnnzG47nijWYRElHxT/7LlVbNJgV0h+wuDg++MMpH2BL5T/fl3nrqn
         Wjok1ihW8XuauHObFHLWfhmax2Po8AbGJNNIWcR1Nj+oo+1nBj3Lcgjbp4q0WwPNsCLw
         2lgUJCbVOZvjxr1stIt+bc6q2OcF4/fXsELCZvz1ifH8S5p/n5gwg44MKrlyaRLB2M1G
         CUXLyn3TPzdWL3S7G3u3NqNFG9ED2UNBvwyeMAplmoRLaaYReFAAsgV/tGWS/Jx7qJRr
         Tq2Q==
X-Forwarded-Encrypted: i=1; AL+hErEUPWgSs/OdZY+sxmcTY43/jW6FvuYt8ejA+K/YzG6ChgtcCnwCwPz8Wc5r4iz0mDyO81zSkDBmb6WzhjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyuIzlpye2M9g3o2ZBm+bor1YPAQK3bZiFMweFv7Qa7Kx66MME
	RlRaoxVzdu/aRQbzDMQazvF0ZaEywSYdiQ2Hr0+Y2siIsVDiZDiM6EzDP6yz5RShsQ8=
X-Gm-Gg: AZFdTZeW3kIvL9JD3ep7GKSwGP9WEei/5/wrQwPaOowhhinjwou5PdpWWgTXbEn32z0
	9v40V4U57fiqVeTo8Q2SBY9Y/uez6h8hRbRSRETUEnzXGTPisq1wRCoLvGcKS7PMtG8j8RwC/tT
	F+ElV19LY02HNL1WGVfo9JzrHseYL9rdcxWd/Mz8TGRqy1Z5uJZNclPXvU6nvEIZEplIbThbDYz
	cAhx4ys80wOhsXQ4H2hOSl/AGWnED2FdN5jcdkrpsILTctlqCJ2iGtRu+q1nvdQuP4Xamg/m4rE
	MWyP7gh0bI8+yYOiIoNuOEz6sf0D+HsR/JUb+B5YUHFocXbla9kGAJTtqgLkC+YR5g/G4idHl9z
	Ylnux0kX7Qq/ynmknjhaDpdljR9DczBFOOew5RlZuwffVOWhAHocvH/n591xku007jy3Al2XGtI
	Q6KPOZXO/eMru4YlZsua65mNbFr5aGFV6Ib2katHFep9p4iyqeb4MYshh+cacS/t2IVCziNfNOv
	LbCyo71jL0w5o32X1wvmQQAuOsdWleDYKA1c/iUUamex9Ml/h5lTxpjAH/RchehIHWw9n3o8NQ3
	XW99ggViqXIOgNpjhtrx70NnkMbR2sL03DCRmGIl484pFUVT8v9QiXAdfSb5K+yRly+CCfLW9kK
	sRnteMFhygxP66NqrhLwrHiVTAA==
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr379965805e9.14.1798852614942;
        Fri, 01 Jan 2027 17:16:54 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm900009975e9.12.2027.01.01.17.16.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 17:16:54 -0800 (PST)
Message-ID: <737fdb05-96bb-42c8-a05e-f41c2b03db82@clyso.com>
Date: Sat, 2 Jan 2027 02:16:48 +0100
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
Subject: Re: [PATCH 3/6] libceph: support CRUSH MSR rules
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
 <20270101-libceph-crush-msr-v1-3-6ac953081b7b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-3-6ac953081b7b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

On Fri, Jan 01, 2027 at 11:40:27 PM +0000, Alex Ainscow wrote:
 > +		num_steps = emit_stepno - start_stepno;
 > +		if (!num_steps || num_steps > CRUSH_MSR_MAX_CHOOSE_STEPS) {
 > +			dprintk("bad number of choose steps %d\n", num_steps);
 > +			return 0;
 > +		}

The limit is fine, but dprintk() is compiled out, so nothing tells the
user about it.  With a 17-step rule the cluster maps the pool and librados
can write to it, while "rbd map" of an image in it just hangs: the request
is homeless (osd-1) in osdc and the kernel log has nothing after "session
established".

Could you log it for the too-many-steps case?  I tried

	pr_err_ratelimited("libceph: crush: unsupported number of choose_msr steps %u\n",
			   num_steps);

in place of the dprintk(), and the same "rbd map" then logs

   libceph: crush: unsupported number of choose_msr steps 17

Thanks,
Xiubo
