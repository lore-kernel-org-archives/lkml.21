Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028825;
	b=VguGMr+EOgkdcrfh345HTWUnZKMYsiEy1JNIZPlk/hvun6gfPblSYk3hnQdpRU9VB/s9
	 uyyXfAhSCE7zjC8UyefIX9eUVZPrxHzfqDxycp8fJWOjTFSNG8s5K1Ms2AhybhyjpYIu7
	 oG4v/fwye3Vn7QlrYOMB0+0zTcIAJtymtVi5sjc4DEp1RkYIXUKT3xinDX7J2wvPP3khy
	 K37qwplM6PxnbSY4eV7J1fUKzZlzv0D4RzCR4ywNepZlyegArNl2Bn4RMM8CjpqH2+KYL
	 5IdN73FqILJE1iNnNBEBhFrPjOxSr2LMAy83QOTS12PYMmc7xL10+STGaBWKKWsATvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HBnpXryyduwsxqzPeKYNNKemGD+Ou2BcWmOanrlwspU=;
	b=wV7B29z1TPTYXRnJV/UCCUsctkzffOkoZbTXc5JEByPVfyF+KYo5h4ezrhfh/bSkUswl
	 Zghy0mfcfu3q6rNi4BxPp7nTjhCV5hSISbOWMCiNgSBZTn4Zeom9luhzrQezCevgDORbB
	 ObtHpOGKzQXAr4W/PhuIfpVzg/SuA9Nn03QC83EeKp7wdnuifuymKSfoDuNOlyYm+0/lc
	 YSRDb8L+PfO8fjtNb3v2AJJlvsNGRKJ6cyuc2B/Jwc0XZscI8swcAn1HwzcbEKJ8cIq+n
	 PU+Nmd4O2XnkL+cl2V0ycBfE/zbFYMlVXrVFE8NKhrv/op5FyK6/H1885SXsOJ8vczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwVaY+6R;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8DC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwVaY+6R
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f269e335eso171550485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028823; x=1797633623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBnpXryyduwsxqzPeKYNNKemGD+Ou2BcWmOanrlwspU=;
        b=MwVaY+6RnIIzlP1s0E2tyC4s960VNp1ZKvOoJ2tRQ8y9VyLjZUfQ8tLSs4/MFMIPS/
         z3s1IBBdfa+pD4bAWyeKnTDFkwLXZ++t6ceD2lutoB3k5Wcl3mr1JXuXzPlq1jV354KB
         B8Uk0nvtwvAfGJ7wXd1RvcgaJafOcXV3gvV7zmgECXTEpAOehleSJgvZqjkxTHQ4fHTg
         iOyp8/DVye1vcU8e9rSfK5oUf92GxYeKF7VBLyJj7FEspUFctvQzQmbRcL2GNYfzPa1E
         JZ6QV3UfhGxDoLI3OzW2D4qepndDxpq1BO56E0+RnU6zBCz5EIjf33TXXE+PauKlL+ph
         tNOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028823; x=1797633623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBnpXryyduwsxqzPeKYNNKemGD+Ou2BcWmOanrlwspU=;
        b=I0d7Tm1/25g5EY1Xp5/udmhH1IwaOIEeg+jIkXkaBIg5lxdLHzsrCd/HI5LT50r/bo
         kCxou/LTnB97p1cwFz/wvHrGDwDgLzmFOuHXwxtrEMFe2rr7ylL0xV2Zzdp6BggLVWti
         6iRCToLEpf3FLdbY0sKZCq6A+jUZCXReEyuixMUQhcyBXGdvl04uWUtPJxoTKmdaNLRW
         O2BlXGccIHeDqqcG5XXdSJLfqCgOHtbcInQ6n8MdbRMtiF9n0cHEPhixRjj7vyViM+FN
         ZTW2Pz8EyOLYIAtC1x/RhIuT2VOk5Q97PTrMxxknmdlxz1/9YiS2Ysp37woKBUCqcXUZ
         Y9xQ==
X-Forwarded-Encrypted: i=1; AL+hErFEIO4TBYy6ImYfbcr+VCGtcnuFRscOXhHrG8WiFarnnd+hzqtx8ZN3DoVfr6xsXNJFRq2bekhH/9dmkWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z89SsY+7z3IWiEWBBrsdXo7LtJcjjlhsM29+FAg/myrKe/ZHADk
	hJxYfm3iImUZYawmtAHrnC++jMQuaNuVBdzmqKfnadbMIo/Ityi+kVDX
X-Gm-Gg: AZFdTZfkzj94O1F+RqVha5t/v/p1jUgNycud4vg6/+jiE/BOyQUr2eGJ+ZrFNNe3odU
	8IeLlaXoKuHqQyNOz0mXzUXA4uO+AAChmiTnj7K5wWxRDhOgtuW/62beY4HFw1Q6ce6gLKcgbKZ
	nMWNSaVC0aaVkqW4cKxl8d+NyJNmlAWDVg4f8Q7bvgQJuS2fzbjzwp2AV0eqbO0iNUlO109Md5+
	ux0C6zCSB9w3GY3VU8U+WSmK/33+4QPDgCM7iEFY5Y98ac/cfxibzwKWIg1xfV2XsxNB9VlGPMv
	g3OO90ZKhKgMJdpOTJyZbTKsUS0a1tcxB/GuTdsCH3i+3DD81E/rPKSXnP0nWOb6OFsgbp2c0S4
	ujlI0UpoZdV5Y05EEEUq/b7zPD2rJs20dZ9LiaJc/ReT44KfD7kbHKC6a/OF32INqg3+0zAGd4p
	CO+cXqk/tr2qJQa86rGXyebdob4t22SfBir+IerIbD1Eqe09BbiMRpvJFLYjzZVB3UjyIKRni4s
	Dnv5VBETMbUlmykTwPtaDnEIvc04xrz42TWYkTcqlP0FnhDgav+863j2smPDqTl/NLtwRnNUjCC
	f62pxO93kTvvd5hWESm5r3Y15csdiTS09rX4a8kf5IalUQpIjaRtB4xKAXLUgh7uAuXhw5x8jiA
	ov0NC9oETs2rvu4u/55qAOZBQGAKl1NNUWdw=
