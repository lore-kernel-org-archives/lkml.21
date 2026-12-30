Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602478;
	b=Qle6hc0EXCxeU0SCHTmxclVJt4s2tbWdH/AE33m+7T1iyzEjnDrv6rCWJR7+XTE45Nwb
	 dVhGIaM2Q+QzGfowJGKmpKtfMLvPWeWr3XNVAfgaWCgXr12I/r8KdaORDisOkDmZ0DBgm
	 CGVn1TaLq0fYxF6VZwH4glCLtP71OKoE9rbGwHHGkztu7JSvyPl7Rl4DgJSJZqeTKEXzd
	 kf3fV0pYGa4uquxJe9a/XVx2sanKizzgcIsQTUvhtUGOmDZWZiocpiU+8TAucWuM+5TrV
	 IUunafT0EsIp/gglU80e/3hcBHFM7+KlOVmzhRqhmV3oiDYy5903CwvIrIq2Z5i482Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ft8lsejtOKycEtfYPZeq9iuREXzGDNk6QXuaM4rU67M=;
	b=R4UZE+LmVyaLIjMpFEJMxuaOIU+v4ia1hHshXpRoBwG2kJZ039W4V03ORYgBjBUfO6pB
	 24XIxVA95ijwa/oPSeGpMG06QRhWVHVpmmQAgxjKe4dnsD5pTDE3RvrNhhUUh/a6A+Tdn
	 onZ+ilHxn0DQ95BV9EkJyklhxzh8oD9LDZRULu/4G5S1N/BETx7OT+uvMPIhJXpoFg3/v
	 6RhT77rUGnnXxZUQNx2bX7MXaWZFUIqvcnyJNRib5gba84nO/4Lhvn/b87KYjM3CGlg3q
	 gX97v3Vzwx/hYmZsmbfoxGQ77JNQCxyAhYFO7TBk0ym0EUX8hVcdioZGpMEIwWHQQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QJGZ4r/1";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF66C606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF66C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJGZ4r/1
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7607efdb3so60079445ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798602477; x=1799207277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ft8lsejtOKycEtfYPZeq9iuREXzGDNk6QXuaM4rU67M=;
        b=QJGZ4r/1EIFFg4RSDv75QAQNi5/39gd9045KkALAXrprg5wQi60i8iewwKRqftNHtV
         uqWipzNyBN1BLI4E1KfepmudlKN1r/ttafslVBmC8ufP0L+EYzyda3W9MhlgKjf9JaCL
         uvRoY08LMOTYMowtF3Sk4q0hjZmT3XXkUga8AFl76MyoI1Oh9rySiZM7Yhi09jZKfY1q
         o+GMEEULRWiIffhEwyePqH/f/yawLfbS6ZM2lGwBcqULJFuQ0jAwXuFkgCbPpdZfIZ/w
         rJdVYJnrSYsGl8eN3rojgntdVMIYtD9rW2jUzF3Zo1eh08Dg3bWZoJ7KGR0Fv1vN1bIa
         +QJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602477; x=1799207277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ft8lsejtOKycEtfYPZeq9iuREXzGDNk6QXuaM4rU67M=;
        b=yzneKr8RunsglqEt13NJj6L0gEREEZILFHNy8QIe+f1rxk6Bgy1tCXc/CRV/xGb7Ro
         WxUn07JJarpRoZJhqrFfihQXutj9zie42wGXo4IiO7vMQ049m+kof5Yz1D/Mih8Ag1UK
         aW65zGaj9f6XiS2Loc6Hugo8apE7F0bw/0L2VpTE9eteWoq3F+j572nRUoX6Ojc8dx6s
         /2YOqPFU0SzXTvMR8j7JHhHJy9lu2UlBValdQMC8dppV/JilhdkolNU98ca8Osbf0oCl
         SzyJGsl3O9tN8MSpdNQikWJn843jGaQtjb0SvK0C/lt+G4kz6HhzCTmenzijpn/J4Uoi
         dakA==
