Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935950;
	b=AedmKcBsKscgJF0BzO5lYByR7f2bunAfnbY3md6x9EdV6xqrtiMmzyWnrltQ891msT/h
	 5QH0FXHGBMJAE0f2PFl9mcAki5VV5gMTH66QOXJRALPuXCMwCJZcjTFhzZI34lYQUpZqT
	 Je0yHxv2izBwuknf9h/cjJpJRW2yWkTxvTWP+FF/Ce5a1Ygl7150VIqdFt8Xy7exl+Erc
	 SBuyxSpI26LQbV5NF8fM1pr6JRlvy8Dj/sTeiAqp7kXLrZELvSGwTRCmpKptGiSaPhP2H
	 IDRg37Eemb74HW/pro3d96kjJgVkab5BzrKjqpnwg0zoKXlqamkEpNbbJmi92+UYxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
	b=G6UdFFt5d9NKUPSlvVmhSijNA+duOqcvLVaj77Duxz0txIRo/VQyHC/Es8FNkIBy8MNl
	 MEh1CyonfPkPa/U5Bx2RSeKSCT43NWixeOqjIs8x6hu+WlFG9X7O4I0+3Yqd1KWnnh8hy
	 aEqK7JW86fC+dTfJuxOJB8w2LnwQk9moXlx7oQz89EB6bvroFgAc3qfcQdGtV6q2N9r1P
	 1cK5dKqYvznfx5+njov2YTlxmw1hBSUiqFKCmL20nALOXI+mgkqicwg2zNWW6POIt1XLt
	 +b3lp0qU+RLoanw0NfQUHK57dcQt64HPr3psqxKs6VdxRAunhDkU+6wWpa8qTVXalLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mmZU5xJC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1A6606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mmZU5xJC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso5926705e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797935949; x=1798540749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
        b=mmZU5xJCMbTjQgLIpe2AbZEXOgnzR5MSLG8t5Yf119/9al3AXyoW7nHRrBA/Irqa4c
         Ilc4bVkAV9Mm6COstqO5h26kuIqZZuG1DxVMjhsQhT0AbUY0oN2TE2zu73NREU6pwnQ1
         5MtWhUoFMsIfLU+WgJ+4BttDbAbzF44GqAOYoxNVNs2UpzRPO3jZTlBdr+EraMWvJmBw
         68MUVNVgusceiBjpglJEsRUymctPShIEajIdwytek+vK5BO6HJq8E/WbGxTsmJlheAZK
         F4bz9xKJ4s/aCoQr+thCc+l1ht7GDrUhnXa/w02kLq2ELx7LbyMnn5eSxNlEi8qpJ03A
         8bXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935949; x=1798540749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
        b=sHg1ruj3rVZc1awSb9H1j4AY5gwY2t7WnHtEizxe5TrKoyy7pwAe41YA1/DPgo+5RN
         iG2H4tERwGhLmXwvc4AniCqa7xl9IgjNSAHYRqLGHX4AAv1fT0dgH9uGtQ++7QKxSwYE
         NNW4IyYKAXd/4iF1Vcp/c4DXN5TA+j/IXMNpauVHLgtNQC5t+jbvUBCKhD7b2g+00Nr5
         tQ+Cv+LPhMqoV21/ofMJadYV2veR5Pa5DomiKNfhvnbTqmXfEq757bUJOWb/EeRouhpQ
         6cEYGezd4cHjpHFLinyaySWiW2Y2d3y24IGj2GE31Rr79vfnnhMvI74w43i1EaZHrgbv
         zgog==
X-Forwarded-Encrypted: i=1; AL+hErHDSuMSKjp1vxPjpJSYmn0qzSTtxK3gx8J8Z5MGTfpHt52bNrZifk90dktPlcHNje44ASi0F6P6yPibQ0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVJU+sLiB8Gfu+DmpXmRVbLgHTWhU8ylIF7gbsgDcU6bcX5T3E
	0/EJ9vIa0MWauIuo4SJn+zyYyMdsUlqrlGjlBgZKk4kAHUn1/Krzk5th/f10Qc634p0=
