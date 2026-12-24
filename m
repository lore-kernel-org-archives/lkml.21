Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076171;
	b=4+i8H5+8JmKS9hGQrCjF3KR1Kb79NSxQTGVKsE1c0sQCQYZE4+F8fNcPsCcpxsR5VNEh
	 4U+QfPwn0jzixj064E3iONstIGP1iZoM94pmlzythA5cgiKKA6FBDncQdNx50en1jRKKb
	 ZOs/DIRsCO6OGtI367Bv44ITT5zMAqDY5JVMHwQ2bkrGGhl2st62LyiYmuJoZz47Wbndv
	 D+wC79vsmRqDf8xfaZF366uKSwk3XAyYh8WsIi/ijA1xAWsteYLqNGdvFD3oQPbAbutik
	 pQlFTsnk7E5NwsPpQEgqTNNgLx+GkVEzhQyaCgbWSrU2+4ihECvqs2vR/hLTn7oMqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qs2RJHkTVkokcjRO50OhFNAhaYcjvOWbKhrZQaP9R/Q=;
	b=KZ1qWH3yuiT4tcKIUqlGkPJxeeMjC/4kAxPVWaWxSaodacH3s2+05f4o6HYB8RPJLbG3
	 y1RyVIlmTUIRAO/L4uN+0vo3tnzTl0sNiR3HyUFpPnfLr1bPpoOlTGuy15WqHFECC1C6z
	 MED/ofCzIo8nnD0SMURbvzuSkM2rWWcqNcS9PtnQb7S7jB/TcK7qSVWR+QTFw3nprWcXr
	 HbY3YhaexsLZUA1CXp7VaGtg/oOzibNp3ka+pDQF9XVWXO43AosEhZBUjmkbzh08JurzZ
	 Y29LPEZv4VTdwqCCAP40vA04dbj/OxjjUXQjoA5AwAeQkkYa1jGHC5EcMKinpQTw3RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="JAE7p/Rq";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E0D606A685
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E0D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JAE7p/Rq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so23112185e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798076169; x=1798680969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qs2RJHkTVkokcjRO50OhFNAhaYcjvOWbKhrZQaP9R/Q=;
        b=JAE7p/RqHnE4LBigJcpBbQIEsPuAGQ3Ciwqm8DU/gN3vAABRjTA14RdHCi0HqIoHrQ
         4cz8WGqWo6M8hn0asJ7lc0glJnVM+pco3oFKVyiTR5nTRVS76F9tWCBKpwEtrormSn4q
         ibdqfw3FfoPmQyqtx+ZyUxERtpbDeVOtH7X5hSNz/hwoLX5dI4/59e1oDK1iL5arcLo7
         jFk/1ehpXLv3PSlwVBO1dauE/qIfgbRPdZBDkcBI6xsMqvMffh+WNcuwChWdS4e2lCQ8
         Z0+KRy7MCtMDHCVht2kzCyfj5FQFkJIaQkufAS8lUhk/pk/XvIJ2mB6MuksFrzQ/7UmL
         AQLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076169; x=1798680969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qs2RJHkTVkokcjRO50OhFNAhaYcjvOWbKhrZQaP9R/Q=;
        b=mu7Z8VO2meIFoYdg7LV9mTvYo3URT9pGbq4gz0cXXGLKqj/kaL9RSFjbr3qst8e6am
         rAnIHirzaiUC+paOb0VySmA++GrY/LHy4TpLz6qPAzRNzzI/XlCp5Qh5qAg2RXsFFWc7
         6pcUZlYYDsKoa3RiSLfaNGo1ckNDggu9Z7STgpCXlqce0bzAvJZ0TWETlpevln8Tw6/i
         Y8ogIae80wLOS0gqBxCVxvvB6fj2KSgYHLIcKTQDHByxc4mCkytdLhGoRuENE8ZKT+Mh
         Axo6WQ3xqW/zLC4k9WWlY/62SJ2tifEWXA8/1mz9M0p4pgNa0XGNoW/EHoC7PNnjz+Ph
         4/nA==
