Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839584;
	b=x9ujSvMw2x9/955oTtRt61CISxoFcEfZGNvMPbbzlQonAK5mDlBnuRAhjSIzUYl7R+NV
	 V1fHcKwcge6POarKsyKolT1kLoL6w8uzJx5bpqcsXShiHKkrN/fJbxFn7aBNvbrenW0AZ
	 yPTRdw+bGxyLKf3xLCp95s8gepPG3bmUez2jqr3pFc4lsnW4SG1SGTh1gLK4dS7+b1CcX
	 7lBQ4ss6A3naRhMmstFYDGO8idEsOXb/0JWhj6c0tsZEHUh7CX3TF5uS9i7vW8UTHNJKx
	 e7LaG53yMaYoMctdPb4mFDcItVE002BSOVEqZEFBdXVEAVEMq5QDU/4gsSA3iJqOcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
	b=kO2ISreK+fTdNjBAt+CAryUccw8IqJhO38hqp9DMl4LTO4BxZvaBAA2nlFAZgDK5jc2D
	 VrTqgAPvxTmEy9+dB4Lwl7HSRFWOvFA/KSxzHyQ+fWCfeMJ7f3m6jJ9zEIBpSlAuTSVqe
	 b/1tlLNNYB44RnOvLT5PF6TaQVr1MC6pqzCsVGgGVlt9bltYuJTop98CdDmsByoxFcWBg
	 p3uJ5GPP80tHH6eMFsGklxI2zDt6eExKv9QiKHSqI1A6Lf7FKHLxUvnxmC1V608G9yghV
	 tLStMrV+AhG5L+8cUUuNYrosVambjFtM0KBFjSkwyA8ry23c62FMhiCr61a3+4VayZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A1xZLR8+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8C46073DDD
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8C46073DDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A1xZLR8+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso453100f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839582; x=1798444382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
        b=A1xZLR8+ed9vzvDUnkKRfF+w3ih7SUShP7IvQTI9apaKsAHytOd0OaYPWTIc6kMFeS
         Hs4Z1drNctNYUJ8Xwa86F6R30JXKyhaqPkWO8z0kSkVit8yZZdU9mZZYGPSzv6hHpCY6
         5ouC/OF2WrroftHfoL8nCkYaiAtDkBFPeX6WZuVy/wFoGVL39/UhlHQ/zJbsfdUnwsg+
         699PU7rs9dn5CW73Aaw2ZOt5XyvD/QtsgiXJ4vejBB/IltsQrEwGsuxxCjVlVW+sQpH1
         0oKG7sKGgcxDluYy2y+KLaFh1EP8VdOy+pRSPnBagSBGmcyHzaJTrZzw8aZuJ6WLs7jy
         GZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839582; x=1798444382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
        b=kSXADt9hDHLAm8eXGnDEN3n6dcdHvxJd4AyCIYK/ylUE3scRn8jgsJgnyZMzAmxE8T
         A2M8GkQqtOZQz/EL7VOBUp40JrpwlCM7J8EL98R6daNHm/msLYZFsgpjPqSChNF02ZGb
         xydP4/7UWM6M/rKSbyQp8zbfLjrpRxSZg/+7kazH6ofoD9XNeZbed9vA0JCkxF17lvpn
         SSrj0sDEHybdQV3DtfsyGQN1lAFegK4/HhoBa3uDb8iBrxpNFLg4TsOqks/JR6eH8q/D
         diyB2LBPu+5zeosg/0sKT6ZZ/2eaJevhbAUk36afYslpZRtxzFLYtaJtrO3/elTxywBA
         dg/w==
X-Forwarded-Encrypted: i=1; AL+hErE0eTktKmiUkf1Lk8wIRHlu87foH+iBZiSiM4gfTcAkDNuTF5Bk/s5VUdhUJ6M8SD8fG6fU/jiJVGsVlRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD7akiPq/rnr/Rc+tzJi3F8aRldoEwu38iX7aDdT77X9V1Px7a
	7KSGB5QHZD8q1di6whuvKE8J7IVsSqRHEpdM2snm9Kcl9rahaeyC6N0p6w1M2CkAHOs=
X-Gm-Gg: AZFdTZfS17e8JrD0+m0EyLAHDoBd0hbq7YuKQ7CgQhfDaPhrY0fArjpicp8SjdEMnsq
	kopWuEh4C3+cZ+RoTDv85a6BqVxnJiwDnhpACp9RBuMagB96pxal2wFC7g8D6UDoODPakdnkxoY
	RNSHjSHICwPrHxKsfHiPcj/bcWkGWzqVjrcG6wgLvZw97bm1OrrzRgld/rNvz7QllCmOZsroeuj
	9rzxujg6a8B27bD9DOPKobCN5pyZ3fdA/TH5muBhMdfq8gnugxFbOn5uIubXnpkt7xW/jyHEQhN
	UXW4DZhP8WxtzIbjxrg6DekkWZ4DqEI+mjqw1FMNYdWWnzpzOSuUiemRWjazfC1HhMs5hXhNcQM
	XVfCTGq2BX3ZXM/k1yv6rVw2kGWLnfvJXhpSOnlIr6N1eUH02cttTM3wNGoQ4X4supz85akI29A
	owD4dZ4tDm1ziogtkkGZzsWrYYD4HJ2rY6wE8s6q2GAQYGiNs40lq5xJeXswlzmxgdkOSAIo09/
	DEpxS4u+AWRr8KSHTM41nBttMflRhQPBMoozpPCdUzFf+sMttHAR1Fnd1TuO77vrFw28D2Pzo+N
	hE+azlAkmJmsezcCtipllm3Y3D9ejHz8LjfDIpTs2JMZSNQfRMilUdoG0W7UWhIjoanKljDrz0D
	vJ62q1nncNFiGQwYedsLdwDfyepOQvlUUQ5ltTDAYySCQLX4k7A==
X-Received: by 2002:a05:6000:4d1:b0:4ef:b417:8a8f with SMTP id ffacd0b85a97d-4efb4179cb1mr4318024f8f.56.1797839582614;
        Sun, 20 Dec 2026 23:53:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 52/64] ceph: don't wait for closing sessions when the client is fenced
Date: Mon, 21 Dec 2026 08:51:57 +0100
Message-ID: <20261221075220.308494-53-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.  Wake a waiter when
the client gets fenced, e.g. a failed mount.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- wake a waiter when the client gets fenced
---
 fs/ceph/mds_client.c | 8 ++++++--
 fs/ceph/snap.c       | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 021b5b39d2e1..03e4750e481e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7129,11 +7129,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..5e406da276d3 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -930,6 +930,8 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	 * fixed in the MDS side.
 	 */
 	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	/* see done_closing_sessions() */
+	wake_up_all(&mdsc->session_close_wq);
 	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
 	if (ret)
 		pr_err_client(cl, "failed to blocklist %s: %d\n",
-- 
2.53.0

