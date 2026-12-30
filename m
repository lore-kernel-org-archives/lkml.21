Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617228;
	b=hXdyXRMQKYEs6OTAw5jGWRIHdVdd1qE5ok3FOMm2fuhdPP/yXJZDzw3MIfLF3COyOoQ/
	 kixo2bmd6tA8cGmye4ZZ/DraB6N12fYhjOJuZnzeXHPmlR6C6zSslnsqzq+4To3GDr6Hr
	 CpMptLT9s+t9+NNMwV6iuMC2LnGexO/Iff3Ovqy+WeBGMjoL4Kvyis3JzaQsBqxKfg+5R
	 qJnF9X+sxwEKIZEy8rUoTPkZ9g3I5d98LeRChdWBDMuPSIwtwyvSR+CqYc9CRbcu5ZZuE
	 ZTMN3h6/mGYc69DYCfWAUSg3LMssKUMos+z3F3qoCTyypUSYOgmgr0Kk72EyKQ8Ylmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSuI+4hm2JnyewPglQBxXiPHj3ZPEph4Fgnhi1XijKU=;
	b=u/UjIyDX1HLSSC6M2aZ0sciF/U7dpCfzX/7qf3CcU0bLHXSNgneVpSzuNGarWbaqdnNd
	 hQt0EkQJIB3tKo9B7kYuR3WOeDb7wGTtoCsLhCohLvWO/ahzfxzn4E7IwVc/x2lEF5JUP
	 tVokWbFTHKXCqeG57sQ1SAXRBL+jCR9H7IsbeVqLfXiGQMbfszkeKq8FNUxKhUv5CFSXT
	 xg4nQwq3Xh895jV7qBZOBeCv6r7iJtMI0COCzJ+hPZtkW08xsnillHuqgw7oSWao6ZtmY
	 uNcudYvmTIOjAuCHIiC/Vh5GM7fCGquF8fS1vB2lHj0uC7OpLIXOnEJLcvaMFUpWdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqj370UW;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F63606A697
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F63606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqj370UW
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3117f9b9e64so645082eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617227; x=1799222027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSuI+4hm2JnyewPglQBxXiPHj3ZPEph4Fgnhi1XijKU=;
        b=Wqj370UWV/yDP0CrNGwcJj6WdnPQJCvQJNebhtaqikRiwnkKAkLaIgzxPnnUASlYoX
         j8Fogu0CcLAc679q4ntKKTPWThxHm8uCo/s0NF3oOKKxAb8l2/eYs16/pz0InCfnYNxw
         GnhmxHArQemz89YkjVHx3WLHZa5DWhvToVB29VMhcwD9xWAOVdgP5qEAObzLPzrktD2c
         UxBIlt88uTX3YD14VHSTuMHvo7ANSTwTG5fQHbVIcVJxtavaA9Fy8q6TYNZsNpwzdu+7
         Y6gOl5llDpfU4loOajZ2UDXx9snxMYN4bouKux1CdVLTuxCHpY/b8rnwP+/GHcUNQG6w
         B/jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617227; x=1799222027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aSuI+4hm2JnyewPglQBxXiPHj3ZPEph4Fgnhi1XijKU=;
        b=NNIvp9dUUXm6k41s5kVLCbWGYwpQfDPpSmlJ5RWRKt+D7Mueo1h8qYPxkRulUjPEsm
         nD4hVmzaXmd1FxpA3OuHblMs5iS8nZ2ZlDW/38QKAh2eso49TQ9jqj4Nnwnep+rtXSqP
         HdZ1WAXcGanJGH9wsdxUCrttkzCbPS1wui43OOkMxZuf6eFafHzakBlEvWkRwV6tXGnL
         a8EjB0JyMS9c0BIEit96krznPwCOXBNPdtEC+gWwo84fzU8zDL0s6IUr9lVYtbmJC1vu
         9MCg6sbnMrZHlKkpN/wGILMbIFzmy9L+avkCX9gTfGFEZ/D0iCn0C846MAQMOLooxads
         /hGQ==
X-Forwarded-Encrypted: i=1; AL+hErHWiLEWZjPKzgRnjo6iPmYmFDY/cvknvWoqiLmzR8QDKSim0nqTfNzUpwgNVlCDmp/w5k5XZsvUtp+f3vY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrqyNj2J79q3e4ghRhwqVVxSAlX6cPyu1j69NIwX3mnk0Cj2J6
	JaS9TJb3Iikj1E52BMR51HNprd1E8ya7PMT8GFr47Fk/8bjEyTNqY+/t
