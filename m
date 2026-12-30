Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609402;
	b=jUO9ofVeZF/0ZHmJIYYtCQ6za3pzfhzh9SfRL3+LvlLPB0YyBZp0uCvQD+6rf/cltazh
	 2t4Qex+X931UnQzV7+i/pcgEZynf1AwpPOBo3lRskuB3UQakNBj8Z3SAdtUi8d9pgDllc
	 oOAP/NNh5Rg06ULKylqljRriCqaZ2RHejbYNV+PXGNcOQTDPqeEk422wzvfeJX2BXmwPU
	 LiWyHZI94HgoXIRs6C3/R5fSXGAgUuLbg5RjwBYnh6e2pBbmojRcP+vNHPZF1SvoAadk5
	 MUtXMUaad/aCep41ECSGaat7vsiVVPHrYLyxA3+DKhGgWl/60BcQfEP8GXMzCJeOb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HG5cxcaLugygqI7sBTgfSitZD+nTcLW+NmrntE+T4Qk=;
	b=aRqdKh8sTClMQxDMSY2ZYtlr76cgOFK6hpJ3JNLFSc9l3Zkhj/ooTvnbBwoIFtzWirzZ
	 pXgfaeWKrC9F7pMzgfz4LAGv2JAoW9v2t3+t6XEWCCU+yyWj5Wrh9QE1dzSj2BwjGjzTq
	 PInitODtf8U16cMptRzzr7NM8oes9oPzLDPumxxq3Oz5ln+EZJPGTL+hJkyCZz+witenk
	 0ZFAKgltfbNpYCUlcb7gqE46Y5SC3+AfcqrGGMOIV4h1BExMn1dW4gizRDt0EaQHaCAlt
	 Igybm/G7ftxSS//Uf/UilC5LleaT5rvamK/xe0XKriGwPPE/NxMADAR56chHmFpsFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFtCXQEu;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00025606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00025606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFtCXQEu
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so19207915ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609401; x=1799214201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HG5cxcaLugygqI7sBTgfSitZD+nTcLW+NmrntE+T4Qk=;
        b=wFtCXQEus9oGp2k0J1vxBSdHz2gQMh0zvxCSh/WnqwBomhgI3YrOhQhXcLmg5V5iG8
         nHKIj26tdvkAOq8YP64b9CzQNQ0PpmXaRJIIuu2Q6nJBQW4pq255Ll0F4vImZCVieV53
         QKJzhjCk4VUJkDu77krLxXlBxHP/RmQtBM5CpwWDAjZdMt7gzK77PsnB/bA0lREiZdnS
         5UBbxLXfioUPTtLUjtGiUwYEZvjur1OuvLXC+9FlqyLbUVktJ1KbARjCSUVXqm0W08UV
         Nh9pAI7HGoEJOT4chlAOEjgplsXTXcFMu7NnseGQgWq7rLP89BRk8988OqvU5nazRhbM
         uBfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609401; x=1799214201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HG5cxcaLugygqI7sBTgfSitZD+nTcLW+NmrntE+T4Qk=;
        b=VcC2e2a3VgQITgR+Ty0zwWUTJQZfAb/i8WXxJW3R9rz1LwWp3CKE0TqcTDzqpz/5dp
         8BvMIYiQbH2WBi42oLaF32D8TihA5j0U5cdlPoJ1ZuQQAqVRWfu4WH8J6X7zDnPN6PZb
         G5Y+4PVfFuRZ9Tzw+K8Gj8wC37R5kAFEtEJr9PezrcVfx40os7SB1t3OApcx68fmyx7v
         If5VH3hx09BPu4JSh+GAiXToCGstKdGVnUmUANLtI9UuMP5358tppXtYomSTRe35bMgb
         NZHJM/JtM4Sqz0tgvt/iJdUQVqtdlYTtucYjNntjJbM4P2gaFQpCYqcbVq4jKbKED4tg
         bYZw==
