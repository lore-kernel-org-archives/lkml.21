Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537119;
	b=DNYwGZLvrKW0EAyvr8qCItNyeBA0T3R2iZp9Rvk00/n1rlgclAFVq2FMy9RxhBihWPJa
	 P0eVG0OFEB2KYKJ1blY868bVkBoM6Cl3+lDN6ikLcwvfSHe6RIRSslNKvrN3zPWMtClRq
	 FaJb4b6wdVDlG3u19u+s9wRKcJgpybDVAeQyOCDX0kKP+fOaNHDjzBSFLAjPbi5DN8+Fz
	 YyLbpKxlpJSfFMRkm1dn24IJtjA/vw8EMTKi/8Q89RDH9kqv/mCl0UHvK5+AvGO4DxFol
	 eudZ/tlmUmjQgQLYmwnVRpDRKw++9IlXpD2wTdnVCbDGA9OxQaydwkUAziiYM0ZsmRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
	b=f5dUCJSIgcYkC8qjJtFZiWFZS4/L68k1cw30lx8eDXu/H6euTEYZ7X/iifWqzp/DHAhx
	 i8QfkUvz4u3f671fG2nSr3OPcnZDqkSaZZzDoo01K5qFWF30DvYBxWJlgNnOBMybt4PDg
	 El6+RAU4NYWkHOuuy0VQxuVYmm6pM6WirH/D+53pLCznrflBmEvBJWhteClMPq6ivONg3
	 5syUurpMx9U68Il/pF9tiSra1dxZcEQxR1nxifL3cm2IOPvqsIjp5G5cILTGTaEZlhpU/
	 CZHOOM+Jg9coYU1sK14AfAzVD7BpRETax7UGoAcT/N3jraPADw9kJaGSwnwZ++tzCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQLfYtlU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B079E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B079E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQLfYtlU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed488691d9so6363f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797537117; x=1798141917; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
        b=NQLfYtlUDZ6VPi1i9NPCLMvj+ub8mkfqJjA1B3SY92HhD34f9iW1r2Sw1kGTI0wSv6
         +nBP0N74+ptvSLx4osc3gW/CpMOv0vHrNdXp0U9BKJUOCSZ4hn1LJ0HQu3wlXQpMKf2l
         SCB1bClr3xb5EF8H6DsLJbDaLnR7zKK6bJAgZEE5oUc8eP+K86TptZzYoKeLVg77E4FI
         wkZsl3FCawzHvt5gM47t7JhYv/YWrpz7d+KSi62h3EOrjjM7sRWLLH6cnO9pd5oDW2fv
         EZ6cb01jBp9X4Dj5I7L5M4gCPqYoNsugDH5VSvnJ01NNP/6V7r6yA4OZTHTMFUo9EaM9
         pLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537117; x=1798141917;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
        b=K4BiSSNOly/PB74NdhTt6/G2OSpsuiyrOczHqalcyTBJQYARuPi31Dn2XFp0ovRXs+
         37tHIQbfBfjUoTZWhhuL/0QOysIy5+2fvBPhQgNWkiZ2JsHfIlnc4YvYvjGwAg60EmU3
         6SuP5BxN46dVJMyUte4ZRYpltMa32ypnXZU6b4KVqs3WPebuC1ARekEroweRqOh4ADlS
         /OZagE8awF+8hk/ojE3E/3pLYFU8DJkq3aw8AwC9yLB5rU9N/dG4PUCBQWV52Z+cpYQV
         9V8Lkm7AFDJ/VZGKu29xoMe+kPBMLmlpR3Xpxw9swtMQkYvktNzNq0FOXqttoV/mgkzm
         ho3Q==
X-Forwarded-Encrypted: i=1; AL+hErGG+oqXXtmAsifkaZiXQ3SktVvA8Z4yjA3TvzPoP7N59heHfaMW80hoMJbXSF19x5G9SXleva6o/+KSTQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFudDIs2kPI78w2WjTbVYjm1IjS45e2VKJbbiQkVChn1WgQzApu
	9oOMej2X5ZHzZhedmLfxibJs28rHu4xF5MljgIV97RFzNr/R2iQ6kjV3gAshzOvxGN+n
