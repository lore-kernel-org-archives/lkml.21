Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622113;
	b=liMNbfQk9RJ5sJ79hk/l8uBKpdS2fV0M5XWVsn1TKhxk6ydBTMCHvoHaJFV7CKvWSGvG
	 0xt5tN3WpZib2WQkhCZvSKOMOMF1u+8OR2V9JIeQedZ0/nvnwwsM5edOPwMQ5MDBbH3t4
	 imEEnaCatC83z/VtC3QZEgPEWZV7L4O6vlvGKUE6QgKBznACzhzQ3dIEO1X+rq5nr+jJ+
	 UUKbG2b1Dv/iIEYd6J7ODFaT6jl7lcLcDy/XPXih2VB0UujpWJVmkrD41V0GELlaXcJGt
	 ppbmYHwYx7kZDUiIQs/9S4NlOQglI+1GpVt9WlWWi/psBC0AlYyPh0h7y9+W5mPz/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rl2+od7Frju3QcgYhhtm5UaBIuqoER0W6vaTy84T5yI=;
	b=edMV5TJAo3JjBibELclJY7hZS1XhWLV1ZNtHxaF0nTOSuIlbjSA3GKAD1jp7SwQuoZUs
	 8gi3tbspxUyWHssARHTEYKUeN6q5tnWsItyH10u54Fr5Ulr72SalPRk6u4W+Hia9XSjV9
	 H94VGN04eU0qZE2+m3TmhtsNS/0fqR6Fo5RAIdirUGD9kEZSv42SUcT7QL9LLsf7mjlxH
	 du7PP1SRhVKUCu8NdCcD4SOmpsvA7JcbY9ug5Oqq8zzVIxZlvWfkUr5832Q8zf+7ACiqj
	 1pISD28cPEHuFl6+P//mmEHPOfMr9lopD8jsE2MVrEhKzdfMt5tzXG5jy4yvLPWy9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAoZSMl1;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407D0606A69F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407D0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAoZSMl1
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so1764281eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622112; x=1799226912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rl2+od7Frju3QcgYhhtm5UaBIuqoER0W6vaTy84T5yI=;
        b=LAoZSMl1xlLO3V3CBT2OY6DiTt7UBkXECwvm/hXWXs3QtZ9paBUka+8540Evs0NXho
         73xeyN0FOvmKy5Y5WiHfe3qRBbisRdIzrS3g+rBjxDDnHpGYhh6h3CNH437ceaEokej1
         NMASRlRWyWgfIdHZbBB4DxBwsef8s2Kl7uzWzLd0g9xpOV7M0VX6WFP/2RpGPdKTqnXB
         AcQ5Dn6SbZ2NmbXyCPujgLEnhjUOW8dVbn/SntmYkPN6v7YkSM+HAFiCH/OKWtV//XMu
         VXGy63YNmBXM6DYovBdsC+l9E21BS5vyDXpU3AqD2XtDUrkLx0PZe3ItM6hSKzBFYqXH
         pqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622112; x=1799226912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rl2+od7Frju3QcgYhhtm5UaBIuqoER0W6vaTy84T5yI=;
        b=DVbHgm3ztsfLIZocQCK35uadCNaeV5bCwWfnQYbpHCewbbxCk6zQNezLi/NssdoTLL
         fWtf90D/tjsa2yTMw8DwPQszmN3QS7V0KQ9XO42qVBuFo4n6/Otk0D3s7LKsZuIUoNsF
         QHA9wzE3+u4MlRXD8rK0poDb47fXcPAVMxPeKtUGqYsz1O5yfRWL11u/7cxcO9DSVw/c
         TnmSCRXytfThURl01VDNw/F2w1Bb64HAEIWeY/QvzzJ6a+J+d0y6aland252AmdhcdcN
         RHSQr5uuWSS/AUBFgRMBRJT+7zs3rC/+IHyZfWHfxw/6AWJjtfzwnjqX4lc05cxiLRTp
         /G7g==
X-Forwarded-Encrypted: i=1; AL+hErFTOa4RX3Zj07HQpvjzz3Mn9kNBdyCwqK4mSiXDIKUIEYk6RjH4S79OKJ4bdDvzmwayi8jFqMdyinO9AqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLlOuJrfvHiKST2M+1REZNktlH1o7nbeK73PYkKHcVTb/+kLxk
	NRXrCatGQ7oUi46krmkLJ/xkfLSTg8rgUO5tMd+uaEVOOoZMNvvH2SYNY9tRUjSu6zEr/4xn
X-Gm-Gg: AZFdTZfv4e645oVbh53oIVrtb/ZpSkrBacRuaAgruR0c77Wjy6n3E8Syau0CYC5NmfW
	oTbAxH4kupyvbLm1KCTugtD6zEMIRIVz05epuHhrszbSpDUa18dBLgiJuF0GcIlMGmHfwzNAZlf
	Cpnj9o0k8Q6DEoUIOFjDRZxng/ldr5AA3WveB17PNeRKmT3B8pRZ9VBSRXwyK4qQDwfBSVJ/5oQ
	xvj2eCHrSqhLSr1b9JQ+MikSVA7zNlFqINv6tJPUk9amGxOvyUVztJJM/2kwDeVS/M+EBN8e+eZ
	0YLFo9xEkRW3c+32SUdIRH6S5x0+qQq5Si/UUM2CIArs7mJvScrYJFkt/hLQ4oN3WZBNkfL36KT
	51kG4R9xYQtEXwHXC+FeGgwKgYXGb8nWW5wHhy6uwFzyCGPPn/lyvJYFvVkKMgkADnGDoJs+v+D
	vsTx4u8w8U6ZTGsg1ZXe5lXFPsZv2jSysqhkAB2GE0Eh3gkW/q8Et07nP+E1/7Ctv4ocwVPSnmW
	qH1NaSPmbM1wNJst+e9OiFczuYI/8kS9ntr2t6bPIayLI7xA3TM9h9cJoxZq/FUn4HkoVBDZfSx
	yabzP30xuw4/KFmsFNr5oGj0INqNunSwOkZhAr7g4zJugXlVXfrnAI5vttu/r19unbzuVAimZnz
	IhyZpgzl9Bc4jVXbeyYWvD9uP04c81DB5Ps1INB40l9/6rX4=
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr43900282eec.3.1798622112349;
        Wed, 30 Dec 2026 01:15:12 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:15:12 -0800 (PST)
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
Subject: [PATCH v6 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Wed, 30 Dec 2026 17:14:36 +0800
Message-ID: <20261230091438.302297-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230091438.302297-1-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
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
index 4fb529600..88576bc60 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1793,10 +1793,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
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
@@ -2846,6 +2849,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