X-Forwarded-Encrypted: i=1; AL+hErGdCQVeguaHM9inCUWrbt4cj9dKaFOB/xuSslHU/GuQKXvez9FjBCBYum3T1eQkl2OX/RdU+g0Li0D1578=@vger.kernel.org
X-Gm-Message-State: AB4q+uGreXXA3APMIF+YMnGT/qQxGc2tvgbvDbCQyx++uZXfjzBrMFZ9
	31w3mxBUCy+ge8NTbhmklmOEsBoAcD1ycZWv7rCdrLtwXpo2G486jwltc2kGlvcAzbQ=
X-Gm-Gg: AZFdTZexwiZsZvxmPIIn4Rr4uM74K3XAzJl82z9v29dwEzBJ51og1ePBK3VWxUk2s8y
	IrS3Ika4QKKLlv5205bZgXJd9UfBz58vok7vWJLABdrArg6QVmfvFYRG9MRRdeo/8/axBDCnI2G
	LeRgfuOts9k9E8vk4C3DbPCTiURUQJepQrnCZbutBKfNVvkEwtV6wY0jjK7PODLwxmg3Q5IAOg0
	CMlSJvC+8cDgvDleBW5oRK5/Eak8F0niET6b9nxHEbPyxuiYsq9GFbOm+uN9y6p4UkGpyqIgP6U
	6+d1kjDvx5BylVjA2ACl7w98oLJZNNTr0PLvhiKnPUNii3SvIESVHQcIkANYNv9vum7nJL7yLgd
	DVorYJoWePX8nTQLL0G7EXBx+bACANuGZHWE124Onopnwyf/hm+9JrP59du6fWdX22q1Busd8FO
	lwPHKpZidr0MC5gMMTQewTf5sag4KY5Nc7DB22GXHG2P+sMQl1oULZ+HDybthY+nxChJCF9EMwk
	f9tYCODummWeDbMRw+nl8G2yGUEZGOgDjU+84ntaW2+tsz9d5dseUX7u9fYNuejEIYXmIwlkCjJ
	PZr9MGTXfFqp9GVp98/+ULyUbShZSfsakaFVsAVXSP84c3r/AueWy3Eeme+vSIUm/b7bak7DcCr
	vcL2okMP+0UhnO1JZIcR5frxtsj7uVVNIZsi9CiNrFkRkfJhrrOUHDGZIhFTmJTVTsMc7bNVCbu
	NVbmEj0CmHm6XViHAV9KLcDAoLgptA
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdcf8be555mr122003945e9.27.1798076168840;
        Wed, 23 Dec 2026 17:36:08 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm25655019a91.16.2026.12.23.17.36.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 17:36:07 -0800 (PST)
Message-ID: <553611cd-21a4-4d6c-a2cc-1b0d4a870543@clyso.com>
Date: Thu, 24 Dec 2026 02:36:02 +0100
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
Subject: Re: [PATCH] libceph: don't send a paused request when a backoff is
 lifted
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alex，

