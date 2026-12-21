Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839588;
	b=lRPQm18f041fzZjMs3OVCdEVdqrGAlm7c2zVfZXhs7zFAZ8fHv7J6kJ8C3vElwbuCgZ9
	 ZQlX1RKRWIMo9Mkl4kHd5gx5gx0p4XvDDNqrqQWHTH50bBlZQ95MH5euSgC4RbCG0svY7
	 RC64lztHl2dev+FGPo7H5KwmQk45gpeHydKh22T8bZY4s5NCU1Ve2WzuaX82MoLCG1UF7
	 UJQ+wmgqU21/6ztUbLQLtzDfLOfULbmNmdhf62dnDLlPOYDmbxyLC0yk6IUVRJ/YWu5y/
	 7zelY3wM8Ej5QqF5qSe+PIKFw8R009mAYkSNEqzCPN86JGgFFbLiWd2osv3Il07soWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
	b=U1gP1Ic2Iz1w0G9X75ngr/2GBxD/6+swXCi6sms2wK6pwgdHOhDaIMoGia3bFzKZM9Kn
	 4mTR6wxyAxioC6kZrhRCbfv3LbLV/oE1TEwyA40BwmSiBQcG4f7UK1S6UfIL5ojxoChw3
	 D3dsbNXzr6Z5hTLd3/dZwbE9z+0CaPbzdQBHWuF4HswFgqpRyMCPHjA4a8E4P74dporvm
	 QZZDSdL5IyPjcW+QABePKltQghPntF0SxL1HeePbqMuN7EYFNOBJ8SgxIyTaZoDw7dJxr
	 k2RBAN1fG1Y6I2TMwDZDAd75BNB6KjgE0RnOtBgRoXLUGJiTJIshxpyjP1GperueC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TyVzHiUl;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5A96075F00
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5A96075F00
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TyVzHiUl
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efb90d8790so458405f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839587; x=1798444387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
        b=TyVzHiUl//T3BjE72sWh/bkb8HoVpwU1M6ItJjnCKZp+sSNowzzvM1WxJ4PwDEGgA+
         kn53TucDPNxJdF2mlBQOsB6lpxGJZs6+2VuAx3j9IwVUR9scfr3/s1TwNnArk9okRjNn
         XKPV6dF6R+Qqf0xLwEE1ocBIQ8ETOxaxapH9HAUQYYm7DwvMlmkn0F0upd47F78QieCH
         /QYxQrOSxg/YEcfxPFs6AvkAD8gBkAmW9md4WT6z0Pir85SgUooyivqE1c2D08YGQyg1
         PcZShUl0P+tlXm1+y1p5w7b4V2XJHFICv2w29Rg/BkfS2km47nKCDL1sjDTPqdeU3kdD
         hNbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839587; x=1798444387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
        b=b8tVUhhkP9waLMyUxU82+reH+06oHsjHc7bTsoXkc1Fp4sgVK0C5bBg3k3QQ16+7JM
         y5AtjGdx8fjK9bch8nOjGMw69RgMSJ31Bk8345irqhSG/oGt7ly2xeJRINCIrM22RRGV
         K5NEd8R/AbUByhW+UYu+sYa0/fyMMaQQi5XqVgZcwVh1j29TRWvOHeAYwgM37qLPLKHZ
         n18XRMdYaFppDOnDoW/d361wPSFFkBIxHkBogEkcPekpe21hEQ9M6y6CNo88qLpBWp+N
         6gWpWfpPCx6R8yYLRavYiIaWM2ruM+svB+HHB0Up+kx+84J7tEkOuc6DDe6A4A/RGRv8
         jxHw==
X-Forwarded-Encrypted: i=1; AL+hErGJElLn1ntJF/0F/hZnLX3/ORUnYMShU9ZPDvV2DWbO2los1aAgmWXpEg73r/oS+rKq3OaoxNnX9vzalQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu/srwBaSQOzzlRJulMQKlrZmsdp32wZPYB6CwkK3qzNypjOmw
	9FZCw72Ephjr/NpLm3KuFgUZnKJO9OYuvtG43UhHZ6q2CChR6Xf9s+Z6p3AVZhv1sgY=
X-Gm-Gg: AZFdTZc2wwDIxbsZ4WPxJ5q/DeAYaLqbZqlkAJT+2mJ267Zaq/eBT9vJM9eIJE9dtcZ
	vqiIgVi+WIkTgZTFQu4VqOP/UytvnOHHmmqCIAMbBiKHXhnipMC0Dwauiw+ntG83DGszAnlSb/A
	braWD836ROGIiBTQkfLOVz2PIBbLV+zZL01cUu45UTNy5/Q4pqQQheACmXCurLYkB3dbMbMONLM
	JvWon/62Yntpf2lHrFIUQSlEKzUS8ibDm/bJm0cBY5Pwl3lP6XUA+zw3KSCvccDuMSy7VntIUUa
	EGh08h36PgEvqHxbZIt/VSLcZr3UvGGqaRZtI9CS+/a/vIn/6CZCJg6SCC7YuwI03NpJlvSDVnA
	D8O2P1tRzEmjHYre8L6qVjrxhdW79rvgq4H61jMknxWSKdFaDy1F2bIEnN+qXVxgZaO8sYiMPz7
	VV68gEexYqj0HjWIv2G8EbDDf5sfPk/iYnKWDlPhMhKAkKM2xeIpFAMATXgvfQyBQHwKbCAy4b7
	lzmrkWS1aFugGVkjYRIOB15ZddwT3/yah/LNVVnl4aXkaJh5ivlTHIhzIxqIPqAU1khqqDESgbi
	7E2qt5jqOtO8GwTG33w/ts6GfaOtyw1lLFeagCzHsbmc/7QArOTQ2M6Kstr8gq/KE0wmE2+tiUm
	On9iKmyD1VkSDORaAm42qfoErgk6cEK2O3q8IxbdaGRSt6wF7uQ==
X-Received: by 2002:a5d:6a49:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4eee294eea5mr7571019f8f.48.1797839586795;
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 58/64] ceph: move the snap client fencing into a helper
Date: Mon, 21 Dec 2026 08:52:03 +0100
Message-ID: <20261221075220.308494-59-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 56 +++++++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 138455a5e7be..cfe501010ebf 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,35 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ */
+static void fence_client(struct ceph_mds_client *mdsc, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	/* see done_closing_sessions() */
+	wake_up_all(&mdsc->session_close_wq);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	pr_warn_ratelimited_client(client, "%s %s%sdo remount to continue%s",
+				   __func__,
+				   ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+				   ret ? "" : " was blocklisted, ",
+				   err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -802,11 +831,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -925,30 +952,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	if (first_realm)
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
-
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	/* see done_closing_sessions() */
-	wake_up_all(&mdsc->session_close_wq);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

