Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825229;
	b=Ax0b93dhLgPcMS1Rjn+eDeD3IzYKhv57Ht7OvmE3Teh4rwSQwJeFdaL2xCS4fdYMyCNb
	 kNQf67OuTxrB7IAA0moyW8O+3FF9h/gFr0adwttrdp0kRuL2nDB0JrexqNJ5bmo36zKOn
	 mHQoLAEN5iX2GNdAg0O6JOLHpHyMh+JHD0d9qfZorkAxDV+F6Jdm7job/TRq4JxDK3aRj
	 wLC3dyB8WUIdNOSzbUpMAdY8+a2hPv3iJmqxBOFpkCXLMwZHXS244WLL5GjAAVaJtQN+n
	 czl1SJLWdLrDCgmb6D+Qc795Ucgcv80so5+U7ETgRyn1h88vCt/Q/xCs4B1qO5yU1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
	b=YZdQNQFKYGYyhblfjG/Q+INU6hdZyu9vl/GWST4bo2yteB9URHF9xkWBgE5Ih/GeVF29
	 SS4f3gpvWLu5Q98TpyGcN+lBGCFCXAkM0q/92bIMa8N5AgrjdHey9AClUhxF9lSSJvXP4
	 ur2oMv84TxAyONwRn7QiomTrkf5WsIFRh0Vo9C4Px4g5LonlTxm05RpixEN82hk/Bgb8j
	 fUpkh8xj4p9yW/UXkPB/7rAzoW7EzOcwmStdXXaK99BFX+XLW3xwL/2CqddYA/EJCXGB4
	 wp+K5n41Imh+haELAMBGMtJKX/Q4DIf5+vp67dKNg0KTkVj8IYimNj2adkBO5aNWAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CA3606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CA3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so7608821fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796825226; x=1797430026; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=iYAzy74p9IBY+4wm/5EwvxFVRLWdgfuJG3VsMfWxXuDPfSB3i/uT/ri7gdRJX4+C+J
         rrMOhK7Xtd66cbTs1NMWgVt8mTFpZIuJLJejzDg4YUU/N8rkMJtb/UVlx8/OzucVTHfh
         evbUBw9U0dzwIe06xkxbBCMS/vZQgq5hb84HdsPV8uTT6c9yxQze5M/7pxKpTCXSIjoF
         EcJ0EDzL7LJDIWw8zkRtHJsyQ93THJPbunfJi7mPghk8cEPCWjoghmIx3VDr/yYcrDr4
         arqk3v8SS9MnMy9o8Y8e17NFGp6nEPo5ozKfka5WZdk1pBMvpMfqezDKjB4h0V632i1q
         Y7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825226; x=1797430026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=eRR3TSXsVy0Y9hbfwr/ER+VqZi0A3RcnMfgZBKxqwdLg+X4vKcYh8mvdxp+opcEE8b
         YVBgYhMsE2vs9MhHqaSkA1WngqnBqWkfHc89aRqMlOd75PLTlHESnat98xJzOKRs8tr5
         nChxqRDK3hS9F84Ar2DPbxDO2CAnmE7sd4gk38uwlT+HS9O0GscyFz0NVWeZNnAwIhcl
         P3Tb6EdKSforWNrNcRwhbQHLbWIeg8HlqJTn83Y/101GYKpjTQA6/wHfad7buRCyf5MB
         IbH0N2FVoK1fP/tzgLIh1h5d2l3SEbpTPvH0CbtYYQZYjgs/QrMQ89GQBquZ31OwklGq
         Rd8g==
X-Forwarded-Encrypted: i=1; AL+hErGMpPDV3AwYn7803tdS3xCtGIMaFoPB3TtQbo20Y7D6bHwbWWKEzVRuU6S40KbR7XL9Mt8V0Y1KldDuoOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLj2IIcv3nPSi5FE8JAVYr1yK1X/RLCcqC13bE2ceKNhbTX8Az
	x+FPDi1N/jITSV7Z+dNwXJsDRcyMxurip3a9gkuZN6TSWQU68pkzCv/OrR39UGn+Kds=
