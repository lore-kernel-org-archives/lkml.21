Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441162;
	b=zhZ/kXOF4GGviLQ+f0ZHmPcXsFoteefuCXyeb7/BAGbteln4Edmwyc4pjv2huhScYPOK
	 v/o7KejHJiAJseh0QxbBt6j6SEPs5n5LC9X287DZKM9hNn7a8VXOT/e1vgiem/cf9vul/
	 15Rzfjz9qA0Hz6QiCzFEHqZmQZ/jaHFzgF1xKg1ZDuSNx5oymV62wmTGDvx5+QxWOGzpP
	 3IHkfNk+9OzjQanKnQCxZhX+BVyW9gc+L9n+pgOnpUdfH/r60Y0veSfD8IbVur02o8KET
	 tKyEMNDTPofmxXGDRS5wpAXgV8rv7IAoB0KokF/3Gbv+NFjJ9DOvEGbDHIuE4JZhaxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
	b=cI1k934D8iprAup+iQEgBCMenhvuv7yeT/op3BNREYvCxVeiho0lTyvavU9SdVJbGEXg
	 TssXz+Rh54y1bqqpxxoWp0j2LBm8ZtTsyfoNhVuxO5rHv0e+4vFMkcH0RFEy7hk0i5SVs
	 fseSFSarF1nMzXVyMWsjxPeHlC0SqS5mLJUtA81mEkrKOxYyL1eUpDSOO03eqWiDCHk1C
	 izBZpaqYAagOUdmXflEnEGmH+pdUF3ppL0GWz80x/sL8Yu3dvrS6AEjwBCKWgFXaWdYRi
	 bI2pQUOdHnbaJTgfuGxc8folewR452Y3ov9EDDI2DJxCzrct+RNQq/6E2ijLsp1oMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QiYKOJ+4;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF9F60A381B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF9F60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QiYKOJ+4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1745746f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441160; x=1798045960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
        b=QiYKOJ+4rCLKSx/3Qa0GeWdBTMRExGEqNb00nIo7zWG098un5zIEZ2cZ//aeI4WaZ9
         so+1MFZPvj49kxr/SjmOItGdTiW12NvoAc+31pwj94LL+3cCUWlKevoDps6W9rpNgUFD
         H0ZXjIHM0nib0wjns5tREC+XSqiOBIxbC0Nzfda0MskQCBqtt3iUGsfOyGtiiCcC5Lkn
         KdMwOeO6FXtfm0P+4Uj0DknxQbrEVMzbfbosr/cI2D0MEv5w/ZDqNH1r0THzPMHqejMQ
         sUMW2qMpYeg1dWAx5wTrjYLfUG8HLIDLnZ9GOua/gbGGNnEs6lZIur5fXvyEMjFdmKhw
         UO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441160; x=1798045960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
        b=HpeuZWiRA2uXmebeySu14rfSI3bRoioEwj4uT4dElnBUWSeG9Bwnr20ISWr/jOA5VZ
         c5Ejat1PSANH72K/RfA8QM4xnVzOVLl5TR82oWIOhUYq2CBdjJrBGS0FCO4pSCDIwy4b
         9AUYIPnnHpZ/RODoq3PxEoA31IxlzmL5B0iv3b7VRBEVSOd7nvs0UjHe+EklF7CvXsmy
         nC4Qh6HsReHIiOBDcghLY2oZU2oi96juezOdTwdZORkr0+sdlJJpBbG8unbLHVce5MXJ
         oTlxHP0kQhnhZRdyftT9dB+Sr+BkKj/bAVAsNlxUWCrcugKk0cRqu+gDLPJpmtfOQSlU
         FWsg==
X-Forwarded-Encrypted: i=1; AL+hErEge8BSlaxjpV3ftK53mXWkDfHKMMEgc+w8+nYhpbGqDgCC6XS5RKlK81QjTkjl8k+Ykdzo2Xar4Sa7I8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmOGDicq4jmcVrIIjVhmFeRW6CWGN/6IUy2kYexEWFg1o4d2pz
	ioxM8x6r0Y6TZwHKjF1qu0n32tF2lPt+H/FYw8p9ArHSw3iU4An3d2VRcDdadKOZLbM=
X-Gm-Gg: AZFdTZeFz70ArD9dihLdaGZazoa4hKFtVwb7TcLFR+gGI29/EhBQWAk1XaF904ujZLV
	K8DIe1b7fXkZVfIOaNQUGig3a+0qknROf4yuAjUDF8ToaPNpfHGbbU0zVFdgOPPpAPUgk6zpgF2
	wnBxkEmKdNXf/racE2BW0mV1NpbEGH44nYFBLpzYJ4KfLbKmh/1OrQNRSCtPf+r6K+waqtUin7G
	njejopmO+gWfwK54+4JUw3OzUYZytUCSqpyhMJqLUvtgyVCJt1/DXhcbQrsBbM6Tpg/JdZLKWtP
	YwqtZbf7++qRKHpZtxZQ3BgBvNwDiTt6fWyq1o+fShc9tbd6iFBxo2RaOQ0cKioSoffmesC8sS3
	2Py5VLLZtNecEttgWE6D+e1ONHmhWCrCcvkxDSqjmIPS4vMVGN8rLSS3yc8GUvDHVU3l5TTJWN7
	6ZPBXm7h03h3U1Q3lFATAlrdDZISebcpZHMOTi+lFrIMGlCrldyiNbhyKP0D1KbEaSQNDNvu3O2
	TnsxvTKcyQLu5FFmpb9mmTggSgdOl5AJOJ/nOrxwNLl7dydHU/LJh3wye/7WPc+WRUOuMx5+5L7
	BgF10RiXW/0Z0G91c1zkiUz5hrv58JCYjWqCNYcCcq4sj8XLd/gQR/+WZrTwR/nJBgLbgfP3X7S
	Lv5aWQn6lQgMW1/ioG36CiKXXBtzsc5lXlQaSNxBJfNlx+sL+Rw==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bd93488a84mr56173385e9.1.1797441160259;
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 07/16] ceph: fail the requests of sessions that are torn down
Date: Wed, 16 Dec 2026 18:12:15 +0100
Message-ID: <20261216171224.1546604-8-max.kellermann@ionos.com>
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

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 62be4288e109..16e30179505d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6987,12 +6987,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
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

