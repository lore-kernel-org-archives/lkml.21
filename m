Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674166;
	b=0PRSQqe2yf7BkfVFkNWFFRhicr/Zu4TFkb0XAY4t4WC/yC3OGTjjKG7ZQRQJQkyBsBgJ
	 1vwK2OU5YOPYbqm98W0sKpmbGKddiEVLfuiY+9PxcXGeQlNoZtBze13WAVJFeNNZp7jVH
	 OFzBfws4RNKCue26W7nkRYwVYfbii02JaX8lfXKm944zPJmoS5szmVNx08gqe3PRtEWQK
	 uvWS+T4ugF/rzeV882/btRvOO4qIPIJHlOa9jawc/cdciqhYXeCStAheL/lNfvT9idRJA
	 YkxNw8TriPxsN/5uPx7dvNs6Q2J1uOvG0o4H/47Kxdv8mBWH9OHsfaTnFDkLu8Rwlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5i67QSf0ZY70LeLf8TJVNYqpGZCCBmjAbUDJSRPPzE=;
	b=l/a6/cSrw5jNuZ3p5fYNk2EpIFqEp8+0MeFwpAchbquTOSdkSXQJa2p5Q3DlpP73BVAK
	 vgk44zMmmQueuMBavGR5xN7iUqm7Lo3FRtzgsunll9tf1ps1U98A6nDJzMeTcQ/pr7/oT
	 I/A5lRWNUI2SWLAQayIKkAQMxZtA7MbpzCCw+pBayr3whez5lSV81/F3esuK7pb87J8zB
	 vVtjFj3b3D6kAxslmYzsfuXM+ZlrbekX41h4ByJ+xCUoMyN6Ba8NSV9gyKNI1R6xGUgGP
	 TMB6HnOWmM/Wis9mpKEm/jBtGlWNckKCvlcHzCGiLI/LaBPVeeed3FRCz26z0z94BOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyPkLGGM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5520606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5520606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyPkLGGM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so67051335e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798674164; x=1799278964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5i67QSf0ZY70LeLf8TJVNYqpGZCCBmjAbUDJSRPPzE=;
        b=jyPkLGGM6oa7WEnU553O8nvYJ5QPf0jJ0+rw0Jd0HIt1eymaD2hfC4dgg1m56h22ID
         0yBJ5asywL+it7sjy8I4JVE9KWIJhTKbtlVRQv7tzvSZhUGBcsO4syHOaoNMgDpqZhnN
         MvJExw4EyDiBo5jIoOrlzdFc1yHPX3XzlthJgjYa3oBSz5lXKcaQ9NT+1NlUJeWfYPZH
         Fa2eCqkXi7QcJILGDGRVSW63vxuaD3rMwz9WrTM8ZtRuy2rqom/V10NhsglG4cqSHrZe
         s7iqwTWwAMMwrZ5PMcQTbG+3Q8YRnCy1OQ8pnbsQyxD9eUZoLEurgNQ1oatdiH/MfgCU
         g1Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798674164; x=1799278964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5i67QSf0ZY70LeLf8TJVNYqpGZCCBmjAbUDJSRPPzE=;
        b=IMrzASiyVLh+vYy0lAatYRxllVorn+idA7wMNvQ+Vp7NQHzkIjac/G2RRNS1uG1cSf
         qQOmbqOW1TCflyHZfP+GDnJRowrHOOR9BY5W0SD/KoZN6ZF2tSV1luTjD5hYpWk+i9Vu
         Bbnm8MpNOzo0ttTCX3tEY9prduaBi3P5+Yj2AMfzqZ17+tY6U2KpiSJvMjW04KRBZGZq
         Ot4U/mTJUtPPJ7ckdu9QDuLiYs1V2xOHFEe5kyXeY1IjgVXgpD+0hL1+5PhO2VR/8OLn
         eaw2T4GL5qtxosUGodxoe5MhImmzq+JsR8NMG9nIGYrDh4tyTn0P3k3vY7fWLyP9bty4
         lLvg==
X-Forwarded-Encrypted: i=1; AL+hErFYfI8gMaiorOb6n0/34pU4MJtnNvQsStY9Ok7O39H5MgC7yTnxaU3fkuhNetOjS/tnsXXIfOnlAzrFobU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkqtEUq/SGVSLN029rfX+YrBh3Sqv6NtFuMEd2M3BYpnl37Z9Z
	E8v22DlUiSYJViakdK0Ai1a2R8CiCe+OxiFkdjA4jUxD4lw7SMy/t1M=
