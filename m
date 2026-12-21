Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=Dk/04hyK4yOUC7xG60vT7huk1JyGmkBiUTAN2HFhBLvzDTtzoEwi52eqHybvigl5xqOV
	 Fh+HnXtXNmQtQ7nVMOqMsJCu7RfLZo/vpAZufC1Iyfx8r3045b+TVd/3cCCbVgu+8BcNi
	 CbgyjnIPc6UCAJwBguJXHJCwom3yZIOs7+sYtlq7O292JIm7BjwE/4zqpu25Xul+Ppcna
	 9QK4TuGGHkYA0XbLdflU8BIeIvoBAH10TEr2Uogch3rghllrgNvKlxVHHSOShkNypEXCJ
	 8g/BW9xfVwpFZATTT0WZiApCZLxdC4RACtj87H0gF9avTAFWyqUjGkYxs1uMhZbvuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
	b=jdJpjbUDlltXf29PejT5/oU+hBTvSI0fFCLLY6Eh2CaECAUmWWQszWmCdlHSjI2DY8ty
	 b3ozSZG3udao7jISkwtCrvFnJUahqWY+dTcP7EY2jNjSIh6zjgiEIPwjP46thR3MuqL0E
	 b/j0jWveeo9i6SPalz9aogF04kNUDQhlOLA9pivPMoqXL0253wOqCSp2Zt2x9xuzwAnfc
	 APckZOuP6o25Hv54vGroW3Y60XrGMWv0JHdNVVsBCgbQJDX02CsIQb+vDGrKSP4jzZDuU
	 O2MVKr1nggdW2LwpTuD42pxlYo7Jir5+qwo+gki1qZbkk/+MMS4GBAKt3DBwrdsZh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="AZperx5/";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A1C60710F0
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A1C60710F0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AZperx5/
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706893f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839575; x=1798444375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
        b=AZperx5/ifLjv2LHmolsZk7P2eaZo2OP8WDKXWqUkMHfN7RCBd4t04AnrDKD+gHSva
         VTVU5Y1W3NOCrCvHOQaSk31sRrYPyRZXd0Dlu2GGK+zp7jYAbdrfAbcMr+2tNHYdGivP
         Lf8uMpio7DZq40S63tA8AkXbxCkiQxRn53Eoi6/HX/dL86DEmVJDTDbcMwNA8eScGyiI
         oMp9ptxtbZ0g7m7j89PzmRpOcJ1seIHXVkfMPfi+1j+wisvdSHuw9xM2c08eqsJLuOw5
         gvOHlOSwlpjpUcZPqV+EZ5J/8dqViBVyr1t/DdFd4p0uIyxXzhXGZ6SD50M8ZDFfH5ZY
         81Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839575; x=1798444375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
        b=qKodwP1Qy1mS0ZiyIXlS2K40B/JyZ90MT62Uq3MEcwPqgVSEioh0TepEmZpPJdaQy8
         kmLmZ3o50yUlW667IRqChWc4pFlX5E/q4xyXvRQKp/FU23EnxmtaL9o/qK1fJ0l3+zKg
         g1Am2CgMUoBS8OHgOkyIOLoaeJQ5T700EP0Z2s+mnEBHoLAa2+HkjkLOHnIbplyn4mK5
         4lCU1YeVgETnY7Sa840Do1RuQTw9Dszfu21tzLbSeTc57A0+cqaHbYZ0uqOtTa/6YDiL
         CT1NOMzsda9jqxOrv7ZcPBdyP/nVs6n5GaxHU9a1Ci4ikvtGyPz19EOT/uOrrhu4nsAS
         yLlw==
X-Forwarded-Encrypted: i=1; AL+hErFNtDaWCbaqMoTWkvMw0dyMfqyda4c7S3pTGUW8CFwYlZ8cV2d4g72gfPgHPbxuWRB1lAOFfie4jg18Z28=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxptJnqgeKbwqAp4iI0lxwBdEPC/TuXhRBsLc4F1QIZKVNH2Dj
	D3ZfW1IYf1rliFOdqy833EWlJ8bxUo6ldlqBTBMumVB2qquOU7FeQqPM1edJ/Yk0tc0=
X-Gm-Gg: AZFdTZdct0bznnNODfmwAV3UM6q875LCVt5PxMm7qTBXArMyTWj6WuUXyD8paoTsqhU
	d+TsV0ql1NqfCX9s3oTcwtHezas7X9uxbfujJ//k7t2VknTuqCtD6Y0a6spmaxQtOIfGSfKbeAU
	2ZYxza2SJYak3o8XM9paMyi6KuBKLiK45K1GQ0OZWri6z3TwTxKG4fTnKnQjMv/5dhfUzFIN5lg
	nADvJrvGrW0B8ZVm6yvSIzZf5hlbIHUtv4Br+xjvrS/dzt378/1bpEye7DEbw46PREoOUqrbLaA
	JjYe9k37htt8DCy16J6NvijtUTh58yuKGYE1UJL+2xflWgKctOEMvtJ84D3ejIVV61Z7xz63GJ8
	T7vjyb6EzJCBnqa+V14ysGT+w85P1HFkfxsTvrimVPWzhaUKCJ4ONZJFk31PEeOEso3qNpxIP8d
	msdxmVDT2qZxrLl/kEiouLO41rm5jMMtcU1ZtSLs0h+MHOQSX8pz65f5K6pmGernhS4JbKTDTpZ
	nxKJToxgmYN1Xb98TIjbVpqymoJXVnIOy6xkxngudzdz4Ncid7ZPloDfktu1Ddo4E3bLRGPylrJ
	plzA9luGlAzk9XC5tHXohIvMZeQrhgirFDCCli66bytF37bUPXTKMFYBA11BI21SXbL78iag6AH
	Nd+9k9/xn3DyzUJHTLUv7dXf6cT7ivMIdAtzoFJ6eEeO5wrCT9A==
X-Received: by 2002:a05:6000:981:b0:4ef:d1ec:db47 with SMTP id ffacd0b85a97d-4efd1ecdc16mr2863371f8f.13.1797839574700;
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 41/64] ceph: take a reference to the session of an async create
Date: Mon, 21 Dec 2026 08:51:46 +0100
Message-ID: <20261221075220.308494-42-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 11aaf529727c..9c498fba16ec 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -786,6 +799,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

