Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080350;
	b=duuGMKNF1rujIfkYFsbEnRgEa6v5td26UMY+a/pHI6Mn1hhq/CZhIkzdZ3+dFq+zPB1p
	 qg46t08KxqpMm3vY42PWLrfQsYOGFajWzH64kjW69GGRwqK+vNk+Su/Tws7oS89UJeMDk
	 eSd8C0OHfhYg3PYPZ6wUklru/rqJlylb0TeAbGEFQH1F9SzrSxXp9lPBA50KkAfB8T76e
	 DYwzMdzTaw8W36/PkSrR7H7ORzMGT6fQIIk6IdT+09twSAkV4KkNNug03xOGL2ZleUz+6
	 TxPmUldG4wk1ZA/WD6bZCZchkqMAE1HX93Tg8z4/7WdWVy0EqjFeKSup+q4QvpxRCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YCvkp9Dng/4OxMNemjhuUPJaG5YBYnH0aBLGaWfv1HY=;
	b=1gstmgz++lhUAMTY6G4U4ziKuYWVu0xTHasl+GH8tYtRqimxAwCIjhHIBH4g4aAhXSD5
	 G0zUDEGIQj0ImnZ9ud/tgGG8smAE/upUUZa3Vl3QTaeMKGlLQla6VNBbxenOrgFuHpz0X
	 7at1nob4ESgCAhnkHsfqCpDzBe256oYKzdzJ57XHvI3TFrnfz1zPlwG37XFGcykK8LCEc
	 b4hsJCaN3+h3oIna7s4/9riNJmLjNHP/9L2/tLS5gCtwn8H3wrKlUPJlpBzSyhOG/1dU7
	 z1m2YsIqn8GSJIyD5BsXt5LB+TwyQWUUsQueXq9XlvcC9P4sPU8OATQOpT7C4kP+7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H2UZMGCb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2556F606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2556F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H2UZMGCb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so16663205e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798080347; x=1798685147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCvkp9Dng/4OxMNemjhuUPJaG5YBYnH0aBLGaWfv1HY=;
        b=H2UZMGCb8+G5opdhvge2ycAZooHaH0ejdMhISU8Y7EhddJT0aLCaGIhOu4zpzUB26q
         1JTFy44SMAbgWdMVajgSAowjPi1M3DUw/jHy21ldBpL6L7EwF4T+nJ1+z36dROEvAInP
         34w2L9/RS+fVPW0rv2pwkVyVR/znGGocruIEXFD4IdwC1UuaJeGwHE8MH+nGjByu4+If
         X30EXK6iu5SR8JGeGtbm6Wg4FRohHT1AiGg0T73gJCdGGHst5LYd/IxUrlgZY4xqTIjx
         qCHlpmYNaH4XBWt3lyaByKMQbHzxnExWwq8fWJ3ar/gTKMhQhnbEsqtd7jOjdk313cmN
         CCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080347; x=1798685147;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCvkp9Dng/4OxMNemjhuUPJaG5YBYnH0aBLGaWfv1HY=;
        b=tAd7j5/xc3DGfIj7EMwOL5+uCZ7ASyq51GxfMDJ6g4mh5b4eCQo/J5az9X751dYGGj
         inQ5jEUJpT4t4jSPWDSC/46QwFBMXy3tHTskEt2EvyEfoFnIbqS1sraUsDh92wfeVgvB
         cc+O+L5mavAVafH6vgjbTv5lOZPqa1supG1WWk2O1GaiIZ2zEHwqfj6GD1XXmKjVRnnJ
         iQq4u27OvSeStzlly2IppzR6sB25yD/o9Fb0fcOe7nfLCd7EkMB7bxgHom3gB3qlbpXG
         p4Fq8oBBgY9O1BxorSBAcMKaMS0JFW0CkEcaH9gh2KCqbtQTBchI64SKaI4jhdmtql84
         JY5w==
X-Forwarded-Encrypted: i=1; AL+hErE4+XFkUhdW1jCgZ2RIH4tC8wmD74ZGaGNcP0Dim7a8xl8f5m7IHrL/HS4PYj8z5t7wOtWmb/DEJeGN9HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf29OxK5BtOCOPNnHsad+rIKqwoHVXHDNWqY64RgSOt4OHwzkj
	reh8WfwG0t/dm95EKJphiGq2yxTreqRZmVHRL1v96cxuD/1oiXI8uCeykvFhbfiXNA8=
