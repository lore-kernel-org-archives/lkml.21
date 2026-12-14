Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246372;
	b=rd1clQ377rL6TRZqU6+ocpywNdYlNSedti+TIVuQiI+N8hwUwD/46db00TBn/Ibgnbgy
	 CIK+NASXOXYb21QP/hJU6QdvSj2IegkBRXbUfl7j4HdZbf5QXHGbg+kjl+fbV1aPuQd9y
	 vCFcIOCYsYBnW2zdIMk5Vvf4ffwNCvOVPMi2HQTGsHo3HZ7e5XREb+sR845pw8RalY3lx
	 d+WdhGyFkaokZl+4v1IjNLvzhpPqgZQeVqevg1Qy9Lvc+9xOmqmGv4BObsy8bCpnWCN6f
	 v98RPNtcZT6tilfkaMWWs6v7BIQMLZr3OhVxZqFUtSdk6A8givB8TmypG4IkfGPvk+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s3FQcvpb6UrvDxyh5bMuWlWS5tmk3DoJCps338kQotU=;
	b=NSP00EvNNyEonQslKlH8LWpV/RtF9YCEdoTzble7TiFBJnq2zJVufvuoCXOZHgy9/WKR
	 aRsDa9sdGLTVmc3StDvjjXKpqKbhtEZCQuf1WHCPC2EaFBT281ho3KQKE3uvqP635/d/s
	 OCS/jaZ/9PqUYF4zOmsoU1SJmUslUhcn0CmhWLH/QeLeNmZZwbpT1OKhG881/8QGtK76S
	 JQFyOhfIFyX4CdK8GfOyU1Q8+pi76LaF37vZ/49K/xhwEAncFVayJa0I2Jd9mYcfzPEGn
	 gflD/hst31kXbFiZ7C2UFmpD/4mY/em2WaDzvu7wDe1GJPwqlz9BJmiUM5O7U4/U38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BKBJ3uK6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE93F606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE93F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BKBJ3uK6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so22582995e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797246370; x=1797851170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3FQcvpb6UrvDxyh5bMuWlWS5tmk3DoJCps338kQotU=;
        b=BKBJ3uK64AQHIAueBGKukzKuLrLjC2/hY8DxFRt3h+VKSFdMLLGYJ5vCycRRFx0O0c
         UmzfZMDn2L0Cvf3XsZ/nSPYfi8fBCWu62eh5JV3bQFa3Xcui6VGvp8GRLn5csJ6h3hPK
         JfEJnh4+l5BbRmmJxWBSUlpVhpZ2aVZT9hIve9nydzztRgwI7kSmlm2iuC5TegL9oArs
         P+Zc2wINfLgHDQKKzxT9N9t8mmwPGcmymMmv++q/cOsRrpRZVW4zF4gnKIo6SsM3vFd1
         Hu/vqE0+uYN3ttbywaoA7c8Bj8C45i6f9CZ0znJqS8SEIxo8rqVyBiCQpgOvyPoaJciR
         740Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246370; x=1797851170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s3FQcvpb6UrvDxyh5bMuWlWS5tmk3DoJCps338kQotU=;
        b=ovtN6B/rerWJSJ6SvG3GEiuBb1kD+x74tYS6RlLJAtHVuJFJvyJW+01hG52fkOnfON
         1U6Kzsr4aNy4OZyrzxA0snBl2hHqpGaDJuw2pKh6qNekenI2tx+G2d2z17/qPMXML7di
         MBI94Qtro6qkpkUnUQ6EeXqt02yFisTodBNUhkYwDQshn5WdO3+zl/reqWbv5rJMUkgv
         JgWmES6qi3IpkE3rCLDKX2bMiyNKkxPSjzAgVZGRoXLktT8NgHsnT+7v283N5H5z3KUK
         QYmVpbCsXD5/m+qf1KIePJi4eYPOI9Yqteyb99ygDEHLfVrfxTZq9BogAjC1FJvkLUJ3
         IdrQ==
X-Forwarded-Encrypted: i=1; AL+hErHNlmsnVsYyxpdXL36F1KUGNserfSF7PmSzmY/7eCwg9duYVvi5iRHrGgb0elJb+sdl/NBekPCZ1cN3YfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MznTT+wkdtJeHagfJ2BrYzc7e/sZcruWgdCEIg4kDDfDz7xeJ
	3f+tnaGSFGd/tRPEU8oVAaaulxokVgLm9ji6YRSDuk9MnGrX+msYV9IefwbUo8V7asw=
X-Gm-Gg: AZFdTZc32wJzPol8QikckwdBDIfyszhQfb3zcMHGbOSL/upLHA508TArTiY5KqH+K0L
	uBy7wkfUS8ppjjEVxDSjMb+7g3PH+7MRqF8TmB08Nhf2f6MwELEKdxUIUaN8WHJ2jpvgdsQ9kpX
	HOl5JYwOeEbd+FddBb9opBQ2uc9rfly9Kku66SyEaAJ7xk7VM5ouCyhutD7O6ZRg+CPTjXCcUP/
	g/Kjbt4AXIdxiwjUxAbkI4KotRqjbwcnqIroH4tITfaRoMsp2c+Vv7iN3lFI0XKhda0/HSjgyK9
	7XcVASGt2PPPwCGUQpAsql1xRLxXXR1krJ+lu+uTEis5ggxEpGqVTlMsMu+80aaYjEDQ49aC588
	Lv7liD71y9ZEesbx+KyodaXmUT1RgSu1y8kOT1kqA50LNOh35tOllsz2EEh6Jcf+Teu3VodAv2s
	foEFDbjOp0deFSf2zcct+FTBPE/13ExhqgxMGvdJknZVkQ+zfI52Z9FtuNhU0nTUXygmQb+1psY
	4boOAFKA7ipipO2EpXUPfTFe0/GCHIP+gzhOzxMlZzuTrVI7USSjkYu5R3NUGzTyr4yQhJ3dwkm
	ISCr0Efr2vMBSsIS2DfhYLJqIZlwgDudfuCCqkZkPPTqYDppfZA2cVlSkpWoOCkCRZz5ED3BvIR
	afCPct2uGD6Eo5R+ANmaDGsWr8S8D
X-Received: by 2002:a05:600c:198f:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bc3681ea41mr97284445e9.3.1797246367768;
        Mon, 14 Dec 2026 03:06:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm231559385e9.15.2026.12.14.03.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:06:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] ceph: validate the split lists in ceph_handle_snap()
Date: Mon, 14 Dec 2026 12:05:59 +0100
Message-ID: <20261214110600.3744103-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214110600.3744103-1-max.kellermann@ionos.com>
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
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
for every op, before taking snap_rwsem.  Treat a bad count like a
corrupt snap trace: fence the client and close the sessions.  Dropping
the message silently would leave the inodes in the old realm, and
writes after a snapshot would end up in the snapshot.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- fence the client and close the sessions on a bad count, like on a
  corrupt snap trace (new preparatory patch adds fence_client())
---
 fs/ceph/snap.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 0f905331dd16..d8903fcb41e8 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1034,9 +1034,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
 
@@ -1058,6 +1058,19 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)),
+			   bad_lists);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)),
+			   bad_lists);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1070,10 +1083,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1140,19 +1149,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1178,6 +1174,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+bad_lists:
+	fence_client(mdsc, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

