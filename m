Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617225;
	b=bkCo6ZoeBEfsL8oh3wnr2SwAqSpVtJmUgf16JhsSUu1S0v/neP2uI+yisQOMhIo57k9z
	 1X7weZ1vknOriqoPJt4e5P8eWhnP2VzqKTnlwRG5ln0ff+TNC+nx5FjHwb7Qix0opaI8e
	 LHSrJqJ+3bBMVMd/Nm5JeiCHYcZTE+77Ili2nndoNbtjmzjU3p3EWM0wf7d0yzOtRaPIa
	 LrL9G/1NRt1ad7Pv4h3RM24YAAiqyQykSdM6zzlTCqyTJ8g1xpiZFSfRICNG+g+G4yf4+
	 l4iQfcCZKfr+BOURqsZOAZJp+k2phL9ltPRGjx9TOLNO5GijQpjCQkqbd3IK2BnLvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bRP8TethTbjuyT/gjkQkxP1MokcgZj8YzqcwNJKbipI=;
	b=mY/Te7uyFZjV7NKhbxbEOjDQIW3FzZCfMe+dAX0k/v3Xti+lbzS8eCqLZDijZiQtFRDj
	 6/HUwfwMH3VgzgY6ajwn3MEnn9a4a7TyjhI1ANFFwxBbYh6GUJAiWi2ZjadfvBM/qh5Fb
	 X1/+CEuz5TLXx611cJ7Tlw2Y3FayQJIpozlnWnFwnAZwJ9WuHrS/Edx/3sCAu+p0FR1fO
	 q7luLdNSRppViRx9R+TWmLRXPD00OhXjlhOeyv83cMi8D1bdjPTSGr01D/vi6i6QC4/ZI
	 ++K05v0NJ1SZ6Lr+1OgQCsnaDSCPp7aPArpECPn8Laa8hYFzmfFXUChOA4CbEyLStIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaxixfwU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2689606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2689606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaxixfwU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38aa1aaadeaso1535981eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617224; x=1799222024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRP8TethTbjuyT/gjkQkxP1MokcgZj8YzqcwNJKbipI=;
        b=VaxixfwUc3zlH0lgCb7f94qyjKhYE03EsiBmvFWdi9Cyu6zzgZTU+tnBFhsLCOZPh1
         aIcjSyQv87WeaTvwW4uobxdV2z46x/CzzfuyuePWOd+HKAr3LlqsmnOlo4oqQOwl/uFU
         QdDCQ9DbiA+I1UapMsz7t0x7cq0CeLl0OnxGoBjuxIeyqqLxoBIj0Q6Q5Fj6F4Kigkkq
         fMNsSQyI409wqSAh4YhwKx3K95nIwakuOxkwIAV7BB/uoZqq6T2riiiqEKEXXDvjFIsi
         JEv6LTPIsEqWdU5gdnD/1EGQo+FSkpv5RXGSGkymhXoScjhdvuX8VcEBHFctc7KdPmcu
         Uq8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617224; x=1799222024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRP8TethTbjuyT/gjkQkxP1MokcgZj8YzqcwNJKbipI=;
        b=aZ1MtubQQHBtan8iK2hcpXLky/1khT+lA+eQCrAtdBM7AcsZtCrGL7BMIy7tWjyvTc
         Yhudc91YWf9fWV2mGkIUQjr+lDQGb2+Fj97UMfkVtyA62cwvwqU6JhKN9Xr7AT6qrsDU
         Y3Nr9PeWwzMx/FxalRy+QzVEfKUbcjnQTPH+fFHFshHB+oBQzcYcGSpYpoIQ7Z2CLyuk
         KMYo281RG81WpBb2oajveaTbdTnUAg8r806FQIValv/XkhO3H2qeLbiDwwRjXonjrOel
         ckjHHmd547k2vQxsjD/ptPyiBsC/W9ADCu+CckPhx1cAr0i4sjbDx+O35Ad6z6+9AeQC
         1MTw==
X-Forwarded-Encrypted: i=1; AL+hErGOSyoFWjP59z4N87FnptqmoXxkGO9NuPGvLzGf+Rx5N5OrT4hZayqszzyLjelVoKmOKfteA1psIIhQAGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdoiK9r7yElUnd4c0tjfymWHlKruaUIQDQJNc9ez37z7/pHCeO
	sOmKXFT9r+2r3LcVi+c0Yw4JMDvixCtCbavHtM0GJtchaqvaUuBCkY5p
X-Gm-Gg: AZFdTZfZHXhxjrfVcRBW2zsiDKkr13vlB1hu+KxpTE3bkUsdmD8M052aBgR5CarYMYf
	rM/fQ2Mjv4cuI+TE/gyJYvWKyygUSvWTEdU1j+lJ1JYwmZ/6iXRc7fvc3+xhFbr/iR4aFO9oDjW
	O+jzElX8z4+AkkhxDiebmakuIUk1HklYkp58DSmoy5twJYq2Mh6WlWBfjE9i4QallpvjraYeY1T
	PSDfgNIrzRi00vIGMiqlcWamF4RgmXSjYKG2AWbJp0uILqVUyitucPJpykBZ2GmHtjDhKfO9B6Q
	ybPFLULJ7f8KBauF+qeEdIYUkyIriTPahSL/xhEYDdPIWDcoe6rMBlC6jU5cFKeIPBzXU1F0zxz
	odjtVJjxM/j3Bcsq5qFwIoCvzPa+5j6LYNLnK6rei8sZo9UgOWh8WIGbxchVI4VZ2lWiS+T4Wub
	xx4iIsmCndQQNXtk0Ok+MkgG66Bc6pH+m9KvoTTTYbjbRxomgd0ODau+wMGjUd0CvCFyZjlThyG
	6gpwplgrYNkFERwq37fK9edK2SrouIMPtbm8mgfvUmGvgsJQ6RAFxA5QfSoqofA/eKCuRk3WV9m
	p/Eo11rZz2JZVbtB6VCgoFG7tZ2Cu/Wc9++30YEtOcOHqI4Ix67Rov6BYMVMOFihVBhn6kogwaW
	uace3oExi3MbaBjV/48TOvoeLgm/+f+C24jc/uhn76JpX
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr37192991eec.4.1798617222901;
        Tue, 29 Dec 2026 23:53:42 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:42 -0800 (PST)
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
Subject: [PATCH v5 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Wed, 30 Dec 2026 15:53:26 +0800
Message-ID: <20261230075328.247600-3-nanx95726@gmail.com>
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
index 2babd40be..3eab11ef6 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1750,10 +1750,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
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
@@ -2766,6 +2769,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