X-Received: by 2002:a05:620a:4624:b0:93f:4cfb:2a8a with SMTP id af79cd13be357-94ae6df5e9emr692523985a.26.1797028823293;
        Fri, 11 Dec 2026 14:40:23 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4a4ac45sm338072385a.3.2026.12.11.14.40.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 14:40:22 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Steve French <stfrench@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] smb: client: keep the current mount options on remount
Date: Fri, 11 Dec 2026 14:40:17 -0800
Message-Id: <20261211224017.66833-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

smb3_init_fs_context() fills every new context with the default
options, and smb3_reconfigure() installs it as a whole, apart from the
strings, rsize and wsize.  So a remount that does not repeat uid=,
file_mode=, noperm, actimeo= and the other options resets them, and a
file that file_mode=0600 kept private can be read by every user:

  # mount -t cifs -o guest,uid=1000,file_mode=0600 //10.0.2.2/share /mnt
  # tr , '\n' < /proc/mounts | grep -e ^uid -e ^file_mode
  uid=1000
  file_mode=0600
  # mount -o remount,ro //10.0.2.2/share /mnt
  # tr , '\n' < /proc/mounts | grep -e ^uid -e ^file_mode
  uid=0
  file_mode=0755

A mount with sec=, multiuser or noposixpaths cannot be remounted this
way at all: "can not change sec during remount".

mount(8) hides this when it is given the mount point only, because it
then passes the current options again.  Before the conversion to the
mount API a remount changed no option.

For a remount, start from the options in use.  Leave the strings, rsize
and wsize empty, so that smb3_reconfigure() takes them over as before,
and let actimeo= replace the acregmax and acdirmax in use.

Fixes: 24e0a1eff9e2 ("cifs: switch to new mount api")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On v7.4-rc5. Tested in QEMU (arm64) against Samba 4.19 with vers=3.1.1 and vers=1.0: remounts through mount(2), mount(8) with and without mount.cifs, and fspick()/fsconfig(); the password paths of smb3_reconfigure() (the same password, another password, password2, and a new password after the session lost its login); 200 remounts from two tasks under KASAN and lockdep.

Two side effects, because the parser now starts from the options in use: "remount,soft" on a hard mount prints "conflicting hard vs soft mount options", and persistenthandles, nopersistenthandles and resilienthandles are checked for conflicts against the mount (the second one is read in the code, not tested).

Found and written with the help of an AI coding assistant.

 fs/smb/client/fs_context.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/fs_context.c b/fs/smb/client/fs_context.c
index abc29500a664..be88a77bd7dc 100644
--- a/fs/smb/client/fs_context.c
+++ b/fs/smb/client/fs_context.c
@@ -428,8 +428,8 @@ do {									\
 	}								\
 } while (0)
 
-int
-smb3_fs_context_dup(struct smb3_fs_context *new_ctx, struct smb3_fs_context *ctx)
+static void smb3_fs_context_copy_no_strings(struct smb3_fs_context *new_ctx,
+					    struct smb3_fs_context *ctx)
 {
 	memcpy(new_ctx, ctx, sizeof(*ctx));
 	new_ctx->prepath = NULL;
@@ -445,6 +445,12 @@ smb3_fs_context_dup(struct smb3_fs_context *new_ctx, struct smb3_fs_context *ctx
 	new_ctx->leaf_fullpath = NULL;
 	new_ctx->dns_dom = NULL;
 	new_ctx->symlinkroot = NULL;
+}
+
+int
+smb3_fs_context_dup(struct smb3_fs_context *new_ctx, struct smb3_fs_context *ctx)
+{
+	smb3_fs_context_copy_no_strings(new_ctx, ctx);
 	/*
 	 * Make sure to stay in sync with smb3_cleanup_fs_context_contents()
 	 */
@@ -1488,8 +1494,9 @@ static int smb3_fs_context_parse_param(struct fs_context *fc,
 			cifs_errorf(fc, "timeout too large\n");
 			goto cifs_parse_mount_err;
 		}
-		if ((ctx->acdirmax != CIFS_DEF_ACTIMEO) ||
-		    (ctx->acregmax != CIFS_DEF_ACTIMEO)) {
+		if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE &&
+		    ((ctx->acdirmax != CIFS_DEF_ACTIMEO) ||
+		     (ctx->acregmax != CIFS_DEF_ACTIMEO))) {
 			cifs_errorf(fc, "actimeo ignored since acregmax or acdirmax specified\n");
 			break;
 		}
@@ -1965,6 +1972,15 @@ int smb3_init_fs_context(struct fs_context *fc)
 	if (unlikely(!ctx))
 		return -ENOMEM;
 
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+		smb3_fs_context_copy_no_strings(ctx, CIFS_SB(fc->root->d_sb)->ctx);
+		ctx->rsize = 0;
+		ctx->wsize = 0;
+		fc->fs_private = ctx;
+		fc->ops = &smb3_fs_context_ops;
+		return 0;
+	}
+
 	strscpy(ctx->workstation_name, nodename, sizeof(ctx->workstation_name));
 
 	/*

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

