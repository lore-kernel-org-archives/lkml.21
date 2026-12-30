Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636763;
	b=F1wZtjtNoYxoWiKzPrcSiU5VC8do8FYdvUkOM9ut8w5ImoLGl9/BrQrBe9MS+KX1CFk2
	 lrHeNzeFZLCbEtkh2fusPCFwgP/ocb2XBFt5b+Df0u/GDpERNNziiWIFQJfDq4oP4byL4
	 ZSv+Op0r4L4Vy6LPP8RoJ5BT93yhkPPb49DEAdIzsUeK/kSuB97WC0u9/cUN7NXiSDprA
	 Tm9qWC1WvsaVaY6m/HKE4uhHQrwIU2wiHVOsx5Wb4v4uCC+W9Z0X9r1gs+XURqMKu3wcX
	 W5+x2o+tX0fmAOIEO+3DsZLA5FtFhIgxAPWkG1kB8cU6Ta0A6O++uhiVZL47bLc5bYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
	b=wqd54jit+ZnCtYBkr8PFZeAk7odeQjS0D1A2E+qFGpkitMPRb150jBH2sCoOW+t5mYdO
	 mCgKdV1+Ul2CwDIc7hocov9bmMfKLGa51Ipjlq00VIRgGi8ODI0oI68kPaGIh6bWAkY+k
	 1exRBTd9rxRxPwAGabgrO7m/csEbr4tmQJjwIX1WY5A9xHQq2TWP9Nk4W7UjzZEpxeDKb
	 S0n+NOvpDmD2ugEeYbedHuEJJaR92BycuMyPcjxJlWfLF5COfw8sSAgLHgjfK/Vlc++Gp
	 243RkTI/zis8yCZ2u6rKP+PL2Jqt/srjalsX/VnVuudUDjWTyh87LewI7SrrLkcj6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063F3606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063F3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f738ca2b60so38259475ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636762; x=1799241562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=Hyd6i+9WP3eE2aLnvproP/NHR1S3cV2YAGAE2veNckfChnjoc+cEnyh5c5naA34Gtp
         jSuKh821F/pu+BdCvC3Bb0htiTJEBwFasJki/DfDNvQz+8j1GAcO9jtvhwZFhDTxQfjT
         VNSdSUlVnVcj0Xd89l2b4DpO6VmGBq49egeDInKq6n909SR34r3Y6pe7wYC821nIHrdK
         MEATS9Ihs8sjtx0/ogHNVXpQZRcwgs7bpd64724EhV5XKJYURk+81J1g18NwGgpL0HkD
         CokYcZgQ1HVqkZjAhoFfoo6r76VP9tkc0tkNNYCD0b5HXKoIAoqGU3X1aP9FslT7Pt5Q
         C5Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636762; x=1799241562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=2zVqFOyDfhb14FWFNLZ6Jhc+ANa4kYWqz9a+7yG4xUG4YwCk/d1jECqfwEsoR/bM9C
         /vtBmVBT7PsYOFy8WUxpQvByaENBo23rqH5s0HbjQkeZ+hg1GNMnuSlq5RWU+CxTaNHc
         RMtQibQX3+rCcSXC1hxvu5l2O5wxHY7NXkwSv4gBmftfNrcFWU+VxtalUCIOuVKNxNkR
         jzhGZsXt2Oek5mS1SMDmVpeP+UbFNYhpg3c281kerSpv3IVvkd0sIGBzGhkouIKjBlpO
         zmLgmmBTxE9FkSOeMom79FUQDa4EciewKFuQgnelP7aM63IhejxRoIvxTfnBfm8g9Lbu
         yMAw==
X-Forwarded-Encrypted: i=1; AL+hErGTcxWMQlUHoDctal3aJLTdIKAqkDr6DaU3DGby+2zYWKgeea4TeIR1KJxVvMxUAtg4yqP6OzLm7kR2NHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCfm2oejUEmNO5XPllGrOUBDhHaJUzHLauZ8Y08t35v2LJwZnf
	G6s0UIVdrEL6YLHfRlewdt8utAushwXIFtgT/GIVoc/LDo+CSNNwBgIc
