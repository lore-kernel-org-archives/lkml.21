Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469868;
	b=OCP7LoAJBzkMssFbvIU2n2ZdF1kdEvUp2b0ewFmFg7yTh0XjuGDpws80QAaS5wcH/Tix
	 onYwSblqda9TP3urRGYwhBToyw0evX5IuLifb3QQBRWtXAwXLU97WKLbyzWro0OM12TMi
	 i/XBOxzvz5Rzcg+xz9fAiOucYl1iY/XhTTtyDDgMZtPaEzElgfrLYYkRzps7Mq6zNdo0t
	 eACIJOQXvu7TQyqveQlTd3uxvfVpQvzXuApeD5tmSLo8qWf521j/p7QEgehHi2hKMUnSG
	 sDiJ0w0eiP1v7kqc2OEyMydo7d/3wWl+J7/qzplXoU/aql/kRM7gmsKLMHw4zMyy0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
	b=fUHQ6Y8kR6JB606u3A3JMkZ9uO/s1pS7iTESWN73kwfunzedzs2zYk7EobQpFDfpiZFz
	 MU9z4ml+00q8L8u4/2AvdJdw+jbSeJomScOZHPYtqMVAKoilMNUCIhQylvk6Je5L6Deo6
	 fNVHy2WQLProHulUgORmGWS9HIPUHittlGUBcRZz+AiiDrx+pHgG+dpBdi2dGXd871KRr
	 I/iV0Zj6eeQZweH9OrZozQ6TPn63aYusgd3BAui0/B7i2JXAyhbX+20HqXWYahGcRHJ2l
	 yHrtNDH1a38vd4294utlfOF5x0rSXVC6aCgGtHhcuCyxusdjHzQAEfQN2WskCzCJ8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC5Xaj6r;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B078606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B078606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC5Xaj6r
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f76f7542edso37863365ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469867; x=1799074667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=CC5Xaj6rlstFJ1s6kYYBbygY714ewcM5tqT7AHeqbvcNoo2Lr+hgBZUiWXDZMtZq6S
         e4Dc2V9A+/Cf7MUSuqxX7SwyQM2+3aWAmIaGeJA1BaoVauKjphmFqFFpwfwOjLxpQRao
         E+RtRZuA3LWij7FiqqehBJ6BEdH59DnzQUVg2i5/fNEcrIbZz7M7+sa6lodRoig/2uBh
         VWLXQJge594dUQqpKXonxadt0UxqCDWKUEtMzsqWZuTcRULEKGHaOK7INESuZOb1WgbI
         v5M7q/67c5VIaLzCjQp43QP1ndAh+bm3HnS52smIqL97J5Ut7m8RzP6qMBic/v6rxB2j
         ntOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469867; x=1799074667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=u0zYQHbhUq1UYM3tbWEB1NhlaEiMwgF3NHPfF67an7P1SQx1flLfH88iegeKzVTHmq
         jT9y4+PRw0zCQEv0bPIZT1/Djx/VqEfFHLnN0tuZAqzulCu4nj9lVbWJmzBh3UibxpGm
         3KanzivFY+nuyCTW/iHBflVhKvBg/DNGKB7AX/3SjUXJYMn4RLmDq1Sm0gOeVDgCYKzP
         n4UPS1Swo8M8Y6XdTC0EPHjmZOzkKWdeLw1wiRL7/rnRLmUW8PEntugqAKnI494rTMUM
         Gdt+wk3nBpVpwpbuciukK/t4d3lT10NyWarK2BHrfopx5ZRMA2SAfv1/m6a7kMihTK5B
         otoQ==
X-Forwarded-Encrypted: i=1; AL+hErEz1mIKBvwvgTnvbNVzJQfKNwWv5TyGaRhvXWoxqajs4k3ipUJtRHmQuPWhEiEJu+3iFo1ZS5+V/jDsfVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoQYHCm0wi5QSMnOWdmLYLZGSXCpyoV3m4Rsxiu6UKkX8SxYcf
	gmt1yhgSsCXoiZLSlZ4gkc9VX1qBGtMPNDSHGQskX8lS+c8go9KQdVm/
