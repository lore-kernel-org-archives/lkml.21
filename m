Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133776;
	b=VAYCf1fYb/g6qgFoxAmWNzUpmp19xYZWfJgZb1rx0dvZgadyZJoL28J7sGBShh7+ZsU4
	 IHvpXNLmcNJyE65CiDiTikbcG/TemRpzPw4uTCRzJAQ/xDAckDfYdmR9f9uIY9/DzhZ5J
	 LVpYOimRGDJ4fkIOY06rMtgWQyXuykc/fw5LcQAiRsaBgLbxm0MBzStf2vXPlZXxmX52j
	 iWJWNSoo14dlng5eA+lchD5iEwGdS5qlrsEqFrhXMPe1y1SjnGT8Ks2Z2zdJ+rJyPrwWS
	 DXd+qAX/mQbgnjW5X9oQEd4NDNgQggmKbGNEPAD45qRTVsHJqXuA/Xm5AcLiiLGK+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
	b=jHPxIF2VU65iXRBqupTwO0DIhcwts9oBKNn6AHwbiyzZ1VwsbZ4pxS08MT8K7rm2Clqh
	 vJi2MbBjnKUlgi2o7sS3RHwn5SsvSc9+2Bzrynhw/mimVLsdAv4YBEMgGEIv87hGZWrdh
	 bU1jYJibzhekeDD+yu8CqgJF+qd9j1SpdiAM8xy4JtVdL+YPt4ui6ri7SIq3zCjg/ZDrW
	 dkJh1hXypEvlvmEkRd/h7Un8u5yGXHaouAO1S2YfbDxBaaykTkQ4u9ygT/qKcgNbL9Vyu
	 7JVC3XlcrEFTu+vy37Ul25Fkpfz2GvvqMGdz23d50WsPqultGqarjExYKVKuEP3humw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7qdUvhG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD28606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7qdUvhG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso25789725e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133774; x=1798738574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
        b=o7qdUvhGo8NiFzErNFQTKvs6uDrmrRKZvENii1Bo69gV9e/UEsHhs8FLNBRPmGIPet
         u+jUmLSKguhoUcuOD+dULtZ6NZrEIPakatzd7UxEZyTzPtjnpHH7hu+FcRWfD+VnZEbo
         +OVtcFj/NsENkKCebSwIgpIAbHRNQI98V1TpKz1VXI1AdlAnUbU8tQL0SkKwKU5hktqd
         ny5xjCIMp+XtXQY8hbTkfVFkGQngrRudiynkl0IkzjCLEkYpIU8yNYLQLlIiYEYTNXw0
         hJRmgxeWbarZkzr+fUhiiENjkHmUX30wx9pFX4d8OJ42zSfQDT3DAtwI364K6gwY47Vv
         5Ijg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133774; x=1798738574;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
        b=qUe8FMUfuTRxl7hTM0um0pzxi6DpqFDLj/9hzmJKxlqaAoW42JtjXYwm/mggWy6ch6
         Pdwp/EsGpc7L2RHP6gYJLI/whpdA/Ed099qRMljibA2kDnijmbbAP2tADYCe2329n6Lz
         QcZeUn5uOjcSS07pl2vU6PeTE/Xi9M7qdA98jFSHxIzpXiH6PnvQeZC8uXLrEM6i/2z2
         e0fLkmJ7Fp2Xd6zMbrBEyV22j6EiY8G8bJhbe4guc3bwj2cJjAUVJS55y8Z9jsy1808a
         aYW2sKbR9ckapzfX756VUjrZOnuEimAL+YgHtT1nFWHcVwxyH+B9BNchkvFUDtNlGtaB
         TnKg==
X-Forwarded-Encrypted: i=1; AL+hErGbdqkmxvvSUm24TDMZCmxbvQoyfg6HbWV2id/k8ePL8yTtj3Vk7qTIu5WzBkPsiwdAkzFevmh+buzhSr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy4J/NYmcjngSBz3kSbFNbs8QByOf3V9O16xI/QRedSXHoBeRB
	5BZtpitBk5skjOyIVZrmU0l4Uw4sr+mEapmZJVevVUYdzxQviwDEZaE=
