Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816017;
	b=EhIs6rTs2Nepa/laXxhUwnaCvarfFj4QZ1jqw9BWcyd1qgAYcxTMJCFZwFRHSpW+AejL
	 l55rASY0cD3Wx7OqRNZbHA9cRCQ9F7b/TJ3IzYJMWIaEwn0QhRSUmHmRvwtae4LRW1Y/6
	 fnmZ4feF8/2GGYYBGz6gn0Yjpo7Kmls4H5g/MDUvT3LLjcu9AZUeqlhiY0Xs8yMmQkTqV
	 tRTr+hbeBHbpqCmcwbTgVpRVMDk4W1tV2plfHMw/hfZj7ZSZEhdQE4fUB6rrW9Nim1eJG
	 fQJ20V+wdmZ0+oH2rg0M+hL4gd1rH7R5Z+NlrAmYLj+Ks4wbECH6I+RA+T6czySJIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
	b=4QFg9mRcui7P/fjQNNggF4+Ohc2RRDC00Kt7pPS+RTrjmY+GxADECTWm7XVC8xhGozOl
	 +4re6qXvPyofTl6Axx6/6WDGMWBq1BA/CseM/f77/h0FjquyXJ1lo7MvKQVZ+mpQL/TzP
	 PZWkqnGRY/8GBZSguMsVqGnpilvRF3bkRl2xr37gEOPYEMhscR+teQUMWSjTejtV1WA7D
	 T4dEj94DLnngEMdwLEQL33uta4aCP2xBMsQjDxQ1ZgwAexAmClNnQERDXBmBMkJ9Cjve9
	 8G++UomC86bJLB76OaqsPaHhMH2xtNorMzQGQozGeEClEnzebvXCsz3mxF6iiAeW1kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=QrC4VdQA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E17E606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E17E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=QrC4VdQA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo635536f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816016; x=1797420816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
        b=QrC4VdQASVcoUqCgFLpHy1m7yLdriS3kN1RYKg0oT3QeVLwJMQMTYObjw9APvwysLl
         Srzi4qXvn6CRq3NcDeDbVEuXBiEdKcIMGXVWepJ31wI6lXOfXy05XMiWOnHYJLYTu/74
         8aF1GvXWKHfLdgkERiCmWwiGiSo01c8gurRU8psy4Ak552jX0ZKKQISakQhBtlZ0l5An
         tvx0Pa3LIDygESyXJVdSDiEO/5sPpbym6sa8qKI8SpPuIiVcBHRZhZbAYyGQKDnOtDtw
         ogzjMzjxvD6yxNmM86zR4L09fdbP6WLkPKHdt9/p+pf9mCsJujp+jm/7ZUXO4/BOr/W5
         r5hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816016; x=1797420816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
        b=Z+sNfujYT/5xs7bBHoOMR1qXtJuOVv3ObPU4ZV0sL1i8OYKi8qaRed/IqSSLxgWnvp
         GB57juYT67fi2yxoGpDuDauwwwgI2ndjD+sOjpY3pJ8bh0XJWF9a+bnpWq4Hd+uVM970
         MJbgqhAaOmqzAAjRSapP3s87o4KKmu4F9dtnWf+Lpthw2gZ0j/cKOCUZYA5UilOJ8U7M
         k5+kZ751IbcX3khjxqs2/nz59OMpEEO9qq03WNgeYHUeYMmkaGPSVgpDvIdjX/MR6vHV
         dmAJxJ7Lx2MgWslxTrH8eh27Qv3SyD7LQrkdHe/qwc5S+pQs2BA5czDDTHc9sbRtABt5
         z2GQ==
X-Forwarded-Encrypted: i=1; AL+hErGh9Tc91qPJnPGCsH1r8QvzTNIeTWL4ZfcIWTEJdsJonPWxRNW1+lXACrvtwAJH+SNSd3/vCPwjcW1ZD/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYBAFowshKh0eTG0RoQFk1Fj1w/4Nh5r+S5aPMdGrfZKZ+gX4/
	KRG0Avrh+kNEFpSjta7oxoNpHbTeIyMTNHf/SZqELQWoc8hfggju4sshP8EXdzvHzxM=
