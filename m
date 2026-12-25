Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188462;
	b=HzkxDbEHXchxRhy4ty/Y9SLOpaNffBnnKXHn+Af238tQao6flUuwAMMkdkjT5ehzZvcN
	 U6kXq3an8I6h4TdXlix/9JgwA3QgRRDLUPhs1WcNNL7lU+CpPlYZJgKX3nkZSNQHBF3ZE
	 tLbuCQ5hGYh63YknSvuvHM8MNdLDQClDxl7NoZOtLaop6CoMXEIlZ/BM8Wa6rdKtIDqbi
	 GkkgkutNtxkNRPvlA/BU+djaN7VZb0bP6djpiUNaf1J4sea/IWzSKb+VCRqT0nbSM+fMU
	 XKD5ENgvwKJtIS6c12X7IcneoskfD7Rm6rwvzus5Dq94DDZDLzYrMO6IJ7M9kCHrEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
	b=YLYlUQImQvZcY9/vR8CWSjmVSHfJ+dMEbcFJTL51YHDP2z92cuarstKrbChC7svPBw9W
	 pjBtwqWvN4su/E18aKiv9/xb5dRsHRLLywW0h+aatL9yHEYxYF0fM+SVNLnCawHlDJOpJ
	 t0Y2gmMCwE6mvMaoYvSDB1ffl+Oqp6diVIw+KZ6hqnfqzKtfBLfSeBE4eZ2pV0kfEDq/j
	 cLtvGwf8uIqDzHVdUBu/ddQVsM3LsIREjN3xdh31Z6PkzPLaedUxfYXP5VtyiT31qHRrs
	 jH0u1AmXFA6k9NlbKpPVPW/kwvDd0q4FFBbkFn3XH3mrFN1Dfd/LJkr8WaewSLT4S/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qk87XKfq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D20606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D20606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qk87XKfq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2457633f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798188460; x=1798793260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
        b=qk87XKfqTJUxuew+uKymUxB87OnZroROKwK+qdfkkEwi/SC/6quNg61R9+rtJZB+gK
         Qyc/e06I+S0KNBkclmqPWfH+4F5OhSfDqP2ll4PvPo1K9JNpoMQel8viDl+AX/ghrmUP
         9pBP8ZJLrZIJZHnukLqCsTm7CjGHuw5EWfQxP/8VxEu+1CIA8W82LgHLhVm30qCLHp2U
         6ZZQ0o6eZ6SSm+znWYlvj4Awthv96tYS7JakvZKw6KdbNzoluE2Z8GyCJXX48eDJvfvb
         H4BidIBW+2LYAltyOXSyPtJZn/6LbXeNYo7uSU1sX3Bj35VkdjZMVo+Mctz8B/90+/sA
         g8JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188460; x=1798793260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
        b=t0ghHugXkuOu/Vw1dp1zu6F3E74rtEK0qxV/LyRYGLR+SClyUsd+gjpYqGFw/8gkV0
         y+HM90o9a2TPKP6Zp1imYwbeTAEgYgYGsGyF646jF8jEemaBuzkfWYyapc8F5GMf5j5u
         1HR0hpjEixLY4Ixug7QhUMxNe1uIIIi+85xfG1/s+oJ3Mcf9KommA4aggEqr5X8VI/VJ
         ZNLl0nMn9JVd5O9KGtDg/ihcBt1dIJdwRAk+tdp0cvJGBnVsORh9DQeolgLKh88upcFN
         lPoC7RxRSwB4O3MhrZg76BsGNBT4HdyrvdqS+HYD7iS81jJ0jD6aQmklX8lM8DJ2OIQ2
         10tA==
X-Forwarded-Encrypted: i=1; AL+hErGhCRN+LSyOdL8lxhnseYneJS+i8cOiYiiFybpSZ9QAB9SBZ5dOdCAxuCfO9mEbUGWeAOULFrTcKT4Tnn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs6wo4fSpBhw9kOOumzicbMrZlQENRA4ZHkl5tsM83vRoovHbJ
	aGNVmDGhNRbcVIVk5Oz7lsSXDP31MDPHtiewEPUuzHPxvTpu2Q1kkZUMfaUeTqqHeF8SnF5gtku
	YwjC2zmU=
