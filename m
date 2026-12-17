Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526833;
	b=pOdaieig31kDXi2vYg74KKwwF3ZMzo+fU4RlQiJ+rHOUOibFNz1zQ0GXecJ4NskeBD9p
	 pQ7jnbYg9dECFdZJBgWx+3r87pihxqWqbGRU6XW/yTdd1evdTTT9fH42t50GX1rAuPybs
	 rAJPLqKDzo96/E8fAUtr/oC1xS9cYN0YHjYPS3nAF3aTGVJ8eYDsugBWNzILPeWkHYj3v
	 u7Y6BjHhYI6tFhXwAa7G5mMv4iTQj2V0tl6/PdkvGZDAnkOgoM/dyFcQ719cQ3DOBk6cI
	 LU9HKw/xkxIQhZgBEAsglcJiMvvFM502Dg2W6ShXKxjx7zgva9PVbKU0FgxiwTs839Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
	b=cXxBUyIp9xeL8X2ZyWHuqoDhmRo/gL1yUob+lBM1X9icKobsc/kpQmt2ULd4FdaFPZJO
	 HW1nsYznNROeiEpjZ9S2PxSBfu2yun8vvipMflNTPDTtPDXUfBlvuLlhsmZvylgHDJwG5
	 3Fyos9+yhZZzaOPvpD6q/OyHq/fFpULOXcb926TyIRxO90vyzIoW+/OoUzsQiBDjWDEsx
	 DH/kZFzy+xgTNdfQPeGTOhojpGgbt79wB4viwqYVT8I/kUdW5ZKGt9C9610Lre6pnCDtl
	 3S0UEStBqtvgssWALQkVIHz4MRAxDy+TL3PWbB4BVqPNN0vGPZR1Hu9OrSUI+ir7J7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EHWyLc4f;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78707606F92A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78707606F92A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EHWyLc4f
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563160f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526831; x=1798131631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
        b=EHWyLc4fhv7LnkYGZHswiD5DknhLlA2TaIKWrdKsHHOgAehF/W8lXWosbsOXzYaomb
         2p/e65TkLZuBKt0lZKXKZbOx0Kq42RaKkq3GjuEYlSwAVkwwSKpIXuRC4UWV+Ft38G0c
         6x5Ma49YRwvgBmftwCn2pM4rdg5t4f78xwmxiSHwylyoK3hIUaBpqUtira9OMS42FGLz
         T7ccUVeDpWb2ejp9p/CIXyNaaGcdC6mNHu2Uwt+PCyEUZN+loQpyyoJDlKYD+zQixeZu
         4BIgyQgpmJ27NOWR/Y0fPoNVuiiHLyfg8FmDXM4iOycyJceGdZ/020Flih5USmBtMLcJ
         y+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526831; x=1798131631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
        b=ccrMkmdq9Za8Z12lul2H36A7Fznv14MhGfbZKV5Y7f7fegZGUiQUovAN4MyxlOlgFu
         NVNbVv3MFtvn1sHVsLz+DSO/YqqioUar+JECUkBYJMhfb+z9EpLXCsnh59ajEgtdGrFD
         i9VkDGt5Xw31Q3e8Js3MujcrNdC1EDYd6/ar4p4BNTPkXrZ9BgwCRI3KClMNV8JrCpvc
         e60JzTt4ebzppmcMuwlj+5hZe9AtIu+sE9/ollSr+aSZHm7vABS9Q2x9FW5JZeA3hV5Q
         1Iz5CJHXKYNV3XPqeBsbhOeIXjxOL+oGZs3OceuFjdCsoc63VUFMX6Jxb7aQLEwpzCk2
         7pVQ==
X-Forwarded-Encrypted: i=1; AL+hErHJgvn6MjWqpZT36xATW2lGrUwL6XSbtaLuID7Sk//ja/aiCh+iBYoTWj3tYRiBMhqEOnPfdyidku6FB3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjO/F1l00KLNZBR1k4DmvFPxsNXkIoYdha2c9U+J7lQXXU9uvy
	ZvuvCh1Kqy+rq935nqCDM0REnaIYX5oM9ZmsYGSItX9pLtn3fUSnfpH8vrd6rDuMhLk=
X-Gm-Gg: AZFdTZcqTuen4ju+1amadEKpF9Avz6HS2JMI/WL5TKBAyTuOtzk6M6MbK0KdmBb/wt1
	a0NZApSVleOOupTwBxK7I0lRinH4sBsEoUUP7m5DmHOzAnfhzmPBhOoGHxl9l1WETbyxJTECztb
	HWBoHVX6K/2W3K+4XGS3Hc7gt3F7WbxXY/T6mH9tej63h0W8uV2Ucwg0YcY5n9oJiSYTKWl8dti
	5TdZlEjj9Ldhz8fdixmZltCShnz/2xO6gBhD83AiN9Dcxb1uB3jVp471aiGbJAo6y7BCmEsdB9V
	eUakCbJD7pftJvafVMsErsEgHYSVT+DpEGZnT1Eaol9NVJ6ePgS7lCBLOp66cnVSCcRcywbYAvH
	1Vdv1BNsOE/IqF4Wr0woZBfS1vbxBtlfHrEcxYD6rIS0fp+Axp8B0BEsembiF/bxy4elRqGVB+/
	DtOQdskewoaj7iYiz/05zr4Mxz5bkTQ4gb042e1Y+PxEV5Y/GdL3XeFi+QT1HD2KrXNnNItUno0
	5lK38rPr/kYp+gn/Dz65X2BQz3A2dLw12cNLNJc6tMEfeBmWpVbi43iN+GXQI/nhPrLb3lpU6gy
	HNnqZ0HV2Q2FIret1T/xMdNSDz+tf+Va41AUSJG3I4ahdnxuTV+guwkDDTJx7lNy6v4j9UIx44k
	Rf+qfvH1w1j2sU2UqR9mmWVXeGlZK9ujKrCUV6wsIWfGhfT9QITE=
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr4561078f8f.25.1797526830915;
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 33/43] ceph: don't reopen the connection of an unregistered session
Date: Thu, 17 Dec 2026 17:59:45 +0100
Message-ID: <20261217165956.2732454-34-max.kellermann@ionos.com>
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

send_mds_reconnect() checks that the session is still registered, but
reopens its connection only much later, after releasing mdsc->mutex.
ceph_mdsc_close_sessions() unregisters sessions, which closes their
connections, without holding s_mutex, so this can happen in between.
The connection then stays open after the session was torn down, and
the socket callbacks may use the session after it is freed.

Check the registration again under mdsc->mutex, like
__unregister_session(), before reopening the connection, and abort the
reconnect if the session is gone or was closed meanwhile.  Also check
that the rank still has an address in the current MDS map, as
ceph_mdsmap_get_addr() returns NULL for a rank that is no longer
present.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 10bcc614f86c..3af299939841 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5515,10 +5515,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5641,6 +5654,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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

