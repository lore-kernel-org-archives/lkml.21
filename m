Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=yLNvLSkJzVcmDNDH2qBeWEhlOwP7HFV2JH++OIT/KxMgttOfSpRChFaanDo6zrhmwuoE
	 1+lH5YbE4Nzp09U56zPFu6jpFcR44CZSeOCC1iuMGjjGWvjh0qVXaiGcBmSZjGyj4oWuP
	 0GAYfzd6H/Y9ZpTvilWivapOpi6gQiLsLdefEV03n7Fxmi8yoxlvPnYcO/Fm7UTt+PdIX
	 PjQfxN9HBbLonLOWMfbMWoRun65HJErK5ItORJ2PwcMgKYqHlqrA0FBDGS7tb2IENELg+
	 jS6Ay91d3fCDp9JAuh3AqrVDsiY8a8eGQoKwJmtjPgI/gLtAbPQ9m9reo/DYCqiOEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
	b=D37ukFHxROsUw52uaG/0M5xmBjnxZsgt+IONW/dFvSOy/gWS4n07Sj2/IXswTN6wQtQv
	 fyoNHeuTAPHMn6NtplKxcuA/P9wkcv0si4TEoQe/07TjC2K2fAALkdLYOVz1oA49Sbb+1
	 NppMYwf9Vj/RNDJ8EFXDm4scEljjL32liEDgjwqW9KLQDPiFz8iBqqQ/6z4RutzH6Ulrf
	 W6RF3X9G6WJfUXOR7ij6iGgdc+UOxCWIkXoRCWv8sLVfBwoBIZwz6Q2lYqzOV2mqhFN+T
	 Jgv4+Gja88Uh3+ksWQ4W6vb7JXgD8pOcDxO3Q9DfGoYfJbxQgyrkL/bWr8QVMqjSyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bS6h7CQg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8C9606A6B6
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8C9606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bS6h7CQg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso1353676f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839566; x=1798444366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
        b=bS6h7CQg5veKGo+1K1OCSN+1e1+VR1gQLNZuCpgkKXVs2U5WvVb6WEY9oNfgIXBbAh
         M46tqAc206qc4sGorMpW7b9Ju7p6t7lJkGiFBQiYCWpk6zhRlx6QMYttFA4KGxJt+8Ki
         KdLiMvk031O2SCbhViRNCi64fKLmTRV9CIZxYMw8HmGVnh0oWtA/E8tVL1JUQcPkF2xT
         4NT/susesc/0C206GirtulCDQREfZki4Ylq/cKTrewY0c74rAhllUbVuCGpLodU0/uvS
         UAuUf3eEalrCmBbS1ff7+iAsr5nfCKJcsOYZzI0it0/UmM3i5IGGFC3LIUGZ37P9AOuE
         zzTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839566; x=1798444366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
        b=WFzgalS6gjRELaaKBAC7Nz/Z+DFZwsWzY1jQUjU7xzhzPFeM1Rzu1IrPFi+P8oLeZC
         I4t9YKZET00Ld0aDwE+SoX145/Secwqw0UXv/ulTNkocGdIlb8VtHD+t2GgftcWyQaAY
         KMzGpgTDYGvezHgtKeTEv2VDh392+gu2ngs7bvB7goeigAtcrt/++J3bdNYEGJ6dqF1p
         /G60zOFqf5EJf0KcVYwxoADmaFyuFkL76b+KDKQfCOuqkEyRzIIBKan0/KlycKBqiDma
         E+AefDJcmwbbRBm8q0xPk5KSlWy722RBnkPZGt4zv1EQsqyZk6IaoRT7ASaLqfm/+cBZ
         I1IQ==
X-Forwarded-Encrypted: i=1; AL+hErHhou0EBadx0nq9gEuwRm2tJdoUvCTISLX8LSJmDiH2QgSehx9Xmm0fxA/NM56YFAlCdkzRp/eImShH7F0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCy/68U6CMsae7bu/vM2yNrHQPMmF0ZsiDld+5/NudyVFAC1h6
	CUQaKG/a9WgQgl52nCAOoTIzaBow8EhyON5X9/33c6vk76+fgRdjK5f1J779ignbKbE=
