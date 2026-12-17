Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524362;
	b=HtpXuRpVOlIvBAEHfhCN+lTbbZUzKjplNAD5UzAxKemYZMDy/bm/ucwA+zE7bcONGWrw
	 IX/wjMWByx86faDoIaV+X6TXyl7ZRGqq7/xatgT3ZGp2ZjRRZhKXF9pglYiYb01jQeg9J
	 2FG6dbyomzjFT5P60wXHNu6Vfrv7+uH/ShqKowT5bVp7vpeFlr9Qz4uK+9N2kQJCqlX0l
	 xsWoOu9pxA/ITclr6ZaBGM/PAkNmCNCOOwnKzsIKzX10/TMnp/Z3jFxLqnBkMuS+32Xf0
	 1NXFFHL/NZvfvtF/n7xkSsNgwSx6KbvYCzA0CEAVehdW+2mS5+Px2Pf/oHgARnamhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
	b=LsS/hNfEGkaBkkYHTKmhsBa1e1hGYKaYZ+ep7dokhyZdtww4rQOuUTG+mFoAMm72+5ak
	 l10tiPwxD46MN4rsudP90NlFwx17fqX9Dm04HKC3BDVCNSTdECh62tK88nwpp+dnDXpBP
	 hoCHDRs8QqIVzUkKztHD1TOLaStq3E2Korcrx8YjUlNNvdL6ZECsW6ef3/dIPXNonCaqg
	 We18ixgPG/R+7AQOAS1GA6rKUNOU6cgewsCjL2xFWuVAJ7iXDMWoB90F09MvuO4QpLB2F
	 jqs4sg/HCiA6TxzJE+h+zRt+gAAWKJ629b751pcTd1n2sDMMqP8XfOCL4N9hJ2wwZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="bLh/60iy";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FA4606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65FA4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bLh/60iy
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso424827a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797524362; x=1798129162; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
        b=bLh/60iyFdcgf5hTCT2SQnn+nnJW8c+aIhEFT6colbbY83eJPlyVVbBMfIYl59j0cp
         zuf4v2GLuk0i7hvVnGI2yybma1mVhMqzW8tWqLwr7juXagUpeBCM8zva8/LGZVdiLmBS
         0q+zoZ7gm3z2e/w0I5nYlWwBNciNshH1UbDpZnLPC2+srTmIr7aU/p+RxoTiGpAj2fnM
         pEeKMbuHsPzWGYqBi5DgPP82AydvjIPd2E8pJ6WLir/9SWr77jsetf+c8b6y5ahZ089y
         C8zVJV6c185yoYOcOhzY5YaqkdzY8FbdJ0ohiMI18cLUlrep6F+1lh4GzOoFqMNSKtNt
         AQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524362; x=1798129162;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
        b=N0XNGlQmljbH9+f4a1rBXNjsFT6j0dMvY6ROGQpzRl4c58avI9srvZ/PKcZbiWwgoW
         595sOsi53SQlDq96LdUvRv3lH35GSh52N4VjiDR0jOkWFd5XQOrOupnjkF1KwaL445NH
         BgqqJeQX7l33hLdltF+4KJXBJwjToeVJG11EUhnv79F3uZt2/J43LDC3BVSxFnyS6Fi9
         4/SlbSnnjdC2w6ji1W3ARDGiilTf8GgYGPV7XjFOqOw1Vt1EEUbglgdIAu12fIW1xRyQ
         MqiqZrSSQoOieJf3yMOqVd1ODJoxrJ1gvy7BJQVgWkjm8+rkuir9BldbMi2PJVrKglni
         L1eg==
X-Forwarded-Encrypted: i=1; AL+hErECoHK4N08vxLbev//nQXL80JSB+W3wZrmeVP/r7AhQAM5MkofnFXvZ1NKLYpWEtoBEEMFpcNH9XqQzF0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6tNbDjOwwthSaJtIIX8AQE5NcuodmZrup5zIb+I0aYEB4ibxN
	fW4MVJX/7dxlp0185zGzm9cTnY4t6HDgQdZRPrzg6J67is8WtXxZoq523/Ia3kjBKsc=
