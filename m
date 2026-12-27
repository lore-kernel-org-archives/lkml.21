Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798354899;
	b=PLCFiBq5MHxPRD1AjFxf1VRmdjKV9+nk1TjUXm3rdRDCyK2XHEFi8teYUxzDMbASdTbh
	 q8s4G5mFIq6PXO6owyO7uDvkcRTvpipFOhJmq3S9jjM/5krT4Z6OX+QApg4BNaBJym52C
	 N7464DynvzOfiouMo+EmAv5u5qEKNcTyQv8nHGQ5h79KUNPGxyudQbk0+tNGgEBHO6uLy
	 KmCYuoY+pt6L3fbmMZ1r9SG+o3zUdErMeVB/XJOCg24nC4fZ+Mz5ah/rNf8Jm4jO66Crm
	 4Q5kt+9XO31CVKRt+L+0xcCPHk3H0AsKFYTXznk4YOvBmgZlAkrLm5u26sXVltcgAkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354899;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=kEplRjburz+GmYUqnYmO+QKL4dd8WEfWnG62Bd+ZLHs=;
	b=RQvp0lVh5Pc9lPiPnw8sl9rZjXwgJZxXT2AM4bVN4eQ1VC9PuShWCINZm+wXgL9oX1tX
	 MrNzXVwkrWS3EKUr7dA9Nqhk56Til5sWw1igIMvxugp1o6WeCgISnDu/wpKFFPWgsq485
	 RUpOethxzag3nSCdx5SGMJs5alpZu6bMz0vIychFLpq6jmhAPbPcGU+WbzsW0KnOxnwyz
	 4QHE1p3MbJyb0qBT5vmk/EwMHl1jOlJZg8HaDfIphMRZaw+jOXonn64YsiaYRuKFKBTMz
	 cZ76oZoh38frGFHaHU9yFERSczi3zYdV3evUYIJ2Ja6PhyGe8Zp09GiQFhesj2gCW5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=KmIKvOCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F76606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=KmIKvOCa
ARC-Seal: i=1; a=rsa-sha256; t=1798354889; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TMYyGn8DhLJ6PmYPwS+AftkZIIL/8i5jidRHN+q9w13IEaLyFIr90fcc2kvj8CsWOfQTylttZ8DFbSOvLSeccLvJxUOoopc4vHEomakcz4RNZ/4m7KEiDzNP63708pp5hHlsz7HhA03NiKp5gJLptg3iRAwtEkUzZPCBp9MdiKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798354889; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=kEplRjburz+GmYUqnYmO+QKL4dd8WEfWnG62Bd+ZLHs=; 
	b=M8fECCwh8tq1afTrQmiZxGNYy7U/qbJTALT0GUpB6bj5zMaeSNajFW9Rw1ADNtUEAbk4WXQ3LkbsNYwW+LDgnz/NE8rJPDZU8gI41rja0vZ1kpaWs5/OvoMlI76CX7lMdlV3ZEYEGovgHDXrIA4kb3hZViS7PmhBkYMmPskHzHE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=KmIKvOCamIJLrJJMDrkmNpB070I5VvjpZ7OqX2D+zAAJn7e01g3PQKJ3PhbW65jzabk9XB6C0cyd8r8Kirb8Upb6TABUD7Z8TiV8HK5DDiMwsBM0X+5+treAyaTyq00PAF7J8HbrFgMwULdFBra0ohGrKv/WxB9X0XoDSu+QpmA=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=kEplRjburz+GmYUqnYmO+QKL4dd8WEfWnG62Bd+ZLHs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798354886121317.34934884483334;
	Sat, 26 Dec 2026 23:01:26 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Ignat Korchagin <ignat@linux.win>,
	Milan Broz <gmazyland@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Yu Junzhe <junzheyu1@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
Date: Sun, 27 Dec 2026 00:01:23 -0700
Message-ID: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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
X-ZohoMailClient: External

Reading from an eboiv or elephant device with no_read_workqueue triggers
"sleeping function called from invalid context" and can panic with an
asynchronous cipher. With the flag, reads are decrypted in atomic context.
The IV generator cannot run there as it allocates with GFP_NOIO and waits
for its cipher.

With cbc(aes) the IV is one AES block. Use the AES library to make it for
reads and writes since the library does not sleep. With other ciphers
decrypt reads in the workqueue.

Fixes: 39d42fa96ba1 ("dm crypt: add flags to optionally bypass kcryptd workqueues")
Cc: stable@vger.kernel.org # 7.1+
Reported-by: Yu Junzhe <junzheyu1@gmail.com>
Closes: https://lore.kernel.org/r/20261201043001.269-1-junzheyu1@gmail.com
Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
Notes:

I tested on arm64 and x86_64. Reads splatted without the patch and worked
with it.

I also ran 6 read workloads 3 times each with null_blk on x86_64. With the
flag set, 4k eboiv reads were about 13% faster and no workload got slower.

I tagged stable for 7.1+ only. On older kernels, the patch would need
to be reworked.

I used an LLM to help me with the research, the initial code, tests and
reviews. I did the final changes and reviews myself.

 drivers/md/dm-crypt.c | 63 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index 010a720208031..539b18555e7b2 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -180,6 +180,7 @@ struct crypt_config {
 		struct iv_tcw_private tcw;
 		struct iv_elephant_private elephant;
 	} iv_gen_private;
+	struct aes_enckey *eboiv_key;
 	u64 iv_offset;
 	unsigned int iv_size;
 	unsigned int sector_size;
