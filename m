Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861007;
	b=qdJgqoEPmZ6GR7wLc8JZeYe7lLHQ+2PkhDbCiKbab5wPhmIKAxcIbVS4dGCxqfES8CUT
	 QCxyKMeIc37qtq9op+/orOuAKZ4zsAK4SBJxfGoEK8ZbpxPZgnK1m06+rfzRWwVZVKQM9
	 gLlBYSbYYstTRAMcF6+kRwL26QCCxnjysQ117QPJedqrFb0wY4nqoGLvz1ZkRZnJBqhf4
	 J1jJBjE/nSIaw/bGTUc7GQ4xpZKilZTvkugM1JlN3T3+YSyJ3XMzVwXKUjIzYmURhd2h0
	 o1HM9ojPsj/7OjkDETPj6PsnYP30mvi5madxXrjD8xwuMHhhDwV/v7V1NFbJb8OVsgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
	b=vOyRu6T+QJ/Ze6puk6vMPXP2qaFH8nwl+tYDx302jifF7E9MDrxU/VOvkLR9ikQZXMxD
	 bjzClhYI2CvbBed3CsakiR64xcogWH+R+1+EiWv7C6w/ldCDXBkxDDh8vidMyoS1u6kv6
	 cfV8V7uFtPowewqsjf1QzHbL75GYOVKJh2k6zgv/nrHuGRKOFcVaFj/fU+107SRL72ceB
	 rwGe7L9kkkzgaZi+EDaiAoSxfVb2mryereBWPK+mv7Md9V7Rd0OFU/j1RREgK9EWhTjsH
	 DzcMNx0T/GLkrXq+49z5Ug17Z59Bl0MRiWeALmI1bQ04Xpvs4IQNJLK03bVqIzgKxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MIikGjrn;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0C1606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MIikGjrn
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so31829255e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861005; x=1798465805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
        b=MIikGjrn+5b5odYmbDPgz0z3pfAmd8eCwnuDESn6tRUv5prnI7UiIurm0dL03tR49y
         A5Qde/SB0kGdfbP5HxhpKgFvYQuXzfv0DtCRaLjk7fjhrAAl8/OKQFrnh7F/qQUmv4wa
         GvmxoT6UXMWza52XSwhA034F2W4UVOdywNAMigt1HXABNLR6pGUuZfucDzKn2QEfd4QQ
         o+1QFsK7EMTqJrCeaooO/nnpqI0lIP4smCLCAtdvcm0ukR5LmZHidNfSn2aSo/IlkSCH
         Q1i2p3DmMJVxr2TmyjqDJDyGp/0hPxXIWejM8p4s31HpIUpF3LI6OSIOq+feoBsNlv5k
         hJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861005; x=1798465805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
        b=hs4a0T6OJb1MT3yBt+nbaoYarr5XVz6VQD6KP2Xg8j9Hyavv83bSAltZX3Xg/oFz17
         skeLSCTDt9uSJhvDbF+3oK8KjsWhE9fx3TSwt03VkNdq8YqWLjhvzGzsTtqYWOVbUD+F
         4F6yZDJQJLUvhaFAiE/q90UuJA4OHDO0xTKF3JgCkboPe/wLK7qAdOL5heqIeKD6LLUx
         WLpC8+Ee45h+44jmezpTZCpKr+gmZZkD1/T9Ttx5CT2fLhBnMWbfp1MJihQ/5Y5kmLeU
         e/SX8Pu7Yl1K4/geVVBrSHa6qXrl3Qia6mNG2rzB/zm7X215qynUwpjVXIE5thy6IWF4
         un1w==
X-Forwarded-Encrypted: i=1; AL+hErGIgQBHZU5U+zdo3thxVLYFR1hDWNRy1q1HWzE2n2wSyuCh0IpEsoBGjdKPjgpyJsNE2muCYJNs2irwaNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8P9kgTBRi9GCV0k+gXoLHPMOVogE7K1xGWbglLFtV5+h9IoY1
	PIF/bDzy9XZmTJMGANN/iUwys7fGDvGNKyKuw7trd7kyu7jLzxdYbYjI6Efwf8e00Qo=