On 12/21/26 4:58 PM, Alex Ainscow via B4 Relay wrote:
> From: Alex Ainscow <aainscow@uk.ibm.com>
> 
> handle_backoff_unblock() sends every request in the range of the
> backoff that was lifted, including paused ones: requests held because
> the osdmap has PAUSEWR or PAUSERD, because the cluster or their pool is
> full, or because the client's osdmap is older than the epoch barrier.
> send_request() then clears the pause and the request goes out.  OSDs
> don't check the pause flags, so a write held by "ceph osd set pause" is
> applied while the pause is still on, as soon as an OSD lifts a backoff
> on its PG (for example once the PG is active again after falling below
> min_size).
> 
> Skip paused requests there, as kick_requests() and kick_osd_requests()
> already do: they are sent when the osdmap that unpauses them arrives.
> 
> Written with the help of Claude Code, an AI coding assistant.
> 
> Reported-by: Alex Markuze <amarkuze@redhat.com>
> Link: https://lore.kernel.org/r/20261218161255.4032691-1-amarkuze@redhat.com
> Fixes: a02a946dfe96 ("libceph: respect RADOS_BACKOFF backoffs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
> ---
> Alex Markuze found this in review of the EC direct reads and pool
> migration series: handle_backoff_unblock() sends the requests in the
> lifted backoff's range even when they are paused.
> 
> Tested on the ceph-client testing branch (52117d176e39) in a QEMU guest
> against a Ceph main cluster: an RBD image whose data pool has one PG,
> two of the PG's three OSDs stopped so that the PG is peered but not
> active and a read of it is backed off, then "ceph osd set pause" and a
> write to the PG, held by the pause, then the OSDs started again.
> Without the patch the write completes while the client's osdmap still
> has the pause flags, as soon as the OSD lifts the backoff, and the
> object holds the new data.  With it the write completes only after
> "ceph osd unset pause".
> ---
>   net/ceph/osd_client.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 683695e38ffb..3de4da9f2aef 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -4672,10 +4672,12 @@ static void handle_backoff_unblock(struct ceph_osd *osd,
>   			 * Match against @m, not @backoff -- the PG may
>   			 * have split on the OSD.
>   			 */
> -			if (target_contained_by(&req->r_t, m->begin, m->end)) {
> +			if (target_contained_by(&req->r_t, m->begin, m->end) &&

Thanks, the fix works for reads and writes. There is one side effect:
it also skips linger requests, so an existing bug with watches on a full
pool, which your patch does not introduce, now shows up after a backoff
too.

I tested on testing (52117d176e39) with a krbd image and a real PG
backoff (osd_backoff_on_peering, the replica stopped under nodown,
"ceph pg repeer").

Reads and writes: with "ceph osd pause" set before the write, with it
set after the write was already held by the backoff, and with the pool
over its quota, the parent sends the paused write at the unblock and it
completes. With the patch it stays queued and completes after the
unpause, or once the quota is removed.

Watch: with the pool over its quota, the new interval makes
send_linger() queue a watch RECONNECT, which is paused because the
watch is a write. The parent sends it at the unblock:

   unblock osd0 id 2 tid 170 linger paused 1 contained 1
   send_request tid 170 osd0 linger paused 1

With the patch it is skipped, but send_linger_ping() only looks at
PAUSERD, so the next ping still goes out. The OSD answers -ETIMEDOUT
because the watch has not reconnected:

   unblock osd1 id 2 tid 138 linger paused 1 contained 1
   send_request tid 140 osd1 ping paused 1
   rbd: rbd0: encountered watch error: -110

rbd then registers a new watch only after the pool is no longer full.

The bug itself is not from this patch. Without a backoff, a new interval
while the pool is full gives the same -110 on the parent, because the
RECONNECT is held there too. What changes is the case with a backoff:

                                    parent         with this patch
   full pool, no backoff            -110 (1 run)   -110 (1 run)
   full pool, backoff + unblock     ok (3 runs)    -110 (3 runs)

The parent only gets away with it in the second case because the unblock
path ignores the pause and happens to send the RECONNECT as well.

The cause is that the RECONNECT is held on a full pool, in both
__submit_request() and target_should_be_paused(), while the pings are
not. The OSD does accept a RECONNECT on a full pool: in the three parent
runs with a backoff it went out while the pool was full and the watch
stayed fine.

Could you fix that here as well, so that a watch survives a new interval
on a full pool both with and without a backoff? As this is marked for
stable, I'd rather not have the backoff case regress in between.

Note that only exempting linger requests at the unblock is not enough:

			if (target_contained_by(&req->r_t, m->begin, m->end) &&
			    (!req->r_t.paused || req->r_linger)) {

I tried this. The error is gone in three runs with a backoff, but
without one I still get the -110.

Thanks,
Xiubo


> +			    !req->r_t.paused) {
>   				/*
>   				 * If no other installed backoff applies,
> -				 * resend.
> +				 * resend.  A paused request is sent when the
> +				 * osdmap that unpauses it arrives.
>   				 */
>   				send_request(req);
>   			}
> 
> ---
> base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
> change-id: 20261219-libceph-backoff-unblock-pause-f495336b4e39
> 
> Best regards,
> --
> Alex Ainscow <aainscow@uk.ibm.com>
> 
> 

