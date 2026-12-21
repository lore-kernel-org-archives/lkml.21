Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839585;
	b=UHBUCu9zuMl6Q2/B4C1YWdq2X8ZyfjOMVXlnlmEYUNO9f3L7fymoUXX6d7AoJQKrJFum
	 gKvMP8UI54qfiz0CcaNOlVTncxz6MW9spc6kfOOdsq8aXsFk47ox9cDypL0kcau4fXc0S
	 dajWuCT+ym03sW7IYxp555QbNs9SzMRvphZGul+l6iSozvN8Q2xpfD1cCAgkAaDQX3M55
	 IdZ9VjO/cDwoN+ipSStYPKDub4RF6kOjifDTRDBvTAzokOKfgLfACoxvzGElX4W9OWNCS
	 KLPc2UGEcU7yywOmyG2kl+vV0hKli/VchTk9WgWt9HWyPvHneXkH/K/Ury4oCvCGclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
	b=wX90mnIDy27H7No+w0/JhVKYFzsiUh37+ZqQZpQwpmjzknyHWSd/k6YoRswr8v57zjjk
	 PwArc1YydrxTq4Nd8cSbfRC/sr/XB7aC9APX5SDp2FqqHBYhBvajbdNrz8vPw9NmELvTc
	 XC/jNXp3UskntLtZfaF5Q5YtJQ4oyijEga9p0dHFNyY7EOC/VmXGTGy25SyMdTuDAOCBJ
	 O0mhDtgMW+cyc6WShihvCemSFhleZXMKWvpQh4G3yp9FO+SZ0QJxDMUAWfeAGzfC3hA+z
	 wqrUUjBh73h3ZS3DPd85BN8El6IlbZfm+jvAJZHc685FnG0zBPelmobgMR/wYYneRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ByS2aO7b;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E3A6073DFB
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E3A6073DFB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ByS2aO7b
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso847521f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839583; x=1798444383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
        b=ByS2aO7b6RiV1a3XuckfMdFzOnm4OXwgdmlJEoJpwTW634NWlc/7gF51sDYpqBrcSP
         RZK3VBn0XibGtqUX6k2ZVKjT0ImoEh0LEsmkpG+7JG62qP6p7JmJHE+x2AB/f9S1Rb3o
         GkhuHk8uwtTc8RZEm7BJNk8cplv83AX8GP1hpZ41y6ZLaU6R3WRIPzDjU/1itZvYoBSg
         AMe+uDLQdQP6mABJHotNq1/QQ3c+Oj/YOsYpPGte+J04NgHPf0BaeAJa3v+h2+zwc1xo
         gUa5DnSQoui4zz4ktkunLM1Rnakbwd6if/Tsd1K7suJQwqB73lszWheknEg06tPhbHtk
         tPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839583; x=1798444383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
        b=yc/o/+FvyiONfvQdgnxsxLlvijKKPE0llH+6vVDYXxHBQDOlPZG4M+ocpPms+JX/wM
         ceAK0Bao4UktCwJS/zWaysMs6GodNHF37B9YQ1qmOjIBOT2907sVFN9OY/hRgJU0ewkx
         yuATVN3R/gJwTf7ePyVES3/Z7u5rB8Rjiw4LJFV40P/0tjci3Z7xWTGYDihnmL8kpvtY
         B0/9gW9/FTukOf2G3KKNN2di8VJCARA41i837ZIj3Q5T1m3XxZA2GMSaMGhvFbE8fYJI
         RRdZ9XG5+L2AlztsvWmDR6tq+ikDi2FwOGLeyKZuqr4WXCdsOWB2Mzv5kambkvnRc82K
         TyeQ==
X-Forwarded-Encrypted: i=1; AL+hErG/52zs+XH93qrLB9sGyLUnvFXFxMH+JCGAO6oKBm3v2dmB8rdL3TvMi7/q3lIi55VSrJL7ANOlTLBC9PY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcjimlCFKAZizcN7sXXask7wv6OjKDjwH1MQqYQt2xQ1YqnalP
	jdZkBjgLsJ3tI1zumn0VRz9UQ1ivS0MjG1PW7WM/Lkdp++1M6rDwSHzbM419n5VZ6MkL2kEgHqT
	dLv1QIv4=
