Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173754;
	b=aNnB2JiHpv8mx2BWYiAdz60khKcP9E1URr2z19N+j6lgPei4DidTmaTI0EPLceKS9XPr
	 bO9ugrDdJpR9/387NGMRk8mNW1H2lX+JVAuo6HaD71kFuI2gReZVFnjGGas0/ooQYxQTV
	 3Fd5R8QWOwhnfXEZxZbbWHDT6oY+9crAZaw3QedUoM2s137JDcXvLdU3CAphBjvISifr6
	 m2pzDJ0VrbnTUFaRw1qoF2IJoKSomWSyKEBW0ZEaEMSRMdVmua8RS/U4ROA9udAn3i2WN
	 FCpsuG6d0jnLw9UTrB1HijiVWlJF/Rf4M1oU4VErUHGOSp1l4ihoHYjM2YbZk41xt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
	b=DkjB/6LZD4wGQYsFGXWqKUNcF0QqDtgrmEAkNFl/4Wp65bxHTSVsvkzd9i27sMCm/lZm
	 c4sJcfoYuTM1U3tw1Ul4Z8OGsrSNWoNFnouA5S/ZyfU+/8wMGr0+xVuf43biev/Roj1eV
	 jue8PPm864/EGNPvs8PHixin5CQnJ+nSjfgSBZMUdWxrzUApI0ZRmQxtPZwyI1WBuYxRK
	 I2xh3JO3FVp6ofk2GtfvwGBbd/HySEzIIfUgcnPcFUk9sCB3ErNabEfmu14myqixgLR48
	 A0r7IMUnI4dAILQiarvwYbqMtKAsSk/rCnE1X4SEZop5s+0z7yFvD4ZOToBbq0CB4QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OiyjEMFQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE95606A337
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE95606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OiyjEMFQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso28764865e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798173752; x=1798778552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
        b=OiyjEMFQxqpl0v8r6FQeuNZBvk3794FmzTFPLBxAxibmAYtyvtiPoapuRTnMk5IRmn
         TtIEIuM/3djGdLQuAYmWulMCRcugG1J15Z4t04FcztLEY4bymAwsFgUjsC6EKGmXgvQ2
         3dAirAo+3TdAsl3EVTIazaVmyTnFqPv0utDOZU/GqpCHnRFQW5egILvwbJpk/shW8Btl
         3hkhVfF4vqSmgoxOS58qvyTCKhXtP+lVbdl28ZMzHFAYRJOaC4jVjcuD1/rnOFbzKaia
         XcFjR3gZsHWg+dUln8W1YVXi9oyh1n6ZqTWqrRK94QZxypvjGRE42VfkDfDVbFyh3Pc1
         fzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173752; x=1798778552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
        b=IGC5PZJNUgKBmrsSDr/Yntz8F9ArWwuQshc+7D+BTRdjJnXCGvchIffiQvAtfLByiV
         UYEm2NPo25el7iEt8oltXOxPrhRX3z8tcl/24nx7eNYWqiCLRfTtaNcuO36SPIsO2TMc
         xBMINsisPX/4Od18qrWJBfs7B+cdPYWZkUkD39dy5Da+u/NKg6jXdYdb9az8HbX0UTTV
         ML86eKM/hTh/Ffj3qStQ11WHe2tuKymSwfeVMigFaLf9XCi6BmZT58hA3ZsURWGAdO0f
         w7IykkRqTVsR5d8EqjHW8gKh8/LHEwMULsfOpUnOja2BhHJxm4qfu0HKCu+QWdKB2sAp
         i2DQ==
X-Forwarded-Encrypted: i=1; AL+hErHCNUpCTqaNGcrHSYAYxBzDTkf0yp+MEwY/2HZB7CEFkOR7Vh/zxACWtVCpOwg8BpJ4BeOUwjzE864qSxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQFtPi71m0SW7eLWVZEFodWnwnvoi2NW4wYVdlPTI8N8XMChDC
	ShJ9ZlJyXhr+Jmm2AmdDWSJXSzotIi8R+I1bg85fqWURLthbSyTLQLcWh82VGRDezRI=
