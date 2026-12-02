Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202922;
	b=KBi0i5CJLqcAgfhb7Ez+c7mXvyRlg0YF3szFa+6K8fELIX5pvWMsAitfoaE2GjkfqKNa
	 COR1d5NlQWZL+1agxUJz1W+Joahj7Vtg3rUHoVwCHshvdeq1RG9CVuRkQgDrO0NdGGzTb
	 skPTQ90j9zgcE6iV0Rv24R4JeTWCYpJsxHMPQ8PLwaSApVIOXuLWdSihYBx8G6l4JXol1
	 cPMr7HIhMbEKE9udgqPCFUIhOX+0wCQc8YSLH8+Bl65BN46r6P9Evx2VEedD7Px3Z48Zx
	 O7ilM/zqrFG2QV2QWdE7RPE1EiJ93EghS5DtiOuA0lmmV8Hj87HF22C2iSEvf7DyaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
	b=XX5QfUu7bdVvvZgfExo2aLb9C0DHtGUZNApBo4AuE39RJUtT3HvzpDWjPDUfTjjJsJOd
	 5tGq0DPCtT+fNV5+iQtIUvTd8e2MxJmaoFbwjiXTJVuAVeodR9DUk8shjZTbpD9TyfjGb
	 06xmhSVV33nAG29/PaKB2eFEAW0ybEOyOSmgewQAXGVIXC4hNXGH37udQWQb2debCEfAo
	 m4e1wrM2FeO+GE4IbXB7HbgWavjtKhkTTCYB762QJ2v09/ddYGrkDH2mteG9j8Duinh8e
	 OzKyPe1wKXFfRShFp33R+2QQsrdrvm7W+k9J+Zajdb7f/AlLxlxfjnpyaskIYChN+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fk/x9yFM";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839AF606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839AF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fk/x9yFM
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b5ae415f7fso1031333b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202922; x=1796807722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=Fk/x9yFM9CaQheigiTA07YmTkIhalzqE3U+fpTxTJ7NZmYdFms7qpU4Mm+B1HoJXqR
         M+BR4nSb/6Z5AE4v8tkGyC1+hRpFKgcqzBsbRJSpKdLWuTvfLKp8WdjLei3cOtD2F22+
         lAFooYx+IqEgKLRBCBvd414C7n4p+pRZHGIhiyCNvKhxCKJ+nwP6bX5it8GSxDlB00Em
         MilK2oFqsEwoygss+XIWhUby0FIBxtD6f45KnfoD5Zts9nByLCkOXrDyNDAMPYeSpQpV
         UyjaSxZM6COPZly+29wSO5xu/VeVmWyWr5Il+C/qA23RFE6YcGQSL3/nlGCqZ1DKITI/
         h10w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202922; x=1796807722;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=i1QvyGXkbvYKVLwtOPueTn0q4vBaiMV+kh41lgpEdZAWHjmC9pXfdTI31xgXYpEwGk
         2tWrOSxcc0TEsvIj72HZQcyz/7Kq+sKpcJjPZaN0qCjtORooYzcaUSZA3FTdCBppfGzX
         gnC7AE/JAR5Mn3zsFqfaQbjd1PTU9XykvYWV47dMRh+ZPdxnMxFFj4ugyUdTZMvgbQxD
         Yuy3y+YnqtipOgHsoh2wS5k55rnQpvurrDDn+DIQSLWyhw1oJEnBBDZ6bC6AQkGu9Um5
         VuX1GFQO4OX+/CmOMDqlf/FdWzYvaoXMH5YSsAEd9GaH+neCHe17XEOWmXtnc0tTXrgq
         9IWw==
X-Forwarded-Encrypted: i=1; AL+hErGSunvwTJ96P0vZdABHqrFJMGd3ESeKWZUL+YOu8yeeLTz2o/TLVskKkvzzF43QidD3qXloS98wDWdiJZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mq7L8KQXH0MuheG3jJWQfoMSG0VpLVpzbranSjTXkkYbLmoPB
	IGqAeEDCckpG9XtDB7Ut+eSTj9UC2yNSOvVyYk2neT85Oi/4aHzcBU3Tie2txw==
