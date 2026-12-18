Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596762;
	b=EFsg5q6tWjIBE+LK7E3Qp4uycZP4XXFJ4ZUqhPkMhJysLQ3yx0qMYl70o8q5gA/DnoVZ
	 uXSVH2Ua82vJQ2WK38D+qisqcLmRmjyI6qYu0hmEsMm6JWDpUBRgy1usY+dgs9KjSvPg6
	 VBQ2p5m3ZxN7Wn+h7aAJIb+0xKw12utYbLMokIiC1qKrGyg1K8PbNm3hJXpmJzu6iA8u9
	 LLHfY4tuUdPin0eK+xy7NtA/lR+lkSsVT3Tiz7J6/cj5JGPIwAgqeYi7HEStpZFVVtwWO
	 ++Vp5P3xnbimlKZqsPtOW7CymqKOCpwW1Vu6ep/SMlvzZSXgcPxkM7oECSfIDIvlXng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
	b=NbasZKMN9dIFi0uL0wBp8Wjn/sXLjl2N7UYhOxvqCEtUyZPOxvQIH50RuxGE1mVNqrNQ
	 bfIjZPwj6d8pJfH7YlG96+Q1R7gtdaxdVhSIHSpbIe0I87VfBPX288zxdKWEFIosj1KRQ
	 HkqpTvKN/egDAW3DoAyYh3ghlvsuCNd1I6DdzxLEX0Se6ADXj86fd7pBI6qAF6KUJQ/NM
	 ZDGjqndH0h82D5+W6vc9QYT5/vmcbPHc/EhtvrwcpkSgV2KIhqS49dlSIPwTs6FU0Fed5
	 p8lt87tv1CquMjqG/Lnvi0KefAJFNYeiscGFGjY8BUrskUPZDkyc7uuD12oROdOTR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OqDHTj59;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1AB60705F3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1AB60705F3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OqDHTj59
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9762575e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596760; x=1798201560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
        b=OqDHTj59Suq81JEGqs301v7noUoH93UYIMFrdcWKKTCsFE2C/4nAUEFgccHwO2xwBU
         O80XvlyxKZPsh74ViMQOon6XmUc/dA6i6KNv8kMuFGkoxH2JlQLADpr9Qo55lT0dn4V4
         Nkz7ZR3JHG3PeWOUhrkEm0yyLe8EQGa1al0P4R8lOo2MsusH+aUbjbOVacb2YUx65X5l
         tQ8Oi9F/GZd9b76W8sTntKmtdTvNpRaEBWTAbmB56qcFsPog9bKat8dNozUx5u2wB+xz
         oVCcso6GTn58qvSZeHqkZwYSN/1PgK9tR9eJgN64F9qN3++Igxs+SdtqBtecceeJt4C3
         hnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596760; x=1798201560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
        b=b1a22SOMOHhurol01Kg0uFhod2LsdBS1qeHlFbS+noudsT95OZwS3V7X5iYwmZ7e4x
         LwphqxjB7vtK/BJoFFaQrTM3M6Vf516oXx0BGGTBw5vtGmTu0SFzZp5ynB8Qa+o/d9c4
         hZv1/djoFZLsO2unAv4jihAdTBqchm62rBXxXrL9RJYOAbVLhh67aDPrI+MBYWygRxOR
         6JsGnEb+lZZcZuc9WimAIrroqAzeWBQTPgq4P1dTihQfP82LSJVKQ6lIycX1C3/Xxpws
         upPUJ9LFUXkTsXTKNBzZIoEx5fdlmQABEvXt2XLFSd/aQVXxhlPkDECEYldVdOt7XnHr
         PCyA==
X-Forwarded-Encrypted: i=1; AL+hErGXpXTXbe7ZykFDlQX1LFV5/iGhI5qye/UriokoV1YAHFK9yCfBpr2GIpL1EdkGJL3ncHA9VAOU854gnQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxNFYn2gjt4A4XkIpxw5X1vB9fiJCOeGDYITt9Cvm7GKDZv11e
	/zqJqa2WhrS/tEcXRm7jVxHf0snq07EpQTae63Ny2iVxgDPx8vfXUHs0BMKqK0KknT0=
X-Gm-Gg: AZFdTZdNeHg90Pmy5O+wYg92vUvlW+mUHcKU1dDOCML5yshO46HH817teTsRdCOk3Rx
	rbqwEQfXXAlUZ/fDGTQ7IKL3ZxcZkqh3Zay/PeXqQw105wyqa0Vhs0LOq8xwlPQebsgGhNPgIub
	nU+CCjOWj4rNanIRYwvNm/KUAzDqDWPs3kAQnhYZa6jR5UWpt6RVqM/3A/vRYiYq0OBlkXYnNYu
	x7jgOoaE6hqyh/qJfxKN7S4G7UwBWWUFEk0Obly+ZIAYGPKzBxZVspQCTN/f4ITB2ovz7DEk9PJ
	vRxISF3eCkR5lxapTr0oJQRGN5i+Yy5htZAjYqmhciHQc+VJOVHEuFALhV299kGsHwQTJIeLIQu
	tOE6sLnhd2bcQ4gCL/X1wLG7nHjNGWQZ6knQMAW4cu6faztkaQ5w2q3s5yDdRQ6PhUZkd1Wye0F
	qAhPxmvnr/2GyYvqGLYgasDtgubIr1CHlvWz6xC81ORtOcdWy9SjWWciI3JP4OxCZ4j04Ado0Qt
	v0juFT0+IXLYstKQDzKoQ7+q3ExY7YkERprt9bFnjkiGYIELQixM7d9au7Uw+I9d3o6BNT5o8ye
	mrNg6pYcaxn5lzrSARGfyGHIcKMnqMijNTJFKxUH81eo7moPCh6MJ3n+O8uTmBTsnM9b7C3aJx6
	RbKzexytAUJWRhoCHjejpSpwns52J7rWD4WhRV3tq3wULKnzo6n0EzyDjPJo21wmwR7ad8HfO
X-Received: by 2002:a05:600c:e41a:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bda5f78081mr27033655e9.34.1797596760323;
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.59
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
Subject: [PATCH v5 38/51] ceph: don't kick cap flushes of a failed async create
Date: Fri, 18 Dec 2026 13:25:12 +0100
Message-ID: <20261218122526.3429257-39-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.

The inode was just shut down, which removed its caps, so there is
nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 06a1383ba16b..4365e6ec63c8 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -659,7 +660,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

