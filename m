Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099406;
	b=mC48464XJhRxOiQGswn+UkNZmeCGq1vCYwTEVpRaK5h6cp9ktqbf6KA9CF6OGTo0tgXr
	 NY3CXQUbDjHshX01WvRxrcEHnu6Fb206YjusE/dy89audkqzbi7hUWUaYUPdys7OPQqGX
	 84iH3c8z2W7shUJcrXIAxfQQo5EO44l1O53qehIfxOPYTNj0idnqvgaJcvzTCa0IHq3IY
	 hhLW0DH413F46FiUL/F4p52kcIhUbFkpHjikxeuRxYmQmyaluEKOYnEtemfARJQU0MqTH
	 yMY5/YyERH0w6gNkfsF8AXVjuqGQocpnZd6rRS37IxCjUkuqUI3GwF05UXdcOrRpqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Sl4kCAjUaWUZd+DHpSR3da8g1n9TvcAkwPnFIGA/Lg=;
	b=5rZXkPkWCfNsJ9ctJPEM5h/OyEG/IorxztXp9qk1XO6u5nY8tXyYnzULqSHmBFaXda7k
	 8GofUmcNwoaiwS8A+rup0DpVeOqsrQy9u0xMmboZOUw28EWqLguyCJ4/ZGMI5VRjrt9x1
	 on9z9JbBIplj9v+n/Xw2BL2eBtSKrFzXiV9QZ6XdruB4jERDfe+FNhlgv52VLKER+Ut2Z
	 QEMe856v4IZDNTqNOmRhgEIOPKX2GMsgxpJaNZpUDewMhIXLz+nGYhGVmkEpNBzu4kJfW
	 80HURuZzIa4kGGzGbTkCWWwm/PXQaGvo8YhIu00Ls41drmwoM+wMs1RVY2HyrfovKbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODqvZHhr;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8272E606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8272E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODqvZHhr
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b5e147f101so1232074b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099406; x=1796704206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Sl4kCAjUaWUZd+DHpSR3da8g1n9TvcAkwPnFIGA/Lg=;
        b=ODqvZHhrPU7b4kHUMknskck/JnvKfOyf81fDLqXhA63pO4nxoZP1wFCfiMV+DwVSOX
         y8YHHvfwHZRy8YslR/kvmPI5tKAknrGd9i3fqFXrwGrzvpOU3XrFhHn1nAibkNWgFN5F
         QE7qQv7n6DkchJRYLjLj4xY8VEoLpF5c7FP2mWu8iPPr0CilSXcMtwaygbK6Y4N2aKTs
         e3cO2Ywi01tT7Nz5CUNUjG1swnqOnO/7tY6Tvdd7l2x7Iue3llW9n4GFp2mLJ1bgMyr0
         7AXclLXsRVKtHJwXhb9oiExZumSnb4HljZdsy4yti1qu2i1sTvQvNYd9ospKDXbyykmJ
         nx9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099406; x=1796704206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Sl4kCAjUaWUZd+DHpSR3da8g1n9TvcAkwPnFIGA/Lg=;
        b=gnBBzUwcJMz7AUh11WQzPUGHw5rS1mPhJ2Zo2JMbUrdTQTPKwusg/mmqRSIMeRdy5c
         PuOLjnk5bKzJsk08ZE6H/1HwuQ7Bi20a2RLRpj4RNhbSHtsCZS1Vi0olw/Uy9xHRojM/
         gwDWOPJ1KsiiWq3NtVVSe8R5QUlyu/cummpBEPRnTd0GLgLkuT67uMlsjov0e6jOyvxy
         9whqz72W99BepG6PZLhjTXbLLuCpdCPKoPDH2Oyv8/Xzn4TPZJR8XRd2kqQEiwfn66uZ
         4v/JYVL4YnM0HBb9xDM8ixCyAKAFA0uy9W7k84epFbC9pk0AUMYdmyl33IrqjnwN4trf
         qysg==
X-Forwarded-Encrypted: i=1; AL+hErETQngDEM0FrXGMDLbpOOfevydVBsP6tapo8HymicH7perJAYFkuhPPBqAdTPWlFR07dRU7vNvc44lNdhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9RqNdXaOiazvArPCW1VSR2PjeTYhU8v1XQMQsTp0OtT2OkYSM
	z7MlJJXFR4qOn9hBIVDwGa8ECLPUe03DBCw26s6b+5XXjr6Vx9plLLMeIADVZb19tDdrFg==
