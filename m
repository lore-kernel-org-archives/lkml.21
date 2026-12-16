Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416628;
	b=MaCXAi/BP4oychNBHyNdzjwiq0qXfICRm/CtWSLx9urfAUfb6vFJkSm8A0bUBjVDOzpD
	 XRA0AOsBpqtvPKkfkkq78gQbeS9TDm8mFKyIG8dcgCdUJiKlYrQ0h0R+GTwuPn2ct1ezz
	 MIBvI6EwqqZ/MxTGjGJQIz9NM/C3qPdqXejOYxeH2WFsUeNWz34g34L/so+2cfeHnqpDY
	 LO/gW7AM2NymKP60jcGDQqlMKuvPRCdIxosmvmaUmeB5yQOHWQ5ibwv+N5RNJoSAjgcG4
	 fZbYtgPVMBLCzjAE3ILMPdQA1lYoEcLIdETdzYh1tO9uwe1OidYLfrybJnU/gO1UTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
	b=Bo/p3ZK9JdV4l4151zm+7a0blQghU4x2Q66yeWNgqOQQaIBCj6KOmU1z0K/aF7mLzHuc
	 EtmPq5++fzoG809sRuoKiqeUm8H1bKqqRF3+AH5NHmIC934VikTUfsb6v3Zu8svX1NoUO
	 EUXWqtdOXPHwwVuRK/bH9/z4C8RZ/0BdZ8fiFBFy/EgXwKjXqazDTW/KU/X6hBVadt25f
	 Dks1xG+7WJ5xevDJVf0jcrRCB+w5UZh0xLgewBfUKSb21NCU1OYGnvtqTTPJLO5qt1WED
	 6XrUb3yYxgu+2opshkiBXWtytmQTwImi8MOyv48iOJkpqzzJqOYJ9f2NLtlvvqhuamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SOkj7kPb;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC98260A5BD0
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC98260A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SOkj7kPb
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so226820285a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416627; x=1798021427; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
        b=SOkj7kPbOOc6Xqnd332cwMPqe9uomUbzGZ7Z5+tL8UroV51uy7dxDDi+fb3LgFNoGV
         ra3+t74z5L1kwXAXMBr9BhqmnWVFore7VlEBkf/LYVD0ALPL20dGacPWwMrLYS4/uta+
         T5aO5gox0wRke07KC5szFGEPBgYuv+A2AFy0ZXIIcVxvH+OBwAA3cD3+qUkU28dHCMR/
         EdkDOQift3jAEIadz4NabvRRhcWp87nAdrPb4u5RRr29evSYnVVXbuS5UYK7yunvJ4/D
         1Uxl205Y4qHgK7CTND6/DSVzL+PeHtkvQiwhs/Klko5tnoAKQcNFRSwh15ljMEFQT9/M
         I1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416627; x=1798021427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
        b=vVPVD4f+e83pKj9TeBLgb1ZRy1u8gk13nTQgAQzR94tjx+jKY0KDEO7O3ZlfmN8DvQ
         H9P7JFyJxvjWKlUqZbvUQfw9CI3O0CyzLGFfh6mkS+NaxvX43/zSCCxDcaiSFXazZsCH
         Ke1joquE9bNrzMbHugxeo2LBQOyY8FwTMjtFrtV7mGpCoB5I/DHXjzm/VysiqjM+dcJG
         oOYIEefEAmDslMn+NqGtaG05J2Es2NyIenJ9E2HONHssvbqLJV9ELA9HoW2yJZrztbRQ
         88jLL6Re06BCkM8Ip7MePq2wWO88xaL9D58Y6wUrj3Wzuzf+QD0dM3n6cowiZHwjeHxO
         YLYA==
X-Forwarded-Encrypted: i=1; AL+hErHJarqWS9KL7twjw1RN0o1fYFcy5VYTd6ugV6ionUHhbBPA8VHI4V2O0eNeqej34gGD5Ooo8gzrUKpM0p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG15+BYo94OjrSkoKP98cOtIrVGxMIDWqdp4hUoBzeYl7kbd5Ko
	blRLhHdho82i5iv8O6cd2N+fFDs+mM0Vb424MR4AqbONVWkiaZLZV/iLAtg5ndbuuiANlIaKNGN
	3sQ==
X-Received: from qvbdi3.prod.google.com ([2002:ad4:58e3:0:b0:923:ad61:b41])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3727:b0:949:3066:5551
 with SMTP id af79cd13be357-94d812c9b5fmr280260485a.79.1797416626494; Wed, 16
 Dec 2026 02:23:46 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:27 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-11-stani@google.com>
Subject: [PATCH iwl-next v2 10/14] idpf: psp: add psp tx key state
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

TX keys are inserted into the SADB asynchronously: the SA index of a
key is only known when the CP replies. Add struct idpf_psp_tx_key, the
reference counted state of a TX key, stored in the driver data of its
PSP association in a later patch:
- idpf_psp_tx_key_alloc(), idpf_psp_tx_key_get() and
  idpf_psp_tx_key_put(). The TX path reads the SA index of the key
  under RCU: the key is freed after an RCU grace period.
- The SA index is IDPF_PSP_IDX_IN_PROG while the insertion is pending,
  IDPF_PSP_IDX_ERROR if it failed and IDPF_PSP_IDX_DELETED once the key
  was deleted, see idpf_psp_idx_valid().
- idpf_psp_saidx_ok() checks the SA indexes returned by the CP against
  the SA index width negotiated for the adapter.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 51 +++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    | 31 +++++++++++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 30 +++++++++++
 3 files changed, 112 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index c82dd9d5b000..59a3e45b07cc 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -115,6 +115,57 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	WRITE_ONCE(psp->enabled, true);
 }
 