X-Gm-Gg: AZFdTZdUMqZ+8yZ1kCrApe0meFTH6pd08wJSusMc77O3Q/gLCSY0rRagJLjaCbWdxRW
	l6lf+U0B6HzQG07WOypKrG0LxQwrBjrX93y90oF6cz1raAv7kPNvWgoXoACwMXBodMx04lnIBHZ
	lRBkIQuCMN1qBq1b50sq8B0qkGmUX0T6flUFOUG8KJmQLWxxyFL8xn6viUD3cnBhqm2ox/bJQU9
	14Vh3v3Oh7Rzz6drkc6oAjiYbHA/cQ9Uq50dnc+ELnxvV/YfqR4QfFbX87iXL9g/zZQu39yrlhO
	h1X+zsalZorald+qzoErNAAUfc04XYEJlxhEG3Wp6R1sMyJrDF+eoFTWN6bSIWrmWriuvWljVWw
	Ec4zVZrNMQTdl+uXhS/kYcqMSvU41DQ7gEC6s2HbXYLqWGJqG587lc6hgZ7m5yiBQH1IpJ713Ug
	5ezD2onKOnxG38BhmSk4qODoQOyK+d9KLfNjsMboBr/dbWv873Ld4LYPa3/88ZuVR3Q6MdN453Z
	COV+Qv80qh92b512fWZGA6tzG7xdApfyUaYLSA7Qi/T8kgaHvxtLSi6mevAooLtf8izB5I/LXv/
	ESjpAqFunGrM+G9dGPYgmi5njgS3+wa/nhI=
X-Received: by 2002:a2e:a9a4:0:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3b04980a5c4mr4675041fa.22.1796825225922;
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743980sm4740191fa.4.2026.12.09.06.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Date: Wed, 9 Dec 2026 15:07:00 +0100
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
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <axlgcvMTqd0ozw0H@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>
> [ ... 1027 lines skipped ... ] 
>
>> +/**
>> + * ctlv_ext_fill - Delegate an extension-point output record.
>> + * @ctx: operation context
>> + * @request: validated request root
>> + * @record: output record selected by the generated helper
>> + *
>> + * Return: filling callback result, or 0 for an unfilled point.
>> + */
>> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> +		  struct ctlv_cursor *record)
>> +{
>> +	const struct ctlv_schema_tree *tree;
>> +	u32 index;
>> +
>> +	if (WARN_ON_ONCE(!record->tree))
>> +		return -EINVAL;
>> +	tree = record->tree;
>> +
>> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>> +		const struct ctlv_ext_schema *ext_schema = &tree->ext_schemas[index];
>> +		const struct ctlv_cursor *filled_request = request;
>> +		const struct ctlv_ext_fill_schema *fill_schema;
>> +		const struct ctlv_ext_ops *ext_ops;
>> +		struct ctlv_cursor filled;
>> +		int ret;
>> +
>> +		if (ext_schema->node != record->node)
>> +			continue;
>> +		ext_ops = ctlv_ext_ops_find(ctx->ctlv, ext_schema);
>> +		if (!ext_ops || !ext_ops->fill)
>> +			continue;
>> +
>> +		if (request) {
>> +			fill_schema = ctlv_schema_fill(ctx->family, ext_schema->family_id,
>> +						       ext_schema->ext_id);
>> +			if (WARN_ON_ONCE(!fill_schema))
>> +				return -EINVAL;
>> +			filled = *request;
>> +			if (ctlv_message_input_rebind(&filled, &fill_schema->members, 0))
>> +				filled_request = &filled;
>> +			else
>> +				filled_request = NULL;
>> +		}
>> +
>> +		ret = ext_ops->fill(ctx->ctlv, ctx, filled_request, record);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	return 0;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(ctlv_ext_fill, "CTLV");
>> +
>
>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?
>
>I am using this for the SPDM changes, which extend the common
>evidence-get request with device-session-id fields.
>
>  evidence-get:
>    type: action
>    request:
>    .....
>      # Optional family-specific collection parameters.
>      parameters?: extension evidence-parameters
>    reply:
>      # Optional family-specific evidence result metadata.
>      details?: extension evidence-details
>
>and in ctlv-attestation-spdm.yaml
>
>  evidence-parameters:
>    # Connection or lock device session ID this collection belongs to.
>    device-session-id: uint
>    # Identity slot; captured host evidence requires the selected identity.
>    slot?: uint(..7)
>
>  # Fills the common evidence-details reply extension after bundle delivery.
>  evidence-details:
>    # Connection or lock device session ID of the delivered bundle.
>    device-session-id: uint
>
>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

Ugh, will fix. Thanks!
