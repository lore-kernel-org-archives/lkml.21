Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393196;
	b=HX9TR+9wnGD6FhEX5mvbeFsuMCixHx3txFIiPIPwH41RJn2ZpZb4LDjqd8rZ1qFIq03m
	 uc+lVm/3D7KmVLdpESUKuaYxLCjqqaQQNPv4sSWRLruLi+Y4vCRLFz7YATBlz2RdBmEbG
	 gtrm8uROfA1mNSxofH5o6djWHQNzsN71NKxRp9nYQjjK8MYMzJRDMBONIpxuIbADeJpFC
	 qEwjg8zxzXXxuV2saZpf3zsCu1G4IQvZoEtFlIbOxBPnhZx31FLEZLPQfqEzQHiSUdzsG
	 +ZRs3odR7RNKom661d0qswJuOfcKbJ4cBEGXNlQnN2uG+LfYW40+sbUlCF0HGHdkcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
	b=JEoDkvWGWs49znuf6u0Vdh5zs6bdsXsZnDoIneav4yPF2+QqT/hh/b92nQufhocAijXi
	 JWF2Z1SYjhEc8jZ6BOQrUqf2lbAaVZcbCVLDgU7oYvt7DwZ9LqS7ogvGKblhv06ylJcXw
	 Y11MBtpA6AhMkGC34tRyi4rNarpFaWEfD0C6gpWQXlcet0bDMxuJQSZ/pOws0wOPY8I5/
	 qS1B7YpWl9uEdpRYRCkWvXZw6Tov30Qqq6MVGMlCD6xDeKugXp9spuOsVoQ9h1tDOMxXv
	 8cBlMlXMCrOYDC4/i8ax6H7VGZp/V+Z23VCOeWBD0JkCWg/06Xy6Wlaq6avN3VoMx3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SV0TaYOT;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477C4606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477C4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SV0TaYOT
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923b32790c6so13384106d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393194; x=1797997994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
        b=SV0TaYOTHCMZEQUfGRWXZzisRf6kBQ7QTvk6PBfektSC4uPMg7Yfk+Xy2XnNkYqcmA
         P74oZZgG8zGCBOVS0HzCH6Pxn5F8PTlxaEoqPFY/zrPEk1UeXjxsXnXai9xhaXE+p/sX
         haRHM/7Apl1vOT4RZsa9xrhpoBrjADSQpHOLqRi8gvqYh12IGdYNdJMtMunV7tNHaQiA
         F0VuJNzU/ZfDOdFt9Icl3nN2+s7sX/ZQXt344UusZzhteUv1kKB3p7d3rCziCuW2gRsA
         mroph7H3mi5rDiVxBkqeYMapzgM3D4wrNof4SlydbOlK69L11XXo0JC4LT4f3lWaOYiU
         xt0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393194; x=1797997994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
        b=Su7r/ck9AB/gN5SQUS6a7pQD3MYorrGD306WKDd7kEplHuWO7B0Vcyju9xQR4lQLEZ
         y7azlO/opkmoZqYfO6Ijx90O8XmuAK6mRcvHM1mF8/LhXNFVTYDCY0+MyZRXMjDs+pow
         FM5jj2H4AwEmYGho/JdhvQIR5HsaKCa3XWKXLlRO219Rci1uORVwhI2B+7uK4h29yFG6
         BTuhBNWXW//sa5E9XR8SIfxCLbnDG1ncDxQqa4s7wqv3nRc9eT7DjXkRLqlL6PDmdndZ
         fqsQqjJjhL1O5szrLKSXFAFb9IMprNY6y4zQa8yi+en2/fHq6Sfpxm4ZQk6Z/HTmj1Qh
         4Nug==
X-Forwarded-Encrypted: i=1; AL+hErF8Azv436v12sYhq2IaXL7OvjLEfCM+Q2DKoW/kmd61SyT42ZU3qSnzQWa1jAwbRwVDONZca7glpP6nGA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLDSoquR8Ykh4yDHRWEuQtpOAJUf0sTIg1zFuKJL9G0vZGG8E+
	XmF6DWTGOXasCG9F0vVLj7+09lIp6KIblMxa+fKT5MRAUCow42uCUfXg
