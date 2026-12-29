Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505304;
	b=mq+MpmSi4uOtXd+OhWlRP+SqXebeS2829bbQB70BVUj5c1rSxB0L+ThdjOTA787c4IkK
	 Jk//Ov8Qoo/kn0e154LEyBJAJefUCDBpb+t7MaKCp0htwK0glgqPiWvwGPvKO/L8D0KAx
	 mfibbVya+H4A9FSqul9lt0HYe3h7YmbL0oDQhX3m2YZ0Bln6q1GGwUDpddfvVVhhSjaxS
	 WKa2+bVKZdPVwnRzmsII7O1M6tnAb8RsLXtmSD0Ddb6EiIIwIsNlpHOc0vS2Ny28A2qlt
	 MIEvFEsAypz1TSTz3V6YDn945LLJ2yeuBz5JwKu4inI5VcpD0OPJ/vHJwv3q7XVyJ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wqFi0ZtSIeZ6fQFaFPvD5YUDON9oSEgsf6DZ63OwZbI=;
	b=mzUPYIGS2xiMURbffFIGdRQWz/uCkfOwmUjxe2A15Z3kYjg+vEbWzPBwSBRg1ehzry6U
	 9zL/nBJD2x1EvYP9RL3I6P6otPfeWlRQm9wsdJfGgTgdk51NUIksusClwvVYcV7mLwt47
	 5ysBE5WYz+4cEbUbMAi5sbRWyumRGIfWwMoUd12Ftf3db34LBSvk07mvXx29cVvqGQxhu
	 nNfqh3cyiZZTJ+yS6TIfKNEGPaShk8Kz9qa9aMn1GP/dlUXCyCShui8AGgKu8VNvC5Erg
	 VSsOflI4hDU8+rRjSIgOjknzudb5iMUbCAo5SUlohnJCPyoCnBVJIySPUzt29pduvEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=gmdAB7+W;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88920606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88920606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=gmdAB7+W
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso38094935e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798505302; x=1799110102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqFi0ZtSIeZ6fQFaFPvD5YUDON9oSEgsf6DZ63OwZbI=;
        b=gmdAB7+W7wCk884FV75+NxfUwOqvUlYgm19UaxcNnxvafWzhopg7FouxNg0IRxtRKO
         qBeP4+1U3qSj4NJTomV7VXIiRz3WIIyBTBTHajUFIuH3ljKDhieZ1HDFrrG6caQHql89
         hM3U9UNdiQi9bBHf/pZc+M2OpgZ2HFeLcwktlQT1YTqRLxZSWS4KFYs7J1n1TtCou2tR
         niL+xEy3MFjTSrO+SbGJpsKMU7XIxE+6e4P+tSgoPnfxRUqZDbMeJRQHWp7kajBmJ2lx
         9gy244nGNuDn6sWXgf9/iyZOz0rK/Vl13qewYWBqQ7NFFUBv0Lqo8ri9ZtuBODJJyq8P
         8OCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505302; x=1799110102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqFi0ZtSIeZ6fQFaFPvD5YUDON9oSEgsf6DZ63OwZbI=;
        b=RERmT0VEwl2dx8yiaw89SrWJM4rp70rKT8vNrABf68Sye7wVodj4laBoXg2lmlzLwa
         1eGyZNHYm9CWCyXs1JwkTQywEfootB+GdXU+KRBQFUPfN8lY6uDezZjRYUVyN908qvug
         qFChGKKrxVWTcfADD0zYJ+Ayp5Qrj0NRJLfWipkSto1yuoXm6JtQgCDS6iW3HpnDxoKP
         uCJRpDtLYvwJnuVlpuBAlbedTUuxeKjEBnwlxu1/6wRC4vJtJ4OgU0buNzDMp/hpGnQi
         Vj/wWOgCSCxnbLC6WJSEPLCz/NWacBf5rxBBLr16rlpGmdsZRypwwzUfXrAzFvvqnJUK
         2vXA==
