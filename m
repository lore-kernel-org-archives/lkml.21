Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648300;
	b=cncVoYfPrsk1JFFH810b3SC2lto9+GOKfxsmL/GOJgtBfjnzNOfn+u0xa6rjrBFtYg0b
	 9IlBJpXxi8RmDeV3lFukpyVpZqtDb24h5g7N/JVoomvviTxJ+YJ39DtFtwvTkP6wh7aCD
	 bOE7pr7qANiTF4Q/JJotOvtz7IvtQEd9hH4hj3DQnPJS02KG/atfyqtUKmPAdiRXrdUv4
	 mwD+B3ftBtKx5sPLGp1cVbBfj5HDNutswzwY2l0mffgu2Jcjk/YleXhhHSnWBEXfkGgSe
	 rCUAg8BAQnvsOE1+NJRRdldMEx0UW22xxeDjoerf1rwY7tvyptTlBbNUcOmkNVoVxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
	b=G43G6Uc2FeWHSsGV0GhtGnNEide8HZndxgSK+AFTSfCZzGHTCy7wSmqXv3cGzPhby0qp
	 tkCogDSLX0qNeHpNb73djU6uB2p5fYFacwpmJ52PSg2lePqsZaODLYb3BSxpo77ObEhrA
	 IlvrWCVwBJHRXSvjabn8PtNTwdtgKnQBUMWjY33h8r2hcO1Io6o7wBNihr96yW4aCLo75
	 hq4ffZlc2E2LRduGcdCuW4KyqkEhM9OlqJVfCKAqRA5vTNcG4MMh2HR2LJUD+8H+1UPVf
	 V5NXLdpf464u6rs5QhTzIy6LYEGBXT2IkVqZiSPtp0NyzsBnGMEtW6n35LYKuGxCzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FBC606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FBC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso2413189a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648299; x=1799253099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=MQnZlMFpJBbF3IQEj7VksOdcAoOTY2PXeAhJB0eibvCgW1nB7Me5GD9sDqizbpnXPe
         +ozPbyVcrRM7u2vJwgQAmASgcNEuqDQXeh4TPMcRfkD84JZO5lf15qQAcU/02/9sAcP1
         kUqyuaa1IX74CH5yhddlqwnIpWSWnuZbDNtffWL6MWzSeR3V5HodU1tCedqM0kEviWTD
         Ae1ffugl/vWnbIv8b7o+mvXtf+8cKFgGJOfgQKbaydKMAIYhOuZcvMuhkOIDuGQHzGZO
         GxSTPDZcllL7AfDwse3Q3iyiR8w/fUGdHHcKE3R7hB7jBX5NfNTxVxcdjwiUJQhi8l6A
         IUZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648299; x=1799253099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=GQ8F450slYS1DIdM42ux6GXGdOIU/Nj7rMWC845VBTwuf85+zB8Djui7ZsGBtDE8e3
         tYjyTRqiweaSbo/mwiRz2Wsg74SoQgkFwqi9CgYANFNH7jnvU+jp4KLahNAIJV1ZJOO0
         oZ8OEzGMLJ9yYUKQY6ZPmqgv8n0Rlzj7F9Ii+KptZcIm+MO2qPM1NVwfgCdA8XmpnoHJ
         HYsPvXQciuGevRPkAdaKSM6ugAO2OmifF0L3V7UwwnBVJPIkPNylUNJdxEgtaJl8EJph
         DvPIAVlJoPjvEI8Kh9QNcan/5S3k4/dI1fsX8l/5xQrUiC3YstWA8iHNfxwLGasES9P0
         yh6g==
X-Forwarded-Encrypted: i=1; AL+hErFyiro7lKB96735hEt2T8QwLn11FKIz8ROZCfEZCS+ghEylTBvBMqfUuTOsh7iijdfmRDSN7KwMThuZ9Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy8r1CVUvURjYUCwqzi5RWTzP9hZZnlhF4UK8JLKUT0dSRL8EZ
	zTDygHPYlOQFthjTnRy3D1NrBPzUsFVURQLcRyxbCaIavatCC/A06TS1
