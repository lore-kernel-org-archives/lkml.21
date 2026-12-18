Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596767;
	b=d7TMUDfqOvmiTIIyN2unBvG2RCUaeQ3RIqF0KZGHwr5U0j9VHN0y7mkGgqaBkpJ/V80x
	 duKIkeBZrEvDEdAjM3nEPcE/E1nrsXCQzyZu3VH1jXKv3Zo45vSjNLuwlze4ZGwzazHor
	 nVgxuIHSsgkWUOBM2xcs0kA9DJ3hshMS/8QugnXEv8BP88qstDy0zfkJFPKy2/4FZmodu
	 cB+g7x4qGIvc3Ie8H9RV0zWIrOrzx1Wzo0dLeeyOY9liNlOYHfL/xDOtYKT6Is4j3XMIe
	 KmsvjTekRBZaPT4R9B3OkS6q+88x+BlRrV39XBapxCLlfXoR0LXv58xqk9+3Z/o6qFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
	b=Wicz7gANYCe4ovlgR3jkr9nBFQBol8VnPGzzfne1fBDE68j6Nirq86krRmtT4zOyj1lF
	 EQvvm+LEcb6tNK3F1AU8dtrkLwpuc7bzuQs8yfjZfaXW5aHbhOtATSzB2ZLdA6NCdV6Es
	 W1kpMy7vk6St807NiXtZ6OOWsqvZPr6NEB1bmiedwM193W2Xw9DG/WRQxPhavnhALjR8u
	 N9WSgCv6WfhZImFr1r6UunPyCjxtxrdk33VIzHrCidn+zIUX4/mtOBAnoF61MgPqBlVT6
	 cNe4ioC9c8dU7F8QyRMkCSzNTFnwxKHnRTMfuSaSpipqdkVq1doLkc+nhyCIUJPhSaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A+cCT9td;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A59B60A5BDF
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A59B60A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A+cCT9td
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so15987345e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596765; x=1798201565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=A+cCT9tdeQgDmhZElEAlxkn6CBmdfO1sv7b4X8cdKDYeYkdjI3ZPtlQUutRw6cAgC3
         nJmkEH00aVGXIyNc6spvRCEV9KcbCO73brr8ZhmknbWn8kFk54KgPSgneO9wXLSoRW+c
         6pbxSzcxP9plivkmpXLnYMUOv1H82AqFR8yf3zb8yEl3QyiN12/YE9D1dFNwUVQ7L6jj
         BiPCNF0LSrqZbZ4BL9f6iXjWObfimk1R5nua8rV8UI6WXSc/1emG8oveTS4j9QEJgWaf
         QMdAkd92xsUcUiFWyUOBoKZUZvVQTGRvgE0aY/2eez0nE1ORCsfETr7mXZwbA52JZqRQ
         3Clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596765; x=1798201565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=V0AmiP/CNwXt5vOCgdoJjKoioXjCIBiVG4m8elUUeemkIcfiXZyY3+FMpeobtrhjDU
         vd0dabe9dhYkarbWV9Bdgdsf5SgwAHmxuTwEizSIfVv5iNPkjkmK7O2mMuF6dOZhEvO3
         9DNHOWKhqyfFDUsZXJTR5XJ0xf3ntpTvAwFKY7TnAG76az4iAF4KDcDAyR+LMsSwJNDF
         duabiSQApVm3mgFl14Cj1LW+vc4TTHqXt28ZOOvdScO7awOBjqXFQHlYP2QiZoDv0qAX
         J0HCjsgU5YnMEF3TJnavccxAupgjk7A4ZTUfEyajMd1P5dhjFDvNkqBQ1XUWjEj9MByN
         BznA==
X-Forwarded-Encrypted: i=1; AL+hErEa9qYvipRJ8Ma2EEQYUArEcYR+3hJOby/MWLv0WQAvJTsU4E0a8zPlOnR+TtQiE5/appUHl4s/TOPG+YI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1BNRVkn5yXqV6mEzh5IHi9BP6vY4vIHTZ1icC9V1q1gKg2ChP
	eXMYmPncrygPhx+HvWZY7JUpgipG8IAQ8sn3/XJC/j10APr6Lp4pCCofbBtt/f6LiR+Hg1o5hoe
	sfkjhiQo=
X-Gm-Gg: AZFdTZealKhTSPGiCtcYpoZtK+LiwHWUy6cuyZFrVNxt3JMbjsCyWRm4RUX01H/FOxj
	hpKNRCMm+JXudEte+daZleyrpKbGjNG7MQJ0kyte5SeOO4lzXuOQxv7vjnBSuZndyYrSb8a4L+v
	TS375wW0kioVYQJNYZBU565E+lnQvhQh6LSEwdZkBb7WGnhXcJi4ywwmXFmGhVBHubx456x4O/R
	Jf+L29+UuZeAt6Xx7RCzKxeFQR/R4kmbrvP3xWAMMHGYnY9YxENJA7HwTk93ywy/+mHPWXdusgd
	3E2uv8Agm//P58/8LNjH3wTwc6GiqHzogUXUzskTBISnAKwfBl6BBa3invTHHe+jVScZ9x8k0/Y
	eEUKKXxOpFLmQbUmoXszvjDIHI8IiKKap8AXETX32JpSqzQbAZugBgLeEZks/kdh8hKhlKItSCE
	GBWhXT/wCWZp1IUTAh/xX62p9l40Dk8KVXgIQ2FDt/EWvoex3LB+a7AXoPGdV/U74Hn4Gyooy8l
	MIIdm24ABEXE2lqRnqU/gqajQZrZpcBuS+lL+k6gX5fJIToAfEetMRiG167dkAEHXODplo2HJrj
	GYw7S+l4jOi4opN1oQ4kdP3dwtnUOw8AyrRp7gE5HYrfTgsCym5AkhDUzRzDL9V2DoVV/tWp3NO
	feRQqLlRNR7LVEJAhTVuQ63SETdKnX5QDDT2P5OA7esI9q6s4Fag=
X-Received: by 2002:a05:600c:8b63:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bda5f6814amr31463085e9.29.1797596765118;
        Fri, 18 Dec 2026 04:26:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 45/51] ceph: move the snap client fencing into a helper
Date: Fri, 18 Dec 2026 13:25:19 +0100
Message-ID: <20261218122526.3429257-46-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 52 +++++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index f11f7443d25a..6821f7983013 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
@@ -802,11 +829,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -925,28 +950,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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

