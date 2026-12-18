Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596764;
	b=OCuOBI03y8rxSMhxq+Q3m9IP4qkd2aMdH+toupRqJxJ8h3W5f/pggRLtRWTLz9/8+uvQ
	 na5UXa1kijd+VBcetB5pu/jbYNQpHy8be72LWodabIcQPcCS2YdTJxSfkjZAk2MPLCcOl
	 gJfZYi/476GMUmcmtjGeoaaoeCunItYtUlgFZO6Q9+uwMAozTa7QwbT0aqH6iwx/jiS1/
	 UpBxUAEKqpsFoYAp6Qkv1G2CtwdZeK7aMgIWIUG5dFC5NTWFQTxlX35431essYbqqjFF7
	 5r0fiuK+Xks8y2qOQoMNQF0CPKMUHGHcv3Atb4EYrbwphpItW6YLjFbKs/t5jFutpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
	b=QWjgzNr7JDklh4sS9xuH7ya3bhToIw2MPv3fJngL0ET8jOVtoW7jflxbQgODG4yGEQyK
	 rECAU3ZU8F7EEpXRUsmkEi30pKaLRGiYAeO/XX6G2iJ4Rq5Juz5Z72A5SDIEOLxKcAV7Y
	 wruMJSDtFd6k6d2c/sA36ZtMool4RfwcZb7HVz36CaUgeCZTXpRjsSi28X8DUM3K+Ctki
	 m6JhhbCnfs2JMief7E+ZY6mAWfgqlQC51EZwjonfJD7vsddAQ9ak2NaHHa92WTAyhfotk
	 BoCpcsvBqWrgvoj9wblHzpAHJ0vRtRakCdLbcZE0ZNdeym/fqjpfjnJqqquukHRohJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A22HqgsJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B365E606AF69
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B365E606AF69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A22HqgsJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13879035e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596762; x=1798201562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
        b=A22HqgsJZjQWhJCpDytVGJ5qfGtr37UcdLIKThqnv7JhoLi8KbV/TKmKbU1nV12B9A
         27PYW6w8WDrPEImw0xagn50H5SF30hU/JHkNZr0ZYLQVo0Yuzw2VUQGxhXjTjh9s1P0Z
         2lf0YN0cNvZ9gtEBRm2+Z/xLPAY47TCWL8mO1UXjBvUR7kQQo8hCIZJbbBwl1F/pv41D
         k+6ZEX4dU6x5bgDY73HTo/5c2gLuatQZob20665uGcklbZ+uEjmyT7O/wgRS8tDQbtS+
         7Uk0mj8qZmb7lvEhTtPocrCA8a4IUQwv8OuGbJLZ32A92/4qokXo19Czf1QEyaqI26d7
         40ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596762; x=1798201562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
        b=JiJF+HGvpZwBpel/RJ+2qPWJvKphytox+WbrSwKial0CxRbhne0IyyNVVf5BJ9ZcDS
         ZgyhjG/GSiCOj29qrPF42bgRC/7Inv/vf+qiGkeHOnEjLaL25QA8pK8LSWBWBXBgMO0v
         e5teru8kAk3ETA9s84xJK955rDWCkqsDg+mzis6jFGdqvtd2eN2CJvZixHLby2mpQzZu
         8XiPHhNNbazJev69RuO2kPLB84CIipQH8agQ+O4Oy09c8vi7AVmEfwFdiAHFYn5pZ3r7
         +JeXmvOda1W3B4B1kAcCWs3edZHyBb+6h66Mxs6bnAcn5ncWkpWZnAsxfgJonjLPTsOZ
         R7iA==
X-Forwarded-Encrypted: i=1; AL+hErFs4L+BMX60HQTfNaWeFyUhrSzhToZ+QUaeF87AGUM1hNawz3PmPGQm12pDW39KpiHCaWCY81jDpPqJAy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEovhK2WA+hWlt/Qaiifv+k2PmUAY9PkxMe9X9SEbWm3AS+YBen
	jRUYwhFLODNKIzu1yYlMVhCE5L9Ke3CAo6dOYKRiz1+BTAdL6F979nT0P2i41MYYKNs=
X-Gm-Gg: AZFdTZcXTEKmbelPZeNtLl7ZXMpZfPXCe82roWUXwrfpDAhGcPOC/G5XRNNCSSOCo0B
	H+vSMuJRW/kfXNXwtoDDs5wvRr7u6RXOpTJfftpU8HFeIHP05MOpyLWlq8vzBX+QKqnxFguhQDW
	Y/Q4B9ZHtK72i8lsrr8kZm/FCpCOBdmQcoaLdtZe3LTVM2LFVT+/v/54rOCOVHqTl4BCoMwTDZH
	hOqiVhvT5CMAwf1ZhsL1K2eQtWcdr4JUoyTOaqSs3cUYDB/lO3+IuVQag+fYzA79A5ocsHo9TWs
	sZmOfL++WKEX9A1N2zH3W/MaGov9xse5pKaYKvgNRqYIy8PWnDmGsz7oIDr7CY7RXX34s6W/lpv
	RKYGB+OIMM12If656UyRSTmFvl7qGzd0XirabsvS15Gxe3Y5QHpYWlt4851P0GvHcOVEjW/7RrS
	gdTP8YmZ4dXrYxHTS7m8ZxFLbIKoQIOi6nZEnRzKeDlPhfCHBt30KIEADDswFSGpaMETgw/6WM2
	KLje2cZTf7FCzXqljESlWJBeUYQNDynk36+oLFviwXwDbEWQH+9SXKm5O04X1jt9pS78Upj7f/i
	V/8lH7h0IijKUZu6M5TTIaMRyo+z7GoKAhNRRC9RyKl/HDOhY0xhVe7h0lRdK1rvANnjhpvMXnT
	UF2dx7kUf1+CbWBIpkiA0ryoecpRMrGAoKcShPqHjDLDR9czMSsw=
X-Received: by 2002:a05:600c:474a:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bd9e0cdd55mr86567325e9.20.1797596762284;
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 41/51] ceph: don't reopen the connection of an unregistered session
Date: Fri, 18 Dec 2026 13:25:15 +0100
Message-ID: <20261218122526.3429257-42-max.kellermann@ionos.com>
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
index e1a606fca949..88fef3436ab3 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5538,10 +5538,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5664,6 +5677,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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

