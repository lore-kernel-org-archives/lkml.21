Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153781;
	b=D4dSoYR5hXHAaX8SIBbTfMhXTArzWwWbOqcgEtcjjl5Cqo0nwnmZUd+ZhUOcKQYpv43o
	 Ci7+xGsy1s5mSXJpLd+zb6w+C7C5due3v97TvqMbY47P6TCu2rmllvgDMdS+oDJVmpZXR
	 tzdtJQx1wehl7UwCYjdOg+5cTm8HakFC/FHrbE2dZMBJCKYdaWxXIK30s5Ja99GP5LX4o
	 cngsQcoAV2WGdMQ5fnN3rGdYOgQEOJgtGk15CmDbf/uuGNp5p37ff17v6r2h30Fdnn262
	 Nl2ROxuC/SxQ8bxjLzXvqq5dugn75PvVZDmrRWL42ycc6r6vGzZkwD0bpwgTV39sBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aBA1nthABK7aW05lYdIkgtcWSr8LjATYfSvUejtrrlk=;
	b=i+c6XoHkXrS2YxepXvGrjdePc17BrXgRtOJEkZz6+v/9t35/xFh67ZG4K9DxTnIG1mTL
	 B9UfVJnraN00fy6qSkM7qXrMBkVzjBNUDvqZi2sNNneIzBVWHiCtX8mb4PTo4ZzSqoK1D
	 gjbJFCfetDgs5iygiW8saQ5svAd6ZYkOUaI/Vj8OpU/d6HVvastHlvh9ynBEGNSjoBtJV
	 YNWOj9deyEbCA2tFsloXJ93WMPOEgfUjyGtIOczCgxpDe4Gyvm8HvkEyf2Nud8r5l5IQf
	 8BquPJOXXerZQQaSnCYDOPdL4sP2TDcLriCpu2QPtOwNJHOUYbv5AD9P4k3SXmk9MPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jpvR6A5c;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EB8606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jpvR6A5c
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5363316fa0cso127393601cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796153780; x=1796758580; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aBA1nthABK7aW05lYdIkgtcWSr8LjATYfSvUejtrrlk=;
        b=jpvR6A5cmn11AcPocf7Hg/o/kyGTTFPSpFQvRKCXSjbezWXiasmCPnTJ2dsLtLJuIM
         03rf6kFkkek+3rGID+lTN6tkMJvbAhuaiGokmugtFl9XEW0u7t7GANy1I+pj06U9CCos
         /2t1q1lX9MYRZ42geWq177ffgTFOJq7RAyQnecSE8KbNzPB8ge6A6SdaXw5Rw3VFMDCc
         i4n1jjMMfeZsRKpjMQ1MP+6+Zr2JNqf/cks+NmNMNdtLAvVYImbxR8mINyIeRa8/8q2u
         Nu6ukML5O318OGMbdG/PwrNx4I2b6oGR3W9H8m7r9xwGgDk5bZZTIzAFBmY9RwO0bpXK
         cKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153780; x=1796758580;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBA1nthABK7aW05lYdIkgtcWSr8LjATYfSvUejtrrlk=;
        b=aR47ks2WW+ZUDsSZ2Yqw4zjZbGvX6p4gRtqK2LnESJ4ZYDoGw4tXDProAVoGrth8sO
         8HZlomDzInCZGT9fCgV5RPG59siCo+KZRtTuGHb1HRnfBqIgE/6RkMjzcck0p+si1WaH
         RYt1lqZLUHBditvwN6YMDq73TsCL4lY3qqlWvxbNZtbaWVQpwUE2Q15Y+oer8q0PyC6q
         6511RcTthxmCmL6VFW8nocOKCAx3Y8uqe6Dgu2e7RUXwRSudySelj6nTz1Tj8pjwclqG
         3u6zP3mKxPOJXrr/Esme3uBYn1hH6yrkS2D4iR9VYAWuY8Tz/X8gGyA2GoAuVUCKWiM6
         x8qg==