X-Gm-Gg: AZFdTZes9ZyubADcE1vgKM/cul1Q3Dl9f2s9FCubTxKGoqW4lO5eb2EFh73C5eQ7GAo
	dYy6S+ayHNp+gKf4JkxiywcWLhDHDXpXi5TlDmEhLbxDT4pxn+JRLZpfAIplX8ZiGa26Hcek5Pr
	KRfY/56gmTINcjG40t2pbFDFlBoNaV0s83Qjdj3kfFncpkEsCeXA4nxPCYViV6aCjArE/HjEIxB
	MdTzOn1cC0zUKFqfryP7ObTTyFwXE1sivC14YwG3kj9uyOR5BVzsJqLrq1R1ysbJjhdXZWx+Uhb
	+uOd2NwC7Yjb6kWok5oAWBY2hLmHXxFatKW1RO/exCj+2bdSW3wc/s5HSlrgit7zLe0XMMlOs7A
	bU++c4Nxk/KEj7iK1XMPUOAKQUW2SC8dg1ai3sHfsKh81tzitjcL7owdP4FzwLx7zOzOFf3vU26
	sOr8URFlu6XvEgkmqMIlPs0TyyOU1yuSlosdFrKbbNyKt12dkrbTs4W6lS/Fc/XIIHUtUrVJInZ
	5RL6JmmEwIeJp5hsdyOT6Rd2wsKetYLAkcNbTV6F2rPB7+Q7nGQ7rZFdjgDoZxS/5cNOd879e2a
	rzQXklWGvGhPP7og5k1p4bxh44XjXi7IqAwc
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr118349655e9.19.1798133773864;
        Thu, 24 Dec 2026 09:36:13 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm39532055f8f.56.2026.12.24.09.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:36:13 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	kernel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-can@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 17:36:04 +0000
Message-ID: <20261224173604.2361657-1-tristmd@gmail.com>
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
NETDEV_UNREGISTER, but does not cancel the address-claim timers.
ECUs that have started an address claim but whose timer has not yet
fired are only on the priv->ecus list, not in priv->ents[], so they
are missed by the unmap loop.

The pending timer holds a kref on the ECU, keeping the ECU, priv, and
ndev structures pinned until the timer eventually fires.  While the
rx_kref guard in j1939_ecu_map_locked() prevents re-mapping after
teardown, the stale timer still delays resource release.

Cancel the address-claim timers for all ECUs on priv->ecus.  To avoid
an ABBA deadlock with softirq_expiry_lock on PREEMPT_RT, pin each ECU
under the lock with an extra kref, then cancel the timers locklessly.
Use list_for_each_entry_safe() when releasing the extra pins because
j1939_ecu_put() may free and unlink the ECU.  Also reset ecu->addr to
J1939_IDLE_ADDR so the address can be re-claimed cleanly.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
  - Cancel timers outside priv->lock to avoid ABBA deadlock with
    softirq_expiry_lock on PREEMPT_RT [sashiko High]
  - Reset ecu->addr to J1939_IDLE_ADDR under lock [sashiko Medium]
  - Fix commit message: rx_kref guard prevents re-mapping, so the
    issue is delayed resource release, not stale references [sashiko Low]
  - Fix Fixes tag to 9d71dd0c7009 (original J1939 protocol code),
    no stable backport dependency on 32ef7b4de77b since timers are
    now cancelled locklessly [sashiko Low]

Changes in v3:
  - Use list_for_each_entry_safe(): j1939_ecu_timer_cancel() drops
    the timer kref via j1939_ecu_put(), which may free the ECU and
    unlink it from priv->ecus mid-iteration [sashiko Critical]

Changes in v2:
  - Cancel timers for ALL ECUs via priv->ecus list, not just the
    mapped ents[] entries [sashiko High]

 net/can/j1939/bus.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..b21c504abb50b 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,40 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu, *tmp;
 	int i;
 
+	/*
+	 * Pin each ECU and reset its address under the lock.  The extra
+	 * kref prevents j1939_ecu_timer_cancel() -> j1939_ecu_put() from
+	 * freeing or unlinking the ECU while we iterate locklessly below.
+	 */
 	write_lock_bh(&priv->lock);
+	list_for_each_entry(ecu, &priv->ecus, list) {
+		ecu->addr = J1939_IDLE_ADDR;
+		j1939_ecu_get(ecu);
+	}
+	write_unlock_bh(&priv->lock);
+
+	/*
+	 * Cancel address-claim timers without holding priv->lock.
+	 * hrtimer_cancel() may wait for a running callback, and on
+	 * PREEMPT_RT that blocks on softirq_expiry_lock.  If another
+	 * soft hrtimer callback (e.g. j1939_tp_txtimer) tries to
+	 * acquire priv->lock from under the same softirq_expiry_lock,
+	 * holding priv->lock here would cause an ABBA deadlock.
+	 *
+	 * The list is stable during this traversal: rx_kref is zero,
+	 * so no new ECUs can be mapped, and the extra kref above
+	 * prevents any ECU from being freed and unlinked.
+	 */
+	list_for_each_entry(ecu, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
+	write_lock_bh(&priv->lock);
+	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
+		j1939_ecu_put(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