X-Gm-Gg: AZFdTZcFWfGICSI+bHWpHd5/k7ejm9cFoWOArU29Wt+SDbaSIt9/5OfK0sSKu8VfsK/
	4pg65wQFIi4X2Mzr80ey21V9UIGU7A+Ls9E0ErIOP8XtbPSszOEdWBQMye7KZrNQDTCFRbsdpNC
	/Al5IKfTmWuucZfI0ctrrgv2sF9WZoQef03eBd9BHXh/z4HYwTPQF/NvxskB7JoAMJz4+i6uBJD
	P63+eVZ3vgd/50D6Kn1jnmkgvac1tcGJHxFktp6Zvy+Hx9jFF+GB32Udunsx1ZK7YQC4PtfG8It
	DdM13Zk8OQMIMn9fpegg2/LINNA1ysQZiQ0NwdozQRSB/sRRPZ2HKmjo4FCnIZhXYZZ/dRQ+i56
	K0Er5fsfwyjI8aaT1w6gOHAPeTmcy3blWnjLQKmooiE6LHsXw9rFBKyZxTb8uYBUFnG6G/BgVKl
	jJL5QZ8BwkABxpVNf2+v0QkSlBy8a7qhp7+agwvqqyh0wJEibOBluRLSR1bIg+O9ZfBaKGxMklu
	udderN9DtxGQKdM/RjRSizG6u8phoWtLl/olbQyeYEVHq3OWmLc/w2Qj0dMXyXZq6ZMbDDTRnJk
	kRkxhdyEVp79IY0cfECXrYrjxxPPS5gfdSxM3PC6X9h/CyRjVA==
X-Received: by 2002:a05:6a20:c10:b0:3ed:b9c5:df15 with SMTP id adf61e73a8af0-4014aa6ed25mr45415309637.1.1796099405736;
        Mon, 30 Nov 2026 20:30:05 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b889sm19246647b3a.42.2026.11.30.20.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:30:05 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] dm-crypt: eboiv/elephant sleeps in softirq with no_read_workqueue
Date: Tue,  1 Dec 2026 04:30:01 +0000
Message-ID: <20261201043001.269-1-junzheyu1@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hello,

I am reporting scheduling-while-atomic in dm-crypt IV generation. With
no_read_workqueue, a read is decrypted in the bio completion softirq, and
crypt_iv_eboiv_gen() allocates with GFP_NOIO.

Summary
=======

kcryptd_queue_crypt() calls kcryptd_crypt() inline when no_read_workqueue
is set and the caller is not in hardirq and irqs are enabled. Softirq
completion matches that test.

crypt_iv_eboiv_gen() does:

  req = kmalloc(reqsize + cc->iv_size, GFP_NOIO);
  err = crypto_wait_req(crypto_skcipher_encrypt(req), &wait);

GFP_NOIO can sleep in direct reclaim. crypt_iv_elephant_gen() calls
crypt_iv_eboiv_gen() on every read.

On 6.18.65 the hardirq fallback queues that work to system_bh_wq, which
also cannot sleep. A checkout at v7.1-rc5-6-ge8c2f9fdadee still has the
GFP_NOIO allocation and the softirq inline.

Affected
========

Campaign hit on Linux 6.6.144 (KASAN), crash
70886c5a803fe30fe412ffc7b50c4ffa50b9a801, preempt_count 0x00000101:

  BUG: scheduling while atomic: kworker/1:1H/69/0x00000101
  Workqueue: kblockd blk_mq_run_work_fn
  schedule_timeout
  should_reclaim_retry
  kmalloc
  crypt_iv_eboiv_gen+0x1f1/0x780 drivers/md/dm-crypt.c:762
  crypt_iv_elephant_gen drivers/md/dm-crypt.c:1038
  kcryptd_queue_crypt
  crypt_endio

The same kmalloc(GFP_NOIO) is at drivers/md/dm-crypt.c:762 on 6.6.163
and at line 786 on 6.18.65.

Reproducer
==========

On Linux 6.6.163 #1 (KASAN, 2048 MB, 2 CPUs) the same warning printed
from ksoftirqd while it was running BLOCK_SOFTIRQ:

  BUG: scheduling while atomic: ksoftirqd/0/15/0x00000101
  schedule_timeout
  __alloc_pages_slowpath+0x13c0
  kmalloc
  crypt_iv_eboiv_gen+0x1ea/0x740
  crypt_convert
  kcryptd_crypt_read_convert
  blk_complete_reqs
  run_ksoftirqd

That offset is schedule_timeout_uninterruptible() in
__alloc_pages_may_oom() after mutex_trylock(&oom_lock) fails. The
program loads aes-cbc-eboiv with no_read_workqueue on a loop device,
mlocks 1100 MiB, and sets min_free_kbytes above MemFree so the eboiv
slab allocation enters the slow path. The OOM killer ran in the same
window and held oom_lock. The campaign hit is the other sleep in that
slow path, should_reclaim_retry(), on kblockd. Both sleep from
crypt_iv_eboiv_gen()'s GFP_NOIO allocation in softirq.

Yu Junzhe / FuzzAnything <fuzzanything@gmail.com>