X-Forwarded-Encrypted: i=1; AL+hErGTMiUmvmTWFKmO6gPBnJsjO7nQP2sGtQW5kxCqIr3g/rVvrcWGV19/8Vh9I1XgEqC4nVZDUKhyNYPkFcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Zv8qf2rb1Y9EjsTercmfiqQjToa53VpfMeLl6EbdE9f2YNG/
	2Rs86B+yu3NGFZZfV7PpOUnAXArN/QS4kLuC1SK5SxNskC/0LOtBrZx4
X-Gm-Gg: AZFdTZfa1usg6h11qj2OusTEhmY2fFf+d70uMSJfSSvPEs73+faFLF6prtLrsk41vkA
	m0K7Qqq5XBFUng3wUZLuTByRzC2bpnv5ywubW1tc60YPiTiyQscEexAzNioE8K8vHkUcHSV6ED9
	V8q1UCuD0PJp48MF5TSnpi+VyMkltu3yPTc/hEnkRK7SX6mMftLctWNqPDLY9dDlFpEHDQGeCdR
	3LsvzgKUODmQwXNUh59l+XD1eSGQ7E3hvevKHSIhpWvBg3yamOZYaANhCtCFv0PKetO4+ar2caL
	cGk7liKXhjLAUre6y5dPEJEqVQQRIMTIE0rzSiGazo45m0UlriE+7a/I3yWMeLMeWwf+5UJZKxP
	4183ugWeHPIBpvBwCc0SOinAvgMb5Jfxz1w3UMimMFGyJnUhRYEmfIUy0SEUMNk7q5k4/wEF1hX
	GI0i8qj9ADOLelIqw78DSUZa9ZO+Vu2Sa6ms+Hww1DvBxftJsstN1Lu77CiK3MT3JgYENQl+4E5
	RJuHpaIPhq94bNUJHElmx/2zyFNfHh6CShAFm3+k9Ot0McOtDmiI2zACsuqh95DOjGAlMFw34Pz
	h7+ZBhp0ikN0eQslE3MtRuORjm7/caiFc0CCWKay7X8dkftMq466UNIyCbCtlo+lQn0Gm5o8Mw/
	tPU6hMfls3HMwyOFOfNdPTt02iAk062N46GXckKqkf7rKR8AHRsyl
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr202890295ad.35.1798602476639;
        Tue, 29 Dec 2026 19:47:56 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm23615816b3a.46.2026.12.29.19.47.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:47:56 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Norbert Szetei <norbert@doyensec.com>,
	Sean Hefty <shefty@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-rc] RDMA/ucma: Wake destination channel after ID migration
Date: Tue, 29 Dec 2026 19:47:52 -0800
Message-Id: <20261230034752.8811-1-evanfengff@gmail.com>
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

ucma_migrate_id() moves pending events to the destination file, but
does not wake processes waiting on that file. An event loop already
polling the destination can sleep despite a migrated event being ready
until another event arrives.

Wake the destination wait queue after moving the events. Waiters
recheck the queue, so a migration without pending events is harmless.

Fixes: 88314e4dda1e ("RDMA/cma: add support for rdma_migrate_id()")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested on x86-64 in QEMU with rxe: an ADDR_RESOLVED event queued before
MIGRATE_ID now wakes a registered epoll waiter and a blocked GET_EVENT.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/ucma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/core/ucma.c b/drivers/infiniband/core/ucma.c
index c5ce094f91c4..2814472530c1 100644
--- a/drivers/infiniband/core/ucma.c
+++ b/drivers/infiniband/core/ucma.c
@@ -1740,6 +1740,7 @@ static ssize_t ucma_migrate_id(struct ucma_file *new_file,
 	list_add_tail(&ctx->list, &new_file->ctx_list);
 	list_splice_tail(&event_list, &new_file->event_list);
 	mutex_unlock(&new_file->mut);
+	wake_up_interruptible(&new_file->poll_wait);
 
 	if (copy_to_user(u64_to_user_ptr(cmd.response),
 			 &resp, sizeof(resp)))

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