X-Gm-Gg: AZFdTZdA0s+iPc5DM9iZ7ky8nnOEg2otDEM9ZVi63G2lIgsRpWV2acWiwrGIBvTDM3f
	pDKV6KFrgzrvu4TwTFRhTxGcVJn0qjO8T1/WLbaIXF7JbcneossHikzFntYqFHXe0SPn5BlPWL8
	vJn5PAV6ObPcaTGuSp4dTY9JXjGAEUVpei4KAYbMGKLblL110RIG8lhd8y6xxaoZ7YYfxS88yQj
	crFjBMsRjzvK8BwjnVAKnK+wiNjLLplReAhI6aMs5eWqtf/aQF3YS6HHR3oi5w5KE8saf50xQWA
	sHdWZuDnUkmWZp9XmoUtrYSwBU6BWhoussdtQ+re5GMZIGuiYZFbKIBD2BS02Jr0cJuBMhE8Kil
	y9RaHrGrwGkJe/MPHS5mqsZMt/XaCgXSWow2H0BxYJgHZn+ZHpkHdkkagl3pHTt+oGpjlwDp8tk
	JB4/GCwGG6NneWN3vUeDnBDc5wjnm+FZVtjto3B4P9dxx0tmIwjo3GQaQ9s9EHtPHArMXHPrONv
	2i9tHipC5szQ1kf3D7qz6ypHuUFpEtATIlGY1LNa7MIo8zXKzwV+sl1RZz34KNnvgRfFfKxN/Ws
	Ere47Z0c+N9GtTvLo9VWr6hoPg18qEjBqkczkeS/QHtT4eF25r8=
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id 5b1f17b1804b1-4bdcf8c6ademr428328075e9.35.1798674163946;
        Wed, 30 Dec 2026 15:42:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm520979555e9.0.2026.12.30.15.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:42:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Cc: brauner@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4 net] net/sched: cls_flow: stabilize file credential reads against recycling
Date: Wed, 30 Dec 2026 23:42:34 +0000
Message-ID: <20261230234234.3472078-1-tristan@talencesecurity.com>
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

flow_get_skuid() and flow_get_skgid() read sk->sk_socket->file->f_cred
without stabilizing the file pointer. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and reallocate the
file object, causing a stale credential read through f_cred.

Take a stable snapshot of sk->sk_socket with READ_ONCE to prevent the
compiler from reloading after the NULL check, then read sock->file with
READ_ONCE to capture the file pointer. After reading f_cred, an
smp_rmb() followed by a re-read of sock->file verifies that the file
was not recycled between the credential access and the check. This
avoids taking a file reference altogether, so the fix introduces no
atomic operations on the fast path and cannot trigger fput() from BH
context.

Found by manual code inspection; not triggered at runtime.

Fixes: 0ede61d8589cc ("file: convert to SLAB_TYPESAFE_BY_RCU")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- Replace get_file_active()/fput() with lockless READ_ONCE + smp_rmb()
  re-check to avoid fput() from BH context, which could defer socket
  release to the shared delayed_fput kworker (Willem de Bruijn)
- Remove linux/fs.h include that is no longer needed
- Eliminate per-packet atomic RMW overhead on file->f_ref

Changes in v3:
- Use READ_ONCE(sk->sk_socket) for a stable snapshot instead of plain
  dereference, preventing compiler reload after the NULL check (sashiko)
- Reference the parallel netfilter series that fixes the sibling sites
  with the same pattern

Changes in v2:
- Use get_file_active() instead of get_file_rcu() since socket->file is
  not __rcu-annotated, fixing sparse warnings (Jakub Kicinski)
- Include discovery method per sashiko-bot request
 net/sched/cls_flow.c | 58 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 48 insertions(+), 10 deletions(-)

diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
index 2e1825f09ea17..8183a24fc7fe8 100644
--- a/net/sched/cls_flow.c
+++ b/net/sched/cls_flow.c
@@ -208,25 +208,63 @@ static u32 flow_get_rtclassid(const struct sk_buff *skb)
 static u32 flow_get_skuid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
+	kuid_t skuid;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kuid_t skuid = sk->sk_socket->file->f_cred->fsuid;
+	if (!sk)
+		return 0;
 
-		return from_kuid(&init_user_ns, skuid);
-	}
-	return 0;
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
+
+	filp = READ_ONCE(sock->file);
+	if (!filp)
+		return 0;
+
+	skuid = filp->f_cred->fsuid;
+
+	/*
+	 * Ensure the credential read completes before verifying that the
+	 * file has not been recycled under SLAB_TYPESAFE_BY_RCU.
+	 */
+	smp_rmb();
+	if (unlikely(READ_ONCE(sock->file) != filp))
+		return 0;
+
+	return from_kuid(&init_user_ns, skuid);
 }
 
 static u32 flow_get_skgid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
+	kgid_t skgid;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kgid_t skgid = sk->sk_socket->file->f_cred->fsgid;
+	if (!sk)
+		return 0;
 
-		return from_kgid(&init_user_ns, skgid);
-	}
-	return 0;
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
+
+	filp = READ_ONCE(sock->file);
+	if (!filp)
+		return 0;
+
+	skgid = filp->f_cred->fsgid;
+
+	/*
+	 * Ensure the credential read completes before verifying that the
+	 * file has not been recycled under SLAB_TYPESAFE_BY_RCU.
+	 */
+	smp_rmb();
+	if (unlikely(READ_ONCE(sock->file) != filp))
+		return 0;
+
+	return from_kgid(&init_user_ns, skgid);
 }
 
 static u32 flow_get_vlan_tag(const struct sk_buff *skb)
-- 
2.47.3