X-Gm-Gg: AZFdTZfkPa16qvzPV9CXRv84chaTPXEgrmvdS0bqpC2GKJT/ttcfKdltY9k9Qx/6sKe
	+ihfhzcJ7vrPZqazgeV80iWUaXgPq7Cov04z+6D6TMJjbU2pQ3V/jBn79oUlfk63tJvQVUVVYeH
	pEzS8T7RUMcb/mhP7vYMj7QRl4QwYoQYeEb5OuYRaAEd2RiWcZKQqIcdOTc3w38Veb2JBXbW0GP
	3px3R/GfekOQ5pMIuTfI+j78Dz8LKKgxvEeM+vShMBeAqSZKnTt2crDshqPGgJ/P2F+PfJWeHYa
	996q0VtZAisJIBhJjXwrV8ynlxLYCG3HCrFcCiAs/H0JUD1kXrQV4p9icCbNS3qhG04vkiRIRev
	3RY6rClJNC9hKzXr+O7XeSkn1vPfMrAWmC8RuO91UqdVj5MF3W+0wHSumP8o0Uk+2S12yES0uwr
	QEv2u8YlW0qJhsXZHLH4r0UW2MCJKdG3rXEwNkn36+BP23P5NBYdH7YtuKn3pIQaQBKnZyoG6ox
	rilxSuZkbkKfWcUfdKJ001neL0F52CYBC0L1cfVvAarZhJ9+gFSmw0+M+FjoKxXWLTQ/cdzBHBP
	89VyMkJAIkxl4Oap6vKtZELB29QLf4/X+fXU/4EV3K9WIbM3AxJg5A84Qh9B0Ahr6muME9g1pMc
	803U5SeyYp1lI4aF+Srhxi0ttP8moWnzxSnG0xjGS83TQl6qjfKWIsfh8HZ5YBjTjsAqF9d5tQS
	PdSYmXPMBC8Ta0hN7dStTvjD3TFi3T
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr27142115e9.34.1797935948900;
        Tue, 22 Dec 2026 02:39:08 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm58691965ad.70.2026.12.22.02.39.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:39:08 -0800 (PST)
Message-ID: <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
Date: Tue, 22 Dec 2026 11:39:04 +0100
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
Subject: Re: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap
 can't be exported
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-36-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-36-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 08:51:40AM +0100, Max Kellermann wrote:
 > -	if (target < 0) {
 > -		ceph_remove_cap(mdsc, cap, ci, false);
 > -		goto out_unlock;
 > -	}
 > +	if (target < 0)
 > +		goto lost;
[...]
 > +lost:
 > +	/* nothing can flush its dirty state any more */
 > +	if (__ceph_cap_strands_dirty(ci, cap)) {
 > +		mapping_set_error(inode->i_mapping, -EIO);
 > +		iputs = __ceph_inode_shutdown(inode, &invalidate);

This loses data that the base kernel keeps.  The dirty state is not
always lost here: the client session is still fine, and a later cap from
the MDS becomes the new auth cap, through which the dirty data is
written back.

I tested an EXPORT of a file with dirty data while the file is open for
writing.  Test hooks removed the peer from the EXPORT, or set it to a
rank that doesn't exist, and dropped the IMPORT from the real target:

- Base: ceph_remove_cap() warns, but fstat() shows the right size,
   further write(), fsync() and reopening the file work, and another
   client sees all the data.
- v6: the dirty data is dropped, and fstat(), write(), pread() and
   reopening the file fail with ESTALE, also after it was closed.  The
   other client only sees the old content.

It also happens with an unmodified EXPORT from the MDS.  I raised
max_mds from 3 to 4 and moved the directory of the dirty file to the
new rank, while a test hook made the client miss the new MDS maps.
register_session() then fails with -EINVAL, because the rank is beyond
the client's possible_max_rank:

- v6: the dirty data is lost as above, in 3 of 3 runs.
- Base: if the client gets the new map and then opens a session with
   the new rank, e.g. to create another file in that directory, the
   dirty data is written back and the file stays usable (2 of 2 runs).
   If it doesn't, the client is evicted and blocklisted about a minute
   later, and umount hits the "Busy inodes" BUG in
   generic_shutdown_super() (2 of 2 runs); the data that was dirty at
   the EXPORT still reached the other client.

So the base needs a fix here, but not one that drops the data.  I tried
handling -EINVAL like -ENOMEM: that saves the data if opening the
session works again within the five tries, but not if the map arrives
later than that.

v6 loses the data in the same way when allocating the target session
fails for all five tries and the IMPORT arrives about 4 s later; the
base keeps it there, too.  When only the first two tries fail, the
retry works and no data is lost.

Could the dirty state stay on the inode in these cases, without the
WARN_ON, so that a later cap can still flush it?

Thanks
- Xiubo