X-Gm-Gg: AZFdTZdPQ7cRZriuGMxbGozyzn1PF0pcjApZgBQwviFn7YTnr9ntkHiRFE7Pq5rNhIY
	SkIhSEgZU8fnZaxBgY3lCW1shyvQ9uU7/WdOLYMCDL0jgN9MlDaAoSQZRzNJeh0HHLPQVq4V2fE
	qOnUSCzk9wJb1V/sq5eJ9q2h4qqukQ5I/97b90zUB8rT0rQhC+UoRJCiCje6LZCxAfdcmSXdlE/
	kir2I7nXN1PFy9bfZBDdeYtSkuL5Z3nxAqmICs3j+Awg9W8ykjxp7fcVQiRAHT58aKJUtww+Faw
	59crDlmrFfovYA4tBpnvvwj6is6HW4WbLjQTz2RarZAPmABVgOzQ6VcFx4WnsjNd4tMYIgODZDv
	05AB3CfGdPEeXyBq43N5hg2+YkyPjiPPZDqf4gnjAVwzQGYwTtvgsqp/GZvAVhLb8Ib3wbVy1tF
	7NCipTDy7Gn3AE6vv4qDCLIqyfjy9oYWhd2IhqIyKz/XJHmY2YgrHtR4bLvQYUvLYJGuSmQfksL
	OiXn4MOi7diTLig9HdGSQQwCXyDY2bk7JD8juMBuVvPR/YkSz6g+X56wngy3EA6HFhNk9FvAcBm
	6AWECTErCMfsRtBNv1YEonJzOfz+rHv1GOwEm5b4+QtsRa7VVhaqjTgFwi654fQZJD3INjYPxn0
	f93vpqcKihGTOE7IAGZHmkxFZSzOZPuq32aMHwSy0DJBroZ7xT+ho+42wRFL+d3pbWRE2B3TYj/
	i8Jjrs9xJESm/3+0hZnw==
X-Received: by 2002:a05:6214:3bc5:b0:924:32ae:5ea with SMTP id 6a1803df08f44-924358f3000mr25981346d6.56.1797393194210;
        Tue, 15 Dec 2026 19:53:14 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243587327esm9769096d6.45.2026.12.15.19.53.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 19:53:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Tue, 15 Dec 2026 19:53:09 -0800
Message-Id: <20261216035309.96056-1-evanfengff@gmail.com>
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

roce_gid_mgmt takes the IPv4 address of a GID from ifa_address.  For
an address with a peer address, ifa_address is the peer and ifa_local
is the address of the interface:

  # ip addr add 10.9.0.1 peer 10.9.0.2 dev veth0
  # cat /sys/class/infiniband/rxe0/ports/1/gids/1
  0000:0000:0000:0000:0000:ffff:0a09:0002

The GID table then holds the address of the other host and not the
local one.  rdma_bind_addr() to the local address fails with -ENODEV
and rdma_resolve_addr() ends in RDMA_CM_EVENT_ADDR_ERROR.

Use ifa_local, both when the addresses of a net device are listed and
when an address is added or removed.  Without a peer address the two
fields are equal.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On rdma for-next (54d968ac9ab7). Tested in QEMU (arm64) with rxe on a
veth pair: with a peer address rping and ibv_rc_pingpong fail without
the patch and work with it. The IPv4 GIDs equal the local addresses in
25 steps (addresses with and without a peer on the device and on a
VLAN, macvlan, bridge and bond above it; MAC change; link down and up;
scan at registration). KASAN, lockdep and kmemleak: no report.
Not changed here: if one local address is on a device twice
(10.30.0.1/24 and 10.30.0.1/16), removing one of them removes the GID.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 4a2a4638b476..a652879b7b26 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -358,7 +358,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -883,7 +883,7 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct in_ifaddr	*ifa = ptr;
 
 	in.sin_family = AF_INET;
-	in.sin_addr.s_addr = ifa->ifa_address;
+	in.sin_addr.s_addr = ifa->ifa_local;
 	ndev = ifa->ifa_dev->dev;
 
 	return addr_event(this, event, (struct sockaddr *)&in, ndev);

base-commit: 54d968ac9ab784aa537ba93b7732b1010904700e
-- 
2.39.3 (Apple Git-146)

