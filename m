Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757866;
	b=dMXsci5Fm0BtV+QZ1h0WLdbmMBP8r5HBK58pzGr+wDkPDu8jD2JtoS84P4siWiOU1Sou
	 GVnZ7pOvoZ7yJbQhMw83KtEAa400XMAWn9h0RKV3jM/0LBE99YBA5xG+1e0tPCmJB7jw2
	 z8rMoLaRtm5sfyRq71OiSv+ZALA1lTjjnX5Nqh7/4ndLqYOzExD1ZdYtCJdnxTu6tj1Bi
	 DW3oj/EzYWAaENQ094PvhZBLVf8c8WtUIgIF3cJ60zEIOdHh4rY5/F7wuy4ZulqQVNkVo
	 ft6zBV/8I1LWNN7jsfeNTdkXULhkRzMzCQBsDeJXPJ67MUxjFomiC2MgMR+nn78xCVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6aZ85qjwyynpz5YV4A0cfY7CpOjoCBbxoOwKlb4yeFc=;
	b=sgP5GEvIpvLGWlUuTC9YgOd/Iy6lq0czGXV5P+Utlpwsrk4R/lb5MeM3iJD1Yunbmfun
	 cunGzKoatC4vmyU+diaF+I1uyKjUvep3jz0MpJqLI/kzKlypY4HSlR2NZjWaJBAvURISY
	 4kEUiL5C7nif3+SbTRvecsC/CPYQxZc5DjQuHlWYSYClSwpBYrXgRJos8ige6gV72OL1k
	 FIOKs3LQcMGcAfgufphl998b7IGowyyHfLSr6ph8AiTX/BkqgmHMQk7LJC37nIX12d5SV
	 ieQP0Ol85fH4uQkvcSD2AdwerR48tN9sFKWo18818AuWDa3Za2FMYt1s8CKiz1aHTEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="APqQmty/";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25216606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25216606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APqQmty/
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4557368b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757865; x=1799362665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aZ85qjwyynpz5YV4A0cfY7CpOjoCBbxoOwKlb4yeFc=;
        b=APqQmty/L8ltNAe5bbmt+6oTdIBoeLyZnN0g1LGRTQhnIn6fIO6fxWjAHvbDyyxvth
         33gwDb5EiHaX/6N+IfOBOjuWgrfbY2Bw8ga60Sp2RE9IkE6s+oEugLP/j+XfmEgOkRU8
         /iod48vNfJ//siAysyAreo129RB6Dz66ylvhCzCk1/VlaLbhIMCGIJpNXuOQIwuRpYf6
         2FKWkKzp8y7w+j/AfKnNXKUWv7uy7Jblqz2oh6VPhfpfXvY+tuFLaHkr3XGJbFCbGbJk
         kPQKZdXwd5i0zgx48+F9SbtqvSvh1Gu9L7r6FdnZR3Kcmp+CUJc5uD9fS4P/OZ36pvvM
         RwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757865; x=1799362665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aZ85qjwyynpz5YV4A0cfY7CpOjoCBbxoOwKlb4yeFc=;
        b=PR3mQVPrkrLJcOrpP2t2IxqpgDBrc5insQMGycKees3pBWoLWwKRATYQiuR/0toLvd
         WEDGq+p5EikjSwwEeIwKQeDjAd43HHby0XcnvLz+rT/awZVkdj//g0Ers0TJzvLESoeZ
         h2u2YirAOtqnZpN/jve7XCNJ6Kiv7CUb9qXIQQ00aNGduIsEc8lmtB784XJHxzG9jPL1
         tt+N8i2crrTg3CwLFi3a5OpFEQCHDIBHOKzWcGTuysiurBv6hgoS01EUrX0OGuiBH62h
         ti+VZr00APCNNp1bj1mw2CTFd27/ZQT9ynNGsXkZ4EjFBLqM7b7td+tfBzGVfz778Cei
         8JyA==
X-Forwarded-Encrypted: i=1; AL+hErGQXNvI7Wt9fepMZoOIm7WUV+D8NmP+o2kjHRg4N4gXn1vzuBAWTUglYLIDkzNl80kT3s7zDeq2ZAPUEhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUktIkEhmD6jNuomGVvamVfMeSKzlZfcW56k+pGGz/hyHqMUJM
	9F1UPSp+W9KkBRLRqsMGnWRTdZVoUyAQX1NO7IItoxygCCFOi4e6d4H/
