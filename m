Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569079;
	b=bsd9aL26FIKTh+b9+ka9hr0hk0Fjh5ZYrysxfbgMZwwRF6bbX/JECx1lkTOOVBvmnp6f
	 IN+q1ok2daWQdDREOntHyktg8hS17hJgJUKVHxT8MS+x19CeDPm0BvWZ9sWBsH2Y2F5Cy
	 bNgoNWGOYMNwGKYrtsFRJXq9Ay4pVc3NTHpisNM8C8KS6AK3gPK0V5JJOzx1RC9Cml30x
	 Opm3NSasTyN/9zOL4Zx+Y7pUmMSk34T5+63NgjdsuYD2u76dVfWZbnSFm9NcLEYT0Db0N
	 ZJgo3TGwVk6eTB8H0r90IaipvRi1EW+tRlV1E12AXIxtJkyw1v4r3DETpD9MMtHGqOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GKMNtH6v/uRzdRbuwlT4iY+4VzyGUItMgM8IoODHRKs=;
	b=3KZDPTA1ZlhI/T2oe4/L5RcK79VL+G+sttiSPj2LtmTHXs4ObTJuQLk4OTmAYSjYJPrL
	 GiFae+Z0gtVUCSVqkkpKCg6gc0zdfjOVhBwwQDX6DRmUvRszMMs6OZRZlRcEXSRwiGc9E
	 QKLxAoWlQUUMjUep+Z2Ch27VLrm/nPs8DOp3DkTW1r4873JQaBRlcPrqqCdqkKtAEO4IB
	 BTT0hodnCMWvKzlIiTBjwYJUMrCb3N2TdVSskM0keV8GXGPMDZegw78sglQXZJWB1Azt7
	 2GDbnm+B7fp+j9k63TTmI3pd4K6nN3ioFCDusESmcd6/7BXJYBNEPPTWCgtPl90qOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Z5I2SEWQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F32606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F32606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Z5I2SEWQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so14992715e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797569076; x=1798173876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKMNtH6v/uRzdRbuwlT4iY+4VzyGUItMgM8IoODHRKs=;
        b=Z5I2SEWQA7UowCx4W7YMKhqa7N/C2h/W1Dpp/eGEbozqjb29ZmNf5sg6JJJBXFm/pF
         v9bfw5yXPBUR3JFry8lCjB/W1sLslGg3wTJAHjXHNNMGGba0gqFMlAnPWKQAui8OIvhd
         u2995N2YvkrZs7NcKPHkBoF+wpEAmdVTyK52yxeK1UqGg/V0lcqrRs33sbM0eiS2wlzR
         /BevD2/YEqKJr1Owt4o+C7bDTxbTDoev864g5g89jnxiMJARc95n1JiMM2tUHu9FMc0W
         oWrDtR2USOXVfTXnGZAFmFAH1MAyN1mnv1hHqNL95Yy76BYw9Uu299dJmZPVBONIZOFQ
         wx1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569076; x=1798173876;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKMNtH6v/uRzdRbuwlT4iY+4VzyGUItMgM8IoODHRKs=;
        b=nG2uYYeZMT17FIC347renpvhE3FAooszoKNIS24KXlvUSRFxyFcUELDVlT0B1x+oyI
         j93mAAFbF7gaj6YdBLIg5xtBBJ1Ev4iRFsAJjZ8XWfzZLDA8bSZQVOwH12T7ucdk5Nqs
         bieyXgh9gKXNOguVUZybxgRFVE9HxeUJW5PKX/xYxkAeOlRvk7JKNi00t0crUhsWrH/e
         wNgqtXviFoVUr/1TD1GtpYdwaGFYWEj/6tQhBKhVS6NeE50kd/aDm0q6kElZ8qwdeQVv
         99KStuMoLiN2A790bIwh6AxuyYBqOl5v/Fwmj8VkmqIt6bmbbuJw4n2eqM3ZjzDnnoaj
         W9zg==
