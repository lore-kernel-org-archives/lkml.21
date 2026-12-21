Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839582;
	b=4YmEr4WVBLHDTgR8MOcSFtNBnCGMzj6RsUGSJCbOXPmMC8rNYAlACwZprodEk4ze1mOd
	 oown8nXqIHrHdoAHFWXpYhIackzf3Cp51DNmOp5gyxIn56xfVwEBd2N1KZwRNpzitq3m2
	 ZICv9KD+/F9QAF0m9dedSVwls77L55YbHOhK3lPbdzNsMJorMRSTKg6GCVv3yyYKkEGoq
	 aELTv8kz2b+KoAr+be402ijND3I/6nHjxwt/X1iCeouB43oFixfwBOXDXYYGzbHqcXLkw
	 owhpDGocfHaibh5GEULLZ2LyUhFWfDpH3bkGIip63mdlitIrytgEUUlklwhpDS2IvBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
	b=hYEJurJtUg4YCVc4xFAeryLKgzJWYl2c8k9c/PwWzc5Nzr9Wu0Ejns35l34iBBw2sPUA
	 jLSyw7bktdHKSi1bR4NG5DpLCBFvD+EMn6F2ONFGxketnIdT6KZKhdsBX9M7HrtDZTd5Z
	 DcOPcUXXGO9fbY7A3nwqN3gS827Sb0ONTLKzTR9RGNpyO0bbDdHcffrCzrdWwbhlNRRA1
	 eci/ID3NcjbeUDf7GCem6oYXoI689lHd3wVuld4iQStwSo6x1VHZmikn4eEQ3ZqYp6fO2
	 uYgZDrLTDB0XYN0PDBf5xAqvqr7NUMb4xsUZkRksbotRHipVme0w3JSavtNtHdXovtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QJz7HBSb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B2C6072723
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B2C6072723
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QJz7HBSb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2259367f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839580; x=1798444380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
        b=QJz7HBSbmxL4UQT+5xBRHd7gc554a2H1BVK0mjcW/JFsUm3phqqKmfk2D7+W8kBgiD
         UGh/MdoPvx66S0Ti7M38ns2eea6PiEw5q1zfVu+l+CNyHGFgnkB8rS9nJ4PnZn5xpqeZ
         hkNRqg+4I9PvsvwX8R32Wt5u0zDe3gSO6DY2ucWC3IcaLAfjJE6BPf5J9w4gvgcyo8MA
         yDUAYBSNlwGgCDIGqGNgQ8UpAhEycaVqBxvpy2NHbBGWuF1sdBnqwaCIve7b/ayX7hYO
         PMz+R5chp/Rhfv9XAzySlJAdLWwRhIj1nniPoNaWrR2HrmKzk1YeWusYjfkPlWHteHWP
         jqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839580; x=1798444380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
        b=Q1+e/dRWukyPzHvqTvNoRBy9q+iqs7o2Kd5239OzRcsWFA0NgtJdDM9T6GiqKA8ru7
         KVGOXO3tT1/OxVwzXO05QrlF7Rw+OyAY7cYB3ekh7KF5z1vsfHxR3RsbMEZTf2Ltha9J
         3yX9MbzW6RMHeES89pC+uxFRoxQpKsoqJrYBjN0ZV1ZoU5N0gY/2qqPq3WbDFz+KtQrA
         Xl876msL6bi8ctmS3DxtOH5zNg+ooVw9lWfomOi5dxH6jZlssg0X7D1mQ8irHmZ2/Pp3
         K4ClaWBtBwegElX6ipJOe1bKM3axftoHg3TJlVGuk2tJ92qiBmGMpIAfUIQQWeIpclP+
         gViA==
X-Forwarded-Encrypted: i=1; AL+hErG41PlEwJmp+ry4Kwab4szJQp14wwUli2Yjy1eCBMbI2pC4Tdw5Uqwndim3zBCGfRYmgl+DlHllWdLidmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhMiFVOAIB4rFiwAdyHUcI9/f1iHKku/VA43klRTZvW5cb/AT9
	c1BKDfg2ls3bneYnT1Th4WcjVyQw3ChkT2UEv+K4BFpBsFmha6OK8eFv54Y/SOHbRWA=
