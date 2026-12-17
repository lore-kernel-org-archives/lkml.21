Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526836;
	b=v4n0RFU3laz3g+nY0oCLnVtj6uvxKAbpJdDUutNlW+PHGQ21DklbCtsPrgDJvYAznlZU
	 BO249gNXs0EB4Os3VKwVvz3h3SjyPuBs4YwS27w4C8IJ/UIhsGeg5eQEpVqlzSOIGgqTB
	 BNZF3OBHCazomhkNXDvgjorl0oFUGLNtBZA+T77veiKE27rRYZTwFQTgEKbKfnMJSZ4U3
	 yZnG+w2DU090atqGm32x18+De8F0PVLMhJYAfNL+CZiQXXX7EuJDCKqePbWNflvVB28GZ
	 +S4cpnvOHM4qfbn9+QamcUdDMyldtM3+fuWI7KvVoOGZBQNnJ09y3yC9mmOkHo4Gtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
	b=QZSUbmvTYR8K80KEOEkeLbQl2EKFlhJuSmGtfq0XmQA5Do+1msMkEau1TnXZrEUpOSRm
	 pl3rTVmR1WPOEVwzzn/aCgYaoA4Nx9kiP8AHRjMsyq7xfYW/93ylbV1Lo57XjfXZqIgM8
	 WY5+k1fui8FrYZVgl90BQ1W52XVU/0lbWRwjeydc+VXzIemIYusivEl9RV5cXsPnuSTQ8
	 UnVNqixD536Pe6iTFM9CVyIXwZ1h7IJKkmPbwCdapa+xGZkCcRpnCY/4hNe6+1FuHnUCA
	 YJNz4JjtTrRm9x1kvfmBvURFGqCJs2iiwD52xw8X6LzZYLAfjq0cbGVwyq8RvxjWPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c3iT2csK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E1D606AA3B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E1D606AA3B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c3iT2csK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec721089f9so614391f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526834; x=1798131634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=c3iT2csKfJQpMIJ65ZEDcPclKpNlODt1JVHHu78hGHB/7KiQm6ek4d9MO2gDIrUAlT
         yIE/YSzicT/+7cOL8kMsCaFDD3EBQWXIqiYCDcNxqGo54essGpRl9C4ZlkuvJEMG9v2z
         xj73OPRvsliHiEtDHnK0GYnkiLyZh0alZ/ThiJAxTpr2Av8qeM3Su9oKn5/5Bn/CWXe6
         Ma61YqkD5QcsgZp30mBmQSM1sGN1LE5RwWY45NSsy8hy8yaq5MVKz0waP6ZqVIcK67h2
         sg6fNk0FkMvOQJMKmOM2fdVdiHKT5YXVDyVPLXSCgwQI4H7VLVqGngiaIT+f5wmg0Y1g
         G73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526834; x=1798131634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=f/bDgfQAiE4/1oV3s6XlWp8gaBMh2shxE6ebHVWU7iKH9RnXWK43xe+hkgyDluDZS+
         lBUuVjLnza/5NbUShxl4Mg6z0jc6dUeHzWTR6dyxHsMFX399U4YjWWRUMWHUu23mP5/z
         vhFel4v1xjaJ1xP1M9Hx/78fp39WKJQYfwpYts73C7ytBjJC+pCCNq66lMR8jeu40Sy2
         U3se64ExiVTFE5a9H9YcwbTNdaVo+KVX4r45w2vP60Cziiu4GlU4Mk6Jd+pBwYwAS0T5
         q5fst851ZqavSVWq8gthnX1eo3GiAfEjZPBmY7Ny0McFmC88g5zCLPPmGxMcm19LTlDe
         oYBg==
X-Forwarded-Encrypted: i=1; AL+hErE0cJs2bdepShmj1qnOhnweAc4LQrELNAMzXSLTxvnWSWDh/VyayL28wUdRRPihGR89YnCWSxmDVEm3w2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa846rxX3AKWuaF/r2eM6rZ/T/0eBlqw5R5PAy0k3/9Zyse0Qs
	Xnt5hNbEzQ1iaOLXaOZEEwbm60+vFejxPN4+AKNed9ocmkaPiaGcWi98uWaLW/79OmU=
