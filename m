Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.208.135.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372739;
	b=BfoEsVqcfzqzi0Ke8mrIWSDghtXjAKELT3Wt+tFDyXu14EYlnsnKgZX557AJHNENLo+6
	 GKTgY5RVh3uKKrwu1+IOVT1QrORfN8wBHpfaI9CwDjej0EdsT/vB9aFiJZHpkYihTvCKu
	 l7938IH4+VWDUahRTKE4wzxzjFcIPTuBFuyM94M9Qsuwchp8skQ7YYShHrG6qP0CkJjqJ
	 8QVT5yPaaa7rIccsCm9B+44hS+SAY5F1QjjWi6Dr8XNcaQSah5ncz6Qi/yaFvV2oypDQH
	 DIphwlPLTIoYL6jRpPOjebZ221e0Ss+FIrnwm9LbTntG9wGu89ViASwUmEMtFYKLjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372739;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JkJMzcwgR7GKs2WLHGC2VuQsKPnJKR7vHmDj5/ARYTg=;
	b=TdZJzKwZ/SXNPb8cV7y8vfGwg9W6SbP/DCpuPkqd5o6jophcQwgX32s6UrLZmpIbqI9V
	 qMtWqfId0z9dBRIIMtLylBiVmdmxhPu0hGCers9vpqYNcQBDoB1egGt4Kv6egaODwlMqI
	 NKY1josTi9kG/J+DP0wC/nDuDr1+li1X55NeeQgJ67xa6JLETcV6SrCMZZZA2nQ+H+oVG
	 cwvtEqzJfXJcPcj3+Sia0J+L+vt4p8/pU4g6gnmkxNXIMYHj6Ym+bEOUPgsFZD5qnIZ0a
	 NM5/3G52WOaK7Eo/tl1GjSnarmE3V4reXrZ2OuDn3cKaqkDV+zdLa2cusbV0UDAO4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuaishou.com;
	spf=pass smtp.mailfrom=kuaishou.com;
	dkim=pass header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=BzaCDj4K;
	arc=none smtp.remote-ip=203.208.135.72
Received: from bjy-spam.kuaishou.com (bjy-spam.kuaishou.com [203.208.135.72])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B323A606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B323A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=BzaCDj4K
Received: from xm-spam01.kuaishou.com (unknown [172.28.128.161])
	by bjy-spam.kuaishou.com (Postfix) with ESMTP id 8FA2281A0;
	Fri, 04 Dec 2026 16:25:37 +0800 (CST)
Received: from bjm7-pm-mail11.kuaishou.com (unknown [172.28.1.93])
	by xm-spam01.kuaishou.com (Postfix) with ESMTPS id 4jgl1N33pGz9v3PX;
	Fri,  4 Dec 2026 16:25:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; d=kuaishou.com; s=dkim; c=relaxed/relaxed;
	t=1796372720; h=from:subject:to:date:message-id;
	bh=JkJMzcwgR7GKs2WLHGC2VuQsKPnJKR7vHmDj5/ARYTg=;
	b=BzaCDj4KRXemiHUvgygy0BoSJrFN9TKPNxiPP9Dwr1qyoLVlW7Dc+uxKjQ+1Jk8M6Y1JilE8QL/
	zPu6zgg9XyEK1oofbdg4U1fxfNMKCTn6zu0aOMN9Kj6IRM6u3+J/HAcnguHDgMGOhS3ZCKciKGyf6
	4h/2IBN+r7giOsNmlsg=
Received: from devbox (172.28.1.32) by bjm7-pm-mail11.kuaishou.com
 (172.28.1.93) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1118.20; Fri, 4 Dec
 2026 16:25:20 +0800
From: Yiming Zhu <zhuyiming@kuaishou.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
CC: Yiming Zhu <zhuyiming@kuaishou.com>, <ceph-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 2/2] libceph: don't finish hunting on auth failure in handle_auth_reply()
Date: Fri, 4 Dec 2026 16:23:43 +0800
Message-ID: <20261204082344.3384434-3-zhuyiming@kuaishou.com>
In-Reply-To: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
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
Content-Type: text/plain
X-ClientProxiedBy: bjm7-pm-mail04.kuaishou.com (172.28.1.4) To
 bjm7-pm-mail11.kuaishou.com (172.28.1.93)

In msgr1 handle_auth_reply(), when ceph_handle_auth_reply() returns a
negative error (ret < 0), finish_hunting(monc) is still called
unconditionally right after finish_auth(monc, ret, was_authed).

This clears monc->hunting, sets monc->had_a_connection = true, halves
the hunt multiplier (down to one), and schedules delayed_work() on the
ping interval as if a monitor session had been established. When
delayed_work() subsequently runs, it enters the !monc->hunting path and
calls ceph_con_keepalive() and __validate_auth() on an unauthenticated
connection.

Match the msgr2 mon_handle_auth_done() path in the same file by only
calling finish_hunting(monc) when authentication succeeded (!ret).

Cc: stable@vger.kernel.org
Fixes: 0f9af169a1db ("libceph: decouple hunting and subs management")
Signed-off-by: Yiming Zhu <zhuyiming@kuaishou.com>
---
 net/ceph/mon_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ceph/mon_client.c b/net/ceph/mon_client.c
index c56457378d00..7d0454c9278e 100644
--- a/net/ceph/mon_client.c
+++ b/net/ceph/mon_client.c
@@ -1327,7 +1327,8 @@ static void handle_auth_reply(struct ceph_mon_client *monc,
 		__send_prepared_auth_request(monc, ret);
 	} else {
 		finish_auth(monc, ret, was_authed);
-		finish_hunting(monc);
+		if (!ret)
+			finish_hunting(monc);
 	}
 	mutex_unlock(&monc->mutex);
 }
-- 
2.56.1