X-Gm-Gg: AZFdTZevEKMp408a/nXzJ2nUoncwVt1Dx8xWeluCE8S3qSa1jkGQkYq9WgeyJxcfI1E
	w0+dOOVg+MhhXa6UXJBHJ6SiKXBqkeQX9ilSMwP8+7CTf36qCnBxWpz+Hq6QBt5Sb+PnXWDhijB
	F3J+SkDDJRUkI5G7p832QwbTtsnRj4v9J81qCSkUW5VRdc8K82ZJwCBJDY+uaGFfJJPvTmNwY0M
	XDiN6k5/okddoOrHDwA3B5HrWEpLW04gewgEk7/1v0Gox2/rrWdB1Mw2BwoI6kvyY/ZiERlJo71
	oxsThbDxKZiwLt+p0J3eyX3YFdj616RvaHPKitlysv9YMJ4a0WBtmWnRh71ogqTsXP0yT6884H6
	zC2nHKj9QRQ2r63CiEmRbMlL82Xe1MXLS/qpWtMltg29a8JghLQAPEt2L/1jXPr4jCACSH1a8g+
	bQu3riJcr0Frgdt71X+tujuDVMih+VgHvcfeQsmr2x9K+JfPEaX5oQYfwvLxWzuRaaEh8nGUKc2
	UW6EaXB8o+Wk7BV41YAKC11WJ9XKNBahk+TuWxwsNB3Tjuu76wW0MqGyY5kmxqpH/XeA/CqNvPd
	7LpSprlXT7Qtq/IUgcZhVMUbrZVxgDyUv5IVPjcuwZZeNIA9PE3RqwvKAEyWfSJpLDd0BiqrmcL
	33uGipm4aQjgVic0lG2fFQAsAtcREY08w4clTOiFUdFAHlRLj9A==
X-Received: by 2002:a05:600c:34d5:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdb28a73b4mr106307825e9.20.1797839580443;
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 49/64] ceph: fail the requests of sessions that are torn down
Date: Mon, 21 Dec 2026 08:51:54 +0100
Message-ID: <20261221075220.308494-50-max.kellermann@ionos.com>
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

When ceph_mdsc_close_sessions() stops waiting and tears down the
remaining sessions, it removes their caps but leaves their requests
alone.  Unlike after a CLOSE reply, nothing resends or fails them, and
with the connection closed, no reply arrives, so the callers wait
forever unless the request has a timeout.  Since commit a68e564adcaa
("ceph: blocklist the kclient when receiving corrupted snap trace"),
this also happens while the filesystem is in use.

Do what handle_session() does for a CLOSE reply: clean up the
session's requests, then wake and kick them, so they are resent or,
with the client fenced, fail with -EIO.  Wake the requests waiting
for an MDS map as well, like ceph_mdsc_force_umount() does, as they
have no session.

handle_reply() must then drop a reply if the session is gone when it
looks up the request, before an unsafe reply links the request on the
unsafe list of the session: if cleanup_session_requests() has already
been through that list, the request would stay registered forever.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop a reply if the session is gone when the request is looked up,
  so that an unsafe reply can't keep its request registered forever
---
 fs/ceph/mds_client.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4ea5982ccb2b..19dc0cb1941a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4330,6 +4330,12 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/* torn down?  The teardown resends or fails the request. */
+	if (__verify_registered_session(mdsc, session) < 0) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
@@ -7168,12 +7174,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			cleanup_session_requests(mdsc, session);
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
-			ceph_put_mds_session(session);
 			mutex_lock(&mdsc->mutex);
+			/* like for a CLOSE reply */
+			__wake_requests(mdsc, &session->s_waiting);
+			kick_requests(mdsc, i);
+			ceph_put_mds_session(session);
 		}
 	}
+	/* these have no session */
+	__wake_requests(mdsc, &mdsc->waiting_for_map);
 	WARN_ON(!list_empty(&mdsc->cap_delay_list));
 	WARN_ON(!list_empty(&mdsc->cap_idle_delay_list));
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

