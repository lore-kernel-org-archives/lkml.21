Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617221;
	b=GzV7trXauHyNQgz7nI8a4bTwN6B3FsaOdU5GUegS6pnlFqOkcq/kL78yIywQy4NVYbT2
	 CC9awPOF5kgKKT254WnuNCNnx0+wa4Dk26FIknWnlrsbhl31uxnxZ/lHRIP3sFD6ZLhKC
	 YtE/+wftLRC9kqaT6FxBWrbT0APCK7mTVYlcauPvtCjKIJG0sRhAhDEKiSu2BuGY38NW9
	 T8DN5AA3SJ2iQL7Iyngp5x/oWTxc9979ZUSh1IcPM+WXlhS6UinFaH0uOM5EdHWwaqlnG
	 p2wnmtXiG0Aku9382XCRTyD4m0v7NfQyhy8fu/M/TBn/O0QWlr7dwFARgCvFBN9mrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXjS7sDazIfT1HrRJTY8AvE3zOmZLaZ/aewYYarFo/k=;
	b=2T3WTB1bf3ZQuC6BOBn+ka3z/ajYuRmC0bKbheOfDfEpB5Uq4sl7KQRoos4XTQQZSiIq
	 9BAPGMoyptOOHe96HTRT3PuvC3YvYTimY7WeK9OCV95zw6up653ptVmtNG/cIYAG08dMD
	 89fNqXXYUPS/5W0n5DdRHO1pTKVb99RpFFtPqJngXoVQ1Hu3yXNnsaiQua16ztkRY36gJ
	 RheMVGpsNq/rOg30bckvuO9GcrmsqkeHvHq6iWx/eLSE9+VMjTjXI/UzvP0LFW6VZeB1g
	 X0yWWdcWNQie4jQ/KxhhyhCEcgd0wR9prnvdVGTAqgo/VVl5i1ziBMKlZ2k1BMcq1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKtka9Qi;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D9A606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D9A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKtka9Qi
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d5b2931aeso915507eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617220; x=1799222020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXjS7sDazIfT1HrRJTY8AvE3zOmZLaZ/aewYYarFo/k=;
        b=rKtka9QiJhSbz9HfTBlmo3tCysH6u0a0sbii1mcUeQagrTzZ16kjxf7FiNeh/nh6CA
         CCJaywqh1bipkSFILOB+PxXtGJ/vcm7oUKaMslA3eUUzl4+HJwrNZb97SEKiuSPRKkkN
         6h0Rhlm4r0O++OfRUcKm2MJiHldAmKxUm3R1++cz35KtsFjFpYF1CtlkSRFC7SYyLs88
         w4RHX3+zzzn7v2FQKTwqU6+w1TOhjsCa4NcoqiOAh74FAHUoMZJ0sNPeOyYN3pGEYIGO
         MlgW21iHVEJRP7Zdyiy9xgv8oaSHi0XCnFVTRLSJ6Geya8ZXeyicqC11VfN62xK9X4lB
         CTyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617220; x=1799222020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXjS7sDazIfT1HrRJTY8AvE3zOmZLaZ/aewYYarFo/k=;
        b=JVkETBufg/ggUtozpS1o9NmY0LvS+Y+TdD8rxrSJZJGneadDO8elYwLeYRk8dcbFYT
         qlmdUp00voT1XNineew7iVmj15vO0iwT6PL73j1Ego5V/CDU1ihAke5kc7GdXQRItgIi
         UZ0LVk7BzDgwyaglqA/MIyFPSQnI5hFI85G2GZzhfvrv+/RH/UZGXplgETDEoJE9uL2D
         aQOzsf2yEU3m9LjclKEFFsB5rM6d/eklaXUE18s55cFIV6bsr4OoSeNqal5OPtoa4wx3
         U5ZAhCM4Chp8Ki1ojcgaoZUBkofBYVmW5xQKCOgBAkEixPcJN35WlUOjmHfV3HTix4wx
         ODMQ==
X-Forwarded-Encrypted: i=1; AL+hErH1xp7HYD8nG7/K7gA6wt/aRIJ0p+OZVnPwaNQxPX5xprOHJRs3QM6u8vtmOHwuXq5n3jhYdCEurSV2Ym8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvFahc5UNpLj2ZvUYO3Vi2XMdNkp0t75xyC9RGQrAxMvYBLl/7
	W4HKFuTvffZ02+q8zyMbFHrdu/8Eu3n7z6spKs10FXI7tMumzKj2aOpC
