Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852706;
	b=fpnt76bFJ9GOCiSfRFExeM2VGwPg4nfSQwbYHVJovxxrfKy81sV6Qc7LN2Zc3a8OC7KD
	 iooDdMjTYV6eQYwBBipCVaXNlE/YO1ikLXGR5KF2x1QolmED7zCO0iu+19Sc1Odt5Q50M
	 fxUqWAlTLuWR5ox3FEemKWHO0bNbpbHGwYNsusCgBqDfT1qNXxyRpNJk5BdcBz4aCQxdf
	 po75aeREfiPYYefQveZik3mhfqdQalBgqcZlRuB/sa1o/R6Yz4KX2bfwRbWdCXzyowMOl
	 kGZQIRwgFmVPABkhV5+yQD4Z6Q0aB4OZyBGHEbtRxBTALBgj5Bw5jOWickBQ6jXkF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kDoAiarOhSYOfMVTvJhg1ztSDvKmrIS1GjKVINf+gWI=;
	b=wZqMd0P/LwJSntCcLOJQittuRo8ZmFp5wpNO1aZIF2S+QMZbODvKnc8nMCrmXplBt9mJ
	 3BrZymXwZQmGSswhsE/Ldl0BFGQzwT44kC5JZ44R4PrDqkGHngYK5rpK/98E/Eon+d5Ct
	 UmVRLoBOwgRXr8iWCNn/gCG5nHxJIjG69WKBLBSCihFaPG8AySx2/E7aXeq0BnB7e8IL6
	 HclpQyS86kVbtrPZDYthVEwTtv7N5D2VL/0jjibC7XH/7ddXpA/vAquvSqwS4ClZj7AmJ
	 VNYeRnc3SJ8Oxp2/vKsmYvdz6iaOwgYaIgtoAwy9J3y1qU0j6pNiknVZjvrRa/j8GKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RxnlZeuQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4D7606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4D7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RxnlZeuQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1579078b9so5520645f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798852704; x=1799457504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDoAiarOhSYOfMVTvJhg1ztSDvKmrIS1GjKVINf+gWI=;
        b=RxnlZeuQV+a/Rf/fYr3oS2XaiCA9vlG4AtsQKG1HyLW/w0w9YazEe+s8oY+dNKh0Fc
         52XC5cxYV0SEbNAikQ12uP9L68sDUqdF9lrsNixYLUj6Yow7sUQamE7GxAoQSVTYs/4H
         XcsNqSBQtBfffSWy0dYe7u7N0rgiwYM6SabtTrByQzAYtbezJfyIxrZ4K1sWJRz62o6a
         36Z4ShR9bQYvst7LI4l8g/VvME++nV5qxm2CcFy7fWB+Ya8CbWW+IEvUCEbwIvMEB296
         lsOngKS/UDXkNSZdnCeLzcIHyXhdH4rQuYiSTG9fpZuph1w38bh7w1xpfLk1zZKB79m4
         McJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798852704; x=1799457504;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDoAiarOhSYOfMVTvJhg1ztSDvKmrIS1GjKVINf+gWI=;
        b=oWbUWcWgFwrDKSEaEIgRRREvw2Osv/sLv6SOuObALNL1o8BBM/IqmQDraa1lHtXjzT
         UOZZXBWnnx0RIKjLKwc1XpxPKjxFHM+B9Q3335ImF1foWAGqBnnFgc+tbn4YV+zudpOt
         4RDH9TcRdCmrOmBDtr+aeqCBZaWWGHrSbqFD9tC5FwviPxtYTlktiN7guNImAf6m+Q0H
         DOto2k23adEpq5t+MiglU20jSdblwa6UG6h+2+FAkuoq82vS2e6JgoZkrlS+qJkjdK0V
         Ea+lkGO0IS5sjcg4owLuoV57WMqpkLQob+0LYOnULaAO7klbcCzCK+tSjyZhvCEWtOjc
         iypQ==
