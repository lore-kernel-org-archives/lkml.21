Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617232;
	b=3s1+MPa+oQ5aDiTHX2y75wnwmUXrpJzFD9qknA7orOhh+3RB6hozzZDyfDbovWVWbZvN
	 m5nJamax+OJjIsBXbnOZ8SpIE40Xw8Ue1rPXG/9pqYvotwekw6XI6p1+Ni5+DQ8gNvv4x
	 rXhUuecItPjBrHgGedk+kft7DooYQiAMRD2QEaNisBv23eql0wDamX/C/jsakGqbqjk9R
	 kNudhG/jF+Fng4y8T+SwbQVhy4SRJPSMRKORoKvfRZNhtxQKfEUQULjkPvlTHWwueIR1C
	 l24zx3VfKAc8z6sRFXl7tg+W1xjF/aDqEtKDNobfazjMWlKVNpQcOXjj9000D8nQBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uz3uqUO1MaH0oazAfbt62Qr2ck0HM747gY3HGyMt9L4=;
	b=qnChCLEZxGRFdUH0/cTCslxHFYPQuDy63LmbNozG7v+en7n7T+Yv00XB+0/LLmJKHiEg
	 /Xdx+Z4C7u3NuReIxZ0QV1hwmfN/mcdWKZ/WBTFLrCObDIGEdUBvHV5YytC1jqJq6LNFs
	 Dm+aSOnQIbm3QHjunsjih/R7a2PSf2MbCL+2CWcgGcZz5zCLYjFU8aKjYcZuIPRFnE435
	 KEDnwVApM8vkrSCJ26AfS2NbxGc1oa1jDkSTVo74jCsVH55VsQyySvAd8mLgJDEgB+P0d
	 durP2+cysK/fBzY0bublcJfHok8lrCQvF8zppfA21TGPEyw84lDY86lrz1vv0He9KCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNC7YFdY;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A584606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A584606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNC7YFdY
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so1747309eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617231; x=1799222031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uz3uqUO1MaH0oazAfbt62Qr2ck0HM747gY3HGyMt9L4=;
        b=FNC7YFdYQBMpggBMYZZU150Ui4eLPLlSzupHSPYhxzMVuqbf4MTUARBCt9Rv5X26Jp
         S+NALyiy/v+6ke7yJx99qIacQUJc9v9RLlXPO0wt1yJsAoYKUn6JFBLhRcptCTy3bT0P
         RhZSYuxRrAIMJQ7qb+yf1gY2vvqJ52NPVitdoqW6lNfcPSVvuV1MERGc8PL185Hn5ivA
         UW3OZUUchDms4ubvG02zBq1XnZ9Mm56+PK7sc8NVwI+kpuPrrABfe7XVF9qzSB3r7P6u
         SMe5aCnneNXMktfn27QBdjQ0wOETqqJMGZrGSFvkS37cpbSaZMDnoEMqJ7ZOGCP4MBzO
         W2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617231; x=1799222031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uz3uqUO1MaH0oazAfbt62Qr2ck0HM747gY3HGyMt9L4=;
        b=CIVMWNcqGfqhIezZ6G19Wm0w03ChYDYVQVXj0FWxC67x6q6DyiLP3C4taydh/o/rN/
         eecDwDEDTLmN5ExhAUaMDiE36Y0C7FBntqgPNnpOnV9IjEOEeJlzdf7ampq9N3TtgMfc
         E7KVztobUvr2fg9qL8eCM6vek1yBa/RXG5rd/WrH8652E/HZbszMUB7H8turIhJdqAPp
         crAl2PMqITlrWr+1zJYW8SrRctHvlacrS3TVog2+iYE8r+kukJUaqvpm8twC/FA1NX1p
         8nUN0FtmffDwQQ11E1thlRI84CO02ALvpGfo1Tt7dS7TolwV5fsUk0MoW9JKH75+siQW
         wAOA==
X-Forwarded-Encrypted: i=1; AL+hErGVEpPrPo11P/gtpPXZUk0C4KFRT8j1TDk0WvDf7Y7AuMMJWyNVXu0ZNAN7mOlGxf4qaHieUAqsUhofwto=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXQXUHClid0UmQB9wz94EI5/0hxslvVaWG1c7fwPrmwEtbYegC
	AC1qIoKfBoVUGl1b/H36kLV+5EMd6hzkKSi/uCjg3idlXDoQUCPDQlN6