X-Gm-Gg: AZFdTZfhjAzF0knpw6OoYHnsUyHxIz6fBahEc9MYOFLsPAvAhaN5W+MZppHxv/1CkFc
	O3ltDESZQwG8FYUmOsUGWovnQbhFLkZJHpkLKiMXbNE6S6rqDS/vCPMZ3eDmMILntfDq23DeB8i
	QSzfZaB3q5vx6Vm3M+dKlLvpIaBFYYOxvPFsk+R3yQHyR7eutlj14Gm+iyLxOcGiLADFBtR5oO9
	2EKuvWEFVU14+XwYFSMpXZd4PSZntZMj2WGZfZZJQLYQ0nEP/xpnRs6tUvSTaU/FGJm8iAfjqX5
	6B4RaeYsyp2QZDc8PSwo8YzR6hTEBYGhrHVR5p8rQT3PqyXC4BojNWnonZkV1HNJ/HJVW/patxr
	T3kHtjpHvFr1/FE4o+vAFtlHwgcGJo8nss/VLdRbOmM7m2zYlHcDU1kUA9ANss8mxSQAIh4WE6m
	SadfGOQE4DuzmFMX4vBsBYXy3R8ZXDjCBXPLL/gRW8TBuVcCEV3wvAy1aFA6xhmDIlbk8fLoQ4M
	IR8vi8G6SjYCYAS0DecXZmFzgv0Hq9MhTEQrsT33Qj7t5XWJ9QozlGuo7s7N1xgMlGVfMJm0eFW
	n2Thosk+en0MMGFWyyg/0JXn8bYS+9UYpRuIuDoyYHcF3NGyFswN2BoLkAlikNzOuvmmEvgebpP
	p0cN6wxQxI/WB3ihp1/fExxT1/LkWym5W5tBdNWfn0QQcfjpsjk9N1DLHG5jp7YJ7bNuwRlNOp6
	M1prI=
X-Received: by 2002:a17:90b:5605:b0:3bc:de5:f92e with SMTP id 98e67ed59e1d1-3bc0de5fa38mr15654566a91.15.1798648299187;
        Wed, 30 Dec 2026 08:31:39 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:38 -0800 (PST)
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
Subject: [PATCH v3 2/2] KEYS: do not hold key_serial_lock while listing /proc/keys
Date: Wed, 30 Dec 2026 23:31:02 +0700
Message-ID: <20261230163102.1899-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230163102.1899-1-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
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

With 130 such keys and a large tree of nested keyrings, one read of
/proc/keys took about 3 s in a VM with 2 vCPUs. An add_key() call by
another user was blocked for all of that time. Limiting the work of each
search is not enough, because the number of keys adds up.

Take a reference to the current key instead, and hold key_serial_lock only
to find the next one. Reschedule between keys and stop if the reader has
been killed. In the same test, the longest add_key() call now takes 21 ms.

Without the lock, the type of a key can be unregistered while the key is
being shown. The garbage collector clears key->perm first and waits for an
RCU grace period before it changes key->type, so do the permission check
and the output in one RCU read-side critical section.

The usage count in the output does not include the new reference. Keys
that have no references left and only wait for the garbage collector are no
longer listed.