X-Gm-Gg: AZFdTZdU627S200k6soh0+Y/D+NUeUyD/WD0i3+WBwduHF0L1RUANrmMF9ZJnIzAvPx
	MLbmE4LTKhBxtJn+jxKe2OsnCyczIZKfRkJdSbDumfog+6GuQlz6z4n6rA/Q/45uVizA2xzmTJE
	sh82/Gi5RozvyfnCLxl7zSkEspacVVPRSbrv7oFulR0JyhpMI75JjbNH9B6nhh7mxyStL59ehf2
	ZPIIMMcDRvy2yAtS0AFYBkKqd645rkUuQvFLMevHQ8mYKerliKKFqVgv9h8yjAwvv4I4b3rfIi1
	dKshOgWtKi6BShFmplCBKnFPNPMmllq4XDp56+vb3UbJXiTd7fiLpB1XXh1smqQGc0Ntj3ZQVmq
	cL1JR1AC70XzBGVeADnvS03LRAq8uGvJuOHlJxEipS+wbs5gsP91rrK+a3ABq6OgeJFlQ6qkunB
	ri/Y5KmzzaGnWLguOHf5Yi90OUq74eIMH6KQigi/5H634SrGmpbePnVlKBrakuGQvEk3sZg70sC
	mT0t/9JsnyqG2PLJA5/eYUiNLqTu5sb+C6fqO+2HJDv/uzzKbXpxvfl5W/f+uhItS658vqOO+fK
	y46y8aIX4OeJaztFUP1OMW84RGqQCF0Pk+slv4mb2m4Gz35msJfr1+DvM6A3XvO7qWXp/hw2tC2
	P3iUkTKiK0TWdL1ErF+oAncDLZiFDR+0HUSxCJOp9xjGmwFeew7EGA4xGsXkagys1vBp0I38zZV
	ChT2U=
X-Received: by 2002:a05:6a00:4307:b0:8df:fc99:5018 with SMTP id d2e1a72fcca58-8f274c04a15mr17906545b3a.1.1798757865337;
        Thu, 31 Dec 2026 14:57:45 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm27652159b3a.31.2026.12.31.14.57.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 14:57:44 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: xiongweimin <xiongweimin@kylinos.cn>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next] RDMA/rxe: Do not flush the QPs when the netdev is only set down
Date: Thu, 31 Dec 2026 14:57:40 -0800
Message-Id: <20261231225740.64644-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

Since commit 19881618ffa4 ("RDMA/rxe: Hold netdev reference for
transmit skbs") rxe_notify() moves every QP of the device to the error
state on NETDEV_GOING_DOWN.  That event is also sent for a plain
"ip link set veth1 down", and nothing takes the QPs out of the error
state when the netdev comes up again.  One of them is the GSI QP of
the MAD layer, so the RDMA CM can no longer use the device:

  # ip link set veth1 down; ip link set veth1 up
  # rdma res show qp link rxe1
  link rxe1/1 lqpn 1 type GSI state ERR sq-psn 0 comm [ib_core]

rping to and from this host then gets no answer until the rxe device
is deleted and added again.

The flush is there to start draining the QPs before the netdev
disappears.  Do it only when the netdev is closed as part of its
unregistration, which sets dev->dismantle.

Fixes: 19881618ffa4 ("RDMA/rxe: Hold netdev reference for transmit skbs")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
On rdma for-next (3e89eb91d933). Tested in QEMU with rxe on a veth
pair between two network namespaces, on x86-64 and on arm64. 38 steps:
rping and the state of QP 1 around "ip link set down" and "up" of each
device, of a device under a VLAN and of a device moved to another
namespace; a delete or a move of the netdev during a transfer; a
delete after a set down. Right: base 23, this patch 35, and 35 on the
parent of the commit in the Fixes tag (arm64, on 80e90eda17fc). No
step is right on the base and wrong with this patch, and no delete or
move waits for the netdev. KASAN and lockdep: no report.
Not changed here, the same on the parent (the 3 steps that fail on
every kernel): when a connection is closed while the netdev is down,
QP 1 ends in the error state as well.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/sw/rxe/rxe_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
index 9265e9b29249..9ccb5ea5b1d4 100644
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -778,7 +778,8 @@ static int rxe_notify(struct notifier_block *not_blk,
 	switch (event) {
 	case NETDEV_GOING_DOWN:
 		/* Start draining TX queues before the netdev disappears. */
-		rxe_flush_qps(rxe);
+		if (ndev->dismantle)
+			rxe_flush_qps(rxe);
 		break;
 	case NETDEV_UNREGISTER:
 		rxe_flush_qps(rxe);

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

