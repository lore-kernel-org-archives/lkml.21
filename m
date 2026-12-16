Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441165;
	b=P9yC6w82tywse/Y5+gdwChJb2xmMT83C1HjiKm75zMJInXblpymErWWZbxZntAT8cV0g
	 Nc+oQm1KqQtDIzqMrq9XYf76RHqxyhG8yVAJk0XmXVA4YtbLGVWifyKQqKJLfXWopZH8q
	 IqqrSY8DoGNG73zGJ4RHzYOGQMwT3+4mQOfp2BuBn48lpbJlgCBL4DmGrsC6EYmMC8OUp
	 qcFUCGnjhYkqdJhuneVFsh39rjVurei2+r6liRhin3jxrerg1qDyuoboqll13fpjI9wBV
	 fVnanCzarNKlv6f9Mj2M8zPd92ae8yvVJpU2mm7fyCK5k/9/kpimgp+WbrpJsmivlMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGkt0zpzN1LL4qUhMc4nzP7F/Sdi3MFYP1D5i0kgcm8=;
	b=sNRl4wFGN30LZOLVd9AdwXg3vUaJcn1xUnE0qud9vzBehndaAndFJWyHB7P20238Ie7W
	 dEWAuGpyN/m65YPJGqZfTQea81gzUqVFn4mVbc3ZzTR+Jm78t6IgrgwhtQF29D+tq7omB
	 m7Yzipcye8nXBlttlkGoG2fYSouSTx3/t0FFd/RN/rOyNlzb94Acli906So2xxj/tB7rO
	 /ZF0aFctU/8ntp44J+UMld3OJAKE25vE+v/WZbmJ/ELOy/P4pvbxr436SZRoVdFpatG3w
	 bxl7D3Uejc/TNGyHY8pMxakr2EOtB+sfkmMZXgzD+JQ5mghoepzSeTLJFlA6HXL3ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EQwMpjaO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9799E60A5BC2
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9799E60A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EQwMpjaO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso21495335e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441163; x=1798045963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGkt0zpzN1LL4qUhMc4nzP7F/Sdi3MFYP1D5i0kgcm8=;
        b=EQwMpjaO4H/wcFpPLZ6rLf5t9DhJlooS2gcPPT34q8CSw90y33pPwm5AXv/H4uUeo/
         zZL0p/9GIJChu8Mb66uMQ+2egDrlnbqiZ87+lOte2jrV5aL604+zTaDaPm4RDAGwsXgX
         MoJgUJSf80cN/xVor68PcZPUt1ov8xkeFFUUJwI4Lwq1fxE9VrL2WoHcOcCaAOUiAS2h
         QchllGuy9mmfG8AdMWgcMUmy0Wd2UXnNZ9W2fOgSVncqY7FOSIZNwh4Uj87XXVC5Yhou
         zsH/1Ox8RQHUYLGziumVQ2MzZiYf7MrbJXjzI8wfT6BckGWGs6xrMJtHZkAVZslG+mdU
         /ePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441163; x=1798045963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGkt0zpzN1LL4qUhMc4nzP7F/Sdi3MFYP1D5i0kgcm8=;
        b=n8qBRsv/niKexiG062gpSb/jZCnVUQPdhFVDmBxMR+XZlQLQofb0Rsvr3S/Mcgpcj6
         0abftHgHurrzc0apTed/AXhjQvnF3xTfL4aPtIe2y6BreXOc6/RUK7Elhjqq+NrMSmsW
         P84hDuYQTNHY6QGbqhYDhTgb557bJrGeqLQBY3JgvHsgKUOcYWJBF7+Ilswm0vcMFPRN
         0vY8R0KmDJNgAbNefcdqJPW1djgK7ZPJJCDeK2/ov8kd+Q5WMKbHpcpPUeK50ypdokds
         B8J7WdY+OC8Vg9LSfTkTpbxEWStOoiPsMBHfFrgGFHNxG7CEzTCoZ/67vuRCuEjL1UbK
         52jA==
X-Forwarded-Encrypted: i=1; AL+hErE+mzLYUsQ7yEAIFi6riGibxUrbKeWKGd1KXLi48qUqcia8ZPLM/Hvt4EcRuOXB07WoGzeRwPsmVfRECG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwrYxVGbna+COvW9m9FfGzDurQh1q02woYWtO1AvAFtB/NlRsb
	cWZoh9Hhbc11k53wRBFjGrzOAVmDHTcwFhjjUAw3Z8/yuOFVjFQHEEh4L4xps5AOPFU=
X-Gm-Gg: AZFdTZc1VBoJjYxaCTrtyF2v4R9/YgsEXN6TgzQl2bmwTGfC/14DaRFNs2hogMs+Qfb
	E69eRvRKPy5QNMjqCAHrPpQpqMQUHpOdO0T6rvsX394C8id6SnOF+J3A0R9ZlyzsNJU3SziRxwT
	ftXSZ1lIKUookhtC3dE8fdrGxSqKDmgUssB1n3mun/SPyhP/cA+G6YoLugDsNwFZ89k8n8NWIeZ
	vL2J7Kzo5re57M5fdyzNPt58zmOfkpk4PsCcvLS7D/jXuCA6kC45Lanwe5lhfRd48rMGlN1p2Iz
	cKBG6exzdhgd54CgZgxRw6H3bTUbN5mhtbN90ehcbz65n/2CzXDQfSAGKBoDAgCJ8pYxvPTMyWT
	aN9Qu5taYVpIjQTxCXE1xl0d9aWbcuCy3zZsT9oijskpJp0STcaopUBAb2NKKn9dpNsJrhSkkzR
	OhFZx/4BrfLZ/AZXrQ2v9bXwhzTRukXPzycUeFDoALJtWJTJQV5uVJqy0fKNAzbgReHUYjBZNx9
	alh6XwWPtRnqHLN4D4JeUa0lhxOeJ+gDdgYmJEUVHnKdKSMvt5COD2cj1CkKKgxMJVPQMOECyPR
	LxS0J+AIQfDe7drk0WHidyJizL203sOkdayUUHdW1sCbf1zL0qUHy58+KRBBhAjxE8KHAXqMgl7
	2I0utUwuPQfHLkjc+R9ikbUFSo034o2rWvXtmbaSajsbz7SxIP0TP2dX+D3w6FKD/ZwBq/HU=
X-Received: by 2002:a05:600d:4:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bd97112a68mr33984875e9.17.1797441163011;
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 11/16] ceph: fence the client if a SPLIT has bad split lists
Date: Wed, 16 Dec 2026 18:12:19 +0100
Message-ID: <20261216171224.1546604-12-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
index 26b3634c2cfc..2352e83f1389 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,9 +1044,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
-	size_t split_len;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1065,17 +1064,22 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
 
@@ -1088,11 +1092,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1159,26 +1158,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1204,6 +1183,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