X-Gm-Gg: AZFdTZePGP/iKYHtgPvsbMK5h+BFiwT4zwO4MsPOX9cp+6E5SqHhqtaeUDeX7TuSFpz
	fHY1YF4zldn3q12tTp9dwr/8BDNkxbq4wYFHfM+l7Jkrpkub/W1omqIf289Yh0dFOiP6u6uCQ9S
	p1ZeSwiRnK2zZTnDHsxNMiIQtP5Bg6NKC04xPI/7ya7Q+VQ3Vci0uE225+wqUgM0mdLHJj/BYGY
	YKBEvoEvW5XxhhMxT4hFzYTyECcv6mOMB9IFwLdlRe87SQ6agp1op+AVljK1yIDIwgarDGWUJlX
	b8CRFuw6ITE3Yfc5nfHr7EkTLmhau5soPeqYL966HHi9NGvKmmzFZ9BRMm7rjuMqzja1FkIjQyE
	KZmcKjJLQWVzvHxrAjJpLOanCTyWpPIX8qYym9tloqvVGGVMv0cGhXHRGJee9f3MepMT6gUHQjC
	OAvqK89JsfoFbKPD8mWQ9eSxGVxoSfuBmkanLqFjt9WSn+Oom5L2q5ANPuFwwKVNeQhp7PLjttU
	4wQstBtM4HbcEFkyld5Fb/ERsOyHzV2HjR8rS8leZj9H6WV5E9XKxbMxBppUWP39lFNqSmnm7Co
	m6gfZ2EiQ0x5O8E/P1HBD315s5+sjHizoI5iP/C9FtvO3AYcQXUwt2eUtZufpZypQ45M6pVdFA3
	JvUNE5HK7dV3hOVP6p2LTwhH4nzqPmyA87mAVWk2cxxP6KmEA0Eqms/ArsRTIAUEm26uef/EH1G
	Q=
X-Received: by 2002:a05:6000:2502:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4ec1f1ac011mr5413452f8f.39.1797537116710;
        Thu, 17 Dec 2026 11:51:56 -0800 (PST)