X-Gm-Gg: AZFdTZcXm0gQSI7LuibwP4DqLlWypcY8PdDmYFtk6LODbmtICy0+IxqAWv4q8nzpEJJ
	wPXvX1tXfHWhStRfbHmp4w497MxAhuHXgEnhLVN7jc/w6ATEMWhScY8OVyTxThWOuDuZuYTM86m
	r2jW2mFn9t4Ru8OTqrSlSgCEdU5a8JBDM8HTqqakAujY69B4HMvdDBws4yeGiLtCWF/eALVsYqN
	KdwlYMGM42t4FzFmW4xWD4uO46r782QMvwR2yGlDNN+4GuT8C+jhyr6mqkBsNbnjz8JgmGX9ufK
	EfBpf1wvU2kGR/i177ozdbLRGV9PYnnZyDVGP+otDm7Efo1pLi0Z609vRxJQvbanrVKUU1IMDov
	grWbjQQ+GEISzw6L+4MlBBIFqDAstEre1CZz0A1TXQ+eVKGTs2hDgVGgRKjCF4YJUVeDps3o7id
	HJeoqKaW1aAIMIS3eQmRq4aDU2OyrTN0xYMQFbxkycZ6OPT3zcu0+UHRB+DEMVqo6z0xFfVkK/y
	hGPsCCiNphLwVzKRidkP7JSKM1QeoiedRKLcOD7ir5x9c59nyySNNlNu3arCu1qiLcZfd/RJgBE
	Hjtev9x6aPfjkDByrrur4t8UO3gPaiHn2o7DMqWj61gIDs0Z5f/ibiHInzqG9h9Db8QtDghTJoK
	FSzFZQC2cV1QKHhpUchfoTICKF/ng0FMYLYbQjJAS0IybbPnrdPY=
X-Received: by 2002:a5d:4441:0:b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4eb8598d83emr6933961f8f.27.1797526834200;
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 38/43] ceph: fence the client if a SPLIT has bad split lists
Date: Thu, 17 Dec 2026 17:59:50 +0100
Message-ID: <20261217165956.2732454-39-max.kellermann@ionos.com>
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

Commit d43fcb0d6bac ("ceph: bound the split lists in a snap message
before skipping them") makes ceph_handle_snap() check the split lists
against the message.  If they don't fit into a non-split message, it
leaves p at the end, so ceph_update_snap_trace() fails and the client
is fenced, but a SPLIT is dropped without fencing.  Dropping it leaves
the inodes in the old realm, and writes after the snapshot end up in
the snapshot.

Skip both lists with ceph_decode_skip_n() for every op, before taking
snap_rwsem, and fence the client and close the sessions if they don't
fit, like for a corrupt snap trace.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org # d43fcb0d6bac: ceph: bound the split lists in a snap message before skipping them
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- fence the client and close the sessions on a bad count, like on a
  corrupt snap trace (new preparatory patch adds fence_client())
v3:
- rebased onto d43fcb0d6bac, which fixes the reads outside the message
  with bounds checks; this patch now only replaces those by skipping
  the lists up front and fences the client for a SPLIT, too
---
 fs/ceph/snap.c | 52 +++++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6821f7983013..8f74cecd397b 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1050,9 +1050,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
-	size_t split_len;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1071,17 +1070,22 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	/*
-	 * Both paths below step over the two lists. size_add() and
-	 * array_size() saturate, so bogus counts fail the room checks
-	 * instead of wrapping.
-	 */
-	split_len = size_add(array_size(num_split_inos, sizeof(u64)),
-			     array_size(num_split_realms, sizeof(u64)));
-
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)),
+			   bad_lists);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)),
+			   bad_lists);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1094,11 +1098,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, split_len, bad);
-		split_inos = p;
-		p += sizeof(u64) * num_split_inos;
-		split_realms = p;
-		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
@@ -1165,26 +1164,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 				continue;
 			adjust_snap_realm_parent(mdsc, child, realm->ino);
 		}
-	} else {
-		/*
-		 * In the non-split case both 'num_split_inos' and
-		 * 'num_split_realms' should be 0, making this a no-op.
-		 * However the MDS happens to populate 'split_realms' list
-		 * in one of the UPDATE op cases by mistake.
-		 *
-		 * Skip both lists just in case to ensure that 'p' is
-		 * positioned at the start of realm info, as expected by
-		 * ceph_update_snap_trace().
-		 *
-		 * If the lists do not fit, leave p at the end of the
-		 * message: ceph_update_snap_trace() then rejects the trace
-		 * as corrupt and fences I/O, and the MDS sessions are
-		 * closed below, as for any other corrupt trace.
-		 */
-		if (ceph_has_room(&p, e, split_len))
-			p += split_len;
-		else
-			p = e;
 	}
 
 	/*
@@ -1210,6 +1189,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+bad_lists:
+	fence_client(mdsc, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