X-Forwarded-Encrypted: i=1; AL+hErGTp7BHw9pIAARfJY/GmXJghFyeBHhfSDdlqWcxQs1CAsPKk628KzkXCsgf7MWHiT00jopD+yIFyiK+CCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sd91Pj799gpfsYhxJfVu6SxpyAq0GG+rkr38rRAspB3Zccz56
	gE0nKMjYQAHzhxYlf9Lbv/nsgIkD6g+XtyfX4FLgk8yF0MeJg/BUegx7zBFvJWnWBnQ=
X-Gm-Gg: AZFdTZf1vUp0Z/l6BveisAYLlSp29QlplRJWZ54SSZZO+dMPnWHLHdL+DaenVdSV0yH
	RtVw9enOrVMc7NdNhQuaPzmt8ZRxYecLUh8l9dTaAxxsmyfd72HfRDHy668nHPSXYtJxeqyDUKL
	asI+nWVq/gN+8GtjqGcDHRUGelfVVZA6OzEnX5pB74Q14oD8m0ZTHt5OAqq6NcZEoO9p+85sSUK
	QfkhvT0MCwB/B9+TY9164Sv5ccomJ4Ozavg/2vY4U2NwEvahasREPOYLCQ2hvtpAKEGRWwaD0tz
	M70ZOgUbsIsEjIiY8h3i5z8zncrcWOFerDKrGDNCJ9xZ3LJOC9REdHWJc17x3S4VheRs4B8i8+H
	nrSnilcWlrmRuMuU0YTqZosE8aDAYaXGBFp/2GUfeXfu0qumqJa25X3V2+YLfBnfzCNodgr7kn6
	Z8rrbso6YLq2ZoAhBeQeKFXyjBBuqaQU6D2Qzp+qRhFUK0XVjNb32S1XJ/ik2v3kLijAX1XTQRW
	4qli3KFDUYLLrwDCgJEpkAUMBUUJkgFHBCwJLs9xYkl5R4Tdq8NJgoabpt0RpXmWCJ2lMiFMyOT
	3cvN5QiFVL8n0IaNKEvWFOiwbw==
X-Received: by 2002:a05:622a:5517:b0:537:deab:afe0 with SMTP id d75a77b69052e-55d768a487bmr678441201cf.10.1796153779786;
        Tue, 01 Dec 2026 11:36:19 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm331829626d6.37.2026.12.01.11.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:36:19 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYTeE-00000001Xfw-3NeK;
	Tue, 01 Dec 2026 15:36:18 -0400
Date: Tue, 1 Dec 2026 15:36:18 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: leon@kernel.org, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [for-next v3 2/3] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Message-ID: <20261201193618.GA351887@ziepe.ca>
References: <20261127040832.16908-1-abhijit.gangurde@amd.com>
 <20261127040832.16908-3-abhijit.gangurde@amd.com>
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
In-Reply-To: <20261127040832.16908-3-abhijit.gangurde@amd.com>

On Fri, Nov 27, 2026 at 09:38:31AM +0530, Abhijit Gangurde wrote:
> +static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
> +				  const struct ionic_qdesc *req_cq,
> +				  const struct uverbs_attr_bundle *attrs,
> +				  int udma_idx)
> +{
> +	struct ib_umem_dmabuf *umem_dmabuf;
> +	struct ib_uverbs_buffer_desc desc;
> +	struct ib_umem *umem;
> +	u16 attr_id;
> +	int rc;
> +
> +	if (udma_idx < 0 || udma_idx >= ARRAY_SIZE(ionic_cq_buf_attrs))
> +		return -EINVAL;
> +
> +	attr_id = ionic_cq_buf_attrs[udma_idx];
> +	if (attrs && uverbs_attr_is_valid(attrs, attr_id)) {
> +		rc = uverbs_get_buffer_desc(attrs, attr_id, &desc);
> +		if (rc)
> +			return rc;
> +
> +		if (desc.length < req_cq->size)
> +			return -EINVAL;
> +
> +		if (desc.type == IB_UVERBS_BUFFER_TYPE_DMABUF) {

No other driver is touching this IB_UVERBS_BUFFER_TYPE_DMABUF and yet
they support DMABUF, why is this touching internal info?

It was supposed to be generic, you get a desc and then you map
it. Driver doesn't care what is in the desc.

Jason