X-Gm-Gg: AZFdTZczBAC1JJ++jTb73bg3COR2xZdFFLYRKlYi0LBifyGmOqj2WmuNiJT/aJN6uh1
	DKskKXNOCzuk4/LqbZzFKaCDl3cNUTtdYSKFXmLki1F2z//EtnHfoO4JsnOg8Y6bOAvq5z5YR2V
	hABZvOFbsXK04C/LhkUlaz8ZSSG7awuUqgiljEnBRap1hbDWDPrl2mP/Pkq2nvKhOwwWHAcHhIy
	aHNHFzsq6SU9zhz7wZmyys1edjbyYwjsyGo/OwTdlpXHY5OuE+vvQIVr7wYclfMbsZ401ez810H
	RfZzTqoc/8z4tLOohJ/OW2vFT07tWmsjNIUGQjtBTm7majipdTXH884dUkb1nNqjKSTVt2fpC/X
	ifsC0ASYSVTJvXfuSug6l0zYZ8x0sLZrFyvoq83L4unRj2A24FSzArHGbyiXm7meUmEctc3n9de
	sxwQw6fYFK/xxxuoBLP3qozCcNBPOhE3WIku3zMXXT6IR83tFUKo+rdCRgozZSXBHBCtCKkCvhb
	+DSRP+AJT2iKU0tx7xwIpCZ61gegvWLnGLp7dWehPPrWuoccf3C9HYBzzTi2uy2uDNSWB3lXygB
	tYzUpV0yAjt2sBu4ZAhg3B0b7UjMZWB5r+8BOSPKr+VLYzkAPvinVfK3xttOQ50qLwoEJn/1wQ=
	=
X-Received: by 2002:a05:6000:200c:b0:4a6:4ac6:d94f with SMTP id ffacd0b85a97d-4e0484b817bmr4750339f8f.19.1796816015932;
        Wed, 09 Dec 2026 03:33:35 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:35 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 2/4] drbd: allocate the connection's digests after its net_conf is set
Date: Wed,  9 Dec 2026 12:33:29 +0100
Message-ID: <20261209113331.1837009-3-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drbd_alloc_digest() warns on the connection about a digest algorithm
outside the supported list. When "new-peer" configures such an
algorithm, for example "verify-alg sha224", adm_new_connection() calls
it before the new connection has a net_conf. The connection log prefix
then takes the peer name from a NULL net_conf, and the message comes
out as

  drbd r0 (efault): verify-alg 'sha224' is deprecated ...

instead of naming the peer.

Allocate the digests only after net_conf is assigned. The connection is
not visible to anyone yet at either point, so nothing else changes; on
failure, the connection teardown frees the net_conf as it already does
for every later failure.

Fixes: 5861e91284b4 ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_nl.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 44c29bfb082d..1e879a3f72e1 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -5015,7 +5015,7 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	unsigned int peer_devices = 0;
 	struct drbd_device *device;
 	struct drbd_peer_device *peer_device;
-	struct drbd_net_conf *new_net_conf = NULL;
+	struct drbd_net_conf *new_net_conf = NULL, *net_conf;
 	struct crypto crypto = { NULL, };
 	struct drbd_connection *connection;
 	enum drbd_ret_code retcode = NO_ERROR;
@@ -5069,10 +5069,6 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	if (retcode != NO_ERROR)
 		goto unlock_fail_free_connection;
 
-	retcode = alloc_crypto(connection, &crypto, new_net_conf, adm_ctx);
-	if (retcode != NO_ERROR)
-		goto unlock_fail_free_connection;
-
 	((char *)new_net_conf->shared_secret)[SHARED_SECRET_MAX-1] = 0;
 
 	/*
@@ -5092,16 +5088,30 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	rcu_assign_pointer(transport->net_conf, new_net_conf);
 	connection->fencing_policy = new_net_conf->fencing_policy;
 
+	/*
+	 * Transferred ownership: on failure from here on,
+	 * drbd_destroy_connection() frees the net_conf.
+	 */
+	net_conf = new_net_conf;
+	new_net_conf = NULL;
+
+	/*
+	 * Only now: drbd_alloc_digest() logs on the connection, and the
+	 * connection's log prefix needs its net_conf.
+	 */
+	retcode = alloc_crypto(connection, &crypto, net_conf, adm_ctx);
+	if (retcode != NO_ERROR)
+		goto unlock_fail_free_connection;
+
 	connection->cram_hmac_tfm = crypto.cram_hmac_tfm;
 	connection->integrity_tfm = crypto.integrity_tfm;
 	connection->csums_tfm = crypto.csums_tfm;
 	connection->verify_tfm = crypto.verify_tfm;
 
 	/*
-	 * Transferred ownership: on failure from here on, drbd_unregister_connection()
-	 * frees the crypto and drbd_destroy_connection() the net_conf.
+	 * Transferred ownership: on failure from here on,
+	 * drbd_unregister_connection() frees the crypto.
 	 */
-	new_net_conf = NULL;
 	memset(&crypto, 0, sizeof(crypto));
 
 	idr_for_each_entry(&adm_ctx->resource->devices, device, i) {
-- 
2.56.0