X-Gm-Gg: AZFdTZclJZQ9Zqte+EVktF2Yv52BbN1Lt8Y6fs1a6GZP81WUuHADNYaMPauFni3kbVz
	VZVikz8CZJlqGvxoygKLjHh2BT5kYE3/mfpNEYU7oYMqN3DjjH3zch+OURAaPZP5pL1nN2DiD+b
	srcrokKNgHgZz3b4++7w1Oh0tIWmYy1xx0YIObZw9EApJn147Gk5SqrMHMz0ievKjYrRqeSR/J4
	tDSsGv87YyGfV2OmFDir7715ZeirgLgt9hxJHt9dMFHfNpM0NLt7VSCoKh1d9t9mfLqLFUG/TRu
	xbmXJCgr83MjRmU8PzMGnJQXEHr9wxfRNBQARcLxzHiDcyG70n8ealEpD6XOqePIHwvrV+Og6ow
	LPwiGKuEb/yLcsqwN/vrVz6AddNHow9N/6UIDo42nbxv79bd3+r3q8cIqbTrQAVwtoTfHGl9AFn
	uPbRDSM/w/UdhdZphocaICVvQaXYT04/9XTK4NvGeJqtiX5co9ukSao7eIK8335DlSS8AUL4Jy2
	FvC2iIAcfH5HB21sQ0NfTYfLFERi2lFt3nvaEawJpxeX6Xd+xQ4XujHTXaVWtRORMNyqWVbDTWS
	byB1lwTVswLwRn0c4IMn0nPvJo+I8KaNOQUI1UaJDlMIyvR6EzvpwngOqU9JryG3hiOqczJoXFI
	rLgCgpE1q9ZkyAvQ1LKeUxsaWcPDK7rsYjsojYmbyeYu5Z5+8jv/fkDDpTXWLwbvGSUyXcXveIh
	Xjg/s=
X-Received: by 2002:a17:902:f651:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f772110aa4mr206317255ad.10.1798636762257;
        Wed, 30 Dec 2026 05:19:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:21 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] KEYS: limit the total search work while listing /proc/keys
Date: Wed, 30 Dec 2026 20:17:43 +0700
Message-ID: <20261230131743.1916-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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

For each key that its possessor may view, proc_keys_show() searches the
keyrings of the reader to find out whether the reader possesses the key.
This happens with key_serial_lock held. Keys that the reader may not view
produce no output, so the lock can be held over any number of them.

The limit on a single search does not help much here, because it applies
to each key separately. With 130 such keys and a large tree of nested
keyrings, reading /proc/keys still took more than a second in a VM with
2 vCPUs, and nobody else can allocate or look up a key during that time.

Share one limit between all searches done under the same key_serial_lock
section. Once it is used up, only keys linked directly to the thread,
process or session keyring are still recognised as possessed. The others
are listed only if the reader may view them without possession.

With this change the same read takes less than 10 ms.

Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..91e793f4c 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -44,7 +44,8 @@ static int __init key_proc_init(void)
 {
 	struct proc_dir_entry *p;
 
-	p = proc_create_seq("keys", 0, NULL, &proc_keys_ops);
+	p = proc_create_seq_private("keys", 0, NULL, &proc_keys_ops,
+				    sizeof(unsigned int), NULL);
 	if (!p)
 		panic("Cannot create /proc/keys\n");
 
@@ -113,8 +114,10 @@ static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
 	__acquires(key_serial_lock)
 {
 	key_serial_t pos = *_pos;
+	unsigned int *nr_visited = p->private;
 	struct key *key;
 
+	*nr_visited = 0;
 	spin_lock(&key_serial_lock);
 
 	if (*_pos > INT_MAX)
@@ -154,6 +157,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 {
 	struct rb_node *_p = v;
 	struct key *key = rb_entry(_p, struct key, serial_node);
+	unsigned int *nr_visited = m->private;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -176,11 +180,14 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
+	 * - key_serial_lock is held over many keys, so they share one limit
 	 */
 	if (key->perm & KEY_POS_VIEW) {
+		ctx.nr_visited = *nr_visited;
 		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
 		rcu_read_unlock();
+		*nr_visited = ctx.nr_visited;
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
-- 
2.53.0

