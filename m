Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297518;
	b=4+xTVmhBZa2QUFKsz0qgNcLkorX+y0K9zhHpzDyUdiYp6qvm47pkN5tgrbG3elgZsSVZ
	 nFsUE7lG9dedcCLLO4PXsAz1Hk+a4bQ1ahLgo4yXvG85klEVlmw9qxZby+rLadi4vW55O
	 PBFmPXFtISQ3wJ0qSPnS9P5eIa0xY78dJU7H/R5xtsigEzAKWyyEwrHazqisEuWX0hi5K
	 TAfdrvZClACAoE4entv3zgWpefMeLWH9yRDoJENbXJQhLYyyHDPwiGcBlAQY3sBCSJv3p
	 U3wlvh6smJBugAGuMLSvXcuQan2OiuBgfndrn/j1DZ/ub90PjrncRNwc5atHVKmkRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297518;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ldCADu2rAbSPoLc5Ll4quh8LJZHqhqAxlHXYL083Z+8=;
	b=xr/+X+F05ieLOccuIZgW6rCLtP1x8XkoJh4tut8KKfid5QV3yBelDZyBlokV4uz7aylg
	 b8YmPze99ZnvYKn/lqqhgKh1Y6PzhWjTNHtGWEBxALeKKnQOXMPZCwszFkH5GPuWSkcYz
	 8w3mMhHmCweoVOMtKdokVxOQhfPWtn1a8RIWOBI/JYnG14qNgd6KVyCfLjVySd8tDcPuZ
	 nUGlXWMRR+vuAscubVVycRdoA77b6inaAcQmwbOWZh5ire5ny9lgJ47v2ZwDPUE3ni+J6
	 e97usOYDJvEezuiWHvSuYDksgiM09lHLaqVkSGP9Ro+SkZrxYIMB+pzrB5LZatLc2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oYDOXvRV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53DF7606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oYDOXvRV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8836A14BF;
	Thu,  3 Dec 2026 03:31:54 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 652D83F7D8;
	Thu,  3 Dec 2026 03:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796297517; bh=hglYaiU/H6toMFmcpAErtEFjz4AHlTqd11PxYRrhM/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oYDOXvRV/60kzGbQtlIliCWl0M1q0hL6p5YNyAoRbTiFd0ZhK0Rca8u5vCIHtrLX7
	 ypU67lx/0wjwRswYVcHFttCRscxdgNyFMKSPd9izl2CRYSVsMxPT1oNBfGXI7iFahV
	 1PeCAt6kf4APACFVONTboTyk186k4fH7uK/QVWkI=
Date: Thu, 3 Dec 2026 11:31:51 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 5/6] attestation: providers: introduce FIRME
 attestation provider
Message-ID: <axFTJ7X46eapi5Qf@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261127-firme_interface-v2-5-ab88b2d0b4e0@arm.com>
 <20261201115726.00004cd6@oss.qualcomm.com>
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
In-Reply-To: <20261201115726.00004cd6@oss.qualcomm.com>

On Tue, Dec 01, 2026 at 11:57:26AM -0800, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026 15:28:35 +0000
> Yeoreum Yun <yeoreum.yun@arm.com> wrote:
> 
> > Introduce FIRME attestation provider for retrieving an attestation
> > token for host.
> > 
> > When a evidence-get is requested, firme attestation provider invokes
> > the appropriate FIRME interfaces to query an attestation token.
> > 
> > The steps to retrieve an attestation token are as follows:
> > 
> 
> ?
> 
> Seems like some editing went a bit far here!

Sorry, I've missed that...

> 
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> 
> A few really minor things inline.  Very much a drive by review.
> I'll try and find time for a proper look at somepoint but don't wait for it!

Thanks ;)