X-Gm-Gg: AZFdTZfg1EKcNdkKYcNfr1PYWeNYHdo4Cj8amAY1CIb70bMe8ZHe1VkRCTfl5CcZvQ3
	kTVOQDL4T3bgLq2jsYp+mFQlai8NeHA/YscTs1ItodhlxjhyFk6WlHHolJzBcgtNA44s/89ijVU
	8dMvKQKuiKgTKbqp5/F15+tc5bxRHJ5o5ez5975HXU36c60EdPPW32NYr884AVfoT1NoFl1WVwy
	acnatXVXZT4QznbJ7XxB9vlaOwago2KXI31v0vSSwFKVtUpYuJItSLWiqnwcn9SI58RiMJF/Rdw
	yYswVH6PjJFTSpO4K/EWp6cuPA34tmJz+wcQwUfhHNbc6VYxGywScqx/Y4Yqf9vzr3Q/1Ckf35q
	3fSKU3wjLe0opEYfpAeE1zF9OtjpAA3RWOaImgn/HBPDNIGt7HK0X5hXXZdEYQz08vJIELWQxhT
	RfJBCMu1FHn18SgFhd2OOJ8pXRW4CCCNTfiv93igkCa37XNREOQPVoef/3vBTRH2jPt3hQHz6q6
	XKASg6XT22iH81F3H8wD5hxd/zoEY8ipZl9ewGw1NnfpRO43r5yMuvWRcBoGoQyu8lb3kjiA8CE
	ljC7oGiqaU5SzuFC2XPf3N5veAj1E4Ysbzrkm0710TlAIEwGQGVfgFWN9FsZybg0MgnwzV+g
X-Received: by 2002:a17:903:32ca:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f03f1e871amr657542705ad.4.1796202921704;
        Wed, 02 Dec 2026 01:15:21 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f070a12491sm174572085ad.8.2026.12.02.01.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:15:21 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Wed,  2 Dec 2026 09:15:17 +0000
Message-ID: <20261202091517.367-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I am reporting a NULL-pointer dereference in blk_update_request() on a
successful REQ_INTEGRITY read. The request flag is set by dm-crypt
"integrity:<bytes>:none" and the request completes on a loop queue that
never registered an integrity profile.

Summary
=======

On 6.6, blk_update_request() does:

  if (blk_integrity_rq(req) && req_op(req) == REQ_OP_READ &&
      error == BLK_STS_OK)
          req->q->integrity.profile->complete_fn(req, nr_bytes);

blk_integrity_rq() tests only rq->cmd_flags & REQ_INTEGRITY. The same
unguarded call is in blk_complete_request().

dm-crypt "integrity:16:none" sets on_disk_tag_size. crypt_integrity_ctr(),
which requires an underlying DM-DIF-EXT-TAG profile, runs only for AEAD
or an integrity IV, so "none" loads on a plain loop device. On a read,
kcryptd_io_read() clones the bio onto that loop device and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc(), which sets
REQ_INTEGRITY. Loop never calls blk_integrity_register(), so
q->integrity.profile is NULL and the completion faults at offset 0x18.

Affected
========

Same PoC (loop + dm-crypt integrity:16:none + read), KASAN, 2026-11-30:

- Crashes: 6.6.163, 6.1.193, 5.15.226, 5.10.275
  (RIP in blk_update_request, KASAN range [0x18-0x1f], profile pointer 0)
- Does not crash: 7.4-rc5, 6.18.65, 6.12.119
  (crypt table loads, 32 reads return, no oops)
- First seen on 6.6.144 (campaign crash 7b701911f170e96193541cff13ccd4729c7fc5b6)
- v6.11 removed struct blk_integrity_profile
  (e9f5f44ad372 "block: remove the blk_integrity_profile structure").
  On 6.12 and later, integrity:N:none also leaves tuple_size at 0, so
  the read is not tagged REQ_INTEGRITY.
- Files: block/blk-mq.c, drivers/md/dm-crypt.c
- Config: CONFIG_BLK_DEV_INTEGRITY=y, CONFIG_DM_CRYPT=y, CONFIG_BLK_DEV_LOOP=y
- Needs CAP_SYS_ADMIN

Crash excerpt (packaged PoC, Linux 6.6.163 #1, ksoftirqd)
==========================================================

KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
CPU: 1 PID: 21 Comm: ksoftirqd/1 Not tainted 6.6.163 #1
RIP: 0010:blk_update_request+0xa5d/0x1190
Call Trace:
 <TASK>
  blk_mq_end_request
  blk_complete_reqs
  handle_softirqs
  run_ksoftirqd
 </TASK>

A self-contained reproducer creates a loop device, loads one dm-crypt
table ("aes-cbc-plain … integrity:16:none") over it, and preads the
mapped device. I can send the Docker/QEMU package or test a patch.

Thanks,
Yu Junzhe
FuzzAnything <fuzzanything@gmail.com>