X-Gm-Gg: AZFdTZeJERlRsf5fltLWgCynkcIZqN4LFfTqN2YhkiV61/5rl9enU4H4gLAkeoaOsrB
	QixYbJh/elRS6DLRuc/dv6+ZBl2Jo3xGhlubzvSzjWDqLApD3JAWsb6ar0ZuwGEZlvpFiIydRmm
	0024SpK0hztMLjZrJ19jvhKRMhpPdAF9MYE8OePODt0RpwstuFXBZNBvJOFpQ5dICv+evzy5rx9
	XYz2/ufzmHEcWB4ZATfOgflMB81QSCKL+y7L+1sboKcxx7Uv+pMaCPUwlX4M6qy3rTUaKcZ3stW
	AQ/Jss9825pTqWpc5f60CkUh8oBO3pPdFmraT9cAorOYdlvhGqfa1Blif9e3kDDVzzEqK9q2d6B
	LGMc+O2pDXhtub6muTKl+Mrdc5IYLggydcHtuHpvXuFq7ZqnuLKmJjjYzr0yxq2Tdh4wgwTSjxm
	2XUz9TAi4OCqNtjjYKmnWdgGT2Ek9MDBV1dj8jMN4VWU5/J5lEkvM2n6URLc2Axt11uStwu3mu6
	Rk6HNhHVrjjsPkXR0Jt0CXMBbbYDzDYW3swjR5lIA51AvWacM5/AkYWVRG3DI3LlpDZZ8+/Xqx1
	edifoIeh0GpMfB4476AkyXO0AESWkYK5LwuRU9ruMREUnHcys9Evg4hkJURSs5QF1L7s/bdr77+
	wdefkC65Rt8yH6SvF2yP0GTPWmLVw31dECJ1n48EmNDseNSl4GPnCTlHfYjzNNr5LhS/PAAc2X/
	vSIKUo+vi99dO7XpLAtmYp3eFpP7qknC/x6lFnB8mvQf2ZLqR/XgSpeK2Dwd4SsCIzPsr+hhDKQ
	KnbUkhkceDIpQekTjyXZCaWoTzTOe0n76xS3ULN40hA4/rLhZhUGlNyo7R2jDpl5JI8s0ucJ2n0
	trvcjZGKOjmYPaIDdqujopEikw==
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr188862955ad.7.1798469867511;
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 2/2] net: migrate xfrm_backlog when a CPU goes offline
Date: Mon, 28 Dec 2026 09:57:37 -0500
Message-ID: <20261228145737.204161-3-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
References: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

xfrm_dev_resume() parks skbs on the per-CPU softnet_data.xfrm_backlog
when the TX queue is busy, and xfrm_dev_backlog() retries them from
the NET_TX softirq of that CPU.

dev_cpu_dead() migrates the completion queue, the output queue, the
NAPI poll list and the input queues of the dead CPU, but not
xfrm_backlog.  Skbs left there are never retried and never freed.
Now that each of them also holds a reference on its net_device, they
would additionally block unregistration of that device in
netdev_wait_allrefs_any().

Splice the dead CPU's xfrm_backlog onto the current CPU's list.
dev_cpu_dead() already raises NET_TX_SOFTIRQ, which runs
xfrm_dev_backlog().

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
Changes in v2:
- New patch.

 net/core/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index d11296224dce..fd4910ed6b54 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -13195,6 +13195,14 @@ static int dev_cpu_dead(unsigned int oldcpu)
 		oldsd->output_queue = NULL;
 		oldsd->output_queue_tailp = &oldsd->output_queue;
 	}
+#ifdef CONFIG_XFRM_OFFLOAD
+	/* Append xfrm backlog from offline CPU, xfrm_dev_backlog() will
+	 * retry these from the NET_TX softirq raised below.
+	 */
+	spin_lock(&sd->xfrm_backlog.lock);
+	skb_queue_splice_tail_init(&oldsd->xfrm_backlog, &sd->xfrm_backlog);
+	spin_unlock(&sd->xfrm_backlog.lock);
+#endif
 	/* Append NAPI poll list from offline CPU, with one exception :
 	 * process_backlog() must be called by cpu owning percpu backlog.
 	 * We properly handle process_queue & input_pkt_queue later.
-- 
2.56.1