@@ -321,6 +322,11 @@ static struct crypto_aead *any_tfm_aead(struct crypt_config *cc)
 	return cc->cipher_tfm.tfms_aead[0];
 }
 
+static unsigned int crypt_subkey_size(struct crypt_config *cc)
+{
+	return (cc->key_size - cc->key_extra_size) >> ilog2(cc->tfms_count);
+}
+
 /*
  * Different IV generation algorithms:
  *
@@ -720,6 +726,12 @@ static int crypt_iv_random_gen(struct crypt_config *cc, u8 *iv,
 	return 0;
 }
 
+static void crypt_iv_eboiv_dtr(struct crypt_config *cc)
+{
+	kfree_sensitive(cc->eboiv_key);
+	cc->eboiv_key = NULL;
+}
+
 static int crypt_iv_eboiv_ctr(struct crypt_config *cc, struct dm_target *ti,
 			    const char *opts)
 {
@@ -733,9 +745,35 @@ static int crypt_iv_eboiv_ctr(struct crypt_config *cc, struct dm_target *ti,
 		return -EINVAL;
 	}
 
+	/* Other ciphers go through the crypto API, which can sleep */
+	if (strcmp(crypto_tfm_alg_name(crypto_skcipher_tfm(any_tfm(cc))),
+		   "cbc(aes)")) {
+		clear_bit(DM_CRYPT_NO_READ_WORKQUEUE, &cc->flags);
+		return 0;
+	}
+
+	cc->eboiv_key = kmalloc_obj(*cc->eboiv_key);
+	if (!cc->eboiv_key)
+		return -ENOMEM;
+
 	return 0;
 }
 
+static int crypt_iv_eboiv_init(struct crypt_config *cc)
+{
+	if (!cc->eboiv_key)
+		return 0;
+
+	return aes_prepareenckey(cc->eboiv_key, cc->key,
+				 crypt_subkey_size(cc));
+}
+
+static void crypt_iv_eboiv_wipe(struct crypt_config *cc)
+{
+	if (cc->eboiv_key)
+		memzero_explicit(cc->eboiv_key, sizeof(*cc->eboiv_key));
+}
+
 static int crypt_iv_eboiv_gen(struct crypt_config *cc, u8 *iv,
 			    struct dm_crypt_request *dmreq)
 {
@@ -747,6 +785,16 @@ static int crypt_iv_eboiv_gen(struct crypt_config *cc, u8 *iv,
 	int err;
 	u8 *buf;
 
+	if (cc->eboiv_key) {
+		__le64 block[2] = {
+			cpu_to_le64(dmreq->iv_sector * cc->sector_size),
+		};
+
+		/* Same as CBC encryption of one zero block with this IV */
+		aes_encrypt(cc->eboiv_key, iv, (const u8 *)block);
+		return 0;
+	}
+
 	reqsize = sizeof(*req) + crypto_skcipher_reqsize(tfm);
 	reqsize = ALIGN(reqsize, __alignof__(__le64));
 
@@ -776,6 +824,7 @@ static void crypt_iv_elephant_dtr(struct crypt_config *cc)
 
 	kfree_sensitive(elephant->key);
 	elephant->key = NULL;
+	crypt_iv_eboiv_dtr(cc);
 }
 
 static int crypt_iv_elephant_ctr(struct crypt_config *cc, struct dm_target *ti,
@@ -1015,6 +1064,11 @@ static int crypt_iv_elephant_init(struct crypt_config *cc)
 {
 	struct iv_elephant_private *elephant = &cc->iv_gen_private.elephant;
 	int key_offset = cc->key_size - cc->key_extra_size;
+	int r;
+
+	r = crypt_iv_eboiv_init(cc);
+	if (r)
+		return r;
 
 	return aes_prepareenckey(elephant->key, &cc->key[key_offset], cc->key_extra_size);
 }
@@ -1024,6 +1078,7 @@ static void crypt_iv_elephant_wipe(struct crypt_config *cc)
 	struct iv_elephant_private *elephant = &cc->iv_gen_private.elephant;
 
 	memzero_explicit(elephant->key, sizeof(*elephant->key));
+	crypt_iv_eboiv_wipe(cc);
 }
 
 static const struct crypt_iv_operations crypt_iv_plain_ops = {
@@ -1076,6 +1131,9 @@ static const struct crypt_iv_operations crypt_iv_random_ops = {
 
 static const struct crypt_iv_operations crypt_iv_eboiv_ops = {
 	.ctr	   = crypt_iv_eboiv_ctr,
+	.dtr	   = crypt_iv_eboiv_dtr,
+	.init	   = crypt_iv_eboiv_init,
+	.wipe	   = crypt_iv_eboiv_wipe,
 	.generator = crypt_iv_eboiv_gen
 };
 
@@ -2366,11 +2424,6 @@ static int crypt_alloc_tfms(struct crypt_config *cc, char *ciphermode)
 		return crypt_alloc_tfms_skcipher(cc, ciphermode);
 }
 
-static unsigned int crypt_subkey_size(struct crypt_config *cc)
-{
-	return (cc->key_size - cc->key_extra_size) >> ilog2(cc->tfms_count);
-}
-
 static unsigned int crypt_authenckey_size(struct crypt_config *cc)
 {
 	return crypt_subkey_size(cc) + RTA_SPACE(sizeof(struct crypto_authenc_key_param));

base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
-- 
2.43.0