X-Gm-Gg: AZFdTZdo2DMx/CST8Y8MyVc0WclV420fbzO9ke+1tIIV0QlJnM2Pi0zIuqAADKiYZtF
	cUx5vKhEHx5nZdEKAMnhxFMpdJaPwQaTpn8jjeyIyfwBk3YF8lLucD19rSjwOTZ1fRVBH8U6nqq
	Rhn0Z9iYny/Ehep1m8bzJ2wR8MQoBkIVC27pqYogfcPgJd8D+pOhxBWWpuZou5QNs4H7D1NRI7f
	zcFgtYqBeXv7ZCjmcbrhJD3SAcdzEL60bnh8Q+nTeP0CtA1brtLHbgU5UXfXqRwANzOHc8GEnmm
	i3HOyZnqMP1LiIphaRpumeX3bOey3ZC9yxLc5oQEmvg7AvvGMPhryNk0EUFKYHUYErn+4Qf+hB9
	gZXQBdTFOCHidIEvxjbkFd62yMTQGGHB9OrqdvcU/yX1vbZAxJMv8YaUxgifsxYwtTCD9SiDDDG
	c870erBrDbRkO1cUEgfO5bCyBsii6RQ1/B93k74ek7LOHd7opNZFDzSrT01PgrxbJevQjrOUIhF
	bsNBe0rNji5a11A7Kr7SZMV2oRm5GC5qzdlJsA56bCm1ovmHdC8muX4S0P9ZKl3EBxhAsbKElYZ
	GniuzxgN86wAoJJy8FYFAECRO34B+uQSqmVZtn1tnrHMXIkn6Mvpskth7iYu+awKiGQRoddXAPD
	jHDdzpBFV1DAnNCr5MXmq4L1GdGzwayXaWPHydQwvdre6
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr36319361eec.31.1798617230514;
        Tue, 29 Dec 2026 23:53:50 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:50 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Wed, 30 Dec 2026 15:53:28 +0800
Message-ID: <20261230075328.247600-5-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230075328.247600-1-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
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

This patch records the session key length returned by the authentication
backend and uses the full key in the SMB 3.1.1 AES-256 encryption KDF.
It also stages authentication keys in local buffers and installs
sess->sess_key under a new sess->sess_key_lock mutex after IPC returns.

Decide whether a request is a reauthentication before entering the
blocking authentication backend and preserve that decision across the
thread-sleeping IPC.  A session that expires while the backend is
running no longer makes the request fall through and overwrite the
live session key with a reauthentication key; the existing keys and
policy are kept and the session stays usable.

The NTLM reauthentication round 2 and Kerberos reauthentication use
local key buffers and jump through the common cleanup path, so
reauth_key/new_key are wiped on every success as well as every error.

A failed or concurrent SESSION_SETUP cannot overwrite the keys while
another authentication is in progress: a new session that already has
a user is rejected before authentication, and reauthentication returns
before the key installation block.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 36 ++++++++++++++++++++------
 fs/smb/server/auth.h              |  2 +-
 fs/smb/server/mgmt/user_session.c |  2 ++
 fs/smb/server/mgmt/user_session.h |  3 +++
 fs/smb/server/smb2pdu.c           | 43 ++++++++++++++++++++++++++++---
 5 files changed, 74 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 0db30b378..1f50a6646 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -420,7 +420,7 @@ ksmbd_build_ntlmssp_challenge_blob(struct challenge_message *chgblob,
 #ifdef CONFIG_SMB_SERVER_KERBEROS5
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key)
+			    char *sess_key, unsigned int *sess_key_len)
 {
 	struct ksmbd_spnego_authen_response *resp;
 	struct ksmbd_login_response_ext *resp_ext = NULL;
@@ -477,6 +477,7 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 	}
 
 	memcpy(sess_key, resp->payload, resp->session_key_len);
+	*sess_key_len = resp->session_key_len;
 	memcpy(out_blob, resp->payload + resp->session_key_len,
 	       resp->spnego_blob_len);
 	*out_len = resp->spnego_blob_len;
@@ -491,7 +492,7 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 #else
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key)
+			    char *sess_key, unsigned int *sess_key_len)
 {
 	return -EOPNOTSUPP;
 }