X-Gm-Gg: AZFdTZfNhsd4bPmAw2aUdp1CFh5CMuaCPAZc4WHtKyyrcPHvmL/t4FVcoQZJew45aoA
	Eu3SXQ34RXPUFqeOhMMaUQTj7BqcZAyqgX598Zqlq8H4IjLRd+StDHjkSpm4CoMiFLwsRwnrUr8
	c5j3h/11EdXg19qGscZ4xR4l4xkXJ/7flGi3qDpWXX/KzoEXn+DtTud8oU17lB1G4G2C39FZITV
	wZDA8lv3bhOS30VDeXW+jXRv4tJI1k5goSe03pay/aDsQrjXnz5cBbpE/Lr+S3QKYlw7pno9H62
	tdVmrcaYkQ7pu5RWee8dB5iXoQQLp1oNowEgowKWrWvQNIqihIg63AGPvMQkVtsB4Nym4CjYZTc
	QOL7XoJgHGq/9YIUn4Y8T7rfo8gEzZCdhXmnGZnIzC1V4uXEhIqU5nw9NtImUYb69hzS//BnbTO
	+mgS0V5HmAssswTFVJDVXhK05RctBh04xcSVkWMNvYH+kth6M7BXRsepeFqoAAwxDWMOK7835zY
	6zF6Z081JVByddLMD+SwYNMVDpkzxDvKFpG62ySBrRR3PKpMG0NjheHM8XplYDn8ni8O0sNkSi+
	wbh5A/vNe86YE2ppeRw5euIT6DteyDBm/pohZnugaGvPD8goN9P9isYAlOMBH+tMfCxX8AoNbey
	wyNFX12MeIBmPb+kVW2eCp6xf7tLAOh+t7t7dihvWKK2y
X-Received: by 2002:a05:7300:115e:20b0:38d:5916:bfe4 with SMTP id 5a478bee46e88-38d5916c4demr8573068eec.13.1798617226723;
        Tue, 29 Dec 2026 23:53:46 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:46 -0800 (PST)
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
Subject: [PATCH v5 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Wed, 30 Dec 2026 15:53:27 +0800
Message-ID: <20261230075328.247600-4-nanx95726@gmail.com>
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

A guest session has no session key: ntlm_authenticate() skips the
credential exchange for user_guest(), leaving sess->sess_key zeroed.
The session setup path nevertheless derived SMB3 encryption and
decryption keys from that all-zero key and advertised
SMB2_SESSION_FLAG_ENCRYPT_DATA when the global flag was set.

The derived key is computable by anyone who observed the negotiate
messages (the preauth hash) and the session id in the transform header,
so "encrypted" guest traffic was not confidential.  It also does not
match the key a real client derives, which breaks interoperable
use of encryption with guest access.

Only derive encryption keys for non-guest sessions, as MS-SMB2
3.3.5.5.3 requires.  Do not reject anonymous or guest session setup just
because the global encryption flag is set: MS-SMB2 3.3.5.5 only fails
that setup for an old dialect or a client without
SMB2_GLOBAL_CAP_ENCRYPTION.  A guest session with no encryption keys
must not use a server-wide mandatory encryption policy to move data in
plaintext, so keep sess->enc_required set when the global flag is set;
plaintext requests are rejected and an encrypted request cannot be
decrypted without keys.  A share that requires encryption is still
refused at TREE_CONNECT.

Keep the signing rule from MS-SMB2 3.3.5.5.3: a guest cannot sign, but if
the client sets SMB2_NEGOTIATE_SIGNING_REQUIRED, mark the session as
signing-required as for any other session.  Otherwise do not turn on
signing for guest sessions.

Report which kind of session was established: set
SMB2_SESSION_FLAG_IS_GUEST for user_guest() and
SMB2_SESSION_FLAG_IS_NULL for anonymous users, in both the NTLM and
Kerberos paths.  Leaving SessionFlags zero made a guest or anonymous
session look like a normal authenticated session to the client.

Publish sess->enc with smp_store_release() after generate_encryptionkey()
fills the key buffers; the reader in ksmbd_get_encryption_key() uses
smp_load_acquire() from the previous patch.  A pipelined encrypted request
for an IN_PROGRESS session can otherwise observe the flag before the key
writes are visible on weakly ordered CPUs.

A related operation can install a guest session into work after an
outer transform belonging to another session was decrypted.  The RDMA
transform paths must therefore verify work->sess->enc before using the
session keys.

Fixes: ac090d9c90b0 ("ksmbd: fix guest connection failure with nautilus")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 76 +++++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3eab11ef6..34afc7ec4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2393,6 +2393,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	char *auth_key;
 	bool binding = conn->binding;
 	bool reauth;
+	bool guest;
 	int sz, rc;
 
 	reauth = !binding &&
@@ -2430,6 +2431,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		if (conn->binding == false &&
 		    ksmbd_anonymous_user(user) &&
 		    ksmbd_anonymous_user(sess->user)) {
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
 			ksmbd_free_user(user);
 			rc = 0;
 			goto out;
@@ -2473,8 +2475,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 			rc = -EPERM;
 			goto out;
 		}
+		if (conn->binding == false && ksmbd_anonymous_user(sess->user))
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
 	}
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Do not derive SMB3 keys for them;
+	 * a share that requires encryption is refused at TREE_CONNECT.
+	 */
+	guest = (rsp->SessionFlags == SMB2_SESSION_FLAG_IS_GUEST_LE) ||
+		ksmbd_anonymous_user(sess->user);
+
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
 	/*
@@ -2505,7 +2517,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	if ((!guest &&
 	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
 		sess->sign = true;
@@ -2513,9 +2525,17 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 
 	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
-		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
+	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		if (!guest) {
+			conn->ops->generate_encryptionkey(conn, sess);
+			/*
+			 * Publish sess->enc only after
+			 * generate_encryptionkey() has written the key
+			 * buffers; readers pair this with
+			 * smp_load_acquire() in ksmbd_get_encryption_key().
+			 */
+			smp_store_release(&sess->enc, true);
+		}
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
@@ -2570,6 +2590,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *auth_key;
 	bool binding = conn->binding;
 	bool reauth;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2599,6 +2620,19 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Do not derive SMB3 keys for them;
