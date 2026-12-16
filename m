Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385533;
	b=BmlcR624h4P2TAevpWR4rZA54mi5ykC9ux8UYxzOT1+qtLNS97FIXV/3GzUyiOpWdupZ
	 HSweqVHIVYSFb1bSqb8JFqMh3taVvEHaA+Fs8Tdm2EZCHTU/SXZQBJMNJ/nEBjx/6wPCR
	 WFXiAi2nTfAjLYGR8uW61+ESLeUTUm12mcnT/8Idwyp1F7LSgUD1PN3F/oadCES26tSER
	 soqTTKtC8W2HNRswM6OW1iHXKMMf0nZo+FBjHF5G26vYugoPfSy0auJU18X9PIHUbUhRI
	 u1cELqVoBXKbSaEKRMVlkWm0i2RLrGprG/BNH9C+xJdPE2ER+mRFtervWF4w/ONKl7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r569/h6BgwyRO9snXKh5Hia95ZC9MSYV7lAVeAovbGo=;
	b=12s/wl9OOzrneSqlzKXl0e5An3QZPMtsPxx7bFClHz3rFW+MDGDtzegtwd311BJ5/hKv
	 soLSZvQOMihwA3cGC3KRUoZqdlrhfnkhF3W5/vIoatuYjpzYRqLUJOX0VtXFffZFPftEf
	 9S0ZSgbiXgyDkXDQ+LSZGmOoXkuBzMV1Zxejv61ctichOkKL2TV8i2Y6K36EFGViRgcU6
	 3m7Gl14n7wSS6T0LGXLseH1gI1s1zv0Gwc6SyEbuOijxM+feAY1cvWZT2PsPC4wHVKTtf
	 ZlFzovzduW7fonO0FlZX13o9ZAULyf2JUmL8Q/DdGNr2o6bTspSyfP9y9Rsr3slvCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qDRIq7h4;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910E5606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910E5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qDRIq7h4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so8067335e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797385531; x=1797990331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r569/h6BgwyRO9snXKh5Hia95ZC9MSYV7lAVeAovbGo=;
        b=qDRIq7h4R5DEwAWd+wM5YqfkubvvNFCyZNoBSN80C0WesT3a3iSlFeO+o14euwXxjC
         YqovEk9c44VBqn0JVr/p1zg+MXoC8vgaxtBfQZ3m0Qe+LUYcW/QvIlXWrLrP4D0jU4aI
         1NpObz7fRutX5L8+wgycMxIi4quQk4IfrNpy77TA+uFtZuR5Tm0jkG1YYKvmiZMUY+sC
         pvS07kBK8axNa45r7MVfFF4JJ1AkXMxUEZTjBdbV11TZ92oOhRhVWw3yTAUH5jQWTB5A
         ObvVgRKSzWWtompYmxlphGoFknMS12RNeCFykFMy0/pFfREwwISj9cg8yKiwfz67lKmj
         gD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385531; x=1797990331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r569/h6BgwyRO9snXKh5Hia95ZC9MSYV7lAVeAovbGo=;
        b=JVwZP2SQU/830enMOTDe1eykTeSN9SFjQMH/Bz6ARnIoGIQhX+OvO2WZTlDfRevGjp
         EJ2HD/VRuguSLcOkG0CkST9fdNIkjuGtqVOjeYkYH4qkKgKVSyaUZ44JnoOiHk1ZAmF4
         0ixzIwKEPK5kDV47ekqd8E7CF5204oePbMQv25DvN6Z+/AaCuKMlpS2olrfWFOQjq7aU
         Tt6UlWIKt925VCQBkO6p9crNCduQDGn8pEEvP8UfvzERiP01MD3PXZLx3fYbACXXllbu
         PGO5KEauNy37i+2Q5eDxjm4hu+zPPFfRPYibcT1nQahEilEGWNKhli8ZZmpjH8j6/6N+
         yNxg==