X-Gm-Gg: AZFdTZdiu1CXVkdglI9s1ifSI3J6n1DHV65rkTcjXR6o+B41bqXM9nZ//ueAntLpkCa
	E5p8N6WzqzC3gJuMq7vh84qkpa/aVTjJH2Kwz9tsyFp+HjpIdTnu+EWdKoLOccGsvXjeuX6kAsp
	DDZDJlMyVoG2+KlbA11uJWADA/7xvvVDdLDRSyWd56jqxfhL4EkOUbfnLRZF71Qp/UAMfY9xRBC
	159wR83SGUizqBi6VNRU4fKx4YEAqdKyRXUo3osePPVGaND/RpsLO0OBEfdMmAyJuN9OvWeQB72
	aK/4diI+SadWU7JSL95xyGR8wsJ8DT83oocYZghQIESCNLfG7bE+gzExDNYcQ08Z7TtWJsRLRB4
	ge9H4y9wEp7s2evwLPy9uNFWWP0xDCsd5pcHFdwQdgS8D+DMXWRsxIohTVFpoZRfU3j78U/bI2m
	sgBfAk/CEG/VOcz6yjDN1XW/pf8ZdzdwRCRERHiOoOC/puUgQmDu5++SVb7sN/vchEQQoUrSIEW
	b0yq6FWL+/94BFyPaRquA7asKYYW/APoSrD1Imvb8ABavmvxtj9fSGpDW1LZjXV1AE49eUfBudQ
	Z/iyNO7X/4DBATeles14zI4SkpsNiDQdGq1FdxNBtKseI36atvlAxzfUjkmJNxC9FLJQZz/ca+i
	3C8liK0PLzUqph0EsV6f28RhfFHUMb8jTeAeJtGoLROanmzSEB9uEfg==
X-Received: by 2002:a7b:cb16:0:b0:4bd:c62f:a9be with SMTP id 5b1f17b1804b1-4bdccf560f6mr170819315e9.9.1798173752031;
        Thu, 24 Dec 2026 20:42:32 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm26672454a91.8.2026.12.24.20.42.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:42:31 -0800 (PST)
Message-ID: <fdc11932-3180-457c-8347-27427bef463a@clyso.com>
Date: Fri, 25 Dec 2026 05:42:25 +0100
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
Subject: Re: [PATCH v4 3/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
 <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v4. I applied it to current testing (44e42d117715) and ran all of
my v3 tests again with a KASAN + lockdep kernel. They still pass. I also
tried some new cases and found the problems below. There is one more in my
reply to patch 2.

 > +	if (full_force)
 > +		rbd_dev_abort(rbd_dev);
 > +
 >  	if (force) {

1) "full-force" can still hang here, in blk_mq_freeze_queue(), because of
other mappings. All devices queue their I/O work on the shared rbd_wq. When
the cluster is gone and a sibling device is trying to take its exclusive
lock, rbd_try_acquire_lock() holds lock_rwsem for write, and every write to
that sibling blocks a worker. Once these use up rbd_wq on a CPU, the queued
requests of the device being removed never run, so they never see
RBD_DEV_FLAG_ABORTING.

I reproduced it with two siblings mapped with queue_depth=1024, 4k random
writes to both from one CPU, and one write to device A from the same CPU.
"<A> full-force" was still stuck after 60s with 1028 blocked workers, and
returned only after I did "full-force" on the siblings too (2 of 2 runs):

   blk_mq_freeze_queue_wait
   do_rbd_remove

With a workqueue per mapped device, shared with its parent images, in place
of rbd_wq, "<A> full-force" returned in 0.2s in the same test.

 > +		and monitor requests for the device, allowing unconditional
 > +		unmapping even when the cluster is permanently inaccessible

2) This is not true for a device whose "rbd map" has not finished. If the
cluster goes away before the partition scan in device_add_disk(), /dev/rbd0
and the sysfs device already exist, but the device is not on rbd_dev_list
yet. "0 full-force" then fails with ENOENT and "rbd map" stays in D state. I
tested this with a delay added before device_add_disk(). I am fine with only
correcting the text for this one.

 > +		unless mapped with "noshare".  Mapping the image again on the
 > +		same host without "noshare" will likewise cause krbd to
 > +		blocklist its own shared client, failing the new map with
 > +		ESHUTDOWN and taking down sibling mappings on that client.

3) What matters is how the images were mapped before "full-force", not how
the image is mapped again. With A removed by "full-force" on a healthy
cluster:

   - no other mapping on the client: mapping A again without "noshare" works,
     because the old client is gone;
   - B on the same client, A mapped again without "noshare": the map fails
     with ESHUTDOWN and writes to B fail with EIO;
   - B on the same client, A mapped again with "noshare": the map works, but
     the old client is blocklisted and writes to B still fail with EIO.

So the text should not suggest that "noshare" on the new map protects the
siblings.

 > +    during teardown now returns -EINPROGRESS instead of -ENOENT.

4) A plain remove gets -EBUSY if the device is still held open at that
point. Also, "<id> forceXYZ" was accepted as "force" before and now fails
with -EINVAL. That is better, but please mention both in the changelog.

Thanks,
Xiubo
