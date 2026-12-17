Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526816;
	b=Iowc2/upxQoxfyCR/thl2jSHft2Syd3At0rMp6uLrrXvrVgv0YYxIV1v05m/kdAwyEZW
	 0xx9CjBQXWsrax5sxcYfYF1XP+CPY01psP6LgUWMzdELtjHcDpF/fCApoh6IlSTOSLQLn
	 sK57K9QsRmqMSyOi7yhHobPNPqkytqArF5GoZACaDw5dZq9qrEVQtHFq+3TOfXGKf8a5L
	 /iOsemi3FfWpMcnUAaceqlUpsubVuXDGyQCXk0d/RcVMlGQNZW4JLtVU8XcVkdx+9R2Ob
	 zaZrFH0cD/UYHC8bKwJtl3XoHWTqCqbUlbXux+mD5S4RiX/PS5I9PMLFULqHeuQCm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
	b=Ckd5k472klaflwvFHRnbc5dxVtvlJzIPr3p4Sh1HOlqsMZVpBJd/Q2QPjZ7ISHY2laLP
	 XKTPSxrE//3ABNe0JoYWtFR46PthzLnl84BbTCyToE2G5/p7II9mq12xqabtXwWGAydj5
	 QdjjdGO0mAP7mbMZRg0AFq0oj+359SahZVAI7m5s6xyVwS8Cs+44DYjtbuGYvzkdwaI3x
	 KlJ+oA2nLwCOHPFawdDE4P/kYrvV0uKBVBzANpN1O2NiRl2oTuGJDaGVSLu3/nGvotUtK
	 M/EUz//w2COQSxH4GAlkmf/zEgYEiHXE+n2lkxXCNOZwilPWrk22JrnR2F18jAIfDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TEt5rfX+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD3560A6F54
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD3560A6F54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TEt5rfX+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso822707f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526814; x=1798131614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
        b=TEt5rfX+y2cezIdm/gAXyxBmPMmZlaLRq0ZxPnU9rEmofL0Z452jTCA4Va054J8sNu
         mi0QEwW01CoXNZZZtMM+LYNRrr9lFPb3ZR1IJ1VYjLcnBGXaOrAXrr1hCU20JqdId+kY
         dpUCkV+sdJa3uKgn9FfOssslS6zcNh/IUe54Rm1mJDqffrZH3nb4Rle0Q+Kw9qf5OJpz
         TxJKuRLNFWoxzULjRmHuaOb+RHQXPpwyRPKoyclSAfvWf48Fe6AreVFG2YOaNJkBDpCr
         aNxdKAfFuqu+Xq6Lp2nW51nY7stOU9fjVK5i3emL7dW+cTOo8mCEUJjj64oPYo7A96IE
         d+Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526814; x=1798131614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
        b=KMAWB3dCmmI/wnDMWaW4UkEFlTPJitlwRz7AfldKE7pvhiPgsf2ICtVdRdrrmNWZeU
         j0lvnP58Ml5791mLNQi9zfjzvm0We5Dn2dCZw5OtknMGazDGleYchzKp/73+d2WU8Xlt
         P+DLYasiAOG8PdLoaW03gPeel+PhMuJtOSxfk03MjbQO4XaVLnRjyWOttrhPl6yNmAsu
         CEBri5dgLkKZOzS0j11O9iYgT4qTvBSQjo4qFt0kNF76mjidYn4m3nPCT+TMXeFgrVYs
         w9wTkj048uZlLznxNpwhPszBy3okbg/Xkpd3OlcNKxehlj/nL91uOXNoJsMznvq9zVcp
         SLwA==
X-Forwarded-Encrypted: i=1; AL+hErFda5spvndCLYXzu53KEzBnRVve/KvvKyKuk1Qxxh+dKIH5MiNxmF8GI0KPZ4WOns1Qd33SF6qSiNbjCIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJdcRrRiVRhq0UWjkaq9AArioiqGcKBaK3ZivIXfjLGswcrn1B
	QX7Ivw9lQFJsho5oUDGYgFsWq+tqI33PjZaauNgei0wCStDUGmUbtGABWG0WEXf2cxOy/gYFkBO
	Sall93zc=