X-Forwarded-Encrypted: i=1; AL+hErHaGXhc2pDe0hkX6/pLo/TovTSOtrDUmQEnIFMRIsD8V5kGh3guUzVdbPA7VIpatOelmk3y9gXlTf+P5V4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1YW12eI7Q6cRXPrvhKNCfMBhwkWjiHOrZoidtOrJE8Aqtsg1I
	ppYV+ZVdGgU3tWyN5c7tJuPaGpDyDgZL3Sc1gYDV/uJZjFIRKMZlj/23
X-Gm-Gg: AZFdTZfaoTQDTVNKtnWXZ97L7fQksyht5rfXd6jb/yqFW80ZoUZ2vrd22Tju3ryXS1/
	d2R7XRnKqlSaI1lc8oNsSv+K2wmUR0yCnFEsB/YeIvAldIhsn3kangOcczZX/cmb5/sksKRQHVh
	CG2IBUxp2/Y631UeeK99b3PTkp94WvVQjcQEyYWM6vh7F7JV9HYAiZeQxoazFB32OyloIJBXnlp
	rc2HCL5rrAjyZl+JQInoWj3cO6++EQJkDL7yMVisQ/DiIylL0aImUYP1gYXsernk0IIfGQclWuc
	xC1q6FlElDt/K0Bacjwgjfi1EQXRJ7Xsno69DrHblqbUmaIOE9pFW3ogpESYkT4wzzWtPY4EgFv
	PL41jM98C2Xs0etbvKvqRq30WUo+zPui/vupMLZlgc0EGaVbKwLsL1trye30vz2n8rGlDqFlBv6
	HqmGszTxyWTh1a05yDAvELQn4nEXt0aavBFuK8taKOxbfVUbLXXpzJ5qGwqUX1jxwvxQtEpop80
	CfZ3oTZ/GuVbgoUsmJoQXpKmgBP9Wc9as9p9M19709wmlye+UKDxL0UwyIm5Um1Tjy4dwWE5J/h
	OZZSJmjr4/WDCG4UCh/tPT802p1AvTPRRDefZKPDp6rUk3T+VxgX9WrvizmQHw==
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr196297175ad.34.1798609401233;
        Tue, 29 Dec 2026 21:43:21 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:20 -0800 (PST)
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
Subject: [PATCH v4 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Wed, 30 Dec 2026 13:42:58 +0800
Message-ID: <20261230054300.204891-3-nanx95726@gmail.com>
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

"smb3 encryption = mandatory" promises that clients which cannot
encrypt are denied access.  SMB2.0/2.1 have no transform header, and an
SMB 3.1.1 client can omit SMB2_ENCRYPTION_CAPABILITIES, leaving
conn->cipher_type zero.  In both cases smb3_encryption_negotiated() is
false and the session setup path let the client authenticate and use
non-encrypted shares in cleartext.

For SMB 3.0/3.0.2 the server can set the request capability bit when
mandatory encryption is configured even if the client did not advertise
SMB2_GLOBAL_CAP_ENCRYPTION.  Require the client capability as well so
those clients are rejected instead of being allowed to establish a
session that can only fail later.

Reject such sessions at setup when the global encryption requirement is
set.  This is an additional check; it covers the clients above instead
of relying only on the per-request enc_required check, which is armed
when a cipher was negotiated.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e399baf27..c38b6d65a 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1739,10 +1739,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
 	/*
 	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * Both sides must have it: init_smb3_0*_server() sets the server
+	 * request bit when mandatory encryption is configured, even if the
+	 * client did not advertise support.  SMB 3.1.1 uses cipher_type.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return ((conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) &&
+		(conn->cli_cap & SMB2_GLOBAL_CAP_ENCRYPTION)) ||
+	       conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2726,6 +2729,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A client that did not negotiate a usable cipher cannot satisfy
+	 * mandatory encryption.  This covers SMB2.0/2.1 (no transform
+	 * header) and SMB 3.1.1 clients that omitted the encryption
+	 * capabilities context, leaving cipher_type zero.
+	 */
+	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.98.0