+/**
+ * idpf_psp_tx_key_alloc - Allocate the state of a PSP TX key
+ *
+ * Return: the TX key with a reference, NULL if it couldn't be allocated.
+ */
+struct idpf_psp_tx_key *idpf_psp_tx_key_alloc(void)
+{
+	struct idpf_psp_tx_key *key;
+
+	key = kzalloc_obj(*key);
+	if (!key)
+		return NULL;
+
+	kref_init(&key->ref);
+	spin_lock_init(&key->lock);
+	key->idx = IDPF_PSP_IDX_IN_PROG;
+
+	return key;
+}
+
+/**
+ * idpf_psp_tx_key_free - Free the state of a PSP TX key
+ * @ref: reference count of the TX key
+ */
+static void idpf_psp_tx_key_free(struct kref *ref)
+{
+	struct idpf_psp_tx_key *key = container_of(ref, struct idpf_psp_tx_key,
+						   ref);
+
+	/* The TX path may still read the SA index of the key */
+	kfree_rcu(key, rcu);
+}
+
+/**
+ * idpf_psp_tx_key_get - Get a reference on a PSP TX key
+ * @key: the TX key
+ */
+void idpf_psp_tx_key_get(struct idpf_psp_tx_key *key)
+{
+	kref_get(&key->ref);
+}
+
+/**
+ * idpf_psp_tx_key_put - Release a reference on a PSP TX key
+ * @key: the TX key
+ */
+void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key)
+{
+	kref_put(&key->ref, idpf_psp_tx_key_free);
+}
+
 /**
  * idpf_psp_set_config - Set the PSP device configuration
  * @psd: PSP device
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index f4f7dd735498..cf67064ee023 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -15,6 +15,37 @@ void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 void idpf_psp_rotation_event(struct idpf_adapter *adapter,
 			     const struct libie_ctlq_msg *ctlq_msg);
 
+struct idpf_psp_tx_key *idpf_psp_tx_key_alloc(void);
+void idpf_psp_tx_key_get(struct idpf_psp_tx_key *key);
+void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key);
+
+/**
+ * idpf_psp_saidx_ok - Check an SA index returned by the CP
+ * @adapter: private data struct
+ * @saidx: the SA index
+ *
+ * Return: true if @saidx fits in the SA index width negotiated for the
+ * adapter, false otherwise.
+ */
+static inline bool idpf_psp_saidx_ok(const struct idpf_adapter *adapter,
+				     u32 saidx)
+{
+	return saidx < BIT(adapter->psp.saidx_width);
+}
+
+/**
+ * idpf_psp_idx_valid - Check if the SA index of a TX key is usable
+ * @idx: SA index or state of a TX key, see struct idpf_psp_tx_key
+ *
+ * Only SA indexes checked with idpf_psp_saidx_ok() are stored in a TX key.
+ *
+ * Return: true if @idx is an SA index, false if it is a state.
+ */
+static inline bool idpf_psp_idx_valid(u32 idx)
+{
+	return idx <= IDPF_PSP_IDX_MAX;
+}
+
 #else /* !CONFIG_INET_PSP */
 
 static inline void idpf_psp_init(struct idpf_adapter *adapter) { }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 492622ae142a..bb83441bcca3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -3,6 +3,8 @@
 #ifndef _IDPF_PSP_DEF_H_
 #define _IDPF_PSP_DEF_H_
 
+#include <linux/kref.h>
+#include <linux/spinlock.h>
 #include <linux/net/intel/virtchnl2.h>
 #include <net/psp.h>
 
@@ -12,6 +14,34 @@
 #define IDPF_PSP_SAIDX_WIDTH_21		21
 #define IDPF_PSP_SAIDX_WIDTH_26		26
 
+/* Largest SA index the driver supports. The SA indexes the CP returns are
+ * checked against the width negotiated for the adapter before they are used,
+ * see idpf_psp_saidx_ok().
+ */
+#define IDPF_PSP_IDX_MAX		(BIT(IDPF_PSP_SAIDX_WIDTH_26) - 1)
+/* States of a TX key without a usable SA index, see struct idpf_psp_tx_key */
+#define IDPF_PSP_IDX_NONE		(U32_MAX - 3)	/* no SA index */
+#define IDPF_PSP_IDX_IN_PROG		(U32_MAX - 2)	/* insertion pending */
+#define IDPF_PSP_IDX_ERROR		(U32_MAX - 1)	/* insertion failed */
+#define IDPF_PSP_IDX_DELETED		U32_MAX		/* key deleted */
+
+/**
+ * struct idpf_psp_tx_key - State of a PSP TX key
+ * @ref: reference count, held by the PSP association, see
+ *	 idpf_psp_tx_key_add(), and by the lists and the insert request the
+ *	 key is on
+ * @lock: protects @idx and @hw_idx updates, and @tx_queue
+ * @idx: SA index the TX path uses, or IDPF_PSP_IDX_IN_PROG,
+ *	 IDPF_PSP_IDX_ERROR or IDPF_PSP_IDX_DELETED. Read without @lock.
+ * @rcu: for freeing the key after the RCU readers of the TX path
+ */
+struct idpf_psp_tx_key {
+	struct kref ref;
+	spinlock_t lock;		/* protects the SA indexes and tx_queue */
+	u32 idx;
+	struct rcu_head rcu;
+};
+
 /**
  * struct idpf_psp_rx_key - PSP RX key allocated by the CP
  * @spi: SPI of the key
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

