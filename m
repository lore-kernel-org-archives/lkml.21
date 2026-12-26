Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248238;
	b=Qp+sY9+DwRmtWbGNHOOHzdupYMuq/BMPXjgiqpPoMlGDUKBPsCF8K9gC2XTQDiSeyPnN
	 YxqQsJ+zBX3cy6kAqgoeQzkM39UBbey1wqXCjGV48FgPHKvt73Qi3F3DuzbzoAII6Yqfc
	 PM0bNNLzGhHhlIaZjcGho1lImGOqQJhgVuPpTgfdapZgx+DfXO7W3zV7ri3sbiJfYTuEz
	 SLSxzzv6TnRLi6Tal6cSxnV7rHX++d4E3L6c11c7qQSny48sl+M1d6xUCg3IhoXPHbyco
	 WXVQroo0jMq6EMOpcbRnxMO0ixHBe68r3La+tK9B/Y9fe4AKLW0Ldh6/Qp2PB6+b54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
	b=UoCkPo4v8DXKpuLR5ePpGwdK8tP3UKCUnV3oIJbhHBjpk5DnF7/7O/C/YEBDmyq9aksB
	 3BTFF2ubRMPHGWblranKRneveSDhXSmMcgK5ucjBh1rfslx15tsp3h9KDB1lIhW3b/x0T
	 Tey966OA4eNPtti3arMgU3UcMhxtZED3AUva9EnTDTAc9hbPEseP+nuA/Rll5widFosl6
	 hEYP6jpfxBdPicBZ+eQXTGfYNvmWj+WD6xdwbLPnFLUP2DrcPqZo2cYg+qLRRIOfmmvUQ
	 9YjyCMuCAmns5UENNSWGWYoO9rX5FbTopHCq4UhpPWkny9vl9T0atjKnJ4CvfuqOqZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2EE606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2379141f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248235; x=1798853035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=AHliLtDIsgyGq0RDmTyZdgJQ6D4fwLK6gcfM/7LKGHL+jygclhRJ2M6yLvv8l/A88H
         hsPX0dhuh4KOKu8QSDGRXyp72hME7vmMD4DSql6/84gvYTBoeb62Xp3zRdFawzInIxVH
         e5pLzSxs4JkzEmorrt9j7mNQpoMDVxG1SGZm+91IJH9I4Eh5L/wmg0ZCR5NcqJ3ytIyx
         nBBrWorZjdC2PDJ4iZws8nQjJROsEo+sdwtVcNwkXv8aGAsA/2bAdiFUL9QmrOHD6oYb
         ItgAghlRKkbz5Nir5wisXZ1QUMsAUxCl8P1oYnZvampUP/GDP3Jyp3vImRwL/cC8v07l
         4myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248235; x=1798853035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=Reo76Gfqk4IRHLX7N4oUlCiztK8Jr1UNrHQ12YkJ5v4k1Rjrow/iih6vsZ/nrsZveM
         g2KtY8lWpi7t99Qrki95Zbba2xRylMcQ9fTu/teAYKIYmBvKFJrY53JRFGjKy+yihd1M
         kREI1TLk31XcMypjxepQh+8vrmmDmTM2lwi9tmLKKyr4M61uUefNPgHvDE90++miYNlG
         bITJozCzSK5jZxG58VcnqgfyVEp0iZ4WxV5rIrHwjntgxN5d3Qaq/VmhFqNm0bC8OMLI
         EZHnAQ2CDgkSOvDw4pJKascdUfscGrlwuVWcwYFvmjuNkV2eGA8UXgKX+tLK7oRog/C4
         4SEg==
X-Gm-Message-State: AB4q+uGW52NjX28xMzB1Bo2zkGNGoz5YMjVYmI7gH1U8qhVaUJRmfHm+
	tvY9rM0qdZW70V1Mjrgm8cktyGcHKMe6UDO0BmBqgDYhfV+RR65tX1gMlD3Ex9mebao=
X-Gm-Gg: AZFdTZe6xx/INpGU05iZiUt/rdlm6WlGpaF8AXzBpRp5FarRD1/Bnhh4ThggJGqd3lO
	XvUCK0VmwyaflNN32K84db1z5ahEdQekrrzjTxeoDoLWUNNuBGWOJgi52mHCg27lKuZFS/zPxd2
	VsBobh7Du425Igj8Bh6r7NdLthrqRwJglVPrayqwnDZwmtVGLK6D2GXPX9xy62pIEHHULuOibxf
	+/SMHLBWhC/wldFyXPpmg0ngBO7y/dgWU3ns0WOwZXjPtDymcRNs/uHsFzW6O6oegUTIkU/Mwwe
	OY9ctp+3arlo1bce3+SQm6hOjRAKyO/OAr9/dWOaK+zQ1SVaW5VMQ7ZzN+0C4GFVxUJluQ9KYbK
	5qkq8OS3FL4xAmeWpPIpJdLYddSrxDbpPT3hBd0RcYbOVKqezyDBac8clSqQ9XfjNVaQG3aPkh1
	7o6Zs3YcOeFu0Fj6WlhHYdBrShTW028iHKbI5JccRYxx1g+45y1sWdQBSD/1ihBISVIwSFKL4ua
	/B4gwu5KpFgbY+EaHnSr3K+xoIbgfZAB/UmrG+AwRKI2YnFXPTvUXuYFfbxuCjt97ME6on1+xL0
	jZr2eQLiqK4fhnpfpl6UE/rm4yiHd4oatcSSxKeE/kATbm9KL9OTWe/9P4cGWF3aR47NehXxJST
	9SaA8D1cOK/k5fFz9b+c3UArQWMkBoTAt9/JTOqg/VDFrA70XTndeYFnJPRgPZDPDbfVHkT2Dj6
	oSfdkoxIguEevrC9/AtR2iM2rOJw==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr231439795e9.19.1798248235106;
        Fri, 25 Dec 2026 17:23:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm132417575ad.70.2026.12.25.17.23.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:23:53 -0800 (PST)
Message-ID: <790426ed-e323-457c-b8e2-4704cb74897e@clyso.com>
Date: Sat, 26 Dec 2026 02:23:47 +0100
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
Subject: Re: [PATCH 00/11] cachefiles, fscache, netfs: fix wrong data read
 back from the cache
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
 <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

On 12/25/26 4:01 PM, Markus Elfring wrote:
> …
>> ---
>> Xiubo Li (11):
> …
>>        cachefiles: fix the accounting of parallel copies of read data
>>        fscache: mark an object dirty that is opened for writing during lookup
>>        cachefiles: record on disk that the backing file got a hole
>>        fscache: report that a write to the cache failed for lack of memory
>>        netfs: read from the server if the cache can't be queried
> …
> 
> How do you think about to sort (and group) desired adjustments by subsystem specifications?
> 

The patches are ordered by dependency, not by directory.  For example
06/11 (cachefiles) skips the xattr update for a cookie that is in use
for writing, because that object is marked dirty on disk, and that only
holds in all cases after 05/11 (fscache).  They all go through the same
tree, so I'd like to keep the order.

Thanks,
Xiubo


> Regards,
> Markus

