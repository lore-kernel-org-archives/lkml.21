Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839585;
	b=X3XORdnDbTBHzAOEt2OwPc7n0w61buLeEnKaEtHwGrUrLWXuWZ7w/+hQtpErClH/3hHh
	 QUUGHmStjxph8UzTjvGx4gnPP8cQ2XEsA/yxqR4gAdb9Ny+jMGw2PFuaLQ7WeCpTCdcIs
	 0q6zbeYBVQwmsIHN/6P4ShKslU3xOr5vIqqC8SM6HCKy9EO7ZXHjPRNOXQ6hnMOM1JOYu
	 6OwJGlJsEBV2/SFDK3lbW8cx0QKTc2IIyYGlqJLjWeEMmz2lc6Ez5QtjGuimMc066HHyu
	 gIBVO+CQjWX7YOPtjTSGeQYO5Hvfr/zcSUgflebXp/LUBhAHG4oyMTGY7aFlT6ElYyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
	b=VRb5oevZNT5JhqzsjiCypaKyaHdgkPnp8A6k/Xz/3K2lw0b+RjKaLvAFyXwtONh9gvXY
	 8Bv1+z+/fRLzFeQ0kTJhroLTQKZhPB++dKY6L4J7QfIKyNxvnT1NdcCNmehDKoeI5uGIJ
	 Tu+aEbYfrbfH39rWkC4NnjQiVkdU6J5O+Udmc3u5FOMHBRzl/MHry0cWppeR5/NZpHFUl
	 87X+Pwjrrk12THUyQjaeC/4lgn88a5tgGL+OQUlJrHvk8UZSdV+Cvv3tNdCkuUAxXbRJU
	 m5ifEwSuysNK8Ni38QjMghNMbbRgj8Uh2Hk/n1Tarlx2KsHvriCSo5RKzBj7ThSclqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=d54+H5Uk;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827FF606B41D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827FF606B41D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=d54+H5Uk
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21988455e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839584; x=1798444384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
        b=d54+H5UkUNOyjE+E6p7t+YxubIyQDzqpJ7IQwtWNXMuwQK19cVC0jIaVRrjHwBrS0H
         1HgeazAw2V7oQYpGH+btwgW/j17LVMfhGft40jOS3W1EXkzG9k8ArVQ8OI0Gs7Nhp6DK
         /xj/+9EoBH4Osv8wfZ8IOb0NjgmSodjK+5WVG7CbbV40Pk8h70X+QYqjHOldcj1p0g0o
         yEQPNe81rGN1aSvaWs9hBLuM2IJ07iAB1MAn7aqKReoy9aNXMdy3NMGSsSR+QzsTRUmB
         yCUSTfpqFwH58H9Kn0ERBA5SQIs9PGXqOZ2Py8+xR1ebpvHr4kulAm1r4Payea1N85yU
         2V0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839584; x=1798444384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
        b=e4j7MbRUsmXdIhHtk4aoQcPB7hjekDbAx9brPrj7/2ZO2nUbvia938OSK4s4GVsctD
         KdC1HdnPOM/Ka59cxud2hzvaTdhXVb3CyeAspCtD9S1mhrRjO+mA36Nckd9JaX/3WPb+
         D47F30omM3BWDMgwUEc8jRkL+OgiUFkQZOK1QSTd83NioBepuuyULouFtwu7qDoe3W0i
         XCffLhQtP3MMNCyU0wBwmr59Z47mJ50W5UrvkSFm6LSdCMFYcahQfZXeitjQVn+p+d3s
         oHtpfeeDOhcQR+FkGqVEIs9+Bs9xDuSCFrKsWtT1ojI/7gOsEi04H+v7/af9pAddyb5+
         vKpA==
X-Forwarded-Encrypted: i=1; AL+hErHoZPmjilay05+kvoKb7q8+dpmUkjbm3+VNCDFy+tj5h8l7n3WcCskGvxiuBFh1LGbd8NfnacTBVX2UBkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBOgvpPCcyJeBGhjdDxjWmdMF5Ccy8yF7mbrl7neYTgskYNA1R
	hvd7oH1UiHBwgaWSE6El94UkokRI8efVXPQy39ybqFjbgV/LtXp6bfQRxYzSY1Utt5Q=