@@ -561,6 +562,7 @@ struct derivation {
 };
 
 static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
+			 unsigned int sess_key_len,
 			 struct kvec label, struct kvec context, __u8 *key,
 			 unsigned int key_size)
 {
@@ -571,8 +573,7 @@ static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
 	unsigned char prfhash[SMB2_HMACSHA256_SIZE];
 	struct hmac_sha256_ctx ctx;
 
-	hmac_sha256_init_usingrawkey(&ctx, sess_key,
-				     SMB2_NTLMV2_SESSKEY_SIZE);
+	hmac_sha256_init_usingrawkey(&ctx, sess_key, sess_key_len);
 	hmac_sha256_update(&ctx, i, 4);
 	hmac_sha256_update(&ctx, label.iov_base, label.iov_len);
 	hmac_sha256_update(&ctx, &zero, 1);
@@ -609,8 +610,8 @@ static int generate_smb3signingkey(struct ksmbd_session *sess,
 		sess_key = sess->sess_key;
 	}
 
-	generate_key(conn, sess_key, signing->label, signing->context, key,
-		     SMB3_SIGN_KEY_SIZE);
+	generate_key(conn, sess_key, SMB2_NTLMV2_SESSKEY_SIZE,
+		     signing->label, signing->context, key, SMB3_SIGN_KEY_SIZE);
 
 	if (!(conn->dialect >= SMB30_PROT_ID && signing->binding))
 		memcpy(chann->smb3signingkey, key, SMB3_SIGN_KEY_SIZE);
@@ -662,15 +663,34 @@ struct derivation_twin {
 	struct derivation decryption;
 };
 
+/*
+ * SMB 3.1.1 derives encryption/decryption keys from the full GSS session
+ * key when an AES-256 cipher was negotiated (MS-SMB2 3.3.5.5.3).  The
+ * signing key always uses the first 16 bytes.
+ */
+static unsigned int ksmbd_enc_key_len(struct ksmbd_conn *conn,
+				      struct ksmbd_session *sess)
+{
+	if ((conn->cipher_type == SMB2_ENCRYPTION_AES256_CCM ||
+	     conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) &&
+	    sess->sess_key_len)
+		return sess->sess_key_len;
+	return SMB2_NTLMV2_SESSKEY_SIZE;
+}
+
 static void generate_smb3encryptionkey(struct ksmbd_conn *conn,
 				       struct ksmbd_session *sess,
 				       const struct derivation_twin *ptwin)
 {
-	generate_key(conn, sess->sess_key, ptwin->encryption.label,
+	unsigned int sess_key_len = ksmbd_enc_key_len(conn, sess);
+
+	generate_key(conn, sess->sess_key, sess_key_len,
+		     ptwin->encryption.label,
 		     ptwin->encryption.context, sess->smb3encryptionkey,
 		     SMB3_ENC_DEC_KEY_SIZE);
 
-	generate_key(conn, sess->sess_key, ptwin->decryption.label,
+	generate_key(conn, sess->sess_key, sess_key_len,
+		     ptwin->decryption.label,
 		     ptwin->decryption.context,
 		     sess->smb3decryptionkey, SMB3_ENC_DEC_KEY_SIZE);
 
diff --git a/fs/smb/server/auth.h b/fs/smb/server/auth.h
index 05011dbf5..0342495da 100644
--- a/fs/smb/server/auth.h
+++ b/fs/smb/server/auth.h
@@ -59,7 +59,7 @@ ksmbd_build_ntlmssp_challenge_blob(struct challenge_message *chgblob,
 				   struct ksmbd_conn *conn, size_t buflen);
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key);
+			    char *sess_key, unsigned int *sess_key_len);
 void ksmbd_sign_smb2_pdu(struct ksmbd_conn *conn, char *key, struct kvec *iov,
 			 int n_vec, char *sig);
 void ksmbd_sign_smb3_pdu(struct ksmbd_conn *conn, __le16 signing_algorithm,
diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 4146d00e8..150c65d34 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -484,6 +484,7 @@ void ksmbd_session_destroy(struct ksmbd_session *sess)
 	if (sess->id)
 		ksmbd_release_id(&session_ida, sess->id);
 	ida_destroy(&sess->tree_conn_ida);
+	mutex_destroy(&sess->sess_key_lock);
 	kfree_sensitive(sess);
 	if (setup_conn) {
 		ksmbd_session_release_slot(setup_conn);
@@ -1057,6 +1058,7 @@ static struct ksmbd_session *__session_create(struct ksmbd_conn *conn, int proto
 	init_rwsem(&sess->tree_conns_lock);
 	init_rwsem(&sess->rpc_lock);
 	init_rwsem(&sess->chann_lock);
+	mutex_init(&sess->sess_key_lock);
 
 	if (ksmbd_init_file_table(&sess->file_table))
 		goto error;
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index f72487555..965e8dc85 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -70,10 +70,13 @@ struct ksmbd_session {
 	__u8				*Preauth_HashValue;
 
 	char				sess_key[CIFS_KEY_SIZE];
+	unsigned int			sess_key_len;
 	u64				kerberos_expiry;
 
 	struct hlist_node		hlist;
 	struct list_head		dispose_entry;
+	/* Serializes session key material and its KDF. */
+	struct mutex			sess_key_lock;
 	struct rw_semaphore		chann_lock;
 	struct xarray			ksmbd_chann_list;
 	struct xarray			tree_conns;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 34afc7ec4..96fe6bec3 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2390,8 +2390,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key;
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool reauth;
 	bool guest;
 	int sz, rc;
@@ -2399,7 +2401,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	reauth = !binding &&
 		(work->session_setup_reauth ||
 		 sess->state == SMB2_SESSION_VALID);
-	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : new_key);
 
 	ksmbd_debug(SMB, "authenticate phase\n");
 	if (conn->use_spnego) {
@@ -2524,6 +2526,19 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
+	/*
+	 * Install the newly authenticated key only after the blocking
+	 * authentication backend has returned.  A reauthentication used
+	 * reauth_key and returned above, and a channel binding uses
+	 * channel_key; neither touches sess->sess_key.
+	 */
+	if (!reauth && !guest && !binding) {
+		mutex_lock(&sess->sess_key_lock);
+		key_lock_held = true;
+		memcpy(sess->sess_key, auth_key, SMB2_NTLMV2_SESSKEY_SIZE);
+		sess->sess_key_len = SMB2_NTLMV2_SESSKEY_SIZE;
+	}
+
 	if (smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		if (!guest) {
@@ -2570,7 +2585,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 	rc = 0;
 out:
+	if (key_lock_held)
+		mutex_unlock(&sess->sess_key_lock);
 	memzero_explicit(reauth_key, sizeof(reauth_key));
+	memzero_explicit(new_key, sizeof(new_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return rc;
@@ -2587,17 +2605,20 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *in_blob, *out_blob;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key;
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool reauth;
 	bool guest;
+	unsigned int key_len = 0;
 	int in_len, out_len;
 	int retval;
 
 	reauth = !binding &&
 		(work->session_setup_reauth ||
 		 sess->state == SMB2_SESSION_VALID);
-	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : new_key);
 
 	in_blob = (char *)&req->hdr.ProtocolId +
 		le16_to_cpu(req->SecurityBufferOffset);
@@ -2608,7 +2629,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		(le16_to_cpu(rsp->SecurityBufferOffset) + 4);
 
 	retval = ksmbd_krb5_authenticate(sess, in_blob, in_len,
-					 out_blob, &out_len, auth_key);
+					 out_blob, &out_len, auth_key,
+					 &key_len);
 	if (retval) {
 		ksmbd_debug(SMB, "krb5 authentication failed\n");
 		if (retval != -EKEYREJECTED)
@@ -2654,6 +2676,18 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
+	/*
+	 * Install the GSS session key only after the blocking SPNEGO
+	 * request has returned.  A valid-session reauthentication used
+	 * reauth_key and returned above; a binding uses channel_key.
+	 */
+	if (!reauth && !guest && !binding) {
+		mutex_lock(&sess->sess_key_lock);
+		key_lock_held = true;
+		memcpy(sess->sess_key, auth_key, key_len);
+		sess->sess_key_len = key_len;
+	}
+
 	if ((!guest &&
 	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
@@ -2703,7 +2737,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	}
 	retval = 0;
 out:
+	if (key_lock_held)
+		mutex_unlock(&sess->sess_key_lock);
 	memzero_explicit(reauth_key, sizeof(reauth_key));
+	memzero_explicit(new_key, sizeof(new_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return retval;
-- 
2.98.0