X-Forwarded-Encrypted: i=1; AL+hErGzPsR9u9RnWkWJGZw60KzSJs2k+NF/1vzpopdIoE00bzicB9Vd78S1yb7VxLpIM+Q3uLJcJvnbYQnw4tg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpK8zr+rbhKy5YlHH6+ou2WkYoHU+NF2z+W1uKSFG5gxiKILSv
	ujfsmNte4CaBXQ87NSL2zLWyBOHjEPV0gtUmqMMVNXPBBxXf95rTKfmdoK/Rcg87xxE=
X-Gm-Gg: AZFdTZcKZ/l9wSJ8kYWepFXzvfFFDtw5Z9ogmcj+Niczzj0agCI33Gy+6k8aIB8N37D
	g4K94hnR+O1xT04nz2g+Hjcmc5n/uIejTlOwfyduDAlttiNbkLrUTULoTNBKG4GfIlTF219Aj7R
	8ZxYEvdHycb8vYSa3uIviEZryZW8bagNIWOg3/ZjffxubGM+wfXauAOblmyQEptzZ5JzC5Yn2xb
	K6Ff/PMZhG3LGi0Hp/wmSd0j4GPAcXfci63JYJxAOwWPyc/NqIXyoBYv0acsI2ipTe6YbPKXs6A
	nOAE6+JFtkvndt7/GkHoLZb1UDVeyI9rK4IUBzQQoDErnP3y/9VoRDIvzASb3pD5PZkPuGuNsmI
	F7vp+rpm8I7KFme3a8ZF4vkVT57agXYDR1Ego+T+LJEO0qxZAlprD/fOrPJl7E6RK32tZgqSEin
	u5PIBU5OiBYlEmXtLAq9B6VjnPulGq0m9KAWO29jjtTcmE8TTT5HftdGd1YPe/qWXxpxbr+9I2I
	WC9LzO1nO43QtDtPOBrMU1UgYyt7mF5Qnj03uTbC9LYBmTr/QSOl4XIRzfQlYqshWxnKSw9w7Xm
	XR+0/32R23NdoQUttgnaT68IdUG9aCW+FI8MAk3amiDLJD/zezoFjq0jQhjyiPi5oFltYm92WSV
	ra6xs
X-Received: by 2002:a05:6000:3111:b0:4f1:515c:6e98 with SMTP id ffacd0b85a97d-4f1515c7422mr42320602f8f.19.1798852704027;
        Fri, 01 Jan 2027 17:18:24 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm77106615f8f.24.2027.01.01.17.18.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 17:18:23 -0800 (PST)
Message-ID: <1f8cf520-1169-4005-a8c6-37d6600dccd8@clyso.com>
Date: Sat, 2 Jan 2027 02:18:17 +0100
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
Subject: Re: [PATCH 5/6] libceph: advertise SERVER_SQUID and CRUSH_MSR
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
 <20270101-libceph-crush-msr-v1-5-6ac953081b7b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-5-6ac953081b7b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Alex,

On Fri, Jan 01, 2027 at 11:40:29 PM +0000, Alex Ainscow wrote:
 > +	 CEPH_FEATURE_CRUSH_MSR |		\

With this patch but without 6/6, MSR pools can be mapped wrongly against
Tentacle, even by a client that is connected when the tunables change.
SERVER_TENTACLE is one of Tentacle's OSDMap::SIGNIFICANT_FEATURES, so the
monitor re-encodes the incremental for a client without it, and the
re-encoded CRUSH map has no MSR tunables (tracker 84096 again).

Same test as in my reply to the cover letter, 20.2.5, 256 objects written
by a client that was connected before msr_descents was set to 1:

                 decoded     failed writes
   up to 5/6   100 / 100         10
   up to 6/6     1 / 100          0

Could you fold 6/6 into this patch, so that a bisect or a partial backport
doesn't end up here?

Thanks,
Xiubo
