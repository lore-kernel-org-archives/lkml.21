Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028908;
	b=XxrWT84aC3FSTXHqJ19iDHS8sUUkXfTZH4PWMB3AoF+v9ixkffkHjolSzYLNf/FyNaWo
	 Q1D/x+5qjQ3xoe8pOLejTLYqochUvFgDeB9nxcln4crwaGvOQDSTT1RYJqGyesA7ERgm4
	 PAzr9Rh6erCiUsCxCw8MYVe0fyOYR5wSSbBK1YyQR428pZBhuspP/FdSIhacgAnW85AuI
	 OW2upCV6mQQC7lrqxL16uxBOtRIwwBpQUURIUoaFhJylxYrCDMQZx7ri/kJu+54b5xZwK
	 tcMtwn7zXsc230yeXLjJHRT+xkswIDYUl5XEg2t5x9LWRY45EIApIBdwHWvIN981Qyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
	b=JM2JDxGrbHLpv4W2PtT98b8vsg6NX2XtFTlDtECyaxGvtbfgjaJCAa7c0deP41wKgtPW
	 CJBTwb7vUkivj3eNS/fHZqJbUQwHnTJw9zxqIQax7QuvrsdsoipG2hSYAvmEgg2+JKJFQ
	 G9fZbJniE43n4WH/L/UTN9Z8q/z7nBUSQB2k5gOJ09lYdSI06Iyy2DI7+GpIY8ftoEeq+
	 WL0wIEj5Pf9lpNoaUhtz5P6KETcIxnDPnZpHWqicWaiB+3mK4PV1qxwcStOX4UUcdSyPG
	 XK3nBe081L1YAYK7nu6+J6+f6a19807HLF4S5vgjBhGjuGA2Pxj8r2DE7c9bIuxWgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FRsxOLma;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8FF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FRsxOLma
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso13607725e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028906; x=1798633706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
        b=FRsxOLmaE2rscKAlbS/t3kuxX6lEjZS1hrZ2umEvwXHKuu0LPu2x2n8UCDhdiAR6Cx
         XF55fRsMkOeKAMhdqvv6Mo9RNTjkho2OAI04MuPOP9jmz6daZm23Ojlql222qwgaYLRS
         5XND2UGjwD7wyH+Oqvo9tZkdYv89fOzJYjUJNFqG3M/A+QZWXXxERlW1aba857SOU5rk
         InPJF+67x4SMCL9zDH9Xtzl4KU43z9rKskQfw+/gxmhq/FWLzRjZW29PeBg2Rk6//CUd
         r3hgA4azt07uoigpbywqK6v2E9SK9+kluCsKFXFKvRtgs8Sj2r90BwGxFiNtAtvuKDdN
         Gcgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028906; x=1798633706;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
        b=QXXmx9XMtTOUUk2cyAR050iJkZ/U4gbT4IvUPzMMcmQ9NQKzec+Aai1nbIu1mmkQRI
         FjVw/9jOnuU9p0HP7RP7yWnslb/CAE4zEZLa5mZWsiLRgJ8y3UNZcV152wPdYyBcm0gG
         9cC2GLYqDeXpR0NsoamZ9XCiqFAAwjtJU3aMsHrVmipV/uYe08AMp85w1F1FsexQVhWD
         x1cLFziFvCnaG8MVW9LkHP65pY0i/nuBwVSecxMvVDLeEsP28KxqprsrdxZYagZ74ZiV
         OObKgSOVUM8UQc5+1StNpcRkAvK+rHThNcS5koLyxnMZD1iPEgzqBv2RjdV+t35L5SR4
         PeQQ==
X-Forwarded-Encrypted: i=1; AL+hErGvqlrBMoI8wSeCrVbG7Ay0Za3IgRrPBFcNBr4HND2+IagwomcvAtW/QFRi0SbHhz/X3Uws7CJypwwU35A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmN8VjUa5GJt5Un0s26GzH7soUXn9EYpQVI045HdCZBI6qEVLp
	vXrqPoMeA7zPS8TpBkOY1VwMbbimeO4tXQF4ERN68oHFYeWcYC8jSOWZgY9Khanyl/4=
X-Gm-Gg: AZFdTZfld6Ta6lqicJwlduT0rLs8QEZ5GatZg/UYxMOe+Z3EUWRvImyOCnw5+ITde8T
	BJel2YrKJ/fx9lQRgRGVwuyT12zgNkb4Sz+Yf/2myPPoOHvhWuJfo7A/njbldr1QJQ2QSiKqkGz
	C3+R0iScvVgZjYSPE/A+gC2E4EVohHOBtkd3+1/hLPoxE15LROpQxMNLn66ZGnO8ArfERreFoWc
	EJJb3O/4XpZ/PM00M2h5yOxURxQ5LV2wzaTh8ErgScOOf3ENuKCCXCkyBg1BWUQi/8AgeM66bIu
	dnYJJ3ErQ2Tln49/S/Y8Ttf/AZLMeb2n2+ZZvyQoODkvfUZzLqHPTrrF+Lm8eLKgcy238w4/Szz
	kJDD8KfKxXotrRD3+4PjMDh8oP/hLOmde3JwbtZfhxTHG27RUm/d7RhkUdu/AadzRV5yhETxynz
	uHQdkgj8ANNq8J8YRc9by1sRO6sMQRs8TAsD4k4Rmsj2VnQZAgZcxjvRzrQtuVS2GTJMjtRUVpa
	KLXZunW00prtfPSwtMAhdVEDbcqfH+13Pz+/9pOhOoSMvGSo7I5a6T4nW0gA00Fx7FCkCfbIDt4
	09nl7ZooAQtItSJSiVbJV7QXrVO0hFEU6TmiGUk0Mh1aaVG3LITJH7kmgLZAji9ytV5pj7g1JtY
	nl7/gTszAJuQTQgpdqtkuFkiXKQAEFpc965lSDfo0Fe9Ie9O+7GwrzxlcvSIdG/7/uye2mhEG+o
	LnXQvPZCA=
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr108185095e9.6.1798028906237;
        Wed, 23 Dec 2026 04:28:26 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm22511864a91.6.2026.12.23.04.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:28:25 -0800 (PST)
Message-ID: <04d97fa1-af3e-4be3-9f1a-b5b1cc07cf96@clyso.com>
Date: Wed, 23 Dec 2026 13:28:21 +0100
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
Subject: Re: [PATCH v3 1/3] libceph: cancel linger on ceph_osdc_unwatch()
 allocation failure
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901130.6B29CB49.002.4jtcFk2M9tz23p7@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901130.6B29CB49.002.4jtcFk2M9tz23p7@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 1:58 AM, Daolong Zhang wrote:
> If ceph_osdc_alloc_request() or ceph_osdc_alloc_messages() fails in
> ceph_osdc_unwatch(), the function returns early without calling
> linger_cancel() or linger_put().  The sole caller,
> __rbd_unregister_watch(), clears rbd_dev->watch_handle unconditionally,
> leaving the linger request registered and leaking the caller's
> reference.  If another mapping keeps the ceph_client alive, a queued or
> incoming watch notification can still invoke rbd_watch_cb() after
> rbd_device has been freed.
> 
> Cancel the linger locally and drop the caller's reference on both
> allocation failure paths, while keeping the existing cancellation before
> wait_request_timeout() so a timeout does not drop the reference twice.
> 
> Fixes: 922dab613417 ("libceph, rbd: ceph_osd_linger_request, watch/notify v2")
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
Hi Daolong,

This looks good to me. The test results are in my reply to patch 3.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