X-Gm-Gg: AZFdTZfiO0WxSwJPNZQBaKfYNq4tz25cJjnSgWshpJ8VZ25YNOtV4G4XyvErr+m9AaW
	huLDIQFtTb5cFwNinrE8Ra161lD97oUi3pc1xciSgyJzLkMPNYRntZNJTXwtw9V/ceQE3qM5Mud
	KKsK1uAUtdoZxH3HYLcHfwbIyH3qbjKZJEH6dYRV7Xd0pVudxsNig1Ayc9p4IQq3GzrZ6NFOJpX
	AwpizbsKJumPMbdrZ+kDSGVksUhLnsjtyz8sOIlZtA3w35lt62/LfMfLpvb17kljwaXctt4wDsp
	6sSzcxqsJVfLXm8oEmhQxLUwa393SybikOH4ooAwBVTXcbYUzDooekosNMDpRuON3A5HZeAL7aU
	L2OzXyz/ln2nwJhiiUkHod/EfBwJY/kOVP+VCHVxDIaawisCdKqpKMmkqJ/HHy7YP3y0w7ia7TI
	0yh4AWiFW0HNkgMGT4EwcyHSKcwZwLdSqdNKkYIP38b+8XjnVG39l/4xoeK5f+JcqIlLCeOkmME
	VgPHOHBgd+VghoXQHgfV4tmDTMahEC8MTYtRwZXT/VUuqTS8UX6ThrBnDs6tP1V+xRqwqdaPJWC
	f4PpoRtSOQpGt7OYnQ9Cp4sfE1izIkp/eWk/Fktv+NEyqZTSKIyvQ7A/iSSobuJ3QCc/YH1UVEV
	K1bYl5AfOFAVCvRNwg59yBhdGXcA6+9dERdclZr9KyQo3NCA2MQ==
X-Received: by 2002:a05:6000:2302:b0:4ed:43d3:56df with SMTP id ffacd0b85a97d-4eee32f1af9mr9991668f8f.20.1797839565816;
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 28/64] ceph: wake flush waiters when purging the cap flushes of an inode
Date: Mon, 21 Dec 2026 08:51:33 +0100
Message-ID: <20261221075220.308494-29-max.kellermann@ionos.com>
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

ceph_purge_inode_cap() removes the cap flushes of an inode from the
global flush list without passing their wake flag on to an earlier
flush, as __detach_cap_flush_from_mdsc() does.  The ack of that
earlier flush then doesn't wake cap_flushing_wq, and wait_caps_flush()
notices only when its timeout expires.  ceph_inode_shutdown() also
doesn't wake cap_flushing_wq afterwards, unlike remove_session_caps().

Detach the flushes with __detach_cap_flush_from_mdsc(), and wake
cap_flushing_wq after ceph_inode_shutdown() purged the caps.

Fixes: c8799fc4674f ("ceph: optimize cap flush waiting")
Fixes: 5d6451b1489a ("ceph: shut down access to inode when async create fails")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- add a Fixes: tag for ceph_inode_shutdown()
---
 fs/ceph/caps.c  | 3 ++-
 fs/ceph/inode.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 7519fdf7e2a7..452b00f99e19 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5550,7 +5550,8 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 		while (!list_empty(&ci->i_cap_flush_list)) {
 			cf = list_first_entry(&ci->i_cap_flush_list,
 					      struct ceph_cap_flush, i_list);
-			list_del_init(&cf->g_list);
+			/* the callers wake cap_flushing_wq */
+			__detach_cap_flush_from_mdsc(mdsc, cf);
 			list_del_init(&cf->i_list);
 			if (!cf->is_capsnap)
 				ceph_free_cap_flush(cf);
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 91ea0d87f9d0..c3cc84637e8f 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3474,6 +3474,7 @@ void ceph_inode_shutdown(struct inode *inode)
 	 * instead.  remove_session_caps_cb() does the same after purging.
 	 */
 	wake_up_all(&ci->i_cap_wq);
+	wake_up_all(&ceph_inode_to_fs_client(inode)->mdsc->cap_flushing_wq);
 
 	if (invalidate)
 		ceph_queue_invalidate(inode);
-- 
2.53.0

