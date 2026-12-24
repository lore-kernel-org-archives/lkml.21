Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130606;
	b=ia16alsX7+XDbueAbhOqjWF/5Kvn07mdIdH4jwYF2+SFa24RWSiRJw6SbDcmQVoyamNm
	 dpQXxAvRKMoOmkPOWqrRyUpNkQuAGtwBMmc3/5w16c6U45rlh4Vecpe35LwZvtIxrsYqd
	 f6I2gErlGjWi11khrGJJVMXf+tAwx4vZDMlLRSCIUwohf2DiU3x2A/SvphvM/gwQp57uG
	 k20hk/t+BIYGrjiSs6N0bzAklwBU7KPuDLkB03DOYkEJbkNiaPp0WnurOLpPDKFg1hgNw
	 8rNlNqa7uv9SpX73MFB0+7Y4Sj3Mtl5q/2rrEjgwfGNrZrVEPZRgRuA5pLHXC4gZDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
	b=ltQG+rfvDYm7H5hiy8I5GsuVcUQGOKoWHnQ+pFQJyCb5dqn1Q0OzkdiaUppDCnFEMZj8
	 6tBFCTAGR6TjntoRRVxWzj2Pevlw8azEMJgMY64G+xXwX7NBfBQQGHNF1+bDwoGLkZXML
	 uw0Bs7WxJREJBpof9E9avRK7LQqSXTh12Kob1nHIk8vQDNeANPdt1y+txZXdva+kgdIW6
	 dqyPKSfHbxCESdrPXw5mY/SE5SCoHTfD23g/5JXVSEkzogAwLmTRlPWaQ5k18vSTDCPMA
	 B22YhCGKdOYvF3ppre8mgWvttYOG5PJM1K7UyDFuQYGk7gKWIOnkCx2H4yluv9WDPyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGe+qGiv;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6937606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6937606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGe+qGiv
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso19680005e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130604; x=1798735404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
        b=aGe+qGivcYvAi7iIyJeybupEid0ZZecBu1d1bBU7PDxQd9njD2eYsqBuq7n0Ekuv/G
         PsGQaa5YVf362JB+3oR/KVotfVlfk1aj8NDGIlbW6w5h5W/nv2t39cwu3stnz2nuj0VJ
         +3Mveh/a9+67K4kOznptNYaoBTWnwA1oB0n4KMr1QBT1RLGgvWS0rTSaQTOfkw/jtG+R
         yiEKxzZVa0Sq08F6v+zEiR/B5MiFRtBsdIlxfLfkG9pus+8t1LYIx25Wh63Y7jgZws/U
         7ro93JqnZcFH4CakgmpECO0xoal3/HE0FIC5F0oDNl/GLduCSDkQFSn0SqRm7KmPOKXk
         Z3xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130604; x=1798735404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
        b=XV3VePtN54Fnu9gfRnABPcpexZmHfI1VoBMyM2oi1fuIid+V1Qh1yH8DAlxMlz71dd
         /byLSU1xQK0rh1KQWZB4VGSxvAAs2wASQzNFbS+mY/3a53a06frd0N99oO9cgWHwvt7c
         yF0KrvdTvi1N+MHT6b3cZ23ERwOZ1klsjxRyuutUw2YH73mPUqxu1aQzk8bICjXBE9oY
         X3TSpn+JHHFjdWZhc7LWndYYB7GjW7xX4cP9BAKTcGcNL7Gk77bazqf+U2AlgnYcKPUj
         kIYzpqKTg422td2aQcleVkAefDdCjO3g8yoChCRQbfElFZnin2/9dK3xkSQhDTvB3W4p
         f8oQ==
X-Forwarded-Encrypted: i=1; AL+hErFoUxb52ZeRmqO6dSNxSFw/vg8YfHQrKm2x0o0LP7h5k9RVWh2tTJ8+TmAthHTIHt6QUWA1q7fSiCYMzXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmuA02Wkh2n+85pRp814tNygnqTttbw00i0AurKNDLwY6M+nW3
	eFHxFz9c5T6rvFZA3Y3NjDO3ImYTBqd324w88iYnY0H20aogtdG64lk=
X-Gm-Gg: AZFdTZfeK88pbjevznRiib1W8mHxKnlhcDRxz9vlgRErXvHgkxpRjjDpaZOJSARbAs2
	MqPfWLLghdPyWvuVS55kCEWicULdevlwmONJzuioCohOYP3XOzmZmnveeg8lT5KC84OpttJ8414
	3NKVDB6kXu14K0NYPjlxEMdaoFoBpKa6UGAxcRD/fzqm9l55LnjWrofyJtAyeKoFI91SobIWG2j
	L8w+/s/8nnDhlZfi7/n392DiKXK+aSS7+qsUMl3/88/IOaafxO0XjIm6rKqhl8fZlBqqBcuuGuC
	x5KjZeDQ7ctvIEpElpyVuZ8T1cae+gKXCrNRC6nbjpsE2eeYqdzmK8ZvPUAjKIQrTU0wu9v2l/L
	qe/o6ABt5O//nBcj4s1SVqQvjaFiriWMBAWQoW7srv9g5jQL490DhWM2R6JAErLn5xhuS26H5tm
	YoBRK6lSZ+4/YRJrypDl75vdvtNLQv0jLJgy8Y7ScRsjbNeqAOnEe6oSfHJK9dcfNfRJrD0gCNm
	nrcRNfa6m5KT6VVHh1Hd7LGfgfNnV9B+YgtuJi2Ha8fX/x4sWGmQf1c1Mh0RssG3SBhKNT5zYVG
	zguX9siauMR5KBX/neKC/ZELDsxIr5JOLC3p
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr178621875e9.12.1798130604099;
        Thu, 24 Dec 2026 08:43:24 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm420531685e9.14.2026.12.24.08.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:43:23 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	kernel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: penguin-kernel@I-love.SAKURA.ne.jp,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 16:43:15 +0000
Message-ID: <20261224164315.1910684-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
ECUs.  Additionally, ECUs that have started an address claim but whose
timer has not yet fired are only on the priv->ecus list, not yet in
priv->ents[], so they are missed entirely.

If a pending timer fires after the network device is unregistered,
j1939_ecu_timer_handler() re-maps the ECU into priv->ents[], creating a
stale reference that leaks the ndev and priv structures when teardown
resumes.

Cancel the address-claim timers for all ECUs on the priv->ecus list
before unmapping.  Use list_for_each_entry_safe() because
j1939_ecu_timer_cancel() drops the timer's kref on the ECU, which may
free and unlink it from the list.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
  - Use list_for_each_entry_safe(): j1939_ecu_timer_cancel() drops
    the timer kref via j1939_ecu_put(), which may free the ECU and
    unlink it from priv->ecus mid-iteration [sashiko Critical]
  - Clarify in commit message why _safe variant is needed

Changes in v2:
  - Cancel timers for ALL ECUs via priv->ecus list, not just the
    mapped ents[] entries [sashiko High]

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..8140562eb9467 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu, *tmp;
 	int i;
 
 	write_lock_bh(&priv->lock);
+	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

