Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918758;
	b=WUZTnJ4r1ji6T6ZqsiWqhpPNgnSVyZYkV6q6NzoqRxLGzbH4uq8EijoXgbHwuXqJkIlz
	 xAIyNquBrKpgMZXSWxx8NDZbFWHroZdHZihV9LAMu8Sx6XIEY0YFwg9PwPUzVeZ1yfYpO
	 tiNhUbJnxJZsLLv1x/1bb6PNfLVb8e/BmlGOrPNWwvF46BzNnEfSZKyZ7WqSV8HegSziK
	 2bq3hm9mGdO5YoDmwJx0GmbuUr8NvK+1S4p6gYOwISltPclAgqgtFbYRdBQpOAoTZzFSY
	 N8EQqYAcmcmSKxyNqr8Fj28voxvUTrrJ4weZiKMLGGMfNMX39x/uXglYCy6/5IhC49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918758;
	h=DMARC-Filter:DKIM-Signature:From:X-Original-From:X-Lms-Return-Path:
	 Content-Transfer-Encoding:To:Cc:Subject:X-Mailer:Date:Message-Id:
	 Mime-Version:Content-Type;
	bh=eX1jzwcNvxEK+Zr8EqvB+avtdkIakNMFm6hoUzBN2eM=;
	b=t0Tf4CJ75Pj0ok4YbXmVunWmsQ/1nzXouvuvzO0UAAPP1ZOOOgTnivYqmvm7m6W432bt
	 tMmz1GCq5YpxQr9oyyI6xbY5wpNFNUxFDGy/jlzkk30WicK4PVtWnUa4EkhS5xy6/w7eo
	 a9BXL47emJrsh2LzsmWJQL1ylh79OGVwYPmfje/AGv2MrdJiqtjSG1Ov66IFX+yV3n6DD
	 uD6bMEImINFj75foeh4re6Mc2rAFqA7ZNaK+eGkrnzN/DaSsQcNAW9xM5xyOWk51/k4I2
	 f27sZkDz7edXoT7urVC0HTUDxXPat5+YSiw+Fok4mAO3i+o7kBlJ4XyYbeSA3phrCFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Mrl2YoRE;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3924606A682
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3924606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Mrl2YoRE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796918752; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=eX1jzwcNvxEK+Zr8EqvB+avtdkIakNMFm6hoUzBN2eM=;
 b=Mrl2YoREuI6Q4lkOxO2qpGfbTKOmbT3XeFla3GodSFqrWLksoAWirLguH5aiQiu8F6/vTJ
 Hw8v1AGQChDcEmzBENrRyqqFvxvraP7Zt1NvX733Q8UqtILi/SfaIcpYEio/GBtH81Y6V2
 qDQwYzcnJGfaIKYq1ZeIa9uu9bTliRO+JygiKwYyzJ7z6xfOtihRjKO9iQhT3soPKgGJ3x
 UTy99I8cKV+CjLjF1VJcb79WoOWgnBbMZtKdwaBa1Cn2fmhZ6QwjMF+UOjhkXXy+h7HTIO
 Wd3hrWTD+sYnYjYHTFgK+e5aXx3Xs8QSze4TNCYgMHIe3oqmoqaybjRDkUU6ng==
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1acdde+799504+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: <axboe@kernel.dk>
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: [PATCH 0/2] io_uring: address SQPOLL teardown lock waits
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Date: Fri, 11 Dec 2026 00:05:33 +0800
Message-Id: <20261210160535.54513-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8

Two teardown paths can wait for ->uring_lock while SQPOLL holds it during
SQE submission. The first patch stops new SQEs before taking the lock,
while keeping ref killing under the lock and IOPOLL completion polling
in the SQPOLL thread. The second patch avoids a group-exit timeout scan
of SQPOLL rings, whose requests are handled by that thread.

The original reproducer was run four times per variant on 7.4-rc6 in
x86 QEMU, with a 90-second observation window per run:

                  HIT  NO_HIT  wait stack when hit
  baseline          4       0  close and group exit
  1/2 only          1       3  io_timeouts_armed
  2/2 only          4       0  io_ring_ctx_wait_and_kill
  both              0       4  -

HIT means a target hung-task report; NO_HIT means none was reported in
that window. The SQPOLL|IOPOLL close overlap has only been checked by
control-flow review, not exercised at runtime.

Zhao Gongyi (2):
  io_uring/sqpoll: stop SQE submission during teardown
  io_uring/cancel: skip SQPOLL in group-exit scan

 include/linux/io_uring_types.h | 3 +++
 io_uring/cancel.c              | 3 +++
 io_uring/io_uring.c            | 5 +++++
 io_uring/sqpoll.c              | 4 ++++
 4 files changed, 15 insertions(+)


base-commit: 9ba31d002f5ff411bc6cb167c319bebd63f6c1fd
-- 
2.39.5 (Apple Git-154)