Fixes: 927942aabbbe ("KEYS: Make /proc/keys check to see if a key is possessed before security check")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 77 +++++++++++++++++---------------------------
 1 file changed, 30 insertions(+), 47 deletions(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..376a3230d 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -61,26 +61,20 @@ __initcall(key_proc_init);
  * Implement "/proc/keys" to provide a list of the keys on the system that
  * grant View permission to the caller.
  */
-static struct rb_node *key_serial_next(struct seq_file *p, struct rb_node *n)
-{
-	struct user_namespace *user_ns = seq_user_ns(p);
-
-	n = rb_next(n);
-	while (n) {
-		struct key *key = rb_entry(n, struct key, serial_node);
-		if (kuid_has_mapping(user_ns, key->uid))
-			break;
-		n = rb_next(n);
-	}
-	return n;
-}
 
+/*
+ * Find the first key at or after @id that the reader's user namespace can see
+ * and take a reference to it, so that key_serial_lock can be dropped.
+ */
 static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 {
 	struct user_namespace *user_ns = seq_user_ns(p);
-	struct rb_node *n = key_serial_tree.rb_node;
 	struct key *minkey = NULL;
+	struct rb_node *n;
 
+	guard(spinlock)(&key_serial_lock);
+
+	n = key_serial_tree.rb_node;
 	while (n) {
 		struct key *key = rb_entry(n, struct key, serial_node);
 		if (id < key->serial) {
@@ -100,7 +94,9 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 		return NULL;
 
 	for (;;) {
-		if (kuid_has_mapping(user_ns, minkey->uid))
+		/* Skip keys that are awaiting the gc. */
+		if (kuid_has_mapping(user_ns, minkey->uid) &&
+		    refcount_inc_not_zero(&minkey->usage))
 			return minkey;
 		n = rb_next(&minkey->serial_node);
 		if (!n)
@@ -110,50 +106,37 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 }
 
 static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
-	__acquires(key_serial_lock)
 {
-	key_serial_t pos = *_pos;
 	struct key *key;
 
-	spin_lock(&key_serial_lock);
-
 	if (*_pos > INT_MAX)
 		return NULL;
-	key = find_ge_key(p, pos);
-	if (!key)
-		return NULL;
-	*_pos = key->serial;
-	return &key->serial_node;
-}
-
-static inline key_serial_t key_node_serial(struct rb_node *n)
-{
-	struct key *key = rb_entry(n, struct key, serial_node);
-	return key->serial;
+	key = find_ge_key(p, *_pos);
+	if (key)
+		*_pos = key->serial;
+	return key;
 }
 
 static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
 {
-	struct rb_node *n;
+	struct key *key = v;
 
-	n = key_serial_next(p, v);
-	if (n)
-		*_pos = key_node_serial(n);
-	else
-		(*_pos)++;
-	return n;
+	*_pos = (loff_t)key->serial + 1;
+	key_put(key);
+	cond_resched();
+	if (fatal_signal_pending(current))
+		return NULL;
+	return proc_keys_start(p, _pos);
 }
 
 static void proc_keys_stop(struct seq_file *p, void *v)
-	__releases(key_serial_lock)
 {
-	spin_unlock(&key_serial_lock);
+	key_put(v);
 }
 
 static int proc_keys_show(struct seq_file *m, void *v)
 {
-	struct rb_node *_p = v;
-	struct key *key = rb_entry(_p, struct key, serial_node);
+	struct key *key = v;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -172,15 +155,18 @@ static int proc_keys_show(struct seq_file *m, void *v)
 					   KEYRING_SEARCH_RECURSE),
 	};
 
+	/* If the key type is being unregistered, the gc clears key->perm and
+	 * then waits for RCU readers before it changes key->type.
+	 */
+	guard(rcu)();
+
 	key_ref = make_key_ref(key, 0);
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
 	 */
 	if (key->perm & KEY_POS_VIEW) {
-		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
-		rcu_read_unlock();
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
@@ -194,8 +180,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	now = ktime_get_real_seconds();
 
-	rcu_read_lock();
-
 	/* come up with a suitable timeout value */
 	expiry = READ_ONCE(key->expiry);
 	if (expiry == TIME64_MAX) {
@@ -232,7 +216,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		   showflag(flags, 'U', KEY_FLAG_USER_CONSTRUCT),
 		   state < 0 ? 'N' : '-',
 		   showflag(flags, 'i', KEY_FLAG_INVALIDATED),
-		   refcount_read(&key->usage),
+		   refcount_read(&key->usage) - 1, /* not counting ours */
 		   xbuf,
 		   key->perm,
 		   from_kuid_munged(seq_user_ns(m), key->uid),
@@ -245,7 +229,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		key->type->describe(key, m);
 	seq_putc(m, '\n');
 
-	rcu_read_unlock();
 	return 0;
 }
 
-- 
2.53.0