> 
> J
> > diff --git a/drivers/attestation/providers/firme.c b/drivers/attestation/providers/firme.c
> > new file mode 100644
> > index 0000000000000..b8de3e14aff5a
> > --- /dev/null
> > +++ b/drivers/attestation/providers/firme.c
> 
> > +
> > +static int
> > +firme_attestation_evidence_get(struct attestation_dev *att,
> > +			       const struct attestation_evidence_request *request,
> > +			       struct attestation_evidence_result *result)
> > +{
> > +	const struct attestation_evidence_object_request *object;
> > +	struct attestation_evidence_object_result *produced;
> > +	struct firme_attestation *firme_att = to_firme_attestation(att);
> > +	void *token;
> > +	size_t token_size;
> > +	int ret;
> > +
> > +	if (request->objects_count != 1)
> > +		return -EOPNOTSUPP;
> > +
> > +	object = &request->objects[0];
> > +	produced = &result->objects[0];
> > +
> > +	token_size = object->supported_object->max_length;
> > +	token = kvmalloc(token_size, GFP_KERNEL);
> > +	if (!token)
> > +		return -ENOMEM;
> > +	if (object->supported_object == &firme_attestation_evidence_objects[0]) {
> > +		ret = firme_get_platform_attestion_token(firme_att,
> > +							 request->challenge,
> > +							 request->challenge_length,
> > +							 token, &token_size);
> > +		if (!ret) {
> > +			produced->format.vendor = true;
> > +			produced->format.value = CTLV_ATTESTATION_FIRME_EVIDENCE_VENDOR_FORMAT_PLATFORM_ATTESTATION_TOKEN;
> > +		}
> > +	} else {
> > +		ret = -EOPNOTSUPP;
> > +	}
> > +
> > +	if (!ret)
> > +		ret = attestation_evidence_write(object, token, token_size);
> > +	if (!ret)
> > +		produced->length = token_size;
> > +	kvfree(token);
> 
> Consider using __free(kvfree) above and that allowing you to do returns on
> error rather that that hard to follow if (!ret) approach.

Okay. I'll apply it.

> 
> 
> > +
> > +	return ret;
> > +}
> 
> > +static int firme_attest_drv_probe(struct arm_smccc_device *sdev)
> > +{
> > +	int ret;
> > +	u32 version;
> > +	unsigned long feature;
> > +	struct firme_shared_buf_info shbuf_info;
> > +	u8 max_pat_pgcnt;
> > +	size_t max_pat_size;
> > +	struct firme_attestation *firme_att;
> > +
> > +	ret = firme_get_shared_buffer_info(&shbuf_info);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = firme_get_version(FIRME_ATTEST_SERVICE_ID, &version);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = firme_get_feature(FIRME_ATTEST_SERVICE_ID, 0x01, &feature);
> > +	if (ret)
> > +		return ret;
> > +
> > +	max_pat_pgcnt = FIELD_GET(FIRME_ATTEST_FEAT1_MAX_PAT_PG_CNT_MASK, feature);
> > +	max_pat_size = (max_pat_pgcnt + 1) * shbuf_info.min_size;
> > +	firme_attestation_evidence_objects[0].max_length = max_pat_size;
> > +
> > +	pr_info("FIRME attest service version %d.%d\n",
> > +		FIRME_MAJOR_VERSION(version),
> > +		FIRME_MINOR_VERSION(version));
> > +	pr_info("Maximum PAT size: 0x%lx\n", max_pat_size);
> 
> Can this not all be obtained from the cltv interface?  Feels very noisy
> given more likely to be useful at runtime than in the kernel log.

Yes. this seems redandant. I'll remove it.

> > +
> > +	firme_att = attestation_alloc(&sdev->dev,
> > +				      &firme_attestation_provider,
> > +				      &ctlv_attestation_firme_family,
> > +				      struct firme_attestation, att);
> > +	if (IS_ERR(firme_att))
> > +		return PTR_ERR(firme_att);
> > +
> > +	firme_att->version = version;
> > +	firme_att->max_pat_size = max_pat_size;
> > +
> > +	ret = attestation_register(&firme_att->att);
> > +	if (ret) {
> > +		attestation_put(&firme_att->att);
> > +		return ret;
> > +	}
> > +
> > +	dev_set_drvdata(&sdev->dev, firme_att);
> > +
> > +	pr_info("FIRME attestation ctlvdev is registered\n");
> 
> That's noisy for something we should be able to trivially establish
> given there will be a ctlvdev.  dbg level at most.

Yeap. I'll change to pr_debug().

> 
> > +
> > +	return 0;
> > +}
> > +
> > +static void firme_attest_drv_remove(struct arm_smccc_device *sdev)
> > +{
> > +	struct firme_attestation *firme_att = dev_get_drvdata(&sdev->dev);
> > +
> > +	if (!firme_att)
> > +		return;
> > +
> > +	attestation_unregister(&firme_att->att);
> > +	attestation_put(&firme_att->att);
> > +	dev_set_drvdata(&sdev->dev, NULL);
> > +}
> > +
> > +static const struct arm_smccc_device_id firme_attest_id_table[] = {
> > +	{ .func_id = FIRME_SERVICE_VERSION, },
> > +	{ },
> 
> Trivial but no reason for that trailing comma. By definition nothing
> ever comes after that.

Acked.


> 
> > +};
> > +MODULE_DEVICE_TABLE(arm_smccc, firme_attest_id_table);
> > +
> > +static struct arm_smccc_driver firme_attest_drv = {
> > +	.name = KBUILD_MODNAME,
> > +	.probe = firme_attest_drv_probe,
> > +	.remove = firme_attest_drv_remove,
> > +	.match = firme_attest_drv_match,
> > +	.id_table = firme_attest_id_table,
> > +};
> > +module_arm_smccc_driver(firme_attest_drv);
> > +
> > +MODULE_DESCRIPTION("FIRME attestation provider");
> > +MODULE_LICENSE("GPL");
> > +MODULE_IMPORT_NS("ATTESTATION");
> > +MODULE_IMPORT_NS("CTLV");
> > +MODULE_IMPORT_NS("FIRME");
> > 
> 
-- 
Sincerely,
Yeoreum Yun