X-Gm-Gg: AZFdTZe9uSnh0g0hh2rOn0BzC7I7VxzO56fPjwbfH6GciYTBQPpOM+IARmzeL6CsMDc
	5nM6IU8qbjE/RDzG6yTGg1nZC/oeriTmlGSqron9t2NwfJWboadKIzSFCbwBDhOcO8u5k212V5L
	4SrZCDzXnL7V4xgYxwdDJ8HhswPFIKjvEf7BBXIONjXsWrM3akm59WefFiQOlZY/hDmjFY8+/1Q
	30KfX3sfuHTIzxC0Ej1N65K8OzleGivjGS5Acki0pKUwkoSLtFS3KMHifUZ6vLcLpP4aH3JWO2M
	+jV0NfgHOg2l6TGn1ykeF281RS3F7IVQ+axzB9iLTHvUvfEIlxDDzFDx5utVMAdAXT3zUK3/r6U
	kUafcFQFPSZF7Q5MIF+rzGWylSh6aCcam6mwpdESSxCPROKz+A4+M6Zq2BYJtonJjCuLg0WLScA
	90ZScTcEiqmJyGqYadcLR/VT6OgDjxemWpKWXB+a6jQK++tLBKBsTCdLHV1B+VLZNeWh76jn485
	cwSIUHqRMSvXJVIo1ZyD+N4HbTfAK6FY7zb7H6HsNSS0KzC2oG015j9P/DQiPglQdTTqDGQkyNQ
	tTCCvkSOeUp89s7RYu7WVX1N0R0yUzyPR3AodlDkDETjbbVKbWOWpg==
X-Received: by 2002:a05:6a20:3c9f:b0:41e:2dc:26b8 with SMTP id adf61e73a8af0-429e95895f0mr2834271637.40.1797524361586;
        Thu, 17 Dec 2026 08:19:21 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm6199294a12.10.2026.12.17.08.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:19:21 -0800 (PST)
Date: Thu, 17 Dec 2026 10:19:18 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Message-ID: <ayQLhkO6dQMQJT60@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
 <ayFY1I0Ot4Bik0sC@p14s>
 <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>

On Wed, Dec 16, 2026 at 04:34:49PM +0100, Arnaud POULIQUEN wrote:
> Hello Mathieu,
> 
> On 12/15/26 16:12, Mathieu Poirier wrote:
> > Hi,
> > 
> > I spent a fair amount of time looking at this set.  My comments will be
> > scattered over several patches, starting with this one.
> 
> Thanks for the review! I know this series is complex and has a long history.
> 
> I also keep in mind that you may not have all the context in mind anymore,
> so
> please don’t hesitate to ask if you need a refresher on any of the previous
> discussions or specific points.For you information, as I consider it
> blocking the upstreaming of the
> STM32MP2 platform (i.e update of rproc_stm32.c), it has become one of my
> priorities. Please let me know if you estimate that this series has no
> chance
> of landing in a reasonable time frame. In that case, I would put it on hold
> and focus on STM32MP2 support (mode without remoteproc-tee), and then
> come back on this series.
> 

I am quite aware that I was not part of all the conversation around this set
(and forgotten some too).  As such, you will have to forgive me if you have to
repeat what has been agreed upon before.

From a structural perspective, I think this work is close to maturity.  I just
need to wrap my head around the other comments you provided.

