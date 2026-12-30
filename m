Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609397;
	b=PLAWW2Agkd4UiXNMsPfeZ7mI2zR7yiFS3xHndHqS1UGaAAUOJhKVcQXhZikH9CXZCptE
	 JTGoPHFCKLKfKubEspOXRr2iaK6SBVJlgbHCmVQ5epffI5qKNywqX9j0BiREUf/Pzkhyd
	 tb8bOUXdhFxTW2gzVLj7Os9tToGIdxfK8wZP5KE0fuMPg/LJoIF35KrllQ5mjD0qTV1U1
	 nUeCYE3HPknZhiWl96sIRqB2ts+RTy6SPGaIwyhl9wZ6tfVWly6kxzncy9f2JTDRJrG5L
	 198mIaPdPEBEycCgxybNNVJP8/OYnGtIBUCam4CzABGG5z3nzRnkmNJVWj8v8sbGWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vo9uzJDiNyr6QbS4YkHVFWLRfwqsX63PpRUEA+lTJZ8=;
	b=SM3Ya/YuTPBYbQ2FWEhwU0+4IxVOGOo7G3U7YYNmpMa7aRrGAmD9fZw8MJWq7LPg7b6v
	 DX7Sk+T9NraOvytx+6L699Nom3I3oy42VrUnF0blzkPQS12u73OnoPCc0Dq5Z/zXyYsAA
	 HtaaBqJ7xsa/cIie633f4JBonxetJFP4d2VIOymlhm6CuCzBhdaoqBRLHnHa1mYMMbxSc
	 IT6t9aCWr+ABjv2nHXRJbmbufkIoeA6fetNC5LOUg5H87L7+XNK7Ryed/8v3D6aw0QPF8
	 vDqqhcNEf9F/9UvZ5j1BCl1Vcj3gQ89FTq3EoaoQNt7/toMgvZ5PtZ2+64ae9jtbRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiSJ9POf;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C9A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiSJ9POf
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f77ef016d2so26929035ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609396; x=1799214196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo9uzJDiNyr6QbS4YkHVFWLRfwqsX63PpRUEA+lTJZ8=;
        b=QiSJ9POfnlBYU49ncaNqiYN7J9QTPfW2wG/zJkU8XedUKrmLlzhxhDMFtAuFSMI08z
         sOGgFJvBcxFZiSMzcT24sfAo2WfouoFWQ2dHT6BgRfUbix2cXDghGJwvBoW/2CcK4rZW
         1hHCM+ZNqZNmLIWkDmDPvg9AFWgZcaJKABDyshvBSLChyS3hT4YeSXLkRu+UcJCw/xz3
         5UG98P3dmyNPsTNkJpQjEeHXj/rLoTljtOv2IoWcfSnN8vqtl6Ys1R0NuFYCHoxnS1Hk
         V/x74SqHu70zWdvsiZu+2Jss6VrET1i6HheeTTt2lJTrBgUE0pbkYLZ0+qYBzSo7LlFE
         8w7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609396; x=1799214196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vo9uzJDiNyr6QbS4YkHVFWLRfwqsX63PpRUEA+lTJZ8=;
        b=t9xAbfBEi8z0q21J9qmOJAX0PLmjliQGIunYsDOBz6ubVAIFcYcoUBVIEbLYl0ZtPt
         3VsVNzPtknoCEpopjuXkXehOSuwZ0fdmW2XGPY4axJ9nK3/qVACkvtt1Z04NmuwNQ+Rs
         ta/dQJvIHykk81TcUOtJHy9giyhRfXX7VUey0Gbvoyb2FzJXSl5Dtx/p+WfNKgcddujZ
         Ov5lySOyrX6D5ZzGvB+rP/8xfTWy+1wuJFLkqcbkicpDUMCRmD8VPTZFNC7lyZ7dVCxr
         IqsjuY6Rz9YLwZ0s2En+fbUbu0xTtscbAU+UKi63Ta5NsOpKsfSzGWV9aGOPTjVfV0ug
         /Nbw==
