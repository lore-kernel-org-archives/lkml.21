Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506115;
	b=yKrVtztUH3/Bq3UnmoLgVZukTORpZjxx+F4N4k5hpeBX0ZZez8Dsads+fqOg1sD4wpfL
	 /6IeQbmY+qU5Z3DOp9pqUfdBzgItrzweN41gQn7lYXK7mpe/aniKZ3DO1mrKYfsUa/iUW
	 XaalzGObsPccm76KbJ+z5z/84hjAv8jR94VWlwsEmXUgW/EleRDuEeVw63t2mDrU3zOdw
	 WjLCVZceULNpdTwiM0wT8VhLb9uAVP/QOGRiXNs12jkjouANAijaiPJACDEC72bRkkCF6
	 UAfATrHwLJGTAfgAzdyYkId+yds/A0q8MHHx6IQ9LnGUXUiiEwpLv1WGKaJEpNUbl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
	b=N69SmWUoRzM+td1c0ijH0oPbUWGw6xrzx+Gv7zCJMUQcKTvVw5hBEfzbSt6aUZ5lLuz+
	 4eR30R8n5+utu+z7yariRaPf75Y0EpgZombTYBvt4i2oXCXS5Ee+czPMbbOSbRfCTYhSv
	 2il0Xje+QeLaFBW5Kqv49hix0fI/fCDMlYz+E/j4nRlgvsUV4R7BcFmrBKOs2SaMmQlnz
	 jwgq6XmFffjEBP1Nnfi8QXIzaYukdxaQg/qMQ+p0wCCwiG/zxdVtnFb8/CVmFdg7AZSd7
	 SMTRTCHFAD927rQ8G2gouoQz6gPEhlsR4G8fp8ALyupgeb0aFHhb1N0h3DCA3x4HibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JKBv6Gbj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCC160A380A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FCC160A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JKBv6Gbj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso45512155e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506113; x=1799110913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
        b=JKBv6GbjK6mPlxHzTOEo8xTngOaICCs3zlLcJ5txGpGo+N6ONJUVdQykjPLYMrQ9On
         QRcy5lbLDHCej291UalWWD57ctcjwszAjXW0+uOb3lUdxtcwJ5F4kmcblisHIGbDCXUx
         SmM50tPNdswVtd+AmXgWHQvN6cIXu5wNbU0+IFYqchfsBnioIqfv0ek886P2NvoP823z
         a5YJn8yhleXBUu/AprTUNLHrVJ+emSAfFuTWXuRq7smQCehLVkmbCw9MCZFbgnhB+mAR
         P8f7o9uob1w9Q/zJsVRYqXLiv68oPmBsyJHxJg5mNO/e2buf9A5hn02B/1OqZiQLOnsD
         ZKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506113; x=1799110913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
        b=HWaxN2dnTRnmfj7zGJRUW46iu2L8/wDevErOMpmc7co/2uY/z1jNhkqLmi1mAZaoES
         tD+e8uZlyor5AqT49Y28es1w3kOvtpOQmXZHW+RvQCBYdFZd2gq/Z5HHrCRSxgldBZrr
         AHQoTfjadMUy7jnEq8cZWIHq7HZUtfW/C3+cUqUbQPUv9x7RocMkthcQph5a1mdNdGE+
         9zXQvs7FIJZ6YOkldH67ZKEpu9pCD8kWxjOY4CBegPGZUGNpcuybAXzCb3k8IjI9bVQU
         +BILC5YfWKdqIblSDrW802WBWLmSxhp39g29ufdJYifYUhvUDW0w4Raq1g9o1IrC3TAU
         gpEg==
X-Forwarded-Encrypted: i=1; AL+hErEcnWj1GRJotLB07gQ7wnnve+7Nje+Blwp3erfTcWsoK40A8i16uArN8gVnE08j2V83EuRElI6HZL4Xl30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR7u1YRwLpjhbm4+f38bzexSSzJpMlS+fxsVJ9nrAvYY4WKict
	MivyJOlb0qFLfGUhm/E21iT7jibuGiHbIssDir39Ua4Fhj+Uv4+R5n4GUrpKfgURhgQ=
X-Gm-Gg: AZFdTZfzyKGCUzvZc2dr4apUl0f0EpKWUwhNZ1efqZ5JSkK8sRs5/tToY5wKyfL7RmG
	6JR4t6IguDE/EnQw6gmo065JfolRZsjR6Y9kEmOlzISH7GfSX/RGLAP+wQd/aXJxQPS2UxUGCQ0
	QGqcV5ds2PtVaFN3GxnkXCH/rCCY8brRz3Y0lZIoy5y7Bf86PYlG+qj9EieXWSmi64RaFB/e47z
	CLrC1u7vPLSXVjpAhcQyRs5d4HRV41gs10kmLRz7PtXrY7HrNLQtkRfZx7lhv7nhQ6ftk3vNJMx
	QhzquezSe9T8jzYEHrvB0gDf2XYmcpn/5hCPoDjNAt8G4FvdVYDDrni4q/8JsjPcpjAr6GD1FHC
	szi2Pqnlmfi0UBKCCwCu502j3DBT0Mq6K8vT9rooCw8DrW4hAzla5eAI2Wfx8aWjgTTvC+ajryf
	+79x5u5vSfsOUBL2Q2PFBkK+gqSZb8bJBCXN5/rmipurHTILSKVzi16khVcCZpuDet1doZciXEX
	vrwgmQtpJSFDQhpzD+CbvhW1uQN0VsR5ostN574VH5boe3L1z+bdAxOXBP/Pf6rMNXA/O6bdSi5
	0+kl+eljH/mqeg5KYAeJ38YLEna3Dtr7qkmN+NFBnQntTbJhjjRlqY7QcMhtaBe9yPnPc7h9PcZ
	nMvzsBoRjdPDy7E3cH8e79CDDhYGQJ5sPK+FesEs2+LxpWT+z4z8jWsGSX3jxzqmy9y77+pF0Yi
	wQRPIQ
X-Received: by 2002:a05:600d:4:b0:4bd:df9d:577c with SMTP id 5b1f17b1804b1-4bddf9d58e4mr215176785e9.35.1798506112903;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm193067945ad.60.2026.12.28.17.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
Message-ID: <a9524170-ab75-48f8-9c9a-a39531483ebf@clyso.com>
Date: Tue, 29 Dec 2026 02:01:48 +0100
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
Subject: Re: [PATCH v2 1/2] ceph: do not clobber writeback error in
 ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
 <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

On Fri, 25 Dec 2026 11:30:33 +0800, Daolong Zhang wrote:
 > -	ret = ceph_wait_on_async_create(inode);
 > -	if (ret)
 > +	err = ceph_wait_on_async_create(inode);
 > +	if (err) {
 > +		if (!ret)
 > +			ret = err;
 >  		goto out;
 > +	}

This one no longer applies: the testing branch already has the same fix
from Andrew Morton, 0d669be7d23a ("ceph: preserve data writeback errors
in fsync()").

The only difference left is the "if (!ret)", and userspace can't see it:
ceph_wait_on_async_create() is only interrupted by a fatal signal, so the
task is killed before fsync() returns.  I checked that with a simulated
pending create, and the result is the same with and without it.

So I dropped this one.  2/2 is still needed, see my reply there.

Thanks,
Xiubo