X-Gm-Gg: AZFdTZcdoEH8YYbJMHeRpnltw0/sXZywZq01XrBlo457pPB7rA+b+6EDuBgpzN9B8rM
	gRGJFII2usRCc1gLchlBTWr53LuucB2XFugSodudrEs9izHIuoBnGO68aOJ9T9+1pHvc33w662S
	J6vPwtjj3aPypsSdE++reVUM95g3E3OYcV/mWFoZFtVmQzeTg7cwtdH1nONaHxOTc1z153b2lV5
	pvUkccbmShR8S8oG7mA92hh2VM3cHdMFzsbDzfcpYo2zPETIcjW041cdUos8GlFqh4yDrVrS+An
	EX54P/QZvQ8D6WTFN8AuG5PORJ6HQ8ajbwc6XbD8lGHzUj6EwejmnOUMJ/KHI4e0ibl2NxRwkg/
	/E/Sh3mL4yFFVCOuqTigFtZR2S1OnZoWnLJGNrJfOjVMnDlDOzuuh+wjY13R3/dBQzPUZbULOMB
	093MTOYFnPsaDnoDSILL8BwaH8qLactWwOsdDTUuyx8xV6U9E6bKM2HmZ8g9fvjIlQlR6PJUuQL
	m4NyltbtfDN9qfTeiw+RjVZ4ylfkxoLZr0ZuvV/SHGcDqWxUuiEp3mefZ3oI/Z3Xub+9SLrg4sI
	ijagvefVev3iaOAPw6kjK2pv57LuGNGC/0e1vyqnpV/qhahYAwIBg5lQPuhlEGetX/dKTqQZMhQ
	tNKFHu8P7WlTomlMQ7AfTPJlMPHNf40DI
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr176660385e9.11.1798188459919;
        Fri, 25 Dec 2026 00:47:39 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm15596215a91.11.2026.12.25.00.47.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:47:38 -0800 (PST)
Message-ID: <33566cd5-fc5e-48e1-858c-0513b147e963@clyso.com>
Date: Fri, 25 Dec 2026 09:45:00 +0100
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
Subject: Re: [PATCH v4 2/3] libceph: add per-owner abort context and abortable
 helpers
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
 <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

I missed one problem here in v3.

 > @@ int ceph_monc_get_version_async(struct ceph_mon_client *monc, const char 
*what,
 > -	req = __ceph_monc_get_version(monc, what, cb, private_data);
 > +	req = __ceph_monc_get_version(monc, what, cb, private_data, NULL);

The async requests sent by send_map_check() and send_linger_map_check() have
no abort_ctx, so ceph_monc_abort_ctx() skips them. If the device was the last
user of the client, ceph_monc_stop() then finds them still registered.

To reproduce it, I mapped an image, deleted its pool, stopped the MON, wrote
to the device and did "full-force". The remove returns, but in 3 of 3 runs I
got:

   WARNING: net/ceph/mon_client.c:1409 at ceph_monc_stop+0x21e/0x280 [libceph]

which is the WARN_ON(!RB_EMPTY_ROOT(&monc->generic_request_tree)). The
requests and their messages are leaked, and rmmod libceph reports:

   BUG ceph_msg: Objects remaining on __kmem_cache_shutdown()

On the base, "force" in the same test waits until the MON is back, and there
is no leak.

Finishing the leftover requests in ceph_monc_stop(), in place of that
WARN_ON, fixed it for me (3 of 3 runs):

	while ((n = rb_first(&monc->generic_request_tree))) {
		struct ceph_mon_generic_request *req =
			rb_entry(n, struct ceph_mon_generic_request, node);

		WARN_ON(!req->complete_cb);
		finish_generic_request(req);
	}


Thanks,
Xiubo
