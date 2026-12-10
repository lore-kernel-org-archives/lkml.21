Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910413;
	b=rFsihMbPXPyiB0cD45EiRyzvRZjjKINmpCKCQBkMPGx9Wt20b+haYRiqxRyvf73ottXn
	 84nO8u7mxMsC9r34dC4qoP5on63/eDDowAsZujlwBgp1X3/uxnZqWKjA03/vIEESXfnz4
	 zoUKjZ0sTLdH1usIj3mGzHIAalTDQFseQJSWlGoOf5dgedK4oDlDhgqLe2a69QKjRTs57
	 BtAzygn6INrGXujeio3Ut7GTyWnQG4PXNGJG/Q4BUeR1n+hKC7fOjSNRpqcqRxXVo1anY
	 pkSWEc6avZDK/XJ/3tqI3Vvb/1NZOz+4Jd9m/eEay7fFLyvNZhHGIeycspXsIrknRLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
	b=pla0zadTzVYsHdMmT9037P73G9OpT9v1FYo0tCbRAHxKpyQEIBxR2ndXxng90Rw6Lfmi
	 Llpa5pnKHG0En9UqIF+9uGHZBUmWkBrMYuHSYYRgdzCHV9cZ64EbwLLSeWS++MVONE4cU
	 Y3BI1qHhAv+jy5z/5EkeDWcDNjIjQ/QeApnkn8DMZi/KasIZo6hJHsJG7njh+nrQf9vDQ
	 Qp/Oue3sCtc0OeIHABduEZKO1d+rPiqJj2E7Eqvaz6vks39U6oS43cWPv28t3b6NKf0AO
	 5NLpna+EVGb+Cuq8ejQPnvw3UjBaGJRzXO5JxiIQ6b8m7lAvDvOIWrQ45v4Z/pe1qSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ExAeXtff;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D69606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D69606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ExAeXtff
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1324575f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1796910411; x=1797515211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
        b=ExAeXtffCtNvbUI6jewyc8EzD8MkNSeJhKkYwIQpwhTeXLhKgDRK+TQ6M/o/UW29zO
         0cLBo3MMONykPcRJdfhcwK+4yABvyFWOlQtvZZpoXtMQr4pcEJkiCdFwMgE3d7q1gZd0
         6ppQmH87NAEYoS8m3emZv5xhUs+l+nBQgf4ZkmWdPkR5X5QuDawV32uNLIw2nhE87EdV
         1jvBedUI6up5MtNXQFyeAOnGcgGA1SNsui9LN1Hw1EH9udYpUi6J1EURM+avXdcgtZOv
         eKi4FjJtAzlaIn9d8LmNPEq81Kmg2c0ptOPWsrs5aAQaYe1Ai8J4MQXYQJaWV46eD2EK
         Gmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910411; x=1797515211;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
        b=q2PZ3880DsNs67RCNoc82/LDhnUjiJXaBI1racl4fbE4vbH15ezixPxLJZaWm17uXa
         1aldJgow9ISmFhQKgLEn9AKRZDKIdQxzcqtVj7qUde5Al0slh7jFxDQN6oddEelFM9v0
         oETsD1HOl99CIAFSTZGtJ1ZO1guDtrTQSvmME51PbZGt0L33T8gIvf6Mcth4G/1fVKke
         kIHoQzIwRWSBGZkY/oAigwvE2COufFIQg0qvFFBIaPS8TTXb9mx3iatTUXW9PQ70XxSx
         KyKrVzZV12qGyl1RF0DH5Jqrp+pWOBbNt5q3OmQTmZ6fqsvo9Ahobpm5dBWyQGUsll7R
         KlHg==
X-Forwarded-Encrypted: i=1; AL+hErEK/YW1ZUEBkWQ49sIkKt+1tGZahpW1HLXxEspFxGjOPh79EMk7EJ2boxks/zZE6s2bRscHWMnNsLgAxOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oz9e+KWN2GP4aWT+kC5hF8maVwE/Xt3sQO12CQNHu6Eq/F1oV
	GBb6NbWv62ntbPJUGncgMpE3kGZzNe6gRh4JDY0TYBPkjpktrGyYi20Xqou+8MkqCFk=
X-Gm-Gg: AZFdTZc5GCykLKZB6hdC7sE9nLYVYuDcVihgxcuhxFUPsCWzHzO+JVR14ByO+QfYUVH
	lsM4Gs3eYuXSZkw83ugx/OJSZWvXuSsuQLWe3DvUV+khzvTRCfxUqiAv/oxjFTLQ+h9QUBUnFYR
	VS1iR/cAJcM5tkLXZk1fg2WtWMhiS/e7dy5a70XLjCBTGQNLIpsR3IhZpzTZhancJXpzcM/A8rr
	k0A1DRyDIlPdsYHUPe2d09xeG6f9sQdSaEJkJModgaBxZKhEqb00GPba5odHSyS9wKvCawsWN9H
	q2o1n4zhYl0v6TEihkkFw4tw5OIXnEbaTbjxdl0IxO3+QZHr7HCWEmhtVi0hnTji3phDD/3P776
	eL0yXq+Uw+4hg8Md5DzXpiWIrGyJo/6Nr/kmaHpkzBzT3bksMclCxz6dqtTEF1QukmBb9kNNGPo
	Ox6+z8rhsNObDFHcCTQR7kKSfscWprROXkZJxRMSIlyY9xlqb/BCXyEwMAvcJbMcOmmRn9YRT29
	zR0rKQ/a6sc+ulIRZg7VuPXnNSKlaevH0bZ8yH+RL0A4QlmrRkKmKSRyzz/ROtPZZ2QlER5Iasy
	F70+SCKrJ5IL8d6OmylutN6sFAEk3J5jwc6Ut8U7xtFuM2GoSk3ElB1bBDVwsBzaQd+ZLg6PpYc
	MwZlLNeFxAvuxyIgmuLppEyQLR4pH
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr102581915e9.4.1796910411632;
        Thu, 10 Dec 2026 05:46:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b341sm13390628f8f.30.2026.12.10.05.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:46:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
Date: Thu, 10 Dec 2026 14:46:36 +0100
Message-ID: <20261210134637.2780469-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

num_split_inos and num_split_realms are decoded into int.  A count
with the high bit set moves p backwards, so a corrupt snap message
makes ceph_handle_snap() and ceph_update_snap_trace() read before the
message buffer.

Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
for every op, before taking snap_rwsem.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..479ee2357870 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
-	int num_split_inos, num_split_realms;
+	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)), bad);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)), bad);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		split_inos = p;
-		p += sizeof(u64) * num_split_inos;
-		split_realms = p;
-		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
@@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 				continue;
 			adjust_snap_realm_parent(mdsc, child, realm->ino);
 		}
-	} else {
-		/*
-		 * In the non-split case both 'num_split_inos' and
-		 * 'num_split_realms' should be 0, making this a no-op.
-		 * However the MDS happens to populate 'split_realms' list
-		 * in one of the UPDATE op cases by mistake.
-		 *
-		 * Skip both lists just in case to ensure that 'p' is
-		 * positioned at the start of realm info, as expected by
-		 * ceph_update_snap_trace().
-		 */
-		p += sizeof(u64) * num_split_inos;
-		p += sizeof(u64) * num_split_realms;
 	}
 
 	/*
-- 
2.53.0

