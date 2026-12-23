Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029116;
	b=USZTP5t8orcOZ9jZ60vMVo4m3WNb1Xi0S9gNaUPAS6icSNzjnyLli/DvqEyVNvJ8+WBO
	 lEjthGbuClDOnmmMMcE2YvO6u3tNUhKgVl1dkUXeK5XODGtTSukG1rRk3QG4ONfj2ndww
	 wHpNHPi4JGn22QZRZ0OBUzBXmUSbPDK0xd2wQ/8n4GLru39+0Xe/uIcQoxe+UOcHnDwcm
	 gIUmoQW5aWf3sLJ4SjYb6NsxIuo+dKHQqdTlmBXLQ8fR9Ui9DJahDvIOKg/JUfeyecyoQ
	 G5m1osLwY7MQ1syrYLjvh3g69X34ixDdfbLPLb5n4L/c63WNO6mIdzVoaBYPn5kmGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
	b=lpBQbJj5/+Ee90Bm/nA+HhEF7P6b5QYVk2GIlPXORDfpbRrR/sr2pIItHxr6VwOy3M8U
	 0iIDSS97rjGsUG10WI/ajciBZG5hHXGviputZFNO21fHA0aXmdFG9AqGTMDImsCV0na+U
	 JKbPF++jyX7XCatgy3l6pYLUe/c36UAECk2RQR3fZ+vuaHVhmzZhGeaR5S7ZYAu8hz78x
	 +wM9RmP42Y9Cr4g6i2t/wCTFDoP4B4dp56eCS06WacI6hZ+MaQxI95rnW1trdUHcZDlp0
	 nJNhtfaVGkIXJg9uBa/gyggBlOKI2knC+Q004xLBXKRr0WcyTsSNMOFe0UA2oR28Gzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AJdt1onn;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362E7606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AJdt1onn
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566eb60272so297476566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798029114; x=1798633914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
        b=AJdt1onnMB5EvWoqbY6Wm9GNjPFuO6xpkr8+IuJGcLva8QzgNr1BkPIPDLWdrzcNGE
         RVR2b8rHIFkEv1R5l4OH1LyMw1n0S5E0lqPttZnREtHs2CtXIj43ckTagih5iMn9IDwA
         2jD8hHf51VCVNR1qwfHte2f2B/E4wVj1A/z5yQNSOZ2MJBmI2aenT4QGlT6D2gpHqfwe
         Rdj+mVlN9DRpUbgetkgXJ7rgoO3csGIcbIqhs2qgzuNwFvqL9ChzCetFT79RUeQ20Ict
         DcqFEfIqtF8gmzAow5gkvXNfaoj0dha/a+2s9zviby11Gy5G6ugQQAyEV5AWYP1/nsc4
         G9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029114; x=1798633914;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
        b=wSMWXyB4zztMJxlkl0cRt9/7hjaQq3BRM6a8AW+zT20MXf+xyCOdcaBnXoa6T0M9BL
         l1ckuOS8VCqL0CTwDLAvpJFpX/B0/uOvaQomwjI5FSN0/MdRwF1lDIwAkkiJV/M4GJv9
         QKSJsFxrMTGk7e2JSJA6jC2X4y9nABeD+i0HJinzSlQVso4jDEDfr2eTgxp6ZEVJXYGc
         jk8fXO0U7YNlldICtE1keiw8nI8JWFVplO0M0TdjG+B4EvKMfv9u5XagLCQ8PvHSs5U6
         lo+47qQRgyu9kgseKHo9tyXRQXPlFMOsC+GVsM93bn4oGMMIXMSYESooQ4tO+Vuh8RWa
         3QoQ==
X-Forwarded-Encrypted: i=1; AL+hErGWokV2cG1PtARFQmD61R5K7mNarep97mW0LaRH+Dg8Us1H4lvgKoPrw++UCBElpn2bkuhOt0hY4Usi+Bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPgU9ej+eykmszP/o7PdD5+gaSwmxcRxGzFOKetffYiRW2UGT+
	pmSsCwswIilfXqhqi4Gr72yr+0rqISMedpGjeTfOZPMgSRXgTxxMsl59COAA+i/cLMY=
X-Gm-Gg: AZFdTZfzipboQPbMtIYlKoRhiDtLl5xP/Af7J0F6qvGfRl1LNrgGVheIsqX0HsR9sOy
	z8k1U7daeXqaeDnaiYlRb+HWUfIVub4B0SE5dV2Mn0HGatsDhYg89nnHLOxqIL6ctuVCUmNq9Ry
	VgAumFzKM1fiFD48U6fbIxpZ8XRKegSom1oIgoWzURmIGt84IyXgv/YaoBBD/YhpeH45KuzmsQ6
	dBTzXWrAeY3ZSGZ7xvh8k+yNIu5/9/CrkfQCM41iidTaRjR8TEwKWBIaF1GTegxrirM6RFPp48d
	oQ/RWGFHPmFPEmjy8Uhn8VJRL30gav4/Q6iPzjc/GL0tL5H7J7Ij65/VGvI2P6qqtlB8unbygDv
	iLSbowlKLO8VjVpBtP6463MOPDdHlA1EiXZMXYgl7G1yTJQcMKyKnmlA+MMEP0c1fynT2EatTZg
	LZEu7bL2NAeAefHrLtOtXG/ZnWa4N9myF1UVHdwDjsqFXUD5Sce4YCxIgAirtWjracLaUPLw6Lp
	ktrsvy3fNJ8pWiY9xlBovRAoI2iI0dNs0n9WAZkVNSmkqAaNgSzVsaX2+JdgVIuUQZrdLND62HB
	5UGXxkE0Z1COYOhe8IL7LMFL5ILC69Hn9WKS3eytDekAu/ZxsVSnW1VIsfejCnaOUTjvEs+/RBd
	6BSAQCGZM5zVtr0hm0iA6nIwFM4DsYQsm0ixofPOUdBkxAMUzLl3XmjMMk2vtIYHKa7rGlJsBJR
	Jp6YfZq2A=
