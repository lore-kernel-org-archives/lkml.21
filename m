Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681221;
	b=ZmTjm/HTICcslZk7ttM2+pHkZ4RTT+ivc8IE4nt7OD+IgW9otXra7KtDtvE/P2S85syk
	 Bw1XoeVlQyU/ew70v6pfp2Cuozi21dz50bMGp/Kh5w59t3MPQ+8CTsenHUjImn+VhHTU+
	 vwZz6AWUdVDN7fmyeYXdbQpJHUhT3j6qL6zyqEg5V5z/v88nFNCB0WpzysXav9N4FDE5R
	 mbGwfa3LXS9EZlpJnbluti9GwM9EggSKmwCAasZ2Icy+wn61hV9XF11mDaKp6s91brlJn
	 2zvzSIPg1byLEAG+QhJNS+zw29LNU+VogmS9JTM9fZyCI7NJoehgexhKaUKU2wlED2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
	b=1KUT1OTDaDS8Dsr82o5BZ+KSL76V56/hAT0dvJm3MNs/updjtdBOkmpQSKfccgPDGXTj
	 6+2SIAcUaifBSu0SGkmroEbZ6eU1JT1nFPzZI+aDQN9Fhju2V0ceOB7cdnhjl99epJRsF
	 wKWubQP57oh29SgDDmgx7QhRz7RPJnAn4ojyFuqMUCU2sMvBFFDuH1A9eFtdqCd4760V2
	 otzHksU0QnUwygX2HkcOTu1e2I/YMZkhURf/zagN01G2lm6s+WnYLxsxLIDH1aBryLeUZ
	 DNF8+WeAg0xZ+v42j3mkFIMXG3SLVYzM6I8tN6odb+/4GroiUKP59K0gErI7/awoOnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk470N43;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF489606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF489606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk470N43
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3976835a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798681220; x=1799286020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
        b=Wk470N43qgwisoeOFY1SncvadzBN3DAmaGovl4y/VNTZqvjSkhMGSs7muf/WYFTzIN
         0DmznUkmo002Sql6OwxuvpEaeGKJK9IhwPTWjttwnnfoZSMt2sBrHA73HSZbAAj2AmK7
         Y0W2EqvG94smxnnzwedJ56lvY+pfBM/0ihz7crFlMe+z/oagJPIOHI9JWdteqS8TLa6k
         KA7ALblMLeYLU3nSTKky6E58uJjJHLjc1b5/Z4ThNTEMjTAQl0FTFuJr/Sqj06mDThRS
         ZjD8nTzFfA5B0EcvESxh6Kddx9OPQZch87FTCloCbmFSsfr5C4ms7dtRDlbI8mpvAOCR
         fdkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798681220; x=1799286020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
        b=eJghw1+zuOA8RclOwBXu57zitX9vK5S1GjQS+0xU8o5FWM1v5xL8pzaTwb6MaRBfjW
         FxCoOM/TXgld+QrYhBPB7xboXViuQ+mrXeo3xYP+Aitn5pNsDdihf0bkuqetKzMTIRz6
         22bIfe/LG0uGX6OAyRaIKfSQ3LEbCfU1X7Ur926CG6QJAxuJn+mkz4bawp7xvedXbDlD
         ix/d9b9u2qUvNKT1afI7trkHa74xzhhns1cIgMuwex4pYP/RQFWqnLfXegj6U6rChIim
         1EpF0wJrxUkQBErloSGL5U+0Mt3+XF69mYOf+9qUeIF3nQq6KYFrYndi3t4J+BVFYjZc
         z+xQ==
X-Forwarded-Encrypted: i=1; AL+hErFHIzjjDbgZASBzIjzTnaZ7pD4vombcrf8tQUOOiM0NZ+Pxn45a0evKQ8DzJrhPp07aw1lz0PtuvGPh8DE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEoxk0/qeyB+IlyoOMbTQxg64p2Jhmn0ZHKWQg2GaGMjiucybn
	oDh3M3rmJBoZD+fGDy7ZkH51oiIaIBHfNfjzXOmLmes/X4vBwgwLw2xe