X-Gm-Gg: AZFdTZeNobgQMwojbS1Uw3+i0Kc96RgmiMT2NnAVmJIQbTsV1OJzP4vdxqQyPYsg75a
	Adeoi9Baahm+VYl32ot6mOCzi8ehTO/d9IobmET2cxYe5qtCSkAxoXii1q9Ny6tCObzJ+++KY3x
	Q3rnrQnG8hEseulSRppnJsp9LKM9S+FSTpuul0hbSTNLiQSYhvmWouU/dVgupetft5kmP7zOvG0
	3BSG637kvNPi7mzRUodjf0/2talwbneLmEfHj8mLKvguiNqB5b0XtBlR+QxS8tV5nl+3BX8pMSw
	dTjuEEaftqQ1CjwsHaoL/PcvBWjyl1OxQJhASWWnrZ4Dfor4g1wKxVqFwzFec7KOxX2hthzfWC7
	ywgQvkYlzrT9DMytdrrtJu80yHPm65PcOHKRc7XrjF7247ZzKONRPLFl9Kac+Ildn60BPkwM+ne
	NQOgTyZwF0cleypLH504NFauYnfEDy73kthSmiG+Dm8CdY8Wg5s8KsGY4jgf97bxPx7xcTvgf5+
	zTytpaj+fuDvMcsqVrakH5CSY5cXOobHZZEOHJgHSe7nF9EDHVIkxrPG3tJEHpRkcY2zTDcnMyd
	5ftecxo+xmgZwAAxYF3Oee8VZQhRgg73OP8eH+ufdsZ7SKjhgryuEAnyJ2Pn5RqJAxqKrigrM72
	QRigm2HZzhYA3ZAY+Tx2YwTgIAzhMvcH71+mCcUOxbMKoL3Uxs16gvDkZ+EeRLXkr2mseDXE=
X-Received: by 2002:a05:600c:4e0d:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdb7308528mr83106945e9.5.1797839583971;
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.03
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
Subject: [PATCH v6 54/64] ceph: don't reconnect sessions when the client is fenced
Date: Mon, 21 Dec 2026 08:51:59 +0100
Message-ID: <20261221075220.308494-55-max.kellermann@ionos.com>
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

send_mds_reconnect() reopens the sessions of restarting MDS ranks even
if the client is fenced and ceph_mdsc_close_sessions() is tearing them
down, or after a forced unmount left them in CLOSING.

Skip the reconnect in both states, also when they are entered before
the connection is reopened; afterwards, the teardown closes the
connection when it unregisters the session.  Check for both states in
mds_peer_reset() as well, and don't let check_new_map() warn about a
skipped reconnect.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- don't let check_new_map() warn about a skipped reconnect

v5:
- also after a forced unmount, and in mds_peer_reset()
---
 fs/ceph/mds_client.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 03df4ec4f409..dc87f1d2a925 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5528,10 +5528,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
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
@@ -5572,7 +5573,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
@@ -6285,7 +6287,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 			clear_bit(i, targets);
 			rc = send_mds_reconnect(mdsc, s);
-			if (rc)
+			/* -ENOENT: skipped, e.g. because of fencing */
+			if (rc && rc != -ENOENT)
 				pr_warn_client(cl,
 					       "mds%d reconnect failed: %d\n",
 					       i, rc);
@@ -6356,7 +6359,7 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 		doutc(cl, "send reconnect to export target mds.%d\n", i);
 		mutex_unlock(&mdsc->mutex);
 		err = send_mds_reconnect(mdsc, s);
-		if (err)
+		if (err && err != -ENOENT)
 			pr_warn_client(cl,
 				       "mds%d export target reconnect failed: %d\n",
 				       i, err);
@@ -7502,7 +7505,7 @@ static void mds_peer_reset(struct ceph_connection *con)
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
+	if (ceph_sessions_torn_down(mdsc->fsc) ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
 		return;
 
-- 
2.53.0