Received: from [192.168.0.173] (2a02-1810-950a-eb00-a90e-161c-9ea3-63c9.ip6.access.telenet.be. [2a02:1810:950a:eb00:a90e:161c:9ea3:63c9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm14706871f8f.30.2026.12.17.11.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:51:56 -0800 (PST)
From: Daan De Meyer <daan@amutable.com>
Date: Thu, 17 Dec 2026 20:51:54 +0100
Subject: [PATCH v5] nbd: drop stale partitions on NBD_CLEAR_SOCK
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43O32rDIBQG8FcpXs+hJsa0V3uPsYtz9HRxJDGoD
 Rsl7z7tYJRRyC6/8+fHd2WJoqfETocri7T65MNcgn46MDvA/E7cu5KZEqoTveg4tnwMYeEzOp4
 yjMQXiNnn8pe4clKQIyNBASvEEunsP2/869tPThf8IJurWS8QEnGMMNuhjiZImWJdDD7lEL9ux
 VZZgX92WCUXvDOIRkPvDNILTJcMONKzDROrNVZ156l2x1PFO/ZSgzbGEroHXvPrSaHUjtcUz1j
 dkwXsjrZ/4LX3XrPjtcVTCGehqUVl8Y+3bds3LWcvMOYBAAA=
X-Change-ID: 20260806-b4-loop-nbd-stale-partitions-2d10ede71a2a
To: Jens Axboe <axboe@kernel.dk>, Christian Brauner <brauner@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nbd@other.debian.org, Christoph Hellwig <hch@infradead.org>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, Daan De Meyer <daan@amutable.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797537115; l=4347;
 i=daan@amutable.com; s=20260712; h=from:subject:message-id;
 bh=8HKW28kgHjo/72XiJMJsuhoYqBwhZt05am5SVPjj0fE=;
 b=5qfuFHG6A+URN8MjRomqhHg9h9buREMiSteEdjV6gF1QIc9qUFnJIXjGEEjXOwMO9AHU+sVdT
 OudDPT3JpHGCLraLtDYedB0wjIL71pcvrrWSZhpuaoIFy8pEte2Vi7p
X-Developer-Key: i=daan@amutable.com; a=ed25519;
 pk=I1l+WwrtmzRgofA5SQ1wTuJi18fjh91w+f5uRkFeZEA=

Commit 267ec4d7223a ("loop: fix partition scan race between udev and
loop_reread_partitions()") stopped disk_force_media_change() from
setting GD_NEED_PART_SCAN. Besides requesting a rescan, that bit was what
removed stale partitions on the next open, as bdev_disk_changed() drops
all partitions before it consults disk_has_partscan().

nbd_clear_sock_ioctl() relied on that. It zeroes the capacity through
nbd_bdev_reset(), but no longer sets GD_NEED_PART_SCAN. With a nonzero
max_part this doesn't matter, as nbd_open() sets the bit for a
disconnected device and the next open drops the partitions. With
max_part=0 nothing sets it, so the partitions of the disconnected device
are never removed, even though nbd does not set GENHD_FL_NO_PART and
partitions can therefore still be added with BLKPG.

Set GD_NEED_PART_SCAN in nbd_clear_sock_ioctl() so the partitions are
dropped on the next open. Calling bdev_disk_changed() directly is not an
option as it needs open_mutex. nbd_open() acquires config_lock under
open_mutex, and nbd_clear_sock_ioctl() runs with config_lock held.
Taking open_mutex in nbd_clear_sock_ioctl() would invert that lock order.

Fixes: 267ec4d7223a ("loop: fix partition scan race between udev and loop_reread_partitions()")
Cc: stable@vger.kernel.org
Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Tested-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Acked-by: Josef Bacik <josef@bacik.io>
Signed-off-by: Daan De Meyer <daan@amutable.com>
---
Commit c4f4c0fc551c ("loop: remove manually added partitions on detach")
fixed the same partition leak for loop detach after it was reported as loop
devices picking up partition devices from a previously built image:

  https://bugs.debian.org/1141434

A regression test has been submitted to blktests:

  https://github.com/linux-blktests/blktests/pull/260
---
Changes in v5:
- Drop the loop patch. LOOP_CHANGE_FD is removed in linux-next by
  d4fabede1da0 ("loop: remove support for swapping loop fds").
- nbd: Fix the commit message. With a nonzero max_part, nbd_open() already
  drops the stale partitions on the next open. Only max_part=0 leaks them
  (Josef Bacik).
- Link to v4: https://patch.msgid.link/20261023-b4-loop-nbd-stale-partitions-v4-0-2baf05e4b2cb@amutable.com

Changes in v4:
- nbd: Fix the lock order described in the comment and commit message.
  nbd_open() takes config_lock under open_mutex, not the other way
  around.
- No functional change, so the review and test tags from v3 were carried
  over.
- Link to v3: https://patch.msgid.link/20261022-b4-loop-nbd-stale-partitions-v3-0-7c58ecab69c8@amutable.com

Changes in v3:
- Rebase onto current mainline.
- No functional changes.
- Link to v2: https://patch.msgid.link/20260824-b4-loop-nbd-stale-partitions-v2-0-9815a577cebd@amutable.com

Changes in v2:
- Rewrap the comments added by both patches so they fit in 80 columns
  (Christoph Hellwig).
- No functional change, so the review and test tags from v1 were carried
  over.
- Link to v1: https://patch.msgid.link/20260806-b4-loop-nbd-stale-partitions-v1-0-67bb75a8d7be@amutable.com
---
 drivers/block/nbd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf008..322dbd16dc93 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1616,6 +1616,15 @@ static void nbd_clear_sock_ioctl(struct nbd_device *nbd)
 	nbd_clear_sock(nbd);
 	disk_force_media_change(nbd->disk);
 	nbd_bdev_reset(nbd);
+	/*
+	 * Drop the partitions of the disconnected device on the next open.
+	 * They can exist even with max_part zero as they may have been added
+	 * manually with BLKPG. Dropping them here would need open_mutex.
+	 * nbd_open() acquires config_lock under open_mutex, and we hold
+	 * config_lock here. Taking open_mutex here can deadlock against
+	 * nbd_open().
+	 */
+	set_bit(GD_NEED_PART_SCAN, &nbd->disk->state);
 	if (test_and_clear_bit(NBD_RT_HAS_CONFIG_REF,
 			       &nbd->config->runtime_flags))
 		nbd_config_put(nbd);

---
base-commit: 7be4bc52fd9e0e55dc9a2e0232b89427d2c4b614
change-id: 20260806-b4-loop-nbd-stale-partitions-2d10ede71a2a

Best regards,
--  
Daan De Meyer <daan@amutable.com>