> > 
> > On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
> > > The release_fw operation allows releasing remote processor resources
> > > configured during rproc_parse_fw() and rproc_load_segments().
> > > For example, it can release carveouts mapped during these operations.
> > > 
> > > This operation is invoked in the following cases:
> > >   - When an error occurs during remote processor boot.
> > >   - When an error occurs during remote processor recovery start.
> > >   - After stopping the remote processor.
> > > 
> > > This operation is required for the remoteproc_tee implementation following
> > > a stop or upon encountering an error. Since the remoteproc image is loaded
> > > during resource table parsing, multiple failure scenarios may occur prior
> > > to remote processor startup, including issues with resource handling and
> > > carveout allocation.
> > > 
> > > Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> > > 
> > > ---
> > > 
> > > Updates from version 18:
> > > - Rewrite rproc_ops::release_fw documentation
> > > - Improve commit message
> > > 
> > > Updates from version 16:
> > > - Removed the rproc:load_fw() ops introduced in previous version.
> > > - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
> > > ---
> > >   drivers/remoteproc/remoteproc_core.c     | 6 ++++++
> > >   drivers/remoteproc/remoteproc_internal.h | 6 ++++++
> > >   include/linux/remoteproc.h               | 5 +++++
> > >   3 files changed, 17 insertions(+)
> > > 
> > > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > > index 49ea577cae81..390d68470c7c 100644
> > > --- a/drivers/remoteproc/remoteproc_core.c
> > > +++ b/drivers/remoteproc/remoteproc_core.c
> > > @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
> > >   	/* boot the remote processor up again */
> > >   	ret = rproc_start(rproc, firmware_p);
> > > +	if (ret)
> > > +		rproc_release_fw(rproc);
> > >   	release_firmware(firmware_p);
> > 
> > Releasing the FW image on the secure side should be part of of
> > rproc_resource_cleanup() rather than peppered thoughout the code as it is
> > proposed here.
> 
> rproc_resource_cleanup() is not called by rproc_boot_recovery(). I still
> need
> to call it in this function if an error occurs. For the other cases, it
> should
> be covered by rproc_resource_cleanup().

There is a patch floating on the rproc-linux mailing list that calls
rproc_resource_cleanup() in rproc_boot_recovery() when rproc_start() fails.  I
wasn't too fond of it at first glance but I'm starting to change my mind with
the advent of your usecase.

> 
> Thanks,
> Arnaud
> 
> > 
> > > @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
> > >   		}
> > >   		ret = rproc_fw_boot(rproc, firmware_p);
> > > +		if (ret)
> > > +			rproc_release_fw(rproc);
> > >   		release_firmware(firmware_p);
> > >   	}
> > > @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
> > >   	rproc_disable_iommu(rproc);
> > > +	rproc_release_fw(rproc);
> > > +
> > >   	/* Free the copy of the resource table */
> > >   	kfree(rproc->cached_table);
> > >   	rproc->cached_table = NULL;
> > > diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
> > > index d587a3301811..fa6c43c72a4b 100644
> > > --- a/drivers/remoteproc/remoteproc_internal.h
> > > +++ b/drivers/remoteproc/remoteproc_internal.h
> > > @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
> > >   	return val <= SIZE_MAX;
> > >   }
> > > +static inline void rproc_release_fw(struct rproc *rproc)
> > > +{
> > > +	if (rproc->ops->release_fw)
> > > +		rproc->ops->release_fw(rproc);
> > > +}
> > > +
> > >   #endif /* REMOTEPROC_INTERNAL_H */
> > > diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
> > > index 80488b6077e1..7ecb5754a678 100644
> > > --- a/include/linux/remoteproc.h
> > > +++ b/include/linux/remoteproc.h
> > > @@ -93,6 +93,10 @@ enum rsc_handling_status {
> > >    * @panic:	optional callback to react to system panic, core will delay
> > >    *		panic at least the returned number of milliseconds
> > >    * @coredump:	  collect firmware dump after the subsystem is shutdown
> > > + * @release_fw:	Optional function to release resources allocated during
> > > + *		parse_fw() or load() operations. This function is called after
> > > + *		stopping the remote processor or in case of an error during the
> > > + *		boot or recovery sequence.
> > >    */
> > >   struct rproc_ops {
> > >   	int (*prepare)(struct rproc *rproc);
> > > @@ -118,6 +122,7 @@ struct rproc_ops {
> > >   	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
> > >   	unsigned long (*panic)(struct rproc *rproc);
> > >   	void (*coredump)(struct rproc *rproc);
> > > +	void (*release_fw)(struct rproc *rproc);
> > >   };
> > >   /**
> > > 
> > > -- 
> > > 2.43.0
> > > 
> > 
> 
