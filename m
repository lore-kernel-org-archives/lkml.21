Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015653;
	b=XGJ/AvsfiGckMURkNjJNrWp3V9/kmqh2dEaofywC7WdcXf07qJQIZS/eSkpLo44E3XFg
	 tMNSlLEzqeHpqO7yEY2OnXvc5Hy1vQQ28nRTGgxFDpWuOthtEuWeMI7bJAyegefOza5xR
	 PPw69+gR1EqPx2HSEAfxmwPJYTb5QFAEo6RWWlPHw3lQoDzpjXSCQ2B2tV6jP1/OnFg4X
	 41epKC+B4weYlXglsghJN2Dat2wAdGvNaQEocVMb+j9oFXS2LeWOurCqXM+rZbuswk5l4
	 Us62aOfy2zhym/nzVppbMjFaTu72P2O63/dJwVlk3WzsRf/Swg1TXdJu4w7mbfdz+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015653;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=F46QN+Za9oYpzhaG2ZTJKM11HXL5nJ2de1P6GUJ5mYQ=;
	b=dM+vfx5eXojI3zjyjjPnb7lJG0K8unGCJH/McYGZ3Wbbfbhy3kj9i13Ajo9/owUGGWBH
	 zzOaW1281ZYwafgtLDIoBYANhNsn62vRap0samyXDbVAxWIxhChF01MO2hDIweGm31wPq
	 m7wWu1HJIko0U1bS1W0JYTunTYv5Az6F44NLLhXIJ8Kfu3d16H17zo/A3OUScNCLkMuiv
	 DIpaOOxriRhPxxC8QYAJktElNlUrpItNJhvdjfVGqVhzdK5qoU/awJdLvq3BZqyb3+5lu
	 kP/2J93MvpDNVuTGLlChJPY5iz+FLJwUBIkQLGyIos1D40VE3uUOKYDDzEsUU3phbHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=JI1Ev41J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=omtPL+zs;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDB0606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDB0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=JI1Ev41J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=omtPL+zs
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4D23914001F7
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:14:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 00:14:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796015652; x=
	1796102052; bh=F46QN+Za9oYpzhaG2ZTJKM11HXL5nJ2de1P6GUJ5mYQ=; b=J
	I1Ev41JekVbCrc0A9FLNe9dquZq2Sfpihbu8XoXS/QkWl0ipF6ekFkqaCMiNeqRF
	6cRyT7/qGMRbhlU1EctxfdUDrVlW10DTj98hZAG+Rtlb/gvPSWKMeAPb/86HyqDZ
	UQOFxzOF8tnsNditJxSTtPOhhPeVMGzgT3boyENENs1QSERYA/X9/9XH5c7nSKKB
	40y/HXmLTIZqtYRkMylVIfMrxyIOGRi6+bHy7QDn7mIuSaGFIAM0ulemBShJGIXQ
	qg8tLhZ+PaVWcSdqzMqLmwKJVqHTUo8r3x6tyUjU4NN3Le0uUa0UeRHmtkyn5ETJ
	9jyssLQdCcY1HU8LhyA1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796015652; x=1796102052; bh=F
	46QN+Za9oYpzhaG2ZTJKM11HXL5nJ2de1P6GUJ5mYQ=; b=omtPL+zsrl73+mVov
	3Snk6KFLn0B605tC2X0ugs8k2iJSoGC1NP0LDJukcHCA7QPTG/B0XyqBdW5u+mIC
	hAz9++uAhV/NYTEekUAMhxNFWlIFQSHpHwYVIxHjOG8il6CjHHtWapQHZd/p7xhK
	h+8uSBH4qgXtNH9WKxWoToASWtqnu75xGjn/dDaLN1kQwUV+lbc7rvOl8c7j5nnR
	hsGKNvQ8GO2/H7mL3BNvoC6ZB1zPAvM+EngkHEF1v/UrY0eSix+5GcHiJMJyZgUA
	4tJ12EVaRmq4kzKZSIjZfwIw9e92TVXwY3BRoSqYpUCcIhv6NsCoh0LR+Yj0fumZ
	jdWtg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796015652; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XYjvrEK0vweajDsD06ObQ1ar4BbW3z2R5I/995MAzzWNjxB
	/o1usYnYzHgx8BRQ9k8+GsgVcRK0fj0Ar4zNS+j9juCG+u1ulcvacC9WwEtLzgMC
	0GiuzLmRpTS9jJta/xOkf6sviNRhRvrOu+sKIF88vqQgqoo3RQShC6YCutnHsIJI
	QlP5tEj4zaC9SIgJuAvM7LSEJlwh17VyWvztNuvbS3Vfn4yI7HgApExCyaPwmT3J
	ypZ/Bvda6mcZj/TorQ44gRYgbDHCEIL4WB5IhS3k9Nnct36LbaVopTmg11Cche+9
	8lAjYXaEN0Cm4zG+4O7ot2PZ4+gYoK9U1eUeNbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QEOxKcvqpDYydrAQTtJi14WHYBjJxDy0pYiFWahAAoc=:0cW5ggPgfe451kB+NluS3O052f/XAzTehLgjmYUlV7A=;
X-ME-Sender: <xms:JAYNa33uIjWNQXzPf8vgtWCpoyvGcm_TU4jV8utLy9KyEQOsL4U9mg>
    <xme:JAYNa2xHD9KLmRlCJBnTKbOOUx3trPSs3birfNrhbxp4OU4w7qOs7GXt4_-KF_ear
    a5b7CSCULeJa70ojWPskAip7mYJnM715p5sbVnHrniPcXll-HUYhBoG>
