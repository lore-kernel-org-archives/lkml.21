Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039557;
	b=2Wl1s5fZ7ezlpOcodg9MHxVhjK3F+KPz2H6YsuuHTjctE7rGpv81NkSLgzu+4hXmUBGW
	 VDDgkqsFCqq9hTMADh8gNt8hNsRtPQZ26fwzNW8OOScybyD9R8nPKuHVLXJRYgr+eKg9y
	 3uG4FB+u3SCJdd9WJbn5J2fZCyJQbQqQUBXNsd7JytE21kgX9kE2WSNKSTZCu9z5MtW3O
	 izYRAC+uc+INsCorre1U0jCTNTWI7r1Z7FZcAhcx7LwdxFoMg4KZxYnutQd8NaDU3b3cR
	 vv3BkfHwtBuiaug7Cag/4z0jetXSmq8KeOOz6LnPtG+mrOF+1+f1xaAAjVfXW9FOvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
	b=c3EYVEsThGWDMFhquKba9xqsYwTwsNIw/ofnIz4d/93BZ0kOElzq4x+YgMXYH/rsq88Y
	 +6BbLCi374mZ69Q1sUlYdBwt4c91iFcJV7dYHOv9dpVHxhLH4PzEneW7OGhVco9m4SQ7s
	 mmzjftznG+v9fI8lt5waIBO5l7UKC902J8Yzt+6Q2iI9qts2DJ7meH7ypR+sjDmhJs2IS
	 Q31XvrRFTQsceysZdu90zLyFh1UK/datBgxws/lkxLyhcd/OxiBFD4sxsW3sts4KX8x+E
	 1c+5H6Kab+lcXkK3Rvil4Wj4vo63WC7rDCyTOfgTp6TjSJ34Bo72ocilJROnqQN/spg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2bMKYz9;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E521606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E521606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2bMKYz9
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so459113a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039557; x=1796644357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=A2bMKYz9ns5o+LXXJSZ53VknRWjSG7tYagEkKEjGrGRHB+t1CC0Lo1QtJ72FUHp/L0
         XoQPfGOSP9BTxyy/i/YsnW3anZXwuy33RapMDF6o5BSADyysJsVMfYYu9o3ShPKiAPU1
         FuOSdKvpYa6POSb6GvRK/Z+laCVuICciuxoLW4bo2EQRznyAOBI4gx6eVLxnfz2y9LIb
         jqhzpYj24ZGdiReWRfUMd1WXz0+8RPPZ15xL0dkE85Fbze97OZzgXQTEoDhS0XhZO/DZ
         a/Cmtb1lpeLCNyaI2iBc2qIKChEzSFID1EXIcG6CHVIN5gQFOUDi2DuCncqbmmohluBx
         Wwog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039557; x=1796644357;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=0nXE7IQMXkWGd9Dbe+dcIypvmPprN/uJ8+4FqFiU5z3EXHffJ4c+7Z6vUxqf5gz+9H
         n6+ri6qrEfUScHkaHf9asHiOHpDcx14l+9hLcLyrAt8pMhHTyZFFygCMB+MmBhZHdEK2
         E7dRzM2RWE/eev0H3Wc23TUGOUBTDaOnO2LIIqtWgT5vGaWDm5WHNCckUoK/mQG+//It
         QuwEDif7gUH8/87N88sfMUe7fH0r1klrpREiVVG33TcyTTlHOCzRYe2SuaepaomkN385
         r/eLXHi3KX1rc7SGBT/bpYGDfq65mPZP3xLUDtPRaFHUgOLZjrJiyYhgBxr2uio+bvLg
         IbnQ==
X-Forwarded-Encrypted: i=1; AL+hErGVwb/J/OQHmgJVDPLt8hVRvIHsaAeBWSHWge3UB5KDYXbHUcDzH3JqPKvYyJu9V5WbPLZaZ0Pt35GK7E8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q5jsnmfgwBmpMemXUCM0xGM8UV1wImtpsPEZG97N+Im7F4gim
	I4NBaW/Hs3t0qPxJg7PVjo5UCHPl0qpVdtTIIbnaSdNbSH71Xbkj+H1b
X-Gm-Gg: AZFdTZeBih9aED0rz/qp0UGo1sNwlzicI8dFXRnc4AMQcVmmRT2WPUWoPNv9L7fmR/p
	zYU1Iq4Wfx13NnltNCdKpJLgVJjGM/pUreXKG1B7474NBog+rNXYxvXxj11uC2QUeyqGBIRYvvM
	1cPChyPIuE76YwmCRY/G+4mlfmjOC9onELtS4H1jW3rSfROLDqBdVJWZBdHSmBPc1neTQS0AxqL
	jnEL/OY87mLpnMY26tNMbIVhvdTpmyNL9koJf6h/aLZYMMrwecv6gLcZLeFB492Bo6SDQ2Ls/U+
	wPV77TsBvfZ9hsUKnIO0ocQZ7KtEf36OUErRNvvXiuKtLYXvvKv6xzoNBwK0Ev2aCVo0QOi3OWS
	r3a6TcrQYuqJ2cUbjh2rtJT8DJjY0JJQPircBaaXJFqOI8Sk62YfyN8VLAeYBFVQ2hqVrpo9T3t
	+QN8wRJhZXEg1SKxznqIN2J50Tbuux80eX7GC6TO+zt27DVOZ2et2B1KnbIBkCZMsH+2ukhL7rt
	Czy/hNqjgnKZUPsrRbko7QJTOPgNJ25fboRRCBFs3PZpQfCTW9KIoGgbkLnnqFcR8Ed8qz09/dh
	Fy9vAaGzzafILCX60Re+Xn840bWTftmxRm9cD9SiERXBG1v+VIOsLN1deNeXbj1FaeCQ21U=
X-Received: by 2002:a05:6a21:6e4a:b0:3f6:5137:c3ee with SMTP id adf61e73a8af0-40145f24282mr51990451637.0.1796039556682;
        Mon, 30 Nov 2026 03:52:36 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm18102619b3a.4.2026.11.30.03.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:52:36 -0800 (PST)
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
Date: Mon, 30 Nov 2026 11:52:22 +0000
Message-ID: <20261130115222.174-1-junzheyu1@gmail.com>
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
