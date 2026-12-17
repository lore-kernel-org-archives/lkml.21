Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526832;
	b=nSH1SU7Ajx5IVLM/d37apBI0b9Es7j3mvp0exPy4MGtSY49Os3na26ug8AM1x7mm9fBC
	 ycebYDhvX2k/hQorPxFGjtirF0knQdPCqCZDqJ68HObzXP6bSDwNGUkM4/PDUO6X/8tvj
	 ZugeXxC0TNNsx2kMCbwIinjXclqxW0KK2Y2jTCTLERX9mlfQNIv0uOrnw5dBvrV7VJ4UZ
	 mIfqZK9PsUJ+U7SnWab5cl9Z1yaBal4dTZdt2s4c1LTT0CdZa0WC9jQiuT1ezFGkTm3ZW
	 sp51gGdcAJRIqfNigaN+n9T2F2zGGKsUa/ewuv8z76bcb1M0tTyXrw+LPrOFlKh70Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
	b=rwdnQQ6LYTkF4jWViOy5LWELIgRJuwWvs6hE7M73s7O7ptoQVvk8qsM31vXewrR5kE0i
	 f7Yp2ZwqnDEa5HlYRTvaFVpBcC6m7kGE15WZcAMQfzRkiHDPv3OPS2E7Vd2EEksyzEhN/
	 G8zyzRtJeso+OWyfTO6TgtoYJxpa/uLHpxcZSxVZpO9OmDgUVEBNPreo/BvZWO5AKva6E
	 y/+CQmmzplXMHqXdtm/+Dq/b/ZEycKnnag1q/+G76BHbwBEzD/x4FT9+qoY84bi7Z1s3a
	 NEdsJYs7pXakded/cCkDF95hGph/uIIDsrM8O4okQpmhS4A5suQkbSJO83WqzT4zGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ifsiW2mU;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDAF606EDF7
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDAF606EDF7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ifsiW2mU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so11400895e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
        b=ifsiW2mUVfQjqS7LiFs4SuwuduMpzsZ6WOmOYlauBkwSCRG2q1DFYz8Akqs6JvR8MQ
         w3rAKVsEil9RWI0KEQfi5eoyX3td6u22jUoCzMRCPNzc0grigbohj7oRlMZtPXmFWkmQ
         nISZLfVpT1ZCwWUiEHONsG9hIHBdT6Rn6QxwtxBg4iRONE2Huysl+oZomBt9bu7JrPZk
         qSwGg4s/72vJxkdq2ykkBOpVkEFBADsA0ymaIHUnTqD4zdphhD9Tm2KHsOIFrr40tJyb
         rPceiSCYyl84UxhBR+UYMNpGTK0LPGdybNBtSaqNRlJ/BPz7LR7ZfWTkVcwcDuyzTlu/
         FwjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
        b=HGqo8tCs2OznKu45UWDG8x24bjXofSCLlSuXYe83YuOa5UfD0xv+MY25CZXmRG8CPm
         rAyaj96OXyHE1QNMVD0WTjGSzsHyp32SUQGOKPL2eGgzac391LYmEmeDxYcls1LV7tQZ
         Jxii7v4MfzuBThMFN7gCpFlkh4v14uIlhn2aylN7JqXOatCI6X7Bf8oSroz9rKaRxNLv
         h+Ok6Si0Vm5szt9qbiWTKHfObkzP43jioy817VLgrOQTGPa5yWlPGHO4yVYmkSBcUwOh
         GrwDQ7llojKY62L4LBz+jjDKfSDFwlqHb+J6KsAeKa8ZGZ5NfkiTeWinFSObW/SX4HCN
         3+LQ==
X-Forwarded-Encrypted: i=1; AL+hErGvPHq1WQv8QORW0eAOlYj+yVwNT9Zdq2sp37mCvqixGdsUFf2p8yTu64NRVA4t51gNh9mpMZr4eTObT9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEe/HzHIJ5lv1FoufYS7s1zYa69K2w9/35bmwR5pTFGb2jTcpR
	XkYOGMqTb2OP36OXfhhMFnHT4alk+EIWqhDvI8G3TbxBJYLwjKOupdj4O9aufZTBCJwQ8Va9VJO
	B6ks/g1Y=
X-Gm-Gg: AZFdTZfLqjn0BzUsh8uZYc+O/Ra/CQuePworeM+yP0gXF9mwv64BYiemEhAKL6YMx47
	at213Z3p6FXZT5Hm6ejUHAFWMZRP46+HnIvJ7MwI6lIc9RbIlqJx4bg0hDdniIoL74t+PN8HN6/
	jLHtrQ75xXg9JUmvLZl8XS85OJcufQEYlzBndXmjIY287AOQodxREmx1Zw9+HAMcS76dnQDuZoK
	uNW24WxwfBPoqn3YbZkrxwgSwzUZ7OSql92PcDmKffOGQMUpsoUVAdtVJbbZYgXE081FPq7cAr6
	R+vzBggQjWCqNPCWF3Ef0cgPbriBofF4cNm3OEOfc19MC3x8gK6NTP6P2iA9Fm08ghBv1bIu4P0
	y7MziGC+wB/3KDsc+q86LFrovXgd+6GrIgUgbfnfSAxugIDEgVRCMnwAZxB0mk/ljubteML/MVk
	POGBYwBTgKin3MN4U9f5gYZBEvg+PQvOEO3JewpNyIVQ+9qjD9Lf5JDF80DtbFzYdR0MOUqaclM
	fFrmWIEeCtIuIOHIdx38UFx6fzhh0oZVAluatRAlHlnAbLyC4T8j6TDYi6N+wJIYvYFCMoZhJbP
	kIS+zwldMMnxnhBtWc1kGi/A8zBoznGpNw3LYvXc5rdew/8r3frBzbFnBSS0IKV3WXrEOB6uItn
	qT0jd3/p1BrvfKFoZsb6foy+8FPk1KbB3/NCdHYuie1La/W8frlkxHPm3OIKhTq4/2Mgq4lCh
X-Received: by 2002:a05:600c:4193:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd98febcedmr56995845e9.6.1797526829577;
        Thu, 17 Dec 2026 09:00:29 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 31/43] ceph: fail the requests of sessions that are torn down
Date: Thu, 17 Dec 2026 17:59:43 +0100
Message-ID: <20261217165956.2732454-32-max.kellermann@ionos.com>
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
index c9b368f3e3a2..84dc0bc8d6f4 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7126,12 +7126,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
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

