Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839563;
	b=fdbPoo6ZaEzvNF7JamJKzBHaaJdPziXoHI7UIB2o+KP2oYClhKKkSxOVud66TwsKIYo5
	 pEJohbGeZbkGoPiPgWs3a3AaTWBDN24t60za0YB3kW4H97oulxKdUGfN9z+lm1z4S2QkE
	 SffNcEmA9pPjzHe9sAPA10QglHMLBHNdx5XAxAyXOMejuNKkEEKMIlEfpXJEpNC2V3BlM
	 GlnZGIKb5RAjs84jfXJD6gKnSYNN3YwNzCsTCVX17vKnMmR9+Zq164EnAzo8NH0EsK+QJ
	 bJoA+gVnlOQNLJHwiMqw1VPyR+7cE3njCgsCkjhv/hP4QSg3IlGXellJ0Fxyaq2QcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CB4Hl/gY2ZOhIm6yNiq52iHVLDzE+PvL2b8BMUf7hKg=;
	b=1E69zkUHwJT2WZN5aYoNZybICSUKzqsNDg+5qsVILV7SZggkcK1nBrkCCJ1R37l7LT+V
	 nl7H3ueu7RbMLBMnOhw+wmYAv/JQgfK35rixJWrQq/QHTFJSKDBKcce289PRdGFZVhRoz
	 Pif8rZY+9G8XwOP0xVyct68sHohaQCpGhU0xaEn6dy2m8KUkmT/bmp0qi5ahajKEzd1gT
	 JLVZITnUcsSv/35kNvbAk3v/WwFf3qmcwRUhff/TEJNviw5JXmZxDm0Sugrh/0X3NOuYB
	 WcsoOnPOnPMt6ZoyhccUqzapmVVIinL8dro8HfoZd9VCANRQGiTsLZpyujtR9LLQT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=alEd8KRe;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E546A606C855
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E546A606C855
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=alEd8KRe
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760347f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839561; x=1798444361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB4Hl/gY2ZOhIm6yNiq52iHVLDzE+PvL2b8BMUf7hKg=;
        b=alEd8KReFSXAI8GxUdT7yUtJYwDr/H9fkeJPzSvZbwsMtKzhQunCO6bPuGlZVmJbZj
         u2NSl0ItqLf4FUeAixzuT+9chYB0YqCr3NZQxxpE+kCCVWySnCk/I29uucnVQSB3/1Xb
         hRDQpxVq68DL6w1vUTCkoLCX8FZ0KpV7hzfkuXxAd5NSi+4CM2mtbLG5iuQb7uLBpk6+
         9lGS4cGtXp5e6/qk5Bf4k7FWu9hYJIHKc/vGDQI2RQxuIgd36GosuCz70AVssmlQ9IZR
         vfVQ7eyTPFFXf3lT4JSg+ReRstyV4QD9iEQKHInN3YjJWC/7lnUSo2WQKHIRjjjFd0Us
         caLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839561; x=1798444361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB4Hl/gY2ZOhIm6yNiq52iHVLDzE+PvL2b8BMUf7hKg=;
        b=twN1bqkduXYSq2rkbLyA51IzFvx0lfkhiIdZoqFMtZLE5sWPkUyk78FOmq4aBmXJg+
         fJXpykH3aX3coPvMp8c1EUOVc3ZifoB7rHSvU7cPZyNnBIu/BdxSdL0Lnpd9v7cNt88M
         iVXzEclGxTjSw2pQE48UnQNzzy+GaKSGbrtUDa6D5z0gAInjnlUsLf6Um6lsqM957ROh
         QVTxc1I4EipUMUxOY3GawzORD/4oOyOXZbxtZiuQeIPc4E2b3oCR2dLnQU3t9Q5HmKzk
         T+y7kO4NJY1ahE5UAsdQv9BVYdAWDPWYS7sNdqsupxNwlp3ev09NwNEXiBjITn4bPPX2
         fymw==
X-Forwarded-Encrypted: i=1; AL+hErEx8iXl6CZCOkfiRFMbGSUi09UuDPRz+rMEATzIdCSBQqd/PoPSlNe/YTNL1mEIW8L427lnbQF2yPvNfi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS7F1qpYyOGkTYNKXTwUH9kydqcXowZECRMR/t1GlUHoaPVzPM
	0cd7VtFitg3ATFfMV9Np3QHD0gsGBnKSrK5uhSa3ZQz4fMEEblBOgGpCa8DC65V85qc=
X-Gm-Gg: AZFdTZdURRRij+MCzCyQSC1yZb2teaWqqpfH6ODwPKSEvzj6qQtuG39fh3PnxKywp5D
	ewGseOpGlRxVq/6BQisEhsnqA8qBWGCshYp7kiiDXmQWmm7p3RRcrLzu9eUA64jmMivmA/1afQc
	C4YaNA81dG1Yx/u4B5hQSi5Am96618Kkn64Jyg0VIF/cRKvRs0DWOdUdMCmW0IurLuVZctA+k51
	vyj0YKkZdjHFErzl09lbHrtZhhxjDKDZFoB1Rntlv9Jr0nYv9Jlt+yjfZjokr71MFjipDNMdvl6
	cfXrs58aofdVNAcrWHTq1gl7gKDSe/5Jiafs5fTzdtSLq8ddLMyLDX91Jn7vojRrqZmokP13nRU
	J4RI55AYNyjTlFd0urOUg+jKWPAhEos+NUpkHSYyu+xSMcJ3O3vG1Uu4IYhMB4Hbm+37bd4oea/
	eZE5NB7HVx51jDpBwBCK/S5UwKVbt8egbOmWUy+Q2CpPgcNC7anrQtR6dv9dE52qMwF0OnDiVEe
	H6rR5V2EepvR7L8YtNc6jbaXN0EPGAYc/R72+ABhsaVdi1ESNIEs/8CLKNP2zYVlWlJMfXb9m0d
	rJllZf6o7Z5T/mAE9lel6jxikuG8I06BG8ogLJJAC/s5rFpcINVkBEYbkgEJhz8KpuUjbSMWuRN
	/v9OP0SbX0JJGze5BhzP1Bvd2eGS5i3jzX63hju1LAMjwXJcaOg==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a6 with SMTP id ffacd0b85a97d-4efda14d5aamr2810353f8f.13.1797839561361;
        Sun, 20 Dec 2026 23:52:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 22/64] ceph: drop cap messages of sessions that were torn down
Date: Mon, 21 Dec 2026 08:51:27 +0100
Message-ID: <20261221075220.308494-23-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered, but
ceph_handle_caps() takes s_mutex only after decoding the message.  A
teardown in between, e.g. by ceph_mdsc_close_sessions() or of a stopped
rank in check_new_map(), unregisters the session and removes its caps,
and an IMPORT then adds a cap to the dead session, which may be freed
while the cap still points to it.  The same happens after a REJECT:
handle_session() removes the caps, and ceph_mdsc_force_umount() later
unregisters the session without removing them again.

Check under s_mutex, like handle_reply(), that the session is still
registered and neither closed nor rejected, and drop the message
otherwise.

Fixes: 2827528da003 ("ceph: close stopped mds' session")
Fixes: fcff415c9421 ("ceph: handle CEPH_SESSION_REJECT message")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- add a Fixes: tag for the close of a stopped rank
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
index 2311d804334e..4f6bdb8935a8 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1110,6 +1110,25 @@ static int __verify_registered_session(struct ceph_mds_client *mdsc,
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
index 4a59f11e3806..c87aae55cef9 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -637,6 +637,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