X-ME-Received: <xmr:JAYNa2FF8fG2s2j4M0rpcQDlNZ6v2QisZUZ00kOlbN0mVbEOlRgDwYkz8YjnDdAh>
X-ME-Proxy-Cause: dmFkZTGmUZMRsU3IOXewc2iEmucFWMNFfO12iXUZKlaxEjZms9eZhBhQuuQmxPkYlNu8XE
    gGuPZP27kySgEBJ3qMk+p5UL6GTD7oG/gUcRH2b9s5SUdGTvoadUunsSW8pNcfG0lkA3hw
    nrsniID03iCzEKLAU+L/C+tR2c1Rp/t9ZgzTAKzLMbhUKBnGwkxi2J/CHiklSwP5yp/D9q
    AK54azmG98ur2xKy3jkOrIGGrZVjGQB5YdOVbWdH1rH8yBrPNqrFRcfnUNiIaRKJLg4CL5
    qwt5lqIr7OVFR6T6MojBv+2k/zWUOSyQBWs7mclwA+yQyHc0bYGvqGTwrvQLw6d7o1ccr3
    IwZHaZQJQgfXNsk6QV+0kcKCUfE8vFeO8jZtYBW+ec5O6iIE8xC3btcqGLx/MJC8tRvt5K
    jwKNjhcN6S5M6kAxKSVNzRjGjQV6wAuGRTERC6dui1wPAHAB7U+FIqGx836a06aNi2uboq
    vOzhHy3wQhAfl2KVDv/PTOPYbPYdTxCPgbK+Kt2Zb07P2kXmzYDyjZN0cOItC02UUkLRQ7
    obCc4ftAnxjF1sEMfffO07goyWy9XdsN6SoDZIpbPziO8uszzA7ifGrQZy9wzwjXLKObip
    Z1pxNDkALgLHp7XK8Fou50eAV46tqaAilhDzTiPaUZ3AgT8g4rcAvNvmtJnQ
X-ME-Proxy: <xmx:JAYNaxYQyS3L8MA_ka5RK5oyK0u_YJJdPKxBGGEQUs3ZXbidGn17BQ>
    <xmx:JAYNawD5MX8p604s5rM9Db84dEj8dya1Ok0kIntiyQ5mGLp-7cD8Mw>
    <xmx:JAYNaxkAZihwFWhMddlHDEB3IQbUcU9yyDcOhPsIR78hkKZze30mtg>
    <xmx:JAYNa5w-HTDqODg9uKASzCjAz9TlT7mCa_-aKSPZVaL4hMi9V3S6kQ>
    <xmx:JAYNawrhdVtumZTvmdEMHXBfUh4cQXDBWSh6Sedw2eyPC6H1YQnwCF59>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 00:14:11 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH 2/4] ksmbd: fail an overwrite or supersede of a directory
Date: Sun, 29 Nov 2026 23:13:47 -0600
Message-ID: <f2fc9cd37880a8eaf45a9a19f6a8743dfb4cf0e4.1796015315.git.icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796015315.git.icb@fastmail.org>
References: <cover.1796015315.git.icb@fastmail.org>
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

ksmbd reports success for an open of an existing directory with
FILE_SUPERSEDE, FILE_OVERWRITE or FILE_OVERWRITE_IF, although nothing
is overwritten. ksmbd also accepts an open that combines
FILE_DIRECTORY_FILE with one of these dispositions, which is invalid.
For a name that does not exist, FILE_SUPERSEDE and FILE_OVERWRITE_IF
then create a directory.

Fail the overwrite or supersede of an existing directory with
STATUS_OBJECT_NAME_COLLISION, or with STATUS_ACCESS_DENIED for the root
of the share. Fail the invalid combination with
STATUS_INVALID_PARAMETER, together with the other checks of the request
parameters. These are the statuses that MS-FSA gives.

A named data stream of a directory can still be overwritten. Explicit
$INDEX_ALLOCATION names also keep their previous behavior. A share that
is not writable still refuses the overwrite with STATUS_ACCESS_DENIED.

Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/smb2pdu.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3818d003e47a..e500653084ee 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4570,7 +4570,7 @@ int smb2_open(struct ksmbd_work *work)
 	char *stream_name = NULL;
 	bool file_present = false, created = false, already_permitted = false;
 	bool app_instance_id_checked = false, app_instance_closed;
-	bool stream_created = false;
+	bool stream_created = false, overwrite = false;
 	int share_ret, need_truncate = 0;
 	u64 time, alloc_size = 0;
 	umode_t posix_mode = 0;
@@ -4806,6 +4806,15 @@ int smb2_open(struct ksmbd_work *work)
 		rc = -EINVAL;
 		goto err_out2;
 	}
+	overwrite = req->CreateDisposition == FILE_SUPERSEDE_LE ||
+		    req->CreateDisposition == FILE_OVERWRITE_LE ||
+		    req->CreateDisposition == FILE_OVERWRITE_IF_LE;
+
+	/* A directory open only creates or opens */
+	if (req->CreateOptions & FILE_DIRECTORY_FILE_LE && overwrite) {
+		rc = -EINVAL;
+		goto err_out2;
+	}
 
 	if (!(req->DesiredAccess & DESIRED_ACCESS_MASK)) {
 		pr_err("Invalid desired access : 0x%x\n",
@@ -5013,6 +5022,19 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 	}
 
+	/* An existing directory is not overwritten */
+	if (!stream_name && file_present && overwrite &&
+	    S_ISDIR(d_inode(path.dentry)->i_mode) &&
+	    test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
+		if (path_equal(&path, &tcon->share_conf->vfs_path)) {
+			rsp->hdr.Status = STATUS_ACCESS_DENIED;
+			rc = -EACCES;
+		} else {
+			rc = -EEXIST;
+		}
+		goto err_out;
+	}
+
 	daccess = smb_map_generic_desired_access(req->DesiredAccess);
 
 	/*
-- 
2.47.3

