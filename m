Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815830;
	b=eiAk2q/fZ28PYmsh85u8uOYM9j1Q0eqZCYjeyT+XZFcXFwnERoYAXB47Fee8xRl7c0+5
	 phhCjxnfhojeJXomMNfd68e43Onf2s65tyiDCA9pZT02Q0VO2rGHaymrk4oSTuoFvMdcY
	 BfKcdYjX2YwAVYPIMaDxQdxfn4LOykvbTs7KBh3FYVJayIs/dfrlf59JMZXdfd+U61EIE
	 pZNsLUoGmqvJUZaGQSUvIpZ3OnBlG4B9AFzsP6gPMcqheYkNJa3tACXKUsZvb3NcfNdMF
	 TNo+adX3MkuU/xfRkAf10t3LBK7TMqqTTtPv46vm+o0UyMshhDlG5oJP2L/LGpXLXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yz7votqOK298KZyztYXU/QJoY6XCO8kVAl2wd37ziOo=;
	b=euuMh/N/8to8xj6QfUB8Nmxdo/Siz77OYMc3vc182s5Urs7M4ggC8AuXWK3mWJ2Ybu+M
	 36mRG/hRTeLniOGOB6D0xZ/iJtaCyYIcd7/E84I6SN5q6MugUbc7w6d3auXaoky1r7Iv3
	 lN395wJZXsWuPhyshOXK3VefL5+J5oCI75OQriPx+jpCT0lAmIDGiDSltOtkX/S+eG2oA
	 Lqt4FWpU/ysmuzgnMuYKbna9g94xWque7y4835URGJxX5SZfdw8aol/KrgPdCcYOm1bTk
	 OxltPEQ74tPJpxAlC7gc1ABLhw2o3r/hKp886AQdmiqxul7EgXx0lgJDfmCZTkrpUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWWXUTKX;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2B4606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWWXUTKX
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so1913195e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815829; x=1798420629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yz7votqOK298KZyztYXU/QJoY6XCO8kVAl2wd37ziOo=;
        b=ZWWXUTKXA8XA9jpYjKeHEqcGxdTPIkQP7FcWmPXFU2H+joN0nrFwFuUDt74A1g+YFW
         fftMUkdsgIbc0vTt6dQ6QKoVwdPW9gUi24LUfrrip2SYJBzkZFreGxVux9uTcjMqqR12
         9uG2E5m5VgNoC58FUYfzhAc7Gji3rGE0LHwtJj5JuaeXKKlG0tGAEQviUA8/vZae9xSC
         M9aYsnBGaOiMGVbozTCkFO9b4/FkErR0gxef/dg83J8vV7auAe7nrHOrX9jcnGrANs8z
         9W+Ho4MD1EilI4QIMBPBE3zp1gMXuBXeK3rwikmH5Lxb6uN0hPCzOKkeTtwRAq/HLbCW
         +7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815829; x=1798420629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz7votqOK298KZyztYXU/QJoY6XCO8kVAl2wd37ziOo=;
        b=iLTfb/YryYxqAe6z36oCiBzwxR/xeQrHD/AAA3MY7hIcOYnKyF8JG8KX9Dzd3/TAt8
         ZMMrJp/QQNmge1+AzwW3iJVS/qMADdRGk8LBwmxYc6DDIW/6VEelrkb4JE8cfG3vKECj
         UHS1DAaQnc671M8MWEbPa4099YRSikgSVHZ8r1qwhjstR05RXwCJi1fCn9HVVmg/2Jf9
         cMa6kOWIaC3QH0RyYQzS7/FEkm2qrmZk7eQxrqT/nJl7ytpcqxjXTGx5rB0KH090dnPM
         297FGFvyhY0W4C1q2WoIS+baZj+Y8o/zyF3Cza1A6qcarhy8BDU2kp/qEnMgdIV/A2Fj
         ziVg==
X-Forwarded-Encrypted: i=1; AL+hErGSiaOJP236cFAOg9OZYkiH+r4rxM1z8+jWKhj9nJk4CcmkU67qOd5Y/rHfPYhygpRHFoT+2S5Ayt2C7rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1mdyL2tFiSag/cYOPmSs9dOBRogkbNxjE+0tGCdrj51v7xLkA
	oI8qveyNdLzuE4cmPeeAT1uIC565dorbVb4fiCtG17W6Prz5w9ZdkcmH