X-Forwarded-Encrypted: i=1; AL+hErG1wM6erGAw5DG2XIr2f0tlLmD6Uw1UEMy5zRUDdJtwx2gudgj50F0/YSUbQ/doaI3Ol5V0M8btCGE+VdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3fdBsqkxjAi1XRBBg5OAdG+4Dbd1cJJtRgMM2IkJ9fIdphPwj
	2z0bdslwNTLMVgPLng7ifVYV8aS7mjp0Z+txIH9kbu9b9tD+Bwqzhb0d
X-Gm-Gg: AZFdTZfp7avmeMqSy3kPaDwIbaVy3q7Hk91jZNSIJ3srTVOVT3Qin8YuJf6+AUbo6s7
	fcvZPegDQQXTw3mQYG1+QWI9f2zIkQu3ppBdZZsqL4IjaF5S/OdfVpHvmA0bN2Treh2kVgyPSxj
	XTJBrb3Cb4MQvVtN7bwpMX9ifJQBCyY2a/PYwce3gYqZ4ZE+T1sNCr3mnd6xhRZCNqLcP21lxSd
	p3cMPjHTkssdJepIK43NW2O3rwEo3OjsGUJtcG6yw9Pvk704xRQ37qYNBsfuIAc2wSi4EdFUAyR
	oYdnDW6SiQtg9TwJ6Adme/hxN7zpcFZDPt9INRgB2KpUUrOzsjdtrl73ntovK9xn2MAmOaDus67
	4Ia3hL4Q3w/zCYbTL/xleR6bOYEYA4IWaow3XlVDL9d9mGqsaJKnnqnISUO6RTHhvL3W0+zdCv6
	d35mFp2DMbZf5F5WyWYUG7Vrtj0gQaFSKJBFjk1T4ezByBZ0Z7ThciR4IFFe29aLJ3yY8qgy1y0
	YJnhveNBDiPR5ipV9CaPBAlzj19E18ktmrOFc+HEFHumbPV0jEfFnYTQU5i1+tkMkA4zMe4YbOt
	GswIqsuylVVS7cuoVC4dxqU7LG/V1iE8aczUTOO6zAKFqv+8dNIAwOZuDocp7EbQnhrNmJ2qgyD
	DwzEBADY=
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f7721603bcmr183832375ad.61.1798609396165;
        Tue, 29 Dec 2026 21:43:16 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:15 -0800 (PST)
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
Subject: [PATCH v4 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Wed, 30 Dec 2026 13:42:57 +0800
Message-ID: <20261230054300.204891-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230054300.204891-1-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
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

smb3_encryption_negotiated() only reports whether a cipher was
negotiated.  It does not mean that this session must be encrypted, but
the session setup code treated it that way: whenever it was true,
sess->sign was cleared, and SMB2_SESSION_FLAG_ENCRYPT_DATA was only
written into the response when the global encryption flag was set.

The mandatory state was never recorded, so the receive path only
enforced signing when sess->sign was true and never enforced session
encryption at all.  A client that requested signing (or an
administrator using "server signing = mandatory") therefore ended up
with a session that neither required signatures nor rejected plaintext
requests, even with "smb3 encryption = mandatory".  An on-path attacker
could strip SMB2_FLAGS_SIGNED and modify a request, or inject plaintext
requests into a session that was supposed to be encrypted.

Track the mandatory state in sess->enc_required, keep the negotiated
signing requirement when encryption is not mandatory, and reject
plaintext requests for an encryption-required session.  Binding
SESSION_SETUP is exempt from the encryption check because it is signed
but not encrypted; a non-binding SESSION_SETUP (reauthentication) is
checked in smb2_sess_setup() before its state is changed, and the check
verifies that the transform belongs to that session.

The second NTLM reauthentication round arrives encrypted after the first
round has moved the session to SMB2_SESSION_IN_PROGRESS.  Keep decrypting
with the established keys in that state, otherwise the check leaves no
way to complete such a reauthentication.

CANCEL carries no file data but smb2_cancel() does not verify session
ownership.  Do not let a CANCEL that failed the encryption or signing
check reach that handler; suppress its response instead.  ECHO is a
keepalive with no payload, so allow it without a signature when the
session has one, and keep it out of the plaintext encryption rejection.

Do not expire a session while its Kerberos authentication exchange is
in SMB2_SESSION_IN_PROGRESS: krb5_authenticate() has not published the
new policy flags and keys yet, and callers use the true result from
smb2_session_kerberos_expired() to skip the state check.

An NTLM reauthentication of a Kerberos-expired session keeps the
established signing/encryption policy and keys.  Return after the
credentials are verified instead of falling through into initial key
derivation, and clear the stale kerberos_expiry.

Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 25 +++++++--
 fs/smb/server/mgmt/user_session.h |  1 +
 fs/smb/server/server.c            | 36 +++++++++++--
 fs/smb/server/smb2pdu.c           | 84 +++++++++++++++++++++++++------
 4 files changed, 122 insertions(+), 24 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..7cee3f130 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -802,12 +802,27 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		 * buffers.  Anyone can encrypt with those, and a decrypted request
 		 * skips the signing checks, so never decrypt with them.
 		 */
+		/*
+		 * IN_PROGRESS is a reauthentication of an established
+		 * session: its old encryption keys remain valid until the
+		 * second NTLM round completes.
+		 */
 		sess = ksmbd_session_lookup_all_states(work->conn, ses_id);
-		if (sess && (!sess->enc ||
-			     (sess->state != SMB2_SESSION_VALID &&
-			      sess->state != SMB2_SESSION_EXPIRED))) {
-			ksmbd_user_session_put(sess);
-			sess = NULL;
+		if (sess) {
+			int state;
+			bool enc_ready;
+
+			/* Pairs with smp_store_release(&sess->state, ...). */
+			state = smp_load_acquire(&sess->state);
+			/* Pairs with smp_store_release(&sess->enc, true). */
+			enc_ready = smp_load_acquire(&sess->enc);
+			if (!enc_ready ||
+			    (state != SMB2_SESSION_VALID &&
+			     state != SMB2_SESSION_EXPIRED &&
+			     state != SMB2_SESSION_IN_PROGRESS)) {
+				ksmbd_user_session_put(sess);
+				sess = NULL;
+			}
 		}
 	}
 	if (!sess)
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index e494da25d..c32dbc60c 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -62,6 +62,7 @@ struct ksmbd_session {
 	/* signing was required at setup; sign is cleared with encryption */
 	bool				sign_required;
 	bool				enc;
+	bool				enc_required;
 	bool				tearing_down;
 
 	int				state;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed..a90515fb2 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,10 +203,36 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign && !work->encrypted &&
-	    !signed_req) {
-		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
-		return SERVER_HANDLER_ABORT;
+	if (work->sess && !work->encrypted) {
+		/*
+		 * A session established with mandatory encryption must not
+		 * accept plaintext requests.  SESSION_SETUP is exempt here:
+		 * a binding request is signed but not encrypted, and a
+		 * reauthentication request is checked in smb2_sess_setup().
+		 */
+		if (work->sess->enc_required &&
+		    command != SMB2_SESSION_SETUP_HE &&
+		    command != SMB2_ECHO_HE) {
+			if (command == SMB2_CANCEL_HE)
+				work->send_no_response = 1;
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
+		/*
+		 * CANCEL must not reach smb2_cancel() unless it passed the
+		 * protection checks: smb2_cancel() does not verify session
+		 * ownership.  Suppress the response instead of producing the
+		 * unsolicited reply the protocol forbids.  ECHO is a
+		 * control request with no payload, so it remains usable as a
+		 * keepalive without a signature.
+		 */
+		if (work->sess->sign && !signed_req &&
+		    command != SMB2_ECHO_HE) {
+			if (command == SMB2_CANCEL_HE)
+				work->send_no_response = 1;
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
 	}
 
 	if (work->sess && signed_req) {
@@ -421,7 +447,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !work->encrypted &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b27..e399baf27 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1065,13 +1065,36 @@ static bool smb2_session_expired_cmd_allowed(unsigned int cmd)
 	       cmd == SMB2_LOGOFF_HE || cmd == SMB2_LOCK_HE;
 }
 
+static int smb2_session_state(struct ksmbd_session *sess)
+{
+	/*
+	 * Pairs with smp_store_release() in smb2_sess_setup(): the
+	 * encryption requirement and keys must be visible to a reader
+	 * that observes SMB2_SESSION_VALID.
+	 */
+	return smp_load_acquire(&sess->state);
+}
+
 static bool smb2_session_kerberos_expired(struct ksmbd_session *sess)
 {
+	int state;
+
 	if (!sess->kerberos_expiry ||
 	    ktime_get_real_seconds() < sess->kerberos_expiry)
 		return false;
 
-	if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
+	/*
+	 * Do not expire a session while its authentication exchange is in
+	 * progress: krb5_authenticate() has not published the new policy
+	 * flags and keys yet, and callers use a true result to skip the
+	 * SMB2_SESSION_VALID check.
+	 */
+	state = smb2_session_state(sess);
+	if (state == SMB2_SESSION_IN_PROGRESS)
+		return false;
+
+	if (state == SMB2_SESSION_VALID &&
+	    cmpxchg(&sess->state, SMB2_SESSION_VALID,
 		    SMB2_SESSION_EXPIRED) == SMB2_SESSION_VALID)
 		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
 	return true;
@@ -1110,7 +1133,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess) {
 			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+			    smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1159,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1155,13 +1178,13 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return smb2_session_expired_cmd_allowed(cmd) ?
 				1 : -EKEYEXPIRED;
 		}
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			/*
 			 * Keep the reference for an encrypted request so the caller can
 			 * return STATUS_USER_SESSION_DELETED encrypted with the old key.
 			 */
 			if (work->encrypted &&
-			    work->sess->state == SMB2_SESSION_EXPIRED &&
+			    smb2_session_state(work->sess) == SMB2_SESSION_EXPIRED &&
 			    work->sess->enc)
 				return -ENOENT;
 			ksmbd_user_session_put(work->sess);
@@ -2430,6 +2453,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
+	/*
+	 * A Kerberos-expired session reauthenticated through NTLM keeps
+	 * the established signing and encryption policy and keys.  The
+	 * new credentials have been verified above; do not re-run the
+	 * initial-setup key derivation, and clear the stale expiry so the
+	 * next request does not expire the session again.
+	 */
+	if (work->session_setup_reauth) {
+		sess->kerberos_expiry = 0;
+		return 0;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2452,13 +2487,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		/*
-		 * signing is disable if encryption is enable
-		 * on this session
-		 */
-		sess->sign = false;
+			sess->enc_required = true;
+			/*
+			 * Encryption covers every request of this session,
+			 * so signing is redundant.
+			 */
+			sess->sign = false;
+		}
 	}
 
 binding_session:
@@ -2558,9 +2595,11 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		sess->sign = false;
+			sess->enc_required = true;
+			sess->sign = false;
+		}
 	}
 
 binding_session:
@@ -2639,7 +2678,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2888,6 +2927,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			goto out_err;
 		}
 
+		/*
+		 * A reauthentication must not travel in plaintext once the
+		 * session requires encryption.  Check before changing the
+		 * session state or installing it into the work: rejecting a
+		 * request after that would make out_err() unregister a live
+		 * session.  smb2_sess_encrypted_req() also verifies that the
+		 * transform belongs to this session, so a related compound
+		 * cannot borrow another session's encryption.
+		 */
+		if (sess->enc_required &&
+		    !smb2_sess_encrypted_req(work, sess)) {
+			rc = -EKEYREJECTED;
+			ksmbd_user_session_put(sess);
+			sess = NULL;
+			goto out_err;
+		}
+
 		if (work->session_setup_reauth)
 			WRITE_ONCE(sess->state, SMB2_SESSION_IN_PROGRESS);
 
-- 
2.98.0

