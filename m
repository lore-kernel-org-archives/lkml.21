Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596749;
	b=BvoTL8v1V4YwzwzGkiQkaA3MmxvNukDH/bP9bBYdW9B7LHFRKIgF7bsXLID9kDO3MYaE
	 RUVpXhkhC1vsay0QKuWf4MQhMUcCofVK4k1Cr9kEtSlPIQOXUvcSgbQLBkH853H6cEcYM
	 Z4KmCF1Mp7GwLJjoQAnLf+4AEn7gb6H7Pr5dbyR/BUquCreGCHAOy9AZdfDWpYbJ4ClPO
	 AsdbWhykhrJrTWj/3AwMiNChXy15bqH3Zgxm+Mtu/dmfo5hadBfEq5c/6ZgrSp6FRo0VZ
	 6dXb+h6LhcswekD4Ti/jMHTaSt18swopAvPtax0oYNTaV3qcVObM3ivr63AwST/R3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
	b=y5teDKoQ94Dvl9ZpI8wn+LqT6KQPrVpDMPmHZay343jD3NSuW47CleLoVc5kUA+JimMq
	 /ODNEn4lPETJmVKoQCoOCn9K7DK6+y3KAI5aJN5QemNSgF3Uo5dJNHI9Yy6JUVnGpugey
	 55TvYxvEQ3ral10ZVpjjw+iQC1P2/jtv3sS4yCHijWFIZpsgV9k60b9dNB7p36mCpBNRs
	 edMHST9s+GS9OaMta2T2eSU5ThNNDdXI6v+2YSx9m2WNsekm6tiZG91ri7gtvNoTkKRAW
	 HrcgK1CCGbSaQ4l63RLgnY/Zkb0SkafqULCvZcVeFT3BEpE0+I4IlDAlnn+hQ4xSqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cG18O2Oy;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD49F606B898
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD49F606B898
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cG18O2Oy
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so328495f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596747; x=1798201547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
        b=cG18O2Oy3gC5kZw1d2QnCnPSqzdi3aHdxD7t9GjUkNl+49+34EFv6ESUfjS6o3d7vU
         M4p2YK1+dpVm68ogBRh5/TLzqMhYk4ZehrJ8gitxbubBiuU1R/UCDNHWkxOviTdZs51B
         V1cnTlLIiFvtrEPW61B0LWFBEj+WYlPPDt71FkztoWp0+jNF8hpsRXHn3oSzByCLKMqR
         1wuyxSLnaLXlYdVeUEOu2wSfMobQ63OL24MWJ6VeEQwvJguR7fAMnte2ytZpjqjPsqIY
         iuTAfH2Tz8db/Xe3w2A+Y06OcdDyDd1sKpYHgmoVA//1FM0jfgylqUfimgMeuGDWHxxg
         ZNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596747; x=1798201547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
        b=X4pBd9IO8VzF4/QcXjp7hCtTpns9NAg07vJqvs3hS7jeQYotGYQEPXp7++8QGn5ADr
         vSU5aKbdO1N4NgWdDkCKf82k3xQr1B2JGJ1Xwwib1EYeP67SCQ2wSbSTj3jNhGSB+zTs
         hGDozYUtlxzKWa9pVqvsOiwy+9aywoLRVzwN0qYiy6QBHhnHT7Lgm5qw1VXLkFci68oN
         mPnq+Cr94cIsNmTtj2Y4iX0v05l+LzXydwhPep1Xc5QX+DrWf1qQYkwchwChN2MOBBnG
         ccd4Fqrzu0Lx45KdyD1fqKgIE9hkfYkOV1yTEYoubLPEEdgAbW/MUEuqITLMS+tPz+aJ
         g/lg==
X-Forwarded-Encrypted: i=1; AL+hErFypjsVpcRM1yQW0vkr+/SkUD7Ikx++I599E5zJwQl3UdLFYc42gHHkHBmBbn3N2W2FVkiOvwozfZRSIuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWTu+v8KQYYluWgWFNWzfe8t4mzGX+YvnUe8FJ7NyEZAafcUnG
	bQII5eDHfuGWWjj3izEVr+bqm01nW8Y5/T1PhURY67Z/CyftUcIp1HRTmUMMqnBDkW4=
X-Gm-Gg: AZFdTZcsOQEwTihjiC/FTpCL7z2zCHApuuFcyjV8Dy5qSBbcaAVvMyp8ySN+czGsLLg
	KDNj99wq2ae2AhoawycYRVGeyYaLXk1s/fYMztfq4XUZzfl6PifA0wvxkVLxuytdvG12ri1y+e6
	TS8FX8It+e3kV2rsnuwi3OGWCT38fDKD86TJDZrfJFCoIRoqcTWGKTpcGs7aS98USeiBFN0eCbb
	hEnQhKP4BTUuhJeb1RFQ2thr8OUWvsm9etMpAK0yvsvL4mcxoMRm/ZxBjm+YHh3YOMtd+nvWgfJ
	MybZZUxht4+56uweBBiDCenejErsQ6BsXjVqh1spxomSTBd64ULXBCe4Hk/UuyfxdCGfqX3qohE
	54XX+ETYyi2YXu8+X1PyH6lvb0Y+MEuDOkmLMkPYNhW/hL9jIZkROqnunqSxdmI7DyDmNdlaS4l
	3Bf5sfmVggTX67X7jfRJaOWhOfDSHjccmEawLPLw/5gPfCSZ6VNLwv449YKBr7+sI9QBLdIy1nk
	x2619hUzpY+43Q5/sXNMnAkKe8EruXDKhDiTegVtIy3F5GqIHxeQixmXHipbsf0ol01YicTM1Kf
	enGMCdyq5iTr3CGOcjI5VIEsIZ2GZ1Po7F6bokt8CgzbdnOmhOm8abizIPoLXhBF9dAkqU5thF2
	Ze0kQ7mI7JrXbX9EVmEqduwY55xpHYsxL+KG7SoG8F0kYLo+8k6Q=
X-Received: by 2002:a05:600c:524d:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bd9e13a7ccmr89143965e9.35.1797596747413;
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 19/51] ceph: drop cap messages of sessions that were torn down
Date: Fri, 18 Dec 2026 13:24:53 +0100
Message-ID: <20261218122526.3429257-20-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
index 85512a9a5d23..eda5b6c53ee6 100644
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
index 030238d3e62e..a1bf966b1aff 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -634,6 +634,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

