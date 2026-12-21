Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837164;
	b=4/cflrrB5IYw/NYeH+bPYuwVXxt6tv42pA9ZQSG87zJheEUt0y0AzQUIEFlPF9Tb+8tj
	 yGgfsNcHNmP+wCTw5kFvs/T8V2OXlO7si2ZibLIJprqtu7xb11B8fC7szkXd7IPJ+nApA
	 g+/UOtRxod6iJ1mSpGJMtW8D946BsYR6ihsiDMWF6X7Q4v9Fv2A0tIDjpGfGYvyWtwQdi
	 v2sQhiWUNcW8IkgM6wALgfHTI2Yl6cZWrS2nYK8EiMmVIfz8GPP6K2N7ns/g+QPEmQfK8
	 6SRcvkjdK7l1XFb6YFBxA1L4iYaoC38tDR1U5GUA782RWcaYiJUSyGUtl+k8OFIfr9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AAnvxt8+Mh+cYf/z1vT33AQjQE/hmEKEzyKt4zY8AyQ=;
	b=wIuCGa4wO6ciy4Qnf/P+Q19QBXg8LcEpGQlgSRNQVRj2gGz2UJ6sHLea5O67yJLwMFCq
	 Trj/gDpDZHbUMxZQ4X3ABCB8/kjSyDenKVqZsXwUmhl87L2ynbwoPbFImflDDk+6ZmUNq
	 YF91o0s8DC2p0wpDcX0X9/Frl+M6zO48b/L5De7lf5E1eq6779jwEyxVd/9I2fkd8/4eH
	 a670ddZZIhe88Kaq0G/EmPPjsi0aH3UHQ1EXvRl8b6Ct+dlhshMMDskXQraRJSTedv8Cz
	 E2JmA2yc11fT1YUgNz2u2LA8gHP2vzmq9NyvLBOzT8B1Djx8W1AudIZwzYb41Mll8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XAR8mK4U;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C470E606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C470E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XAR8mK4U
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso38532925e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797837162; x=1798441962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAnvxt8+Mh+cYf/z1vT33AQjQE/hmEKEzyKt4zY8AyQ=;
        b=XAR8mK4UzLcEfAhwnyXcrp2ygh9hUqilj0t9BrMWiBG66StoDpNqoaL3dfhuUPFuba
         rCTGzUfXeiEkw939IRhxtX2EClEpBFUCdEDSnWPVI3TBMlGIr3CfkCtLKBzQ6XjTjmuh
         PsgKAVYapAcQtzOfHuqe6Ymso+fTRx2fNKQNkBAmgm3vVLXMyoxVacgYHWga0U18yzUJ
         1H7l/P+9zqkJNJuvDxDk8ZmNP0tGljBSdkvMG2rfS3SVm+OwTjz6OdwC1wxGVIoUaQ7U
         JhJ0TJN21yRwdcPkmF7nqfMOsm4nDoDYWJMbn14GZUaovR3oHzYILEzuLg9NghLMrM0V
         /01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837162; x=1798441962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAnvxt8+Mh+cYf/z1vT33AQjQE/hmEKEzyKt4zY8AyQ=;
        b=NvIqrgxNzmO80RJzRIGymXTD5hGh4dBE8pA/sdRQoZr9Nx14hD5qN9kgezsQHLFcrb
         VwdnK4fx3MteSFKAXYAM28eAh7G431kU+exau8gNWHZM3r7QbHmWTq3cS28qTMzLUcjP
         uOgIfxXac0NBxm7s6XbJRZTGyOnkIZ1ulNcgT9eVBFD+NsPGO5oWKct1U0r1/2nbXTaV
         o41xk9378WsPfb61GyNaDZ7ivmArJ6bl+1dNlqyr2pQqvl3ctWZMgnF/cET+6/glFE4W
         8/zlZzKAilTwn1YIGzH65Ph6oQ7IDd2bLtfqvEAZxjzYoi2Q4LQlzHTVKoHCGLolg7NL
         LtAg==
X-Forwarded-Encrypted: i=1; AL+hErGjFfGvS5Skr6aAlVmzb4tYswCK+1PDL/9quxtgXERjEwTT0SJ+0O+x+jmQP+3GuBko/TKkbuqn8FG/U8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBlTX/8flX4LrVQGMX6NF0dZnOAICPxjQ0XG8jS6+hc3QeZXB+
	OAZI0TdWFGxm00WNKjCeHzW/Ca+tuRRNScIkRIFOMZTkMJc+feb/PvTao5CMH4JKHBk=
X-Gm-Gg: AZFdTZfvuqQS5/T+Nf0rEUJ+y6otzpTOVpwmY+51AHiH4ZolX5ODcvtAXmXDaGThejx
	RadiXTUXs5XQIarNQDks7Q2DVqgCCo44sFLgwIiqQPBa9iNHLfS+q9uXNIfbFytNmGAP4J9pn/+
	O4LXq0Eu7A/JVR397j05G8RylBqsq+gVo6r8YsYKlEtKHNolEeHnt699cbkkiZdYs339LkoqVqw
	l3TmDFx/iB2EYDpZsrEt6auuzQKbUTjnHHiKbF/9leE8ajRoNIzZNk1jAAShy64sG/BNZzkzsqB
	X5QTyFIMNUlRGxSOrqfGQ2SQQDBu1PsLnuZOunlA1msv/VAGarkH/uy02II7igz4RX8/P5sSVix
	jP4MLGwQ5R42+vDmf9WeOb73gqGF4EzYMLjqbIgId1oUTU2Z0PdjYPp1qhOQRqYFErZGfU3U1e7
	xz6T3axS94kofJzKmz+wE6XMdwEI4wPF31p3FsanLfQ4ycTKITT8iZHpduswktpoFKh+tqo6cZK
	CYw77wHLS8HkB8zzSXb3LLKj76gv2Q5WVm0tyLm/2SA77zRlW2IrAXgLjGmJk5jWE4OYPeTzVpP
	KHkAlB7/776aDZBxjblm8z5MukOi2fYqlaO9m+KTA4qtlRE4AWs5PenoLR8nHFR97Paet0wA7ET
	Y2gZowufOJvL+oaqxP21xhyUcjLJNJUg/MtcMZuZw7a0RItdpPgCPEvUK76Eb9wsJQo8uoxqExk
	fE1M47njA=
