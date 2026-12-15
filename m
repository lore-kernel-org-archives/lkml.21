Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366735;
	b=X/eE3dfCRQXGRNaTWRh8iFr3kqz71N4u3sykee/b88Ch72mH1x0weCMKlkfi9gVGfP9o
	 AyT/1/Yal1Gb6oPVSqSMiWkNvmW5uFJ7Np+LLNxXQSWGvtpQvOOLxezt8XqGSz+9r4gXB
	 UeeuM6jq+cJUDl9mOa35vTDmg/gd8qP4yyfxncwqmgqCLIRm6sLOb9nAlzi+mlk7opG5k
	 RrOEs2kVQZpQftg8qH5CyY2fC0hsQuZulzD1jegwIHlhmMYLgspRS9nzi0EWzvm0k60w/
	 /XuxfCJ06ejNfFHyD7iHsD4RXYIMAAfAwjkH/+i5bhyquwNVVKsSnhuiGyLDzgURCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
	b=Oz/Vat/AO4QMRcR0Z2woBuQ+cDph+HyDQAFTZ+CEPWP+rGU6JaUq/zS4Fp3LxFsJTfNx
	 zhnjd8a8CqTPiOnAKq5vHRCGnddfGJZbE34QHP0qL0SElFYcK3qEQjJFwy2yAUo8iXooF
	 6G/OuzK4Bu7MNGWrb0MQvtND6Zw2q3iY5BqBNubknhF/7SOXHi8eq5Akat/IHUuLGt8uG
	 ewZRYwu/PSxXWcTnEMvsMLEr3XbHW23TPpgd73gyTDhW7XHIVzE97DUIkOHq7MXbFWORr
	 vE/tqcBcwWEB7MyXSnxFlFYUfJZDJrqsNcbIgzwGos97tlKnHjl/oBUxpHtlglWcE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AC6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11061565e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797366733; x=1797971533; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=UsOWxFQSXT0PPAIc7IfgI8OZZsmKvjVwDilO/j6v4fyqnkPVWqMA987FBBvR6YlSMy
         QkQrUmAlQnTtOrYOKn3FdBUUixigmqbABfoNDASoycfwgKaJJWCDsIAJAuZs9Bw8KoXv
         JxnZz/87Ndr9dMEF1IvhRp+gXX5rs7cUDJOjcFoLcbfmltFEiufhPQpJKGw/xdaBcMaN
         pHDf9w7k3hyTEzkdnGA19kb5VLNQWa6Soiwc/SEdf7tN0M/XeZ75lQWOBFGFRRia4OGo
         58QZhSdtUakLOcAPSkxA0zeSRL8glacLTe6hm/ComKif+0lv66K4Ag8xgO/nj0BNhuYr
         OGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366733; x=1797971533;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=NP5NdsHMHNYLdong3YDOERO98QsBztJ8hY+BDIWtzaVuVF/S9z2/OPYjsm/NJ/GVMI
         UsgVs0RsGE4U01DCdozqbEr3cxBQOZ67FhnV8YZo4BuT1pL/JBVgfl9D0r5zY7pUcP6i
         8raBL4TSM3ofQdZ98UPx55Yxi3+e7p5cBzLx2kT57ETIP5B6VDkf1cRcXdf0tJRF/pGZ
         cZ9EtS/IzKGZ9AsbsJqjhXGBOA5ojPDWWTWE6n0CyWtu9s/rLK6d7viJKm286iE2O2SP
         atxTYBrlmPJ4+QWpimzxwgTMyQ62xivvdyxPD3NRQXBBvjGCcO+3K3xJyj7Jc6YGj+/g
         Hacw==
X-Forwarded-Encrypted: i=1; AL+hErFNFHCL8QRSYC7gjjLfbV4eq7qWENONcbXFTe3/phofJDJf24mooueu6svgGCTSrNwouZfE5bsxVd3DaS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmMb7l+NzyjYGs9fL8rEstngaEailO1wyjPL8w/cB+Q8uQw6I7
	ypZeHmkAHbep7IDe3T4dPfEMSVUHF+XsMBS6nK3pk4QEmCQHXoGd0N4r1KzOZL+BgSk=