X-Forwarded-Encrypted: i=1; AL+hErH/4NTDBDwtjxHY3pTBiYdehe92WhcPOD3V0H1EDvjQX/FmhN+Kn4DbA3nY7mqhF3I2ycP8gns++3kLFOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeQNeLtGVYmmzP/EULmjDCUlYAAaKX7nRgasINSP5zuhEF0zmU
	GBoMqGO/EB4Q3/rEe0bybLfBqPOstR1uw3iFeUowH4+6bzdHiy3d0VJqI3H0KekJIVY=
X-Gm-Gg: AZFdTZfOJB3r4H9KO3gz+kY5yw8M3tgf1Jn6/eniRpnw3EzqKUEJwA8RR5KSWScQ7za
	qL14iEpgkYItYRbpTq9oQhx8SWV1ES9Pe/WHo7o39ScVFuUBiOQsWoEdnKp2K/1N5iJEpNzyN9+
	9rWqRNFmx7Mmx36iUhl3r6Gh2mXD4v70wa18bjo6JK/fqKqrQLpYyML/uIXtZIQGjiJks3LfngT
	UY26P0r6RRT97LjQvUdoz3Ex2DoVsoJ3aBIo8oQ26iwHpSGaE8vLJIYltycXVhqucmsvJJr67Z5
	640c4cFyrRjOS4v/OlhkMyImpkzt60NdQbzYIqJ0e2T+2JPY/rfcFjWme8gJEmzOVPemM0Gge7c
	LEl2aujFSKTeOZXAzjssC8x4bCEyQcD1WDWMsT78gzA7FTQDQps8jdaUR6prt88snOYO4Gg1kwa
	9bT4AXUbdXG/iy7l0IsSdCzmXUHuVUYwp/ct5MXF9uzwTKsF9H867YmdEHQE0MUt6uN1IAJfi3h
	7Dq7aOcRkoJyQmBleHVI8H2i5qWov4HtPkvcUaqr0TTPXi3pTaIYeham31PPWvlsbSTLdDfPW5s
	5PwXt4xgkkk1HsPWM9rRCnqCmQ2zXdJ1STe8Z+pvme0OwTi6bojklyd8fTrURRgvTZeXr3+/F2E
	AA9KDwV3NcHTW1XKevB/Idx8sHys0dGZppzZK2/UqgBiRKIb7R1xFr5gq5bNtz8Rj5WinwAxXSW
	IHaSKauvAhxBGM8wSD4y7CwXWxTA==
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr261638685e9.1.1798505301347;
        Mon, 28 Dec 2026 16:48:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm45086106a91.17.2026.12.28.16.48.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 16:48:19 -0800 (PST)
Message-ID: <09f8a898-3ef5-4040-8d04-8d125840bc09@clyso.com>
Date: Tue, 29 Dec 2026 01:48:12 +0100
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
Subject: Re: [PATCH] ceph: fix NULL pointer dereference in param_set_metrics()
To: Yingjie Wang <flashhhhha@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261225142258.3718783-1-flashhhhha@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261225142258.3718783-1-flashhhhha@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Yingjie,

Thanks for the patch.

On Fri, Dec 25, 2026 at 10:22:58PM +0800, Yingjie Wang wrote:
 > Add the client to the list only after ceph_mdsc_init() has succeeded.
 > Taking ceph_fsc_lock there also makes sure that param_set_metrics()
 > sees the initialized delayed work.  No wakeup is lost, because sending
 > metrics needs an MDS session, and opening one schedules the work.

LGTM.

I tested it with the ceph code of the current testing branch
(215765260c84) on a KASAN + lockdep kernel, against a real cluster with
2 active MDSes, so this also covers sending the metrics:

  - 8 threads mounting and unmounting while 4 threads write the parameter:
    the same oops after about 1 second without the patch, no report in two
    60-second runs with it;
  - 0 written before ceph_mdsc_init(), and between ceph_mdsc_init() and the
    list_add_tail(), with a delay added there: the mount succeeds and the
    metrics are sent, also when sending was disabled before;
  - three mounted clients stop and resume sending when the parameter is
    toggled;
  - ceph_mdsc_init() made to fail, failing mounts, and sget_fc() returning
    an existing superblock: the list is right afterwards;
  - fsstress with MDS failovers, evictions and session resets, and the
    mount related xfstests, all while toggling the parameter: no
    regression found.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