X-Gm-Gg: AZFdTZcQhvzqyYiaY3WyZND4KYDGgx7KcoMIKFPH5t8ZoCX3g4zQLdEzlql6+evY6DT
	fb1brQo/RUN6k/XTfvGNsIF6gyeVpIz45yGKcb2V8OFrGumDdSpGeBv0GsTcntTSBDwdNu+vR9a
	CbhnV4KUitoAjr7R6bPuIkNjRPJsXblm2JEifiO6L3p94mC2Q8YJR7aEiqDt8I47L9gHMI6PpqA
	KbR9GxtTykOmeXCg8baEUOcioaFi6npnmULnbWGBNIyBe9RXzKTKPRDMsFHK6CgNmKYEDgBmrg4
	s5usS3JDjP3mEimJkhu1M0OHH9ortlu9kLTmrRWnRFMqNIpR09NjPEcm7xcxOFrre0+3TPZuAFc
	iHH4iPVch/EEbgK8/MkAVmcO/oHtbh/EAOmWXr9/bNPuothPDhGoNezdN5MKCuYOWHmMFZRZnmQ
	pMvB/6UhXkaPLpIcVvUaJcoCjoy4V0YDY8njC5j0UeUWltBNUZs4+vw8qYt9B3SY8aqgOfeihAh
	mD4P4mjGNcYCJDME4pHGnC+Y9ih/jndsH9IamGfh2wRKzJ28Phq0o5tf/o+CHbekuBVflgjecdK
	YA+Ym3B+ou7fW0oLXF7kgOSbO96aAAKh6YRvwh+nfCgQaZEPf+AgMbUNFIFujtv7MaxA+HKbxLB
	+siun3sLpQGDAx5qdQH5vqNWIbiQqYXH0EA==
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr128917255e9.3.1798080347425;
        Wed, 23 Dec 2026 18:45:47 -0800 (PST)
Received: from [192.168.1.5] ([112.22.250.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm18839047a91.15.2026.12.23.18.45.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:45:45 -0800 (PST)
Message-ID: <9543b260-7631-44cc-83a4-0301a720f0d3@clyso.com>
Date: Thu, 24 Dec 2026 03:43:27 +0100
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
Subject: Re: [PATCH v2 3/4] ceph: support RWF_DONTCACHE
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
 <20261221131950.787808-3-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-3-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> Similar to commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE
> flag on the NFS client").
> 
> Set FOP_DONTCACHE on ceph_file_fops so the VFS accepts RWF_DONTCACHE
> for files on Ceph.  netfs_write_begin() gets dropbehind folios for
> such writes now, and so does ceph_write_begin_noread(), which gets the
> folio of a lazy I/O write itself, with write_begin_get_folio().
> 

[...]

> diff --git a/fs/ceph/file.c b/fs/ceph/file.c
> index b3e6da844762..cf7fc4e9d954 100644
> --- a/fs/ceph/file.c
> +++ b/fs/ceph/file.c
> @@ -3364,4 +3364,5 @@ const struct file_operations ceph_file_fops = {
>   	.compat_ioctl = compat_ptr_ioctl,
>   	.fallocate	= ceph_fallocate,
>   	.copy_file_range = ceph_copy_file_range,
> +	.fop_flags = FOP_DONTCACHE,

 > @@ -3364,4 +3364,5 @@ const struct file_operations ceph_file_fops = {
 >  	.compat_ioctl = compat_ptr_ioctl,
 >  	.fallocate	= ceph_fallocate,
 >  	.copy_file_range = ceph_copy_file_range,
 > +	.fop_flags = FOP_DONTCACHE,
 >  };

This enables RWF_DONTCACHE for reads as well, but with "fsc" most of the
pages read are not dropped.  After reading an uncached 16M file with
preadv2(RWF_DONTCACHE), whole series applied, the page cache still has:

   without fsc:     0 of 4096 pages
   with fsc:     2560 of 4096 pages (2816 in some runs)

They are still there 4 seconds later.  The data is also copied to
fscache, which 4/4 avoids only for writes.

The data is correct, but the flag doesn't do its job here, and it is this
patch that enables it for reads.  Please fix this in the series: with
"fsc", RWF_DONTCACHE reads should not leave their pages in the page
cache either.


Thanks
- Xiubo

>   };