X-Gm-Gg: AZFdTZcn3zKTQPn05qtaOrnR2hqZN6kiXIc1kuEGy0+M1XiKmkoCs0WhKWluPb0oBcl
	y7/CPgVodOFFBHr4KqyVdciXu19W11yOIqeFbrFavvyGNt2HdEnsrqZHau5S32VAWS6lcXqoIwS
	6kj5Yc+Q0k3LbjUHW/4W2VARM8YOZWSyemT3zzAXEDIUMdvV092EEghL4svqPWuDr4aTO1pDydD
	np8mgvwO5MMzUQsfdNJ1coPDaTIm/S3LbxtL7CJegE2A7YSNeasmHw4TozvyeNAphE+w1iA72+A
	6aT4LCOhEpwNI61rBUUGAoBi60fCUhMux/tQ7IoRY4IhXFR1S7xgKmpc7XDR76avmHTeq+WPhQb
	e6TYPCnavifOQz5omNSEcJz0LP6Dj4GtwSZgt3BfPqaL/i2DNO4G/2PPBXbGFVX1V1ViRfKmbIQ
	FecvVmQEeD87Bex6VfRx6cLNS08C6jLZpEL8OaN948XWjlggGrQ0r5lyBDW7XEykNah0VLp5Cos
	V9HiDbcMwfsCNUMzloWPQley2TB8xTLJBzHue06mqLCUW9uv4DY9KrOiJrZU/KpgEVYZo8kyhjU
	Enrq5J+6Vtt3Iv2JFcqhSmEjmyvvrXM8vZ5vAi9c7ztHWzs6dMrhscOTyFblqQSj21n9lP18vbg
	pKqnrLoklfsxWhPSZXrIpkuFO+e2Sw6JOVOu6Q94o4A4U9CeF6A==
X-Received: by 2002:a05:6000:4206:b0:4e2:720d:e7fd with SMTP id ffacd0b85a97d-4eef7292d3cmr9511881f8f.45.1797839583294;
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 53/64] ceph: don't reopen the connection of an unregistered session
Date: Mon, 21 Dec 2026 08:51:58 +0100
Message-ID: <20261221075220.308494-54-max.kellermann@ionos.com>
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

send_mds_reconnect() checks that the session is registered, but
reopens its connection only later, after dropping mdsc->mutex.  A
teardown such as ceph_mdsc_close_sessions() may unregister the session
and close its connection in between, without s_mutex.  The connection
is then reopened, and its socket callbacks may use the freed session.

Recheck under mdsc->mutex, which __unregister_session() holds while
closing the connection, and reopen it there.  Abort if the session was
unregistered or closed meanwhile, or if the rank is gone from the MDS
map (ceph_mdsmap_get_addr() returns NULL).

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 03e4750e481e..03df4ec4f409 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5568,10 +5568,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	if (mdsc->fsc->sb->s_root)
 		shrink_dcache_parent(mdsc->fsc->sb->s_root);
 
+	/* unregistered or closed meanwhile, or gone from the MDS map? */
+	mutex_lock(&mdsc->mutex);
+	if (mdsc->sessions[mds] != session ||
+	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+		/* not if it was closed meanwhile */
+		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
+			session->s_state = old_state;
+		mutex_unlock(&mdsc->mutex);
+		err = -ENOENT;
+		goto fail_reopen;
+	}
 	ceph_con_close(&session->s_con);
 	ceph_con_open(&session->s_con,
 		      CEPH_ENTITY_TYPE_MDS, mds,
 		      ceph_mdsmap_get_addr(mdsc->mdsmap, mds));
+	mutex_unlock(&mdsc->mutex);
 
 	/* replay unsafe requests */
 	replay_unsafe_requests(mdsc, session);
@@ -5694,6 +5707,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		      err, mds);
 	return err;
 
+fail_reopen:
+	spin_lock(&session->s_cap_lock);
+	session->s_cap_reconnect = 0;
+	spin_unlock(&session->s_cap_lock);
+	mutex_unlock(&session->s_mutex);
+	ceph_msg_put(reply);
 fail_return:
 	/*
 	 * Early-exit path for expected concurrent-teardown races
-- 
2.53.0