X-Gm-Gg: AZFdTZdAl+OVw7XsdC/ibr0MjAsi9g+/7f+XeD5LmhvOApJTMPhtees+55hLKrs7UvR
	Oqdb0uzJJ9HwATEwJyKplEelKUjvtAKPAHMKZwgYozgklnfNoGqRG/J7ilWOHgxhUrIRas3nMPV
	1lvR3umDFVQlUUXXvfbFKqvPHvuK+D6Zzfrp5RPmnFlg9z8F+BTq2zAbIAIVcYzUJxUtH8We+vv
	R+l1JR5H4Bfw7CPm7c7P8W5txUJdl6rN7ZYeXJSga3z/Lk1u1ULu8jEK9lGo12t5A/3CXaua9ch
	JX876Tl8MK9BjJ9JV9tRYRLZKCDKTrClcETI9Wb8pi9oWtMFNaxI/BpsoccJGl0LUG4xk0CX3OU
	28Hb4U6YK6AJkX+LqhOGWbYCpgjCP+tep5uJCgVrfhwyWbY0lwxMLgGCLtOc2amt9CGGXmDsMxl
	OPCfHFZ+/sPdTEvG5Q/rWF7voaDdaNeTVnCajeMRyxe19m8kUFTGYQVZbdjyiHYVmAba00tL0/y
	J71T5SNC8+oM9Zl7jOKWDFh9mqHWb4TN2Bi8lwbhqG1PknzTS+o8O7JegVMKvKTBGY5vvvPeEJ2
	C1dn7PsvQSBsDcWUvIL6jkgqrJuhwiiIKShY/Q+WB8QcTSSNTc+c5jP3UCpwpj+hDsZ+yLUHQWD
	2X15xIkgz1hVVilLSLNL1tIr2f+FWAcKIOmMpkBFO7eEx2iSx88qRn7aH
X-Received: by 2002:a05:6a21:6104:b0:42d:9516:274d with SMTP id adf61e73a8af0-430de1f5684mr25534672637.74.1798681219912;
        Wed, 30 Dec 2026 17:40:19 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm24327060a12.12.2026.12.30.17.40.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 17:40:19 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Stefan Metzmacher <metze@samba.org>,
	Parav Pandit <parav@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/cma: Filter CM devices by network namespace
Date: Wed, 30 Dec 2026 17:40:12 -0800
Message-Id: <20261231014012.37086-1-evanfengff@gmail.com>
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

In exclusive RDMA netns mode, loopback and native IB address
resolution can attach a CM ID to a device in another namespace.
A wildcard listener can also create child IDs on inaccessible
devices. This can make loopback address resolution fail in userspace even
when a device exists in the caller's namespace.

Skip inaccessible devices in all three paths.

Fixes: 41c6140189af ("RDMA: Check net namespace access for uverbs, umad, cma and nldev")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested in QEMU on x86-64 and arm64 with rxe in exclusive netns mode:
loopback (IPv4, IPv6) and AF_IB address resolution and a wildcard
listener now use only the devices of the caller's namespace.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/cma.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..fa24c91ab301 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -933,6 +933,7 @@ static int cma_resolve_ib_dev(struct rdma_id_private *id_priv)
 {
 	struct cma_device *cma_dev, *cur_dev;
 	struct sockaddr_ib *addr;
+	struct net *net = id_priv->id.route.addr.dev_addr.net;
 	union ib_gid gid, sgid, *dgid;
 	unsigned int p;
 	u16 pkey, index;
@@ -947,6 +948,8 @@ static int cma_resolve_ib_dev(struct rdma_id_private *id_priv)
 
 	mutex_lock(&lock);
 	list_for_each_entry(cur_dev, &dev_list, list) {
+		if (!rdma_dev_access_netns(cur_dev->device, net))
+			continue;
 		rdma_for_each_port (cur_dev->device, p) {
 			if (!rdma_cap_af_ib(cur_dev->device, p))
 				continue;
@@ -2725,6 +2728,8 @@ static int cma_listen_on_dev(struct rdma_id_private *id_priv,
 	lockdep_assert_held(&lock);
 
 	*to_destroy = NULL;
+	if (!rdma_dev_access_netns(cma_dev->device, net))
+		return 0;
 	if (cma_family(id_priv) == AF_IB && !rdma_cap_ib_cm(cma_dev->device, 1))
 		return 0;
 	if (id_priv->restricted_node_type != RDMA_NODE_UNSPECIFIED &&
@@ -3447,6 +3452,7 @@ static void cma_set_loopback(struct sockaddr *addr)
 static int cma_bind_loopback(struct rdma_id_private *id_priv)
 {
 	struct cma_device *cma_dev, *cur_dev;
+	struct net *net = id_priv->id.route.addr.dev_addr.net;
 	union ib_gid gid;
 	enum ib_port_state port_state;
 	unsigned int p;
@@ -3456,6 +3462,8 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	cma_dev = NULL;
 	mutex_lock(&lock);
 	list_for_each_entry(cur_dev, &dev_list, list) {
+		if (!rdma_dev_access_netns(cur_dev->device, net))
+			continue;
 		if (cma_family(id_priv) == AF_IB &&
 		    !rdma_cap_ib_cm(cur_dev->device, 1))
 			continue;

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

