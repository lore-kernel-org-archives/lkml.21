Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526815;
	b=yNmEqSg6rFWQhTSQaB+X/CtQOCuka7iuw1UaQR5ehNQFyHi+RK/nX/Ux0ZU73sPAoaEL
	 0boK5hs/4La0IdJMuWndgZjJQWTd64giAhDLjpu498DsowJmiTSlwG0ovfa7B2ZpcIZqd
	 aTc2hs5Rke+wf5Tj5uZ8evSFqhjf1AglqR1xMqo30/KH8Gq4jcg4eUgSL5wo1O43OyNm/
	 kM82ZSXOzr09nXVn2UvCH4CliZo3oEkhwqR8lCtCuY9xZK6duOY2V0TEYR+4oQ00u4Je2
	 fmh22OOooWyux+iSW1QQIfGOGItZGXfO4QLugbsp39NHDH3pkHUZxdLbF6dlY9fTdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D7sJym1l/WTzv18nhCqNCubA5B9ORH1YJ+FrVx8tjQ8=;
	b=mDIR9lmMqc1WPvg1hUkSKWVR1XADynZh8MUBfHtR0pFU54sXJxWvH3uYTGgiT9dQbYdB
	 XYnFt95spTIBgRRTNJLpM4mqsk1qmXi6DlS7hpW8a+hirwEaWXhA6kazOyxwJ9jrCAeNU
	 BD/snLiiXCbO9xVENRkR00y+Zt++AKlcRpgwryeJf+K6krdwE22yUDqmit+dbBm1umAvr
	 e5zT+YXBrNGPZB/Yc+CnfF5BybmtNbyxbb+wTotUnLNi0ohr9v+0JJzlBfoDeJkNaYkkl
	 0B0CiJllzIZsHzfhQmGnpw1GicR5J8nB/3Qji1ITG2ZncYlG0NapksjV0uRiHOBgdng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YFt2Z+N+;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71BF60A5BD3
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71BF60A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YFt2Z+N+
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso768995f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526813; x=1798131613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7sJym1l/WTzv18nhCqNCubA5B9ORH1YJ+FrVx8tjQ8=;
        b=YFt2Z+N+hX+B9dvzwu+yVeumyY6zY720KOkbzEbHmtmEfM2K1SQYwupWvcT7B+WGn7
         l9Ut/Xtysy0fMsS0fvJgvpdvwRlz1Jj7vjXnUb0EpfR8jR7d/tif9THqxyboDi0pSa1x
         olsWa3F3UVVlYmUuSK1YJqmIH6xZ6ahtD25RSi7pIrezJ3/9meV7y2PJSjrlQPxwPgSA
         hwvwDYTQBsBfJJaErm/1k9s3CNPAFtrRcQR4bfnwFt63skXnG1poCqTy6ba3pGzmQ6vr
         bgZHghPaoizN2E3BJunP2z17zipuruAghby1/CIuRGew/KTbPKhK41ItmWhuD1TzoACN
         1+tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526813; x=1798131613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7sJym1l/WTzv18nhCqNCubA5B9ORH1YJ+FrVx8tjQ8=;
        b=mj9Aajvh1z2A8IDndf0GzHE7FVb+3akvJZeEsxHmNwAlRX3cDuAXQBxhmwXbE+7mfa
         beb+BVxkekyqTvp5ULVcRn2FnEwxft812idZ4p2ve1CQa4R/TtY0FtwwYHIKJTFl0nPK
         Nhbs7u3VppNOpoTvAlBYaRsKkmW15/vCKFLpF8VrLqB/KsrH2x81yztx3G19kmU45nuU
         KK/zYord39qDYfEjSaDH9LruTBpgk6HSAFE4byESTeb7hDTd8uv1l3uIqcPFWz3pfH7g
         aH53wqg3VgQ5gyYNUzXvhDYKg+exhbhRybcHtHNn/9UAxxiVh3p1UCA9W8xRtysrnZr0
         3iBQ==
X-Forwarded-Encrypted: i=1; AL+hErF0Wr3avvQd3JLlE4McYH9FpP+UrSzGfanwr9isjarKta5pdUH8vk9kFoILtlT2PCOZUgOEPqrx6tUloTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO6rY1UgaOSoyT3qCMOuyldoS0ugSo4v/oZvDx234RpHjgCi/b
	6mGOscz4YpXKDb7xrCHpAydhSSF4fSEQhbP0TPdXRaYnjWIcqcIKPJR9vB7ByKi+0OY=