X-Received: by 2002:a17:906:d54c:b0:c59:9709:f352 with SMTP id a640c23a62f3a-c59ea82d96fmr470881966b.46.1798029114600;
        Wed, 23 Dec 2026 04:31:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm10925696b3a.27.2026.12.23.04.31.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:31:53 -0800 (PST)
Message-ID: <b9622b7d-aaeb-4fa3-877a-93822934124f@clyso.com>
Date: Wed, 23 Dec 2026 13:31:49 +0100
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
Subject: Re: [PATCH v3 3/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v3. It applies cleanly to current testing (52117d176e39). I
tested it there with a KASAN + lockdep kernel and a vstart cluster with
1 MON and 2 OSDs, against the unpatched base.

Patch 1: with an injected failure of either allocation in
ceph_osdc_unwatch(), and a second device keeping the client alive, a 
resize of the unmapped image gives a KASAN use-after-free in 
rbd_watch_cb() on the base. With your patch the linger is gone after the 
unmap and there is no report.

Patches 2 and 3: "full-force" returned within 0.6s in all of these 
cases, with no KASAN report and a clean rmmod of rbd and libceph afterwards:
- all daemons stopped, with writes, clone reads or reads of a read-only
   mapping in flight, or with a mounted ext4 being written;
- a "force" remove, a plain remove and a header refresh that were 
already hung, all released by a second "full-force" write;
- a lock request notify, or the "osd blocklist" command, in flight;
- writes held back by the pauserd/pausewr flags.
It also waited correctly for a watch callback that was still running, 
and for lock work that had already passed the RBD_DEV_FLAG_ABORTING 
check (both with injected delays). A second device on the same client 
kept its data in a loop of 30 map / write / resize / "full-force" 
rounds. Plain "force" behaves as on the base again.

The remaining points are about the documentation and the changelog.

 > +		Because "full-force" skips network unlock and unwatch so any
 > +		aborted in-flight writes remain fenced, any held exclusive
 > +		lock and watch stay on the OSD until the watch times out,
 > +		after which the next lock owner will blocklist the client
 > +		address -- terminating any other mappings sharing the same
 > +		ceph_client unless mapped with "noshare".

1) The next lock owner can be the same host. On a healthy cluster, with 
A and B mapped through one client, I did "<A> full-force" and then 
mapped A again. krbd broke the lock of its own client and blocklisted 
itself: the map of A failed with ESHUTDOWN and writes to B failed with EIO:

   rbd: rbd0: breaking header lock owned by client4160
   rbd: rbd1: encountered watch error: -107

With "force" on the base the same sequence works, and with your patch it
works if A was mapped with "noshare" the first time. Please say in the 
ABI text that this also happens on a healthy cluster, and that mapping 
the image again on the same host fails and takes the other mappings down 
with it.

2) The lock does not stay only until the watch times out. After the 
timeout "rbd status" shows no watcher, but the lock stays until the next 
owner breaks it.

3) "aborted in-flight writes remain fenced" is too strong. I stopped the
OSDs, started a 4M write, did "full-force" (the write failed with EIO) 
and resumed the OSDs. With another device keeping the client alive, the 
data was in the image afterwards in 3 of 3 runs without exclusive-lock 
and in 3 of 3 runs with it. Nothing blocks these writes until a new lock 
owner blocklists the client, and without exclusive-lock nobody does 
that. I would say that writes which failed with EIO may still reach the 
image.

 > -	spin_lock(&rbd_dev_list_lock);
 > -	list_del_init(&rbd_dev->node);
 > -	spin_unlock(&rbd_dev_list_lock);
 >  	device_del(&rbd_dev->dev);

4) With the list_del_init() moved to the end, a second plain remove that
comes in while the first one is tearing down the image now gets 
-EINPROGRESS instead of -ENOENT. That looks fine to me, but it also 
changes removes that do not use "full-force", so please mention it in 
the changelog.

 > -	ceph_osdc_flush_notifies(&rbd_dev->rbd_client->client->osdc);
 > +	ceph_osdc_wait_notifies_ctx(rbd_dev->abort_ctx);

5) This was the last caller of ceph_osdc_flush_notifies(), so it can be
removed.

Thanks,
Xiubo
