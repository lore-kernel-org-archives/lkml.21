Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596763;
	b=FhzdRQrAgh5sHV5WWRhlXtYgs+QGu11tTt5x4EmrjAj7f3ndeaOK4Y05XD1M02Q+KGaZ
	 ja3m/cNHvg7RMuRyTH+Zm95Ak18ioPfm+6w7T7UlEiI6MZReYY9eKzsyMDcQ6OxYz0loS
	 nP5RWLtXO3BbHHgcIXAo210LGEysITwGjWN+D4Eqt97+ZUiQixuTd8IRoruvh1O3MmXsf
	 sB8CcnuGbREDuBH4700YHogk3rkzUre4NYtl8UeiPIXsTp+/xVsKbb0gVdJ2awRcLPXLZ
	 Hzo+g7ok88O6SLTVkJ/mbqFsxhH4Q8IXHWMhM2dGyIIuh7eT9UoPzf75bH5+BfRJUgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
	b=Y8VhAfyBhYPC8txKPw8D/hZobdc4RmfFxM3LG1Dp79pqmgae0QZHplxcHHgZNSDa+ccb
	 TN7pvyPTpwU8OmcEFjulEldZynESXTJ9aBuJM3eGh7MmYsY0iagQo4lFzvfoDQdgCBYrI
	 7gxCMHfH8zxKA35T8m6vLfp0L+QCr54ZEzl0u+RGuU9ywVghdYG75N8TR/cN4Id78deIi
	 ozcwlZXa02qTx/DFD08lADL9dS2R9Gi9W9uOlA7miq/8lbsepeG0BfjzdwRd6HAX90fK3
	 kumZvaknyp98fxnPkmAnzeU6/A0KrQuiGiuDQZ7cYwuloP4sVlQ0wDjKg0lE+TUQUJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Oh7Hgtam;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4320606AF47
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4320606AF47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Oh7Hgtam
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1342695f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596761; x=1798201561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
        b=Oh7HgtamO89Fui0glqtlLsTllz84bs3zI68FTWx4o0Urb4u5WDjQd3XMo0z67wAFBE
         Yn3N8FSjsy/XKlpaefzn1LzpwkssF9Ey8G2y4OO9oKokMA/L1sQg/S9TMz6eekCfrhlO
         GNRXBDMOTN5dOWmQzpUH7EFHJdLqVqovdd1UmwmkGu6Nh6hk3nOCNIChfVErUVX3Pgtc
         rBoDEGrgwUBJXTcenZETsi2xcqXT+B1eiXYrvDG+xjHVyrcvHIi3vSm6FE3cjOZ9q4C2
         DZBzrLAohCJgF100StoZm71sdXc/jEoTcbQtTD9VgunCc3reAW/mMHAAQvX1j5FlnT9A
         CKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596761; x=1798201561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
        b=sG5nXSyMhYG9eeZ31kUhqd13rG0xInoTqSu/GP6b3o32NQCe5+rWem24prr9iE0yYj
         FrLXVzwyBfDBVoNkeLwr0XNonFGjO3vXtLkjGVit5ldevHH7LkiVbTTBAGX+eGiIU2FS
         7Kdf/raxHu7bPhK7pziSW48u2zzI0Jrmh1AWcTi+ABougb3rNo08uqVnUy2gj6uQKCy9
         Ssbd9zbvt+hlVToMhqm2oRSxGvn2AcwXJt+3KBJs2dLmicN8yssYEwTQq+tkAo8t/9S1
         vv9hLONZdbGgY2gEDPm4j80W4oSfDgsisMRts959ujGUCiceCEXXsXKWVZVun92prHi9
         mx5g==
X-Forwarded-Encrypted: i=1; AL+hErGIhzaj/3ULGD9ejGsjZtBtF8yv/ja+rcfw+suUx/P2Q7l9QyAn2XkYhXPAb1ql7nZ6fSlPXZaqGoQ71vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWngSC5gzcjv6UytPRzuM1zMhea4xZRvf60btbwKow73XgaAhZ
	v+fx1bgtNO3pXVs8ya/AO4eBjOTEpz29goh+Mglo5TWYpxWPkba9eXL8qmJXmm32q3I=
X-Gm-Gg: AZFdTZeK4AZvED7WW35vnwtYlN1u0lInlWmaQFJ7Q68gR+0RZlIix9PaE0/lSxWHvah
	/BhehdaqTarrMm15D/muTmNyOA+11d6rfBqZIs633dpb3fdTiaXjwBTjX/L/BEgRF26Ifzf/z9s
	im/CNoyMB1pG1F2YlaTHMB6qqW0LGESSc2vrwx+Hyn0pFlabxxl/2L+UTJd9dtOCdnHvocDy8IA
	VnZu+HBjJswTsQRK+xQBPsWOzoEcJev1i9Sx+HTTiijzfjvJFDYt7yo+zRdEvd4k+uUbbq0N8Go
	Me19QqI2joR938zFXv0vjlxlmCcpRbWPzle273a2FoTT41XD/wYl7uWBD2uaP6JE8lYEeVwOZi9
	6PLsdIYxxLICD5GYzgOLFZj9nKzOT7crU0r+FgK/SqGGUUGVhHi+nxfwbcZ6976fYftuwP3STR4
	pmTRVYzq6qD/wDR5a6wZNtzEy9UghjN+YHiYfFmgNjy+KOLDbw2MMPBtl31Y45D4K33w207wVnA
	EFw6//DsRMJ8ZZCp/I280Qr5wkPvNsXzeVfcgZGPi7PFsM6QKjISNPBzkhRRUrbrnQaYM8EHNoT
	sHj2WdM4wEmjAGh4yT2FVajZfriFHxKcG+Eu+TV4/VGtkzNT/J5PS4KzY5XZZRwCZiGe5atcwsA
	i1Pl7V+jMSvIUKnGklPufa1ITvzAC5Cys1QSC0RLpaZ+675GHFjc=
X-Received: by 2002:a05:600c:628d:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bd9e0dfc90mr91326545e9.35.1797596760974;
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 39/51] ceph: fail the requests of sessions that are torn down
Date: Fri, 18 Dec 2026 13:25:13 +0100
Message-ID: <20261218122526.3429257-40-max.kellermann@ionos.com>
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
index 10088bfe64da..c49e5bec33a9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7149,12 +7149,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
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