X-Forwarded-Encrypted: i=1; AL+hErF+h5jvmNPu39D+KnTIGl8/TK6gj+57ovry4tpWf2qGGRp7U53diUOLuwlne96AVESj0Txxyi4h4O9CUaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH12mIl5NaBKiGL+yGBFvG8nP15eBfLt2p9wm4WdXAeuFVxD9rn
	N7JwaM0B8LEpF8PR32hEaIPnB4Ypd0xTrSZL+NtUPjVhnWCeMDYOtACiYI8s7LrJ/dY=
X-Gm-Gg: AZFdTZecVfwhYv787SJ6JzW1KfWCCZZSP01H2qcLeVM6juTJWNsmQ+FUamW5k5Uic9J
	WScehUGMkkeOfnvje8kTuU4ezpyNU7tAKY/RjjDyc8jrRseUYZF8cldfe3GQK5OOQu7PQXMt6Km
	R44Z0fVFb+ZItK1CR0xApKwziurNM4Hb/MtGQSG0Q859q+mJ2NxpXSHSQqHtUxBhWPe9aVLIiYf
	b/BaT3cu3ySwjWVgx2sF4a6hNvPlRkQCaE6Db0Bv1wwFTgTSTwRXdNdO/LY3J9R7qlrsRCWLI/L
	0IhmgMJKzr0PDQeomJ6OuJltWaCAheFxhtd62Bd2FBf+go0VxXKGvKPV7C09X6rUPu/dXhDZZPq
	l+Lm0BC+Krg5wmkLNbGuhmluCiS4ZYftCty99GttBvmxKJfRAe/59aA27lhkOaNemkSTOF+PFzx
	i9GSwwMp9ASld2yIdsZjo9KjZxv2NIyzzXOQ4rxV/HKwHEqDqw2J1H1J4VFlTM9UjfqsCvzydCO
	jCjhMLQ7bVyWVOfbwLlemMpbY3qtL6OB8z3351RjPXCMNHP9NVkHdfE4BakadacJr0g01DYeUn7
	2B6cLxDbjqjXCvb4XqQqpwiok6qcQ+WT0HmZvSymx6882Hplgz4JgR8LXnnRfaY1LQRRt+XZzBS
	Dyc2lWvc3bAm2/OBahkyITUZr/Smk/QUVyAVVHbD8J9x5qpJ7lDjNYQgROzStLpcTHaUurju0Zs
	Bs9UVy1LaI
X-Received: by 2002:a05:600c:4687:b0:4bd:7f96:5eff with SMTP id 5b1f17b1804b1-4bd9e0a6428mr68544975e9.10.1797569076562;
        Thu, 17 Dec 2026 20:44:36 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cad1sm87675415ad.48.2026.12.17.20.44.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:44:34 -0800 (PST)
Message-ID: <aeda22c6-94f6-4cfe-b544-c0c60b43711a@clyso.com>
Date: Fri, 18 Dec 2026 05:44:27 +0100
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
Subject: Re: [PATCH v4 00/43] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

Thanks for the series.

On Thu, Dec 17, 2026 at 05:59:12PM +0100, Max Kellermann wrote:
 > Every patch builds with W=1 and lockdep, but the races have not been
 > exercised at runtime.

I ran the series on ceph-client testing 52117d176e39 with KASAN and
lockdep, against a vstart cluster with 3 active MDS ranks and 2
standbys, injecting delays, corrupt snap messages and failures with
test-only hooks.  It applies cleanly and builds with W=1 without
warnings.

All the v3 tests pass on v4 unchanged: regular snapshots, the SPLIT vs
I_NEW deadlock and its retry paths, late replies, and every corrupt snap
message case.  The new parts work as well: a cap IMPORT that arrives
after the teardown is now dropped (the KASAN use-after-free I hit on v3
is gone); an async create whose session is torn down fails with EIO and
adds no cap, where the base adds the cap to the dead session;
recover_session=clean and an MDS failover still work, and lockdep
reports nothing.

No problems found.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo
