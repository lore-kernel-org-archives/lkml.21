Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=pCxWONPItMS0l4tMmDw7HxRHv7sR39iTOLZcwkb1lWBDX5Q4oF8dvNKWfmxpTkIK8E1X
	 XTWMQ0z6OSIK9y2HDBIVv2bAPS5z9Mouo3r92gDFyGrYxOskSdrf8neB1nxs/onnGaAdK
	 Va+0nPcBpP8MeeNsZXSwLoM/gZv9jJ01zcEkwlifl8ms6pXuiSxu7PuN9IVUVfiTV1d11
	 pSdzUyuBb9bLfe9u6xn+LgWkpCxYYsgxSB4S7bSTSBFLcdw2RbdDvdKti2MgK1nea12ZR
	 n09ocsQQ3JT/Vv6CKClEXVzLMjIOcCPNw/dGYxsCRsR0YBJBXHW1LNvrT5RiywEzwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w22BQhrvEBFqOWo8hSWpS7S3e/NXemKyVwSRo2mA1l8=;
	b=zhvOYITJsytN4RXUpBpLc0B4pqqONLK3fSkdaGS4ZjHeGiYT13Aw8OT1gkCrAo730p0v
	 /0Ol5SermQxZLuPfMJZHkB0XtlLSy4bWuP1WC4ST26MgKXYA4PgBVZLcSXmiqnJdHi2zL
	 zoGkdX2s0HB902ueZcsPpthMtuB5LVx8wcNpZo14F3yQq0r8p+jT6uZjAvDeDoDGxZaOT
	 MtB4RVZ+AHcnsiEeztJ8sa9qyTNwjZXUwkwm07oDHU63ce/bcQkrryxBSNKpogwTxd2qF
	 oAKR4OFg9yZQnCo0qX+P7Mvilv3tN3Jgq4OZIzOfj1rb38ZEU518086En3FZPFPEmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=P8hpxZcg;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACF360710C1
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACF360710C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=P8hpxZcg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso2356297f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839573; x=1798444373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w22BQhrvEBFqOWo8hSWpS7S3e/NXemKyVwSRo2mA1l8=;
        b=P8hpxZcgESzDvCB0FjuAgxApgYo7ieesGkAEmMd9UUDoQOG9HeEAbQi+TgQZ8RRf3A
         IJD+FFvvmE7b9xwjD2tVKlFXp/+1NQafXNcwrCHaS1L9L2y3sUoEjmZW1Ena/GSRuLjS
         LthlHSMoc4gvKpBQK7r2j8vT23WQ20OY6FYhbAKqc1sx3q8KpPEM3awb5K0HvV4o79XJ
         yZq2ADWyPU1UVWJEses10YuLBsEbo/ShbrebU7xrsFvWqIzoKTk4gULQlaavXYYBGP+W
         /624L+kfB1OUhKJtNXrrIeJbTF4atgQIq4vWrGVADeELQSde6hka4gFdsh72CJQdjq9k
         1cuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839573; x=1798444373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w22BQhrvEBFqOWo8hSWpS7S3e/NXemKyVwSRo2mA1l8=;
        b=lUarIUAqNl7mXUV+vZ5QEOjRkfySV/ztWaTFbwhhVVtqPqq+5YY7i1yQjP0jYiuuNI
         zqqo0ffDHyNZ33BxdzomP4UjoCyD2ZtFE9x2Rxgpqzofb4SxQlvb+TFXSUvITbWLJ0l2
         PL4+H81W1vaiBK0N1krn+AWEKakfWTtZ3jxCLKasTUCFLph7jCptrisLNPiJuWOvz6ea
         u6mjFMv0hecRvrCYZ+fT5wZC2eUfZYBILSpyNBUyWh6MwHPeWlF+4ddL0WW0cliB8XiC
         SB72ebTTcFL4uo4KiBjAimDU/cGedGYGUCTfcgLlDr/kIMQXAVdNbtGj0F8QDPptQFlB
         zJtg==
X-Forwarded-Encrypted: i=1; AL+hErFK06uzQNSMSibLobE4IEYsxIgMtw0R3ZJE4E/1SZaKi07nSv/lcw0qaPE91Py3uZtqTb807jhTBUtJ6Jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1ifsIwi/3xf3QOY73At9zNwsY23JBj6DZ1ZE02UwroAlbQ6UW
	gLltStdfShTdHe74ZtvPq8ma5FTg1S9WS5jvId2rgLqG9aoWtQtLiTiLm00vw3tfyFQ=
X-Gm-Gg: AZFdTZc1rDY5F9gRuUyH/AQv82NZaDqNwb/N9oI/Vmydy6AQZntJOoCRhaa0SCdeuuH
	An1k8c/Dr0ImdH/lfTKsnWPEdDFnqolWF8CBNK5D8oRVz7g1nlPHosV+q5zwqiczcrQU0vTGSmq
	41zx3PEi8bgVL06lxfV7XVKgGgdVGk4AvxPi3swfKHH3oRGw28gHHpDyvPfPqCwS8rDQ2qfr9NF
	P9G0Atv0F5DplxQCV16qaMn2cpjqum+/aNr3bHiaxezTJcB8yue6gJyO/BWCWwKvfZKDaFxUQsr
	rd37/gZUYDH/FlOclAeaeShlyFaXjmSSPZMNxf+YwT1He2/QIdlCPDGIYRBF8F0MM96oMD5XeoC
	IztPBHLlLRkHFeE6Qttdg3cOWbmjqOz/0td9FrEMPPfSxpuoFHl1S2siSJs2BFp7bSu9ob/BYqA
	zY+sF5z0qjgzKxlfiPffQXDOEZoqqXETWO03JrGJoW/uWeYROsuwpyUGWvc1vthC9ucZp9uREea
	EWpzM1uhjU/r2hiDD2Yig2WxbTP3XFMe1gWHFweDq0FV9jnlYpr8KH+8fkMq4IPMKH/rdijc4vJ
	vK6OCag08nYYc7tjKot+T9AmJOEM0EEbwRsJhl6PcanxWm3wvQXQQKhOYYaNZW70o/uPTFOvHDT
	NiSNMNRQEUJWPtOrg546aBhb0RzX57MjbfnHRoM1hSV9d0gtcvA==
X-Received: by 2002:a5d:5847:0:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4ef98362b13mr6865326f8f.35.1797839573329;
        Sun, 20 Dec 2026 23:52:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 39/64] ceph: assert s_mutex in ceph_iterate_session_caps()
Date: Mon, 21 Dec 2026 08:51:44 +0100
Message-ID: <20261221075220.308494-40-max.kellermann@ionos.com>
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

The iteration keeps its position in s_cap_iterator, a single slot per
session, so only one may run at a time, and its callers must hold
s_mutex.  Let lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 6e770602e889..a9e712ad8292 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2018,6 +2018,8 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	struct ceph_cap *old_cap = NULL;
 	int ret;
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(cl, "%p mds%d\n", session, session->s_mds);
 	spin_lock(&session->s_cap_lock);
 	p = session->s_caps.next;
-- 
2.53.0