X-Gm-Gg: AZFdTZc3HazrCg1lWpQWewbbldxLela91hC9/ajsSeM+P6/Rqb6aKgaHVVtITCHJRm8
	zvxc8uu5Yu4282H8CNov3wPIro32uBVe8krbrYm5F8ELnmn7bUxrvlL9QTZk6ptlfF4njRBPilq
	Q0kMoGWo0VDJ2/uTd6mekT5WzUHj4qNs0F4TLEbUz3ZOAqX2TSNeUQKEOEw0q8XlVMvw1RtYLKt
	lI/hOoAkD06m0S+24xgVKeBmSdfkIdgWIy22n5kTjwZMXQ8D68EhEEKHHxUDX6BLE4V0h71xbhC
	JsHWlUyPu5ZkSvuuRXyBiy0jzz23GBTsh4n0c+kvVSA9C+B08V7AlxfW9ziVz/I4jDoERqesctx
	jwPkvcjKgz4654M/kTjs5ESiMZOmDr8mUraFTui7N+sufjCIfT625YhrEONuP6T0wfwwpMMdAlY
	ird3ueB+9yOs1C4GqbM3hS3rNWdEDYbL/LmuDUwObAm1za/rVNm6Y6LLuj+AhMnkJBvBf1zELQK
	bNmx4GL/5rcOqUPxZse6LZXUl1+m9pWRvHOyUf88SFMTN2ZgJ3wj2tcFUKirgK0g31yeNDfmQD/
	yRVgromGzNQUFqDJQnVrIABsSIIxzvVLJf75bFfAnrZ4bsrpE5oNranEOTUqu/c9UdgiDQYOty+
	puC1AlmmagIaRxk4bjEguS+Qt7+f7kONGzBQKpJW/U/nfdPifszI=
X-Received: by 2002:a05:600c:3b01:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdb256f2a8mr128817065e9.26.1797861005220;
        Mon, 21 Dec 2026 05:50:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ceph: move the MDS reply result clamp to a helper
Date: Mon, 21 Dec 2026 14:49:56 +0100
Message-ID: <20261221134958.810317-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

Since commit ec8d583469ed ("ceph: clamp MDS reply result code to the
errno range"), ceph_mdsc_wait_request() turns a reply result outside
the errno range into -EIO.  The async create and unlink callbacks read
head->result as well and need the same check.  Move it to
ceph_mdsc_reply_result().

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 10 +---------
 fs/ceph/mds_client.h | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..0325c2a32245 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4065,15 +4065,7 @@ int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 
 	/* only abort if we didn't race with a real reply */
 	if (test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
-		err = le32_to_cpu(req->r_reply_info.head->result);
-		if (err > 0 || err < -MAX_ERRNO) {
-			/*
-			 * The result is server-controlled.  Values outside
-			 * the errno range are turned into bogus pointers by
-			 * the ERR_PTR() users among the callers.
-			 */
-			err = -EIO;
-		}
+		err = ceph_mdsc_reply_result(req);
 	} else if (err < 0) {
 		doutc(cl, "aborted request %lld with %d\n", req->r_tid, err);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..af261a4b4a3e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -654,6 +654,20 @@ extern int ceph_mdsc_do_request(struct ceph_mds_client *mdsc,
 				struct ceph_mds_request *req);
 extern void ceph_mdsc_release_dir_caps(struct ceph_mds_request *req);
 extern void ceph_mdsc_release_dir_caps_async(struct ceph_mds_request *req);
+
+/*
+ * The reply's result code.  It is server-controlled; values outside the
+ * errno range would become bogus pointers in ERR_PTR() users.
+ */
+static inline int ceph_mdsc_reply_result(const struct ceph_mds_request *req)
+{
+	int err = le32_to_cpu(req->r_reply_info.head->result);
+
+	if (err > 0 || err < -MAX_ERRNO)
+		return -EIO;
+	return err;
+}
+
 static inline void ceph_mdsc_get_request(struct ceph_mds_request *req)
 {
 	kref_get(&req->r_kref);
-- 
2.53.0

