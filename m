Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117422;
	b=WHxHBmcBxujN12/oS+hVEg/qVEOIvb+yYjjyuqala090Om3JYJbi/kzmeu9fOw5cKJos
	 WtTGZzhH4cIFTgiAasz/c41ExMpWQbkPB+C8ObKO7LJ4lpJHGuconWVC1+ECoNR9N1+XA
	 ioq2PdFnkb54fumlOLX2Aw/cdxjwH/3Hp6rNsyBsfGpwUtcvNUpoGpTCbcvp+y6HqLjrp
	 6zWOKQJb8dufUh0/fZjvrYpAd42I02ME/hxc/gK+eSGcwMwOrNFkW6OME7fqw678VEdfW
	 gg4BF5gy2FLmGYkHynJ7UVpHP9vakZf24Mb+JZ8tOsFZ2IWUgMbrrBnglBl9za3WVDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EB6G6E0D0X4DHNwq7STpQGigeG3nTvS2LeG0iUJXRMA=;
	b=jR/Lv770zSkUTjtzsrC3d7XS+rhGJkDIVrSOVToJMOv50J7ZKsaFOc2HxQZojuRp6jCc
	 DjBQK7EUZBVAp4rzhvs/AxVW7ACJRzbt58skp2ATZHi44mE4oqvBWQdyoS25kcSK/vNfQ
	 tzh2RdzaRR3qgKwdeNx4zM3sq+pey7BTM9KS/Ni0OCEhFcM0Ji7H+IM826bDWQd/y5j2Y
	 2+N2edvL3Mcb4lqxqfsC2ckK5yWFEQWCwOlOJoU/KI4kkj2i6NJGDxzxXkuq3NaJnm1YZ
	 0jgFRwrNLucO1u+JOkj25tdE20L2nzAh+fqMm6Sm3uVLkoxih1Ix7Ami51yxarwBxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0jODTjz/";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EA5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jODTjz/
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso4513918a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117421; x=1796722221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EB6G6E0D0X4DHNwq7STpQGigeG3nTvS2LeG0iUJXRMA=;
        b=0jODTjz/8Cc9/fFh/NW7D3QnvrT3aHyZNxkv1vMuMKonRKywEGIOrku7PS2EyOFYwn
         pY3ttwFIT+0NogMZCRRSiU7Z02MQfOiHMFG39QFjeb/IGt+aOYFeHaLq5KPXKD7kb9oC
         L7NoApX0NFvvv3VXHrbKElfqWgjeD9E2jcmTqoisAHEnJYKn6HUhi51h89O6/CBu18ys
         h1xGELGQ4klB+kw0VtarimPi6aqe6wNEYeRdKJPk6U6PfT088/YyLRyLjqBDdPoomLuN
         wn/S88WU1Fw8DeAZWO6n8OUYVZLF1H6GzwQeXKmXFmTeSD+ntn6HHjCwe5HV1wlgPFFj
         tKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117421; x=1796722221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EB6G6E0D0X4DHNwq7STpQGigeG3nTvS2LeG0iUJXRMA=;
        b=A/lteYQGKBTF7LxKb/9hGEVrpBS3qdke0DWdK7Maee2GHUtw/QDhYTU8MIwZzBpCvO
         JOgEyAvT36rCmW8cdpwYTJv7Mf/n85cZDjx0a2DU6MSfUyoMaJjPLHh3Jk8qJaHUQHKJ
         +Z9SHF4jfQoE6cEIKB5jtOdpP63DrRzZSd7KwUq1euwcSTrf8uK53dbPpVMGMRzUZIOs
         20QDAPgMr2BaQZsxrp0VYnS1dJ3FLI2LnCFNdiFb84D23G7B+3ifDrJ2zy3zQYsucOHn
         1KbP0SoHa+PBUrFvWcjuxtE5MMtJNoGbLNA9pRGCryrnSbbTYBZbw5zqR4l2/GLae3wQ
         J9YA==
X-Forwarded-Encrypted: i=1; AL+hErFFkcRPCJwULsAblmiOWXZ2A/PmXLOTt67E8Wx/6q/GI75YDgkAPX4oRNkWB7Xp6LRE1B52iHlc0j4pK2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ScCYg1iPOqKXoAYhnUu5tVUXANXI/InVerpFDptkqeHI3iRfW
	QjHGVOav0onB7aE6ANbkB5P+Q4TabfDCIxsScCT+hpmvU91nYCUWr3cw11sgEQ==
X-Gm-Gg: AZFdTZc730F4Pf1IFBvK7diDGDrICGNmVzOQGk/gzDny1HWJ6e7t3qyzU+PRVG9Tcw+
	RgvQTVON+WU28WIzQqiu1adWIhTO2JFl9DZrYfwcY/+gFRB3lGLKdNi5PiiDQ1iFWD/wuLVnBYr
	6MuIy8hgY1Z5hX7CVPinO4sbzZmeOL0CjSsv6eqgDR57O7yu/xMZdcaA8wTIKZlc18hbENVhEWR
	On8oqHt29fNl76oN8Ela7Wfz8dqO3FXpv0AccBme1R6SryET2JCa+/VConUw8qQcF10VbHfCYrB
	79aGNjOAq8ETiZRTjLVEWT7RSq2u6MBz328qKbvOPNeagdraBQemEjkQHcvfUDEFuMRWPZ3Wrlq
	dVFO53zFThLOddbh1RbhWs3LO5A5hgLx0t7NpOsZcu0G23eoZgwyi2wkNL3dqAMEOwlDV71tHI+
	qasRBZKhhLUF8dkHzqJyuc1MeeJN1RDohA2rkTGZUPMTltpbG4B05eYPcZNc1nezaiS+PIK9f+x
	3s6b6B5aHyhgc4MhsZLoerIHZhXa7rogcbrOeSN+1NKnCeOpUm9FYz0Udww0Lv3N7T2FNWybuhJ
	aQapSifc/MeGynr+fKeccAqe+fLhOAt4BTYxsT4GvOr425mQ2w==
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr19965915a91.20.1796117420886;
        Tue, 01 Dec 2026 01:30:20 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm56845569a91.4.2026.12.01.01.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:30:20 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: rppt@kernel.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] memblock: add missing newline to mutex.h
Date: Tue,  1 Dec 2026 03:30:16 -0600
Message-ID: <20261201093016.29746-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Ensure the memblock test mutex compatibility header ends with a
newline.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 tools/testing/memblock/linux/mutex.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/memblock/linux/mutex.h b/tools/testing/memblock/linux/mutex.h
index ae3f497165d6..17ca8a985df4 100644
--- a/tools/testing/memblock/linux/mutex.h
+++ b/tools/testing/memblock/linux/mutex.h
@@ -11,4 +11,4 @@ static inline void dummy_mutex_guard(int *name)
 #define guard(mutex)	\
 	dummy_##mutex##_guard
 
-#endif /* _MUTEX_H */
\ No newline at end of file
+#endif /* _MUTEX_H */
-- 
2.56.1