X-Gm-Gg: AZFdTZeYt95S1Pm/4KPRN0/QzhWX0iCIUpFuyfEic0HEkOKNnPbqyBnGkrhfMt6D4QD
	ZVExwSNZX/rj6n9wRziRuQvZPH5csxS/7FT0ECMaPvwjiON7/2TZaZJVCQE8GiJJqzd1RhL/o7T
	kVt5nu9KjbN4JujTXSU75BjSbR/px2rVeSpbg5E/gtErlCxe8rgILlBTPi1HaHLj1fW2Q/wew3N
	t3Y64ce/a48QsOGWPZJ0B0wocXtGx/OornQQICpUylaZbTLDmL1q8doZLqjMtXqB5Btv/2MX8p7
	OYGMc3hDvW1H7CwxFyO75MhhPmTzUAKu0t0ARoKK9iIEZuYIgHTtyz0mS1ZkcDTScLoOmGyofCl
	cs/a9NAA4rGmpjgH4e18fjXsBNXuSSJRvFSOp3i/Wn71hUD0MAUKWYCxSJgryaXayJnLB+b7aqN
	v9sBA7zeV8EKSwHCXrBJze9hXJKn4xW0NL1ZgEEmMIeSMVd9FDLn8Tw5bYETQzivYh+XWsPLTL2
	REW8dyOntc0+ge5tFWMrIFHULLIHwbvaTwaO2KMcckLbLpQqDKK2bxGGLGUb8EhWC2ewZGv7r6P
	sbfV5PhEZ6XKsbN+6zE7InfO+fJwMDeyIE9sA6d/b1X9C2cF2sIo6U++8VX29xOO0gLIpp4RU9t
	p51dh4JzKhnAqCIDt1NZMbqQrjzEg+QoEKe6DEArdz4dCJeEDPOE=
X-Received: by 2002:a05:600c:c173:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bd9e0b4a18mr36644375e9.17.1797526813895;
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.13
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
Subject: [PATCH v4 13/43] ceph: drop cap messages of sessions that were torn down
Date: Thu, 17 Dec 2026 17:59:25 +0100
Message-ID: <20261217165956.2732454-14-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered, but
ceph_handle_caps() takes s_mutex only after decoding the message and
looking up the inode.  If ceph_mdsc_close_sessions() tears the session
down in between, it has already removed the session's caps, and e.g.
an IMPORT then adds a new cap to the dead session.  The cap does not
pin the session, which may be freed while the cap still points to it.
The same happens if the session is rejected meanwhile: handle_session()
removes its caps, and ceph_mdsc_force_umount() later unregisters the
rejected session without removing its caps again.

Check under s_mutex that the session is still registered and neither
closed nor rejected, like handle_reply() checks the registration, and
drop the message otherwise.

Fixes: fcff415c9421 ("ceph: handle CEPH_SESSION_REJECT message")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  6 ++++++
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 fs/ceph/mds_client.h |  2 ++
 3 files changed, 27 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..2302cef28c70 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4908,6 +4908,12 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/* the session may have been torn down, closed or rejected */
+	if (!ceph_mdsc_session_alive(mdsc, session)) {
+		doutc(cl, " mds%d session is gone\n", session->s_mds);
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 09af6e8ed0f9..7bd1af393a0e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1099,6 +1099,25 @@ static int __verify_registered_session(struct ceph_mds_client *mdsc,
 	return 0;
 }
 
+/*
+ * Called under s_mutex: whether the session still has its caps.  Its
+ * teardown, CLOSE and REJECT remove them under s_mutex.
+ */
+bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+			     struct ceph_mds_session *s)
+{
+	bool alive;
+
+	lockdep_assert_held(&s->s_mutex);
+
+	mutex_lock(&mdsc->mutex);
+	alive = __verify_registered_session(mdsc, s) == 0 &&
+		s->s_state != CEPH_MDS_SESSION_CLOSED &&
+		s->s_state != CEPH_MDS_SESSION_REJECTED;
+	mutex_unlock(&mdsc->mutex);
+	return alive;
+}
+
 /*
  * create+register a new session for given mds.
  * called under mdsc->mutex.
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..ca2814c29638 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -633,6 +633,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