X-Gm-Gg: AZFdTZcglnMYIE/DcD6VXKQrXFCTDWDiluP4fBlE9Tgz8kfwQdh0Zj+bIegaY+HtTnK
	OmuptEkDjxprQJF9xncNKuxm6cPCnWaFIF7GmpNj9RtQSut0vCBhVvw9z5Fm1vokYLph9y3ZjnE
	Qm0OamPwC5drvZByHInc6GC+QMwtupNGgAdjrm5vW3uboPocDSu8jJ+2fQFae+3FyqlJdxW5ygu
	Y+VyEAZctnzE90FzTMOfPnGbV9HHE9Lme3efs+nUt0Ahz5zE9Jab0a+8De5NlqVC6rs8eXeamnm
	1E0+zlXnv019VKeZW42CQBW3CaA4miOkIYDZL/ajjwwClqv4993dZNPRp4+x/1Kl3Y1ntIJEOHs
	eZt9o4OC0nv8lYWhAJifEkOdksQHMReDZqtT3aiHCqoueMliPgqKHG23Ky8X7f98uKMs8vZqeQK
	I0TgKnYh10rvPhWQVrO2D7taovLJlWFWcpCyeAHvYtQh5QOLRekBP/UhD9iNVZc7XbzZzvNiBGK
	lit/9nOwj/JZJMCJQOnyLu8eCJx6/m3FUegLOkLho/spqXYK3x0bKQcIwiVGeqJVzqXPP70O7z/
	ZyEOrWyMLygXMPAoUnZ2ZvSqZUMdnIHyMQ2MsyxEkx8WE8CMr1SiG7VrTpPjGxafltSI/cNIRP8
	2xd5URRaDh3A/w24plCrBip82g1zreaiaVPAMs/fiJ+BbAQ==
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr36815908eec.21.1798617219187;
        Tue, 29 Dec 2026 23:53:39 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:38 -0800 (PST)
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
Subject: [PATCH v5 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Wed, 30 Dec 2026 15:53:25 +0800
Message-ID: <20261230075328.247600-2-nanx95726@gmail.com>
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
way to complete such a reauthentication.  A concurrent encrypted or
signed request on an IN_PROGRESS session keeps the session reference so
the response is protected instead of being sent in plaintext.

Track an expired-session reauthentication on the session as well as the
work item: NTLM reauthentication uses two SESSION_SETUP requests and the
second one is a new ksmbd_work that only sees SMB2_SESSION_IN_PROGRESS.
Clear the work flag at the start of each SESSION_SETUP so a rejected
command in a compound cannot leak it into a chained setup, reject a
second setup while an initial authentication is already in progress,
and do not let a failed reauthentication unregister the live session.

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
 fs/smb/server/auth.c              |  21 +++-
 fs/smb/server/mgmt/user_session.h |   2 +
 fs/smb/server/server.c            |  36 +++++-
 fs/smb/server/smb2pdu.c           | 175 +++++++++++++++++++++++++-----
 4 files changed, 194 insertions(+), 40 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..0db30b378 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -802,12 +802,23 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		 * buffers.  Anyone can encrypt with those, and a decrypted request
 		 * skips the signing checks, so never decrypt with them.
 		 */
+		/*
+		 * A reauthentication keeps the established keys, so all
+		 * session states are valid here.  The acquire load pairs
+		 * with smp_store_release(&sess->enc, true) in the
+		 * authentication path: a reader that sees enc set must also
+		 * see the key buffers it published.
+		 */
 		sess = ksmbd_session_lookup_all_states(work->conn, ses_id);
-		if (sess && (!sess->enc ||
-			     (sess->state != SMB2_SESSION_VALID &&
-			      sess->state != SMB2_SESSION_EXPIRED))) {
-			ksmbd_user_session_put(sess);
-			sess = NULL;
+		if (sess) {
+			bool enc_ready;
+
+			/* Pairs with smp_store_release(&sess->enc, true). */
+			enc_ready = smp_load_acquire(&sess->enc);
+			if (!enc_ready) {
+				ksmbd_user_session_put(sess);
+				sess = NULL;
+			}
 		}
 	}
 	if (!sess)
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index e494da25d..f72487555 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -62,6 +62,8 @@ struct ksmbd_session {
 	/* signing was required at setup; sign is cleared with encryption */
 	bool				sign_required;
 	bool				enc;
+	bool				enc_required;
+	bool				reauth;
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
index 44b4f4b27..2babd40be 100644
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
@@ -1109,8 +1132,11 @@ int smb2_check_user_session(struct ksmbd_work *work)
 		if (!work->next_smb2_rcv_hdr_off && sess_id)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess) {
+			int state = smb2_session_state(work->sess);
+
 			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+			    state != SMB2_SESSION_VALID &&
+			    state != SMB2_SESSION_IN_PROGRESS) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1162,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1151,19 +1177,27 @@ int smb2_check_user_session(struct ksmbd_work *work)
 	/* Check for validity of user session */
 	work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 	if (work->sess) {
-		if (smb2_session_kerberos_expired(work->sess)) {
+		int state = smb2_session_state(work->sess);
+
+		if (smb2_session_kerberos_expired(work->sess))
 			return smb2_session_expired_cmd_allowed(cmd) ?
 				1 : -EKEYEXPIRED;
-		}
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (state != SMB2_SESSION_VALID) {
 			/*
 			 * Keep the reference for an encrypted request so the caller can
-			 * return STATUS_USER_SESSION_DELETED encrypted with the old key.
+			 * return the error encrypted with the old key.  During an NTLM
+			 * reauthentication the session is IN_PROGRESS and its old keys
+			 * remain valid.
 			 */
-			if (work->encrypted &&
-			    work->sess->state == SMB2_SESSION_EXPIRED &&
-			    work->sess->enc)
-				return -ENOENT;
+			if (work->encrypted && work->sess->enc &&
+			    (state == SMB2_SESSION_EXPIRED ||
+			     state == SMB2_SESSION_IN_PROGRESS))
+				return state == SMB2_SESSION_EXPIRED ?
+					-ENOENT : -EKEYEXPIRED;
+			if (state == SMB2_SESSION_IN_PROGRESS &&
+			    work->sess->sign &&
+			    (req_hdr->Flags & SMB2_FLAGS_SIGNED))
+				return -EKEYEXPIRED;
 			ksmbd_user_session_put(work->sess);
 			work->sess = NULL;
 			return -ENOENT;
@@ -2352,10 +2386,17 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	struct ksmbd_session *sess = work->sess;
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
-	char *auth_key = conn->binding ? channel_key : sess->sess_key;
+	char reauth_key[CIFS_KEY_SIZE] = {};
+	char *auth_key;
 	bool binding = conn->binding;
+	bool reauth;
 	int sz, rc;
 
+	reauth = !binding &&
+		(work->session_setup_reauth ||
+		 sess->state == SMB2_SESSION_VALID);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+
 	ksmbd_debug(SMB, "authenticate phase\n");
 	if (conn->use_spnego) {
 		unsigned char *spnego_blob;
@@ -2383,9 +2424,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		 * Reuse session if anonymous try to connect
 		 * on reauthetication.
 		 */
-		if (conn->binding == false && ksmbd_anonymous_user(user)) {
+		if (conn->binding == false &&
+		    ksmbd_anonymous_user(user) &&
+		    ksmbd_anonymous_user(sess->user)) {
 			ksmbd_free_user(user);
-			return 0;
+			rc = 0;
+			goto out;
 		}
 
 		if (!ksmbd_compare_user(sess->user, user)) {
@@ -2430,6 +2474,22 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
+	/*
+	 * A reauthentication keeps the established signing and encryption
+	 * policy and keys.  The new credentials have been verified above;
+	 * do not re-run key derivation.  A Kerberos-expired session also
+	 * clears its stale expiry so the next request does not expire it
+	 * again.
+	 */
+	if (reauth) {
+		if (work->session_setup_reauth ||
+		    (sess->kerberos_expiry &&
+		     ktime_get_real_seconds() >= sess->kerberos_expiry))
+			sess->kerberos_expiry = 0;
+		rc = 0;
+		goto out;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2438,7 +2498,8 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	if (sess->state == SMB2_SESSION_VALID) {
 		if (conn->binding)
 			goto binding_session;
-		return 0;
+		rc = 0;
+		goto out;
 	}
 
 	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
@@ -2452,13 +2513,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2484,6 +2547,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 	rc = 0;
 out:
+	memzero_explicit(reauth_key, sizeof(reauth_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return rc;
@@ -2500,12 +2564,17 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *in_blob, *out_blob;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
-	char *auth_key = conn->binding ? channel_key :
-		(work->session_setup_reauth ? reauth_key : sess->sess_key);
+	char *auth_key;
 	bool binding = conn->binding;
+	bool reauth;
 	int in_len, out_len;
 	int retval;
 
+	reauth = !binding &&
+		(work->session_setup_reauth ||
+		 sess->state == SMB2_SESSION_VALID);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+
 	in_blob = (char *)&req->hdr.ProtocolId +
 		le16_to_cpu(req->SecurityBufferOffset);
 	in_len = le16_to_cpu(req->SecurityBufferLength);
@@ -2532,17 +2601,18 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	 * that it is reauthentication. And the user/password
 	 * has been verified, so return it here.
 	 */
-	if (sess->state == SMB2_SESSION_VALID && !work->session_setup_reauth) {
+	if (sess->state == SMB2_SESSION_VALID) {
 		if (conn->binding)
 			goto binding_session;
-		return 0;
+		retval = 0;
+		goto out;
 	}
 
 	/*
 	 * Reauthentication verifies the new Kerberos credentials but keeps
 	 * the established SMB session keys.
 	 */
-	if (work->session_setup_reauth) {
+	if (reauth) {
 		retval = 0;
 		goto out;
 	}
@@ -2558,9 +2628,11 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
@@ -2639,7 +2711,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2674,6 +2746,13 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
 	ksmbd_debug(SMB, "Received smb2 session setup request\n");
 
+	/*
+	 * A previous command in a compound may have left this set.  It
+	 * belongs to one SESSION_SETUP request; derive it again for this
+	 * request from the session state below.
+	 */
+	work->session_setup_reauth = false;
+
 	if (!ksmbd_conn_need_setup(conn) && !ksmbd_conn_good(conn)) {
 		work->send_no_response = 1;
 		return rc;
@@ -2848,10 +2927,26 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			if (sess->kerberos_expiry &&
 			    ktime_get_real_seconds() >= sess->kerberos_expiry) {
 				work->session_setup_reauth = true;
+				WRITE_ONCE(sess->reauth, true);
 			} else {
 				rc = -EFAULT;
 				goto out_err;
 			}
+		} else if (sess->state == SMB2_SESSION_IN_PROGRESS) {
+			if (READ_ONCE(sess->reauth)) {
+				work->session_setup_reauth = true;
+			} else if (sess->user) {
+				/*
+				 * Another request already authenticated this
+				 * new session and is about to publish it
+				 * VALID.  Do not run a second authentication
+				 * or let out_err() unregister that session.
+				 */
+				rc = -EACCES;
+				ksmbd_user_session_put(sess);
+				sess = NULL;
+				goto out_err;
+			}
 		}
 
 		if (ksmbd_conn_need_reconnect(conn)) {
@@ -2888,6 +2983,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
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
 
@@ -3008,7 +3120,8 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	if (rc < 0) {
 		bool setup_in_progress = sess &&
 			READ_ONCE(sess->state) == SMB2_SESSION_IN_PROGRESS &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING);
+			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) &&
+			!work->session_setup_reauth;
 
 		/* Authentication errors must not leave the new session published. */
 		if (setup_in_progress)
@@ -3034,6 +3147,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
 		if (sess) {
 			bool try_delay = false;
 
+			WRITE_ONCE(sess->reauth, false);
 			/*
 			 * To avoid dictionary attacks (repeated session setups rapidly sent) to
 			 * connect to server, ksmbd make a delay of a 5 seconds on session setup
@@ -3094,6 +3208,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			destroy_previous_session(conn, sess->user, previous_session_id);
 		if (!ksmbd_conn_need_reconnect(conn)) {
 			ksmbd_conn_set_good(conn);
+			WRITE_ONCE(sess->reauth, false);
 			/*
 			 * The session's keys are generated by now. Pairs with
 			 * smp_load_acquire() where a binding request is
-- 
2.98.0