X-Received: by 2002:a05:600c:314a:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdb258b276mr111293205e9.25.1797837161983;
        Sun, 20 Dec 2026 23:12:41 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm4855675a91.17.2026.12.20.23.12.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:12:40 -0800 (PST)
Message-ID: <82a23f95-ee97-42d6-9d2d-6fd6f24b1b87@clyso.com>
Date: Mon, 21 Dec 2026 08:12:36 +0100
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
Subject: Re: [PATCH v2] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01>
 <1797816723.6B288190.00F.4jt12T1CB8z76J1@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797816723.6B288190.00F.4jt12T1CB8z76J1@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

I tested v2 in a VM (KASAN + lockdep kernel, vstart cluster with 1 MON 
and 2 OSDs). The v2 patch no longer applies there: __submit_request() 
conflicts with the sparse_read_overflows() branch that is now in 
testing, so please rebase.

The abort part works. With all daemons SIGSTOPped and writes in flight,
"full-force" returned within 0.3s, while "force" on the base kernel 
hangs in blk_mq_freeze_queue_wait(). It also worked in these cases:
- a force remove already hung with I/O in flight, and a plain remove of 
an idle device holding the exclusive lock already hung, both rescued by 
a second "full-force" write;
- a krbd write waiting for the exclusive lock on a peer that does not 
answer(notify in flight);
- the "osd blocklist" mon command in flight, with the MON stopped;
- clone reads going to the parent;
- a second device on the same client with I/O in flight, which kept 
waiting and completed with the right data once the cluster came back.
No KASAN, lockdep or WARN report, and rmmod of rbd and libceph was clean
after every case. Two problems below.

 > @@ -3700,21 +3712,27 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 >  static void rbd_unlock(struct rbd_device *rbd_dev)
 >  {
 >  	struct ceph_osd_client *osdc = &rbd_dev->rbd_client->client->osdc;
 > +	bool aborting = test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags);
 >  	int ret;
[...]
 > +	if (!aborting) {
 > +		ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid,
[...]
 > @@ -4534,9 +4576,13 @@ static void __rbd_unregister_watch(struct 
rbd_device *rbd_dev)
[...]
 > +	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
 > +		ceph_osdc_cancel_watch(osdc, rbd_dev->watch_handle);

rbd_unlock() no longer releases the header lock, and 
__rbd_unregister_watch() only cancels the watch on the client side. So 
after "full-force" the exclusive lock stays on the image, held by the 
address of the shared ceph_client, and this also happens when the 
cluster is healthy. Once the watch times out, the next client to take 
the lock treats that address as a dead owner and blocklists it. Every 
other mapping on the same client dies with it, which goes against 
"without affecting other devices sharing the same rbd_client" in the 
changelog.

Test (healthy cluster; images A and B mapped through one client; both
written; then "<A> full-force"):
- "rbd lock ls A" still shows the lock of the client and "rbd status A"
   still shows its watcher; the watcher goes away after
   osd_client_watch_timeout;
- a librbd client then takes A's exclusive lock: the kernel client's
   address shows up in "osd blocklist ls", B logs "encountered watch error:
   -107", and a direct write to B fails with EIO;
- instead of librbd, mapping A again on the same host: krbd logs 
"breaking header lock owned by client4681" (its own client), blocklists 
itself, and the map fails with ESHUTDOWN; B fails the same way;
- the same sequences with "force" on the base kernel: no lock or watcher
   left, nothing blocklisted, B keeps working, and A maps again fine.

Is this intended when the cluster is reachable? If it is, the ABI text
needs to say that "full-force" leaves the image locked and that the next
lock owner will blocklist the whole client, including the other devices
mapped through it.

 > -	if (force) {
 > -		/*
 > -		 * Prevent new IO from being queued and wait for existing
 > -		 * IO to complete/fail.
 > -		 */
 > -		unsigned int memflags = blk_mq_freeze_queue(rbd_dev->disk->queue);
[...]
 > +	if (full_force)
 > +		rbd_dev_abort(rbd_dev);
 > +
 > +	if (force)
 >  		blk_mark_disk_dead(rbd_dev->disk);
 > -		blk_mq_unfreeze_queue(rbd_dev->disk->queue, memflags);
 > -	}

This changes plain "force" as well. full-force does not need it: I put 
the freeze/unfreeze back on top of your patch and reran every full-force 
case above (cluster down with I/O, rescue of a hung force remove and of 
a hung plain remove, a second device on the same client, a healthy 
cluster, clone reads, a blocklist command in flight). All of them still 
returned within 0.3s with no KASAN or lockdep report, because 
rbd_dev_abort() runs before the freeze, so the freeze does not wait. If 
dropping the freeze for "force" is wanted, please do it in a separate 
patch with its own reason.

Minor: the patch adds the libceph abort context API and the rbd user of 
it together, and it also changes the error path of ceph_osdc_unwatch() 
(from Alex's v1 comment), which is independent of full-force. Splitting 
it into a libceph patch, the ceph_osdc_unwatch() fix and the rbd patch 
would make it easier to review.

Thanks,
- Xiubo