X-Forwarded-Encrypted: i=1; AL+hErGuu7ctdXh2mZt9ZkDwFXKRdlCDbpLR3nFuS6VmZXcQOjIiisDTbXkRqweYWf+Ty5YkqPu5te5d0CGG27I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyfIh6U4PBC5pi8JEnlCOJVTQHSCZviMEZw57804dK5lEopHzX
	uFyXjGBnxhR4yOgK3W+vyHhZ+mIhj/MUneJJaf0tPQoj1UPyIScbnCXQR0o9RjfLwpI=
X-Gm-Gg: AZFdTZchc2YzE8LJy4X2HTgzUx56R0RoMwiBBBI3stL9JSnlA2cAArn9AOEcHCgsW0q
	wlQEi8CKCamY8Gi0WPavdM47BOngPzWHlmav9F6pQzU0c5rtkznd3xhrJIxgaPDKUMP2MSfrFV7
	GQxohs1rMwOk4LHm6pYdHxydnpzJ2CqT4aDKNji3vWAslvQlKnCaSN9moPj3ZhxzEd1vSkL92mg
	qYAzhpRvdP4gHBopprTgAfeMV9CL1mxNJqk1MShUjbqs4dsb0k3W+95qntHxb1aG2RCWhzpg8ae
	1uhCCuvC7iX9vlA8uD+d9iWiqxzlJoHxHb2THPHgSJQ1jr4v7JB+pFJbkd/j37kx64ANTZekz9F
	ATUlUfvMLutviNgLIBkUxmj5/N9+iJmcoxrqU4Qn86FSvvNs5Mu2b0KM+q9nM7fcpLKKQ9t53pJ
	K2O/cucNilKVT/Dvq8Uqazix65cTDCbSNY+gHaW1nbHK367JrllP3WkkQUR5sHKVrz6rZ9FLLe8
	OxDdp4Bdx2Gl8Abu1gLlFVGNwt1/F+c5HADrq+rB6xatOBptKOhAUgh+CHLKqQhgOTTwo0Egegh
	VDMe87FLBeMzCu13n/fDBVROqv/oN2CMPZdebquRK93TeBQUQ5+S0kP7kq1BeaB8HLfZ/v8Xopy
	aWzAZiTeGe3Dp6QrlJE5mIT+ZPiwmTDXLs3FEybT1O7wek24PZtzDS0aY2Mb1vg9rZFdn+9FLK8
	TAdynDK4M=
X-Received: by 2002:a05:600c:c16e:b0:4bd:8d8c:26c4 with SMTP id 5b1f17b1804b1-4bd92cfe502mr18162065e9.6.1797385530901;
        Tue, 15 Dec 2026 17:45:30 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aeee62fsm472983a91.0.2026.12.15.17.45.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 17:45:29 -0800 (PST)
Message-ID: <975eadb4-8f30-4d91-ab64-4958bea433dc@clyso.com>
Date: Wed, 16 Dec 2026 02:45:25 +0100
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
Subject: Re: [PATCH v10 0/6] ceph: reduce mdsc->mutex contention in the cephfs
 kclient
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
 <20261215134121.3657375-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215134121.3657375-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex

On 12/15/26 2:41 PM, Alex Markuze wrote:
> Hi Xiubo,
> 
> Patch 4 makes CEPH_FS depend on 64BIT. A 32-bit ARM kernel with
> CEPH_FS=m today would lose the module on upgrade and could no longer
> mount CephFS with the kernel client.
> 
> Please respin the series keeping CephFS available on 32-bit kernels
> and preserving the full u64 TID for request lookups and ordered walks.
> The existing rbtree supports both. Just dropping the Kconfig dependency
> would leave the xarray keyed by a 32-bit unsigned long on those kernels.
> 

As discussed in V1~V3, supporting 32-bit will make the code very 
complicated and as Greg and Slava suggested a survey about only 
supporting 64-bits.


The slack: 
https://ceph-storage.slack.com/archives/C04LVQMHM9B/p1784170620800369

The ceph-user survey: 
https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/TS76UPIFI44LONMMDQO4Q2QE5VTJX7DI/

For more than 4 months I didn't get any objection.

Thanks
- Xiubo

> Thanks,
> Alex