X-Gm-Gg: AZFdTZf9d1XRGQX6Yoy6JVfBuSzJOckgh0+ZtuluAuJuMO5BTkSb/STUaajHz34JRMX
	sFKWUuZhh40ajSg8u5diob15PHyjDzd+QAQrvaQsizxhQVF6qKwPucr/rnE9JFAeed+p53MVf0O
	pgjTl4QYA7zo217E+fjBL0kbxIfVTSKE3PgQRf8ERQXzHpOk+eySldzXpUWyfQUEKnLfyPcnytZ
	k7dFPWGahGkx+uRaf/jbMiZ7HBvo5Xam1MAZZ/wzstiFawUlBoinYductskcLkuLVyFGRZpeOjy
	bf3JAVzotA93iF19eHSlgmPXPE8MzwIMJKryl1k7wJImRQ01LnUCTACG5Z/N9iBCg+/sR383Zup
	NxvUBgfpBzLGQ14ks0K1n8pCHwe9cj+TpRy/hzRU/nrj96K7sgWERHqWX5LTLx8zpTG61xry0Uh
	mpM9DQYbZ4MKn9Kc1tR7K+ZGOqKFhSLDv7Zw3yEE/KDepAwgXTYMHpOpPJNNK03KC1BKSMJySKl
	EvKRvAOHcypsb3XFFW8iAgwX8mYexZdtpevfPig3VWFStuUjdArb12yqG8fydmqVAlDfXcIV34W
	gPw5J5AgWtIpNm3Rky/0/AHEdfg1ghNvw7P7VLL3v3G/dAOoZcbqXh8BfI6tDGL9OPNn1ftECYg
	2F2vRf5oPXgtQfwPbJEnrKSn5OtuyQUE+PmLnMbW6NC5ZWBparks=
X-Received: by 2002:a05:6000:1889:b0:4e9:b74e:67e with SMTP id ffacd0b85a97d-4ec1ebdfcd1mr4582227f8f.21.1797526813265;
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 12/43] ceph: drop a reply if its session was torn down meanwhile
Date: Thu, 17 Dec 2026 17:59:24 +0100
Message-ID: <20261217165956.2732454-13-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it, failed its requests and removed its caps,
and ceph_fill_trace() then adds caps to the dead session.  This
becomes likely once a fenced client stops waiting for the close
replies before the teardown, as replies may still be handled on other
connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex: the teardown reads
req->r_target_inode under that lock, but handle_reply() used to set it
without any lock held.  For the same reason, clear it under that lock
before releasing it in out_err.

handle_reply() takes mdsc->mutex while the target inode may still be
I_NEW, so nothing may wait for an I_NEW inode under mdsc->mutex.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v4:
- clear the target inode under mdsc->mutex before releasing it
- document that nothing may wait for I_NEW under mdsc->mutex
---
 fs/ceph/mds_client.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 480f6b4b86a9..09af6e8ed0f9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4194,6 +4194,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4308,7 +4309,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4320,6 +4321,20 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/*
+	 * ceph_mdsc_close_sessions() may have torn the session down.  The
+	 * target may still be I_NEW: nothing may wait for I_NEW under
+	 * mdsc->mutex.
+	 */
+	mutex_lock(&mdsc->mutex);
+	if (__verify_registered_session(mdsc, session) < 0)
+		err = -EIO;
+	/* the teardown reads it under mdsc->mutex */
+	req->r_target_inode = target;
+	mutex_unlock(&mdsc->mutex);
+	if (err < 0)
+		goto out_err;
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
@@ -4400,12 +4415,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	mutex_lock(&mdsc->mutex);
+	target = NULL;
 	if (unlikely(err && req->r_target_inode &&
 		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
-		iget_failed(req->r_target_inode);
+		target = req->r_target_inode;
 		req->r_target_inode = NULL;
 	}
-	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
 			req->r_err = err;
@@ -4417,6 +4433,8 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		doutc(cl, "reply arrived after request %lld was aborted\n", tid);
 	}
 	mutex_unlock(&mdsc->mutex);
+	if (target)
+		iget_failed(target);
 
 	mutex_unlock(&session->s_mutex);
 
-- 
2.53.0