X-Gm-Gg: AZFdTZdS3zadrOoa8O/awD8SwimkzOrNmvIzSv5M6jZVXAs2Hf75P2NYIW+pZrd4w0/
	dp3sXvCosrO4S6+bg9g+kk9m7DG2dKS7NfQ8BUL0ke9pnwGLa3voOZnjcKiqQ8rPBxz3UBnLhgp
	UDQSPjnDQjGW0D5Vtb6a/Dbpoc/Yqb4PyXjcNWPMI4KZ1/JnSYssJeOuBcfEscCzXTskMjwpfM9
	TFG5KurxTxt1PHUyS0eHgmcBq2fq3Sd+wUkvdrBYGmL+FBGHFxBGBJK3qFZkgQBVtA5LF9kqQ1Q
	D5IS18MbKK4GteUuJLBFLmsY7UQTwuda/Jxx+VJcoUzDcVQvk36p/gZYQzEKJzwkEceULMWNp1q
	ESF1NFK5aNNxXLgi1Tw8zgy8NDpVtqW3gE7I73gOvdkfdvDimZNPeuxOmyYHq6AFu66Hz7yNpJm
	ZpsymEInu1wdgStQnfn82AGG7BQt+7iDVl7rO2xc8Yc7EhCsFAU21PNGjv4+xcfoSU5OiL3ouGV
	Pb0uHEt7LMn5WljLSbtg/Nx0kJTKVhGBIxk1j0zhCJFT/wDntA3z3e6mF/2UwLF+QMFeusx0EJ1
	6ymPCxPBGXXY5VbHw/tqUkjVobuZAe1Aqyn/crcyk4MF9ZQ9/LRxm34dKQswV/LkaWdLslvlRXc
	P49j7Ob/PBz9ywyaq1YgkgMokinhbL2Q24nvUD9+A5Co2KHaOpPlTc4iprg0WBxiCVMIMiNhjm+
	J4KFSZ9F9m4pYbP+99ey9Hlg==
X-Received: by 2002:a05:6122:4907:b0:5f0:31b5:2d9e with SMTP id 71dfb90a1353d-5f1d8950625mr1641004e0c.12.1797815828840;
        Sun, 20 Dec 2026 17:17:08 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm1466200e0c.10.2026.12.20.17.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:08 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com
Cc: slava@dubeyko.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] libceph: allocate osd_primary_affinity before updating osdmap
Date: Mon, 21 Dec 2026 01:16:45 +0000
Message-ID: <20261221011645.62913-1-davemadmaxxx@gmail.com>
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

In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
kvmalloc() for the resized affinity array fails, the function returns
-ENOMEM after having already freed and replaced map->osd_state,
map->osd_weight, and map->osd_addr with arrays of size max, without
updating map->max_osd.

When called from osdmap_apply_incremental(), this leaves the live
ceph_osdmap in an inconsistent state where those arrays do not match
map->max_osd (and are smaller than map->max_osd if max < map->max_osd).

Allocate the new affinity array up front alongside state, weight, and
addr before mutating or freeing any fields of map.

Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Add Fixes tag suggested by Xiubo Li.
- Add Reviewed-by and Tested-by tags from Xiubo Li.

 fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index b8d68209f..8ef270fa3 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -150,6 +150,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	if (new_node) {
+		struct hfs_bnode *parent;
+
 		/* get index key */
 		res = hfs_bnode_read_key(new_node, fd->search_key,
 					 HFS_BNODE_FIRST_REC_OFF,
@@ -159,19 +161,28 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 			return res;
 		}
 
-		hfs_bnode_put(fd->bnode);
 		if (!new_node->parent) {
 			hfs_btree_inc_height(tree);
 			new_node->parent = tree->root;
 		}
-		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		parent = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(parent)) {
+			hfs_bnode_put(new_node);
+			return PTR_ERR(parent);
+		}
+		hfs_bnode_put(fd->bnode);
+		fd->bnode = parent;
 
 		/* create index data entry */
 		cnid = cpu_to_be32(new_node->this);
 		entry = &cnid;
 		entry_len = sizeof(cnid);
 
-		__hfs_brec_find(fd->bnode, fd);
+		res = __hfs_brec_find(fd->bnode, fd);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 
 		hfs_bnode_put(new_node);
 		new_node = NULL;
@@ -482,9 +493,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			res = PTR_ERR(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		cnid = cpu_to_be32(new_node->this);
 
-		__hfs_brec_find(fd->bnode, fd);
+		res = __hfs_brec_find(fd->bnode, fd);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
-- 
2.43.0

