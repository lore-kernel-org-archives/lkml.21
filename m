Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596765;
	b=b/Hz9LaeeQCrY/I09iYyyll2OU9OO9cRMiTEdVHXF74QsV94FFY/QM+kwOmqM6IAMMa9
	 Hp9onIMvh5AEs5JfonLcxOz6J1HuUbPTX3P8ra92bpLx1BvdhsC9jEo1cpwSw/vMjjz9o
	 w93pQCCopzfqlW0sXTd9ooRJcPsKe2VWyGTZMFHxaHa7x5wvq1vwmLWflE+MzMP9g63vb
	 arlrrLKbwxZTN6mX+e4DHdg61rKU3d8qlI7G0nAOvZUlWMar7fhYGpKYtTNiKxXstN3NF
	 0aTTCI1YAyW5Eb/imd01TJ27AsT86EJtUmL2bUaMjqJCSemuyN2BOsBGsqKjHqoj7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
	b=hX6Ui6OWdP7ZcMQL94C+fgSPrz3SKHIOuc/FjaFka/Xjt4ATBW5NzI8CFGR/ZKIYaH1y
	 ItjAVCr5o+IvmpkEL10abGiNCQ8x/K0xag24qJDeCtI44QetRH8FZ+w0QLshjmXwTo2u/
	 TNvO6tva5C8+TzfRdUxveL7tdVSl1zFiTFYc6QMCH4T750C5Ndsnt46iM07/gqRbO1gXJ
	 BkqHfpHYL8VSEYFSlgWeEIfmICDp3n294mhsCTNAcgQjH8OiiFzATgZkzGfjLcLW90uh5
	 jSDen5uVZUlyQxjrpbOw3Ws4zF+dIX2rZR7OUTcyjMoLAbWOOm3PdVM3nFAYHrOXoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MP+kvXZS;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E7E60A5BCE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E7E60A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MP+kvXZS
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso17570105e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596763; x=1798201563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
        b=MP+kvXZS9OJxkg6hrVd9DHW1IZY5L2FBzLetXnQPGoLUhgBDHo8w5YXEHUx4XbqtBB
         VmR8OUCN0mlCO8utJlABbEcNV9lluchhCGwV3PL8OIEfosq1hno7i925D22adZ2pdKbZ
         Zml1THFMzBgCX33Wk1UnNt+MzZufq6jLXUbydw+er24NcKQZoVswEG1s2UDGsRrMLjcY
         7VMqFSdWXsAOMnbbjpwpnVie4ZukttL/fm39P9r3CueEZVyONvbVtvO2dZ3ZaFzy6DAW
         Azfhf2To+RXvdXRHme98m2VLiezCm8Z4bTPsXGtqdgLWatT1xJkKs0Or53OoIWv75Xur
         Lqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596763; x=1798201563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
        b=iXV1Bs11xYdUrQyu6IhmStbrVoIJEmrho2mhOfSyckHPxsFBg4a2O2OR1ga+ZUbO4G
         48GIF1I59GQa1nX+NiTIuMpjMRE1Jz/Hb7xTcN089/uWq1GxFM35BMCuAV3QW6NGsqdK
         5bCD3a1OCv7q0LSLQPYQ6XDak+Fas8dGhm/jB15CTiClD4Cwn2LUWz//4CJ9BTGjoM9T
         0B1XNRx6iEhTN6zXbW7TccZ85Qk5uwySMGMznC/3MaxagoXoBuOr46iimfA6Sazj0Kcv
         O5Rw+uaAJvevrl2WR2fHEl/1TMkVBebUqr48EcH5ppoTSfVGOcalSR2EZR8QXZQBZlkv
         nptw==
X-Forwarded-Encrypted: i=1; AL+hErG2yUKqDdIWvvK2NVNI3R+pZFoxLAe+CGclzs9lbRdgEGV+YhLqC40Y7mzHbKNoUb7ot7hm/zSYNVPiMpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvp/KkikOtSJZE4KUNGVUFAIqNtbJns52YGtq4bZR5+1RIMThl
	fsd91wIsww0FF6853KlRGKNar+tWVkax0IXmMSjXPzdk1f02WTa8cWW4WT9njC+7KZ4=
X-Gm-Gg: AZFdTZfGUSZWWH/5RdsgNxzNIctaaelyrZ0IIIlIXPI+dg0NdwxBhDnNWDlAh7/0XEx
	i6Av+b+gD4sCVZTsWOGxwgLRky8j8zClMfPkvDJPa/qhMXshOfJ+uIw66NJCqlewzToE2BrfDPC
	uWEOEKJBYOW7EygNO9y8wt//UxHdyroqJQxzvRWUnRxvyDo7N3S2DTS4+c1V7xq3B/4FU8R1amP
	ncX/47oQ+3EC8HKL4lfYncT/UHDNO3d5x8wwmgRt56nnusXKaXjDp/vOJHVNpvUmhMr+jIjK8Eu
	feqMH10BYv9vW3avZZrVfeXFQPZq1H9iDvDazTFLXJY/TZMU92Gj5aTPBKCrCx22BYfNxu9WqVS
	iuc9eUbRCfPIfpFH7xT2K+26nmIXAdCvFIzqHPr9sEJ2hOC2uvOCnwatNUYIylURPSok3EaarIy
	HmRVLT3a3Z0xkaUQzOzeNnD5e+9hwm67D8ELWVMWzou9BKAQ0RMZvz8NCaMaqgHBaqpRqNP8HXu
	5zce2jmFCEhBpCFsU46ysN9wDNHEiMg0ur6iG08rP6maeq8rvOefiS1HRk+SSGy+p0ogUgUiN7C
	caZli3x4+Y/pHtUigimTWYxdpyPq/45oGo7VuR9DccT1hb2ALLmplIkNQbsLqG+zlW0FuGQ/oKO
	sXczuy+RUwIBIp1zq+6DU5qIWPM3tUvXUgrSiVU+NOZw3MfL0peQ=
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr32704225e9.9.1797596762958;
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.02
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
Subject: [PATCH v5 42/51] ceph: don't reconnect sessions when the client is fenced
Date: Fri, 18 Dec 2026 13:25:16 +0100
Message-ID: <20261218122526.3429257-43-max.kellermann@ionos.com>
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

check_new_map() reconnects the sessions of restarting MDS ranks even
if the client is fenced (CEPH_MOUNT_FENCE_IO): it has been blocklisted,
and ceph_mdsc_close_sessions() is tearing the sessions down.

Don't start a reconnect if the client is fenced, and abort it if the
client got fenced before the connection is reopened.  If that happens
afterwards, the teardown closes the connection when it unregisters the
session.

The same applies after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN and leaves registered
sessions in CLOSING.  Check for both states, also in mds_peer_reset().

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- also after a forced unmount, and in mds_peer_reset()
---
 fs/ceph/mds_client.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 88fef3436ab3..3113b5409e56 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5498,10 +5498,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5542,7 +5543,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
@@ -7471,7 +7473,7 @@ static void mds_peer_reset(struct ceph_connection *con)
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
+	if (ceph_sessions_torn_down(mdsc->fsc) ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
 		return;
 
-- 
2.53.0