+	 * a share that requires encryption is refused at TREE_CONNECT.
+	 */
+	guest = user_guest(sess->user) || ksmbd_anonymous_user(sess->user);
+	if (!conn->binding) {
+		if (user_guest(sess->user))
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_GUEST_LE;
+		else if (ksmbd_anonymous_user(sess->user))
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2620,8 +2654,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
+	if ((!guest &&
+	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
 		sess->sign = true;
 		sess->sign_required = true;
@@ -2629,8 +2663,16 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	if (smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
-		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
+		if (!guest) {
+			conn->ops->generate_encryptionkey(conn, sess);
+			/*
+			 * Publish sess->enc only after
+			 * generate_encryptionkey() has written the key
+			 * buffers; readers pair this with
+			 * smp_load_acquire() in ksmbd_get_encryption_key().
+			 */
+			smp_store_release(&sess->enc, true);
+		}
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
@@ -3290,9 +3332,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		rsp->hdr.Id.SyncId.TreeId = cpu_to_le32(status.tree_conn->id);
 		share = status.tree_conn->share_conf;
 
-		/* A share that requires encryption needs a negotiated SMB3 cipher. */
+		/* A share that requires encryption needs a session that can encrypt. */
 		if (test_share_config_flag(share, KSMBD_SHARE_FLAG_ENCRYPT_DATA) &&
-		    !smb3_encryption_negotiated(conn)) {
+		    (!smb3_encryption_negotiated(conn) || !sess->enc)) {
 			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
 			status.tree_conn = NULL;
 			share = NULL;
@@ -10046,6 +10088,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work *work,
 	    !(conn->rdma_transform_ids & BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)))
 		return 0;
 
+	/*
+	 * The transform was decrypted with the session in the transform
+	 * header, but a related operation can have replaced work->sess.
+	 * Never use the result with a session that has no encryption keys.
+	 */
+	if (!work->sess || !work->sess->enc)
+		return -EACCES;
+
 	transform_type = SMB2_RDMA_TRANSFORM_TYPE_ENCRYPTION;
 	nonce_len = (conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 		     conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10194,6 +10244,8 @@ static int smb2_parse_rdma_write_transform(struct ksmbd_work *work,
 		if (!(work->conn->rdma_transform_ids &
 		      BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)) || !work->encrypted)
 			return -EINVAL;
+		if (!work->sess || !work->sess->enc)
+			return -EACCES;
 		expected_nonce_len =
 			(work->conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 			 work->conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10687,6 +10739,10 @@ static ssize_t smb2_write_rdma(struct ksmbd_work *work,
 	}
 	if (transform &&
 	    transform->type == SMB2_RDMA_TRANSFORM_TYPE_ENCRYPTION) {
+		if (!work->sess || !work->sess->enc) {
+			kvfree(data_buf);
+			return -EACCES;
+		}
 		ret = ksmbd_crypt_rdma(work->conn,
 				       work->sess->smb3decryptionkey,
 				       data_buf, length, transform->nonce,
-- 
2.98.0