X-Gm-Gg: AZFdTZfVcWKOwILFOV4sgKySo5oVtlTM7nCRDF4ucuZj1D4s+aaaQb7K4tNLw9yRYZk
	Ip9GDy7Oe0HeBHXhRv4NzHeLWN3c3PFGDqsJULMV+Cx8/FCnR2PXpv479Cjok/6RwESqu+Hbvjs
	FKGzCpH3b2N6RNDep4Ie1HjZHWUGtniF+1HoZiGjElTKLA6G57pxShhtdhTKBFvrmYu7he+J/gr
	wsryw6weLdq1i/PE854FPxZhkyL7MMUrptXUKIIlOmwAGtoZF/y/uzr9Z48qMS+wgZhlfbIKqoB
	voQLYmtCuCu6cMwltsd9OcJqfryR2JTAmfljOWSZeu5QgUqxdJtYIMSWf0cVEIn6aSY8CoeYc8u
	ZJR57JlPtX3Ezuy4xdpJycoFjpp6I6SGOiLbuzgdNpVRAPnaATYi3aAg1x8Sau0rJu58k1LbC7z
	JQY1s5ENgWfvMNkqc5Y7gawC3AWyzn60LqHIlzP4iLyB7ZI2ulqTpK6Eo5xXG+S0dxDYYwCPWV4
	F+9BxqoceA0R2vxl9nuK7VuMoMmd+HLfGK/cBpJHdJ+sjYSzAmbt6SPsIHYqJzoTF6oj1Uf8Zyl
	oPXt7JDt7/EYWtDLFiXVo5SpGJY3kLJl5TtG/A==
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr2633105e9.33.1797366732489;
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Received: from localhost ([208.127.45.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm65326875e9.5.2026.12.15.12.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:07 +0100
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
Subject: Re: [PATCH RFC v2 15/15] tools/ctlv: Add ctlvctl
Message-ID: <ayGjYwSoA2gRFEgO@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-16-jiri@resnulli.us>
 <yq5atskt1mjr.fsf@kernel.org>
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
In-Reply-To: <yq5atskt1mjr.fsf@kernel.org>

Fri, Dec 04, 2026 at 09:23:52AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add a command-line client that discovers and queries any CTLV device,
>> with optional names from a specification directory.
>>
>
> [ ... 182 lines skipped ... ] 
>
>> +In JSON, a blob is ``{"file": "<path>"}``, passed as ``va`` memory. An input
>> +blob holds the file. An output blob is written to the file whole, so give it
>> +the ``"length"`` the operation writes; without one it starts at a byte and
>> +grows to each ``required-length`` the operation fails with, the operation
>> +being retried. An ``inout`` blob is read from the file and written back.
>> +
>
> [ ... 1376 lines skipped ... ] 
>
>> +/* The device does not say how much it wrote, so a file gets the whole blob. */
>> +static int blobs_save(const struct blob_files *blobs)
>> +{
>> +	unsigned int i;
>> +
>> +	for (i = 0; i < blobs->count; i++) {
>> +		const struct blob_file *blob = &blobs->files[i];
>> +		FILE *file;
>> +		int ret = 0;
>> +
>> +		if (blob->node->blob_direction == CTLV_BLOB_DIRECTION_INPUT)
>> +			continue;
>> +		file = fopen(blob->path, "we");
>> +		if (!file)
>> +			ret = -errno;
>> +		else if (fwrite(blob->data, 1, blob->len, file) != blob->len)
>>
>
>Should we limit this write to the length returned by evidence-get? IIUC,
>blob->len is the output buffer capacity, while evidence-get reports the
>actual evidence length in results.length. That can be smaller than
>blob->len

You are right. Whenever the caller gives a longer "length" than the
operation needs, the file ends with bytes that were never written.
ctlvctl can't use results.length for this though. It knows no family,
so it can't tell that this reply field belongs to that blob.

I fixed it in CTLV itself, for v3:

- A TLV of an action's request may carry a new header flag,
  CTLV_HDR_F_WRITABLE, by which the caller lets the kernel write its
  payload. A family declares which of its request fields take the
  flag, integers, bools, enums and flags only, so the message keeps
  its shape, and op-schema-get reports them. The kernel writes only
  once the action succeeded. A failed one leaves the request as it
  was sent.
- The blob descriptor got such a field, "written-length": the bytes
  the op wrote to an output or inout blob, counted from its start,
  and zero for a blob the op did not touch. "length" stays what the
  caller sent. The core fills it from what the family wrote, so it
  works for every family and every blob with no code in the family,
  and op-schema-get says which blobs take it.

ctlvctl asks for it and saves only that many bytes of an output blob.

[..]
