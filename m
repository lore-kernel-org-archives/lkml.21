Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286729;
	b=FTq1WhdMLtS2deGeVbiFmno37xUJ+1rZp1BLshGkxeo6MmdAXR9DVdjyreAulB6njQ40
	 rGsbJcpUBOp/9eVAwONZsPa3jskR4DXhf6bhvMtemX4HAqK0D6CfqYclTeEI0YgbyVrfl
	 YjSLcTwn1wmxzcaARxn+FUweb+8asIdj+bGkTzWaESdie1fWLDrNJQSbreBVSwWg5w/4S
	 FSAVNLVj2HIRUmtI0VORrgQlnWB5/SGk+CKc7hkxSNkKFc+Vp5a5sK9L3dv+qWXqroQ6n
	 LjpcYbitrOWnuH00LyWQv/RXCdX/dLL37IjBPAcyNoJ2Dp+gT07LrE+o6DvO06V20VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wesUw1xCJqp+geIDtKgmNPEqSJohXZgcISTya1kwFjo=;
	b=LQWFkWbpy9m04fWxdMLxeRBDXTHeCem1hqZHa/ULJ69pJHPufseepFpi6wpPVSIZiyxz
	 VRaKctIG+HWSiQDRGmwXI5Nw5Oz96zdNljeeLV6BW7dEdcX7sYB6z8ihB7lyaPgYqa09x
	 su0CSZH9X7UAavSDNN5RlItkwizPd4T4oYtibQlECeBmnozTR8s78SJ7J7ei2mhjJCgdH
	 TMY5wTUI8ndDKbhtQg/iv/KfvApVsWzZp44f1NdPPjqysyRCXEJGiom0dy3PROZz/QT5R
	 Et+w/RD0sSZh2/P7+lL1C//ajz4YSxSdf7c5+c9vBrnL98wN8NH47aUgLUaPhQ7lWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAe2zfIJ;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AC7606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AC7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAe2zfIJ
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55eafee7931so272771cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797286728; x=1797891528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wesUw1xCJqp+geIDtKgmNPEqSJohXZgcISTya1kwFjo=;
        b=EAe2zfIJgJuYnOD39iyKyyPabR6luQbp5Yb/ox8KUL+HNeOkHLb5ayzQEmdkL8LKH6
         fMLzsPIA3OuuK9q4xGt7tGYG5pAWQjlOb7w/vnDo79sWH5gK6nJQEaceXiB+AuNKnb6P
         +6i3Ba/PyVSflgFT5crGTeX0vugn2ceeGGfk8JrieNxb40yU43UuIDdHmET8Bvb2zN8g
         MZ0x061iaY4StUN+rDxLORNZkIS6kPsLxST3g90Y83nGPbHAX99PD1niFCAgwsz2WN2T
         L6vGG1+YCljGWR6/BMxLCciWT1hHaKi/vD0sCmD0gFhr04snRZtGjCoh2FzeEbbKiQTk
         XVOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286728; x=1797891528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wesUw1xCJqp+geIDtKgmNPEqSJohXZgcISTya1kwFjo=;
        b=WL0/+VBrdtYOAx5fYJDj024VHF/mxl3sDU2OXGPOVMQ+FqZ3mOv+v3Q6n+7rze6Gbm
         gNdQ56QoU9s4InGmSOo2PXwHuoLg1lBafLW3oxyM5kwdPG/7AuO4hm+FxskHUzBgWFl0
         BhocOlZpHsKrpRyKn61008yl8wqEAKf69035eWC63hAS2QMIttCuNWvan+2pYpSU7TfD
         1sJ31qVzEY2PdA33x/Y3fOt7x2MKF1qUht5luO68VS98axZyL9DmYxx/1xfu8rKjO4EK
         Dr1pPIPTLfrSfSYEwOeCt7Nv7JiLLhhKGaJf5DUaeWSKi+/cp3BYGREX8h9WARsEg86L
         55mA==
X-Forwarded-Encrypted: i=1; AL+hErEqqEyHxdCc9TtHlMYc9UYbJlxyXYHJizyzD7enNRpL1QIJgZ4SrtkE6oqEWeeqs6aNyrLZb8+0p+7bVOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lOaF6T9OhHlR3hbJP3iD4aqh5Q8VHmAfLa80b6IO0KfNw8EHI
	Pi0hWKkrK0y9t8RMbPKID9UAlIjh6dK6NjvxHsR+QndnXq6545z6gnuGSvkO5hzQmio=
X-Gm-Gg: AZFdTZck5Fkv51BPoRR+TEM5NzL++7IPJtvoWaa8m+i7798+T0eKziNCn/T2RE+HeuV
	nbt6QolpDZHemlXRAo11hvAjikUZpcLwMrK7Fz8tlwZKsPzE6ePtxPL/wk73uw7mlz2z+nP9tpT
	mslggJdnbV0DwEYnBTp05vZOKkZj90eSCoZMaM8ipFNBzF0PkUMizOFEnU7jUQbmc5ZxYfkVWKh
	GePKLClDAmF1DLjnn7j9olQs3vOj8eDV0Ed3/JIA78jMG7dvm0glTZqPdddLjsfzetQ0EAKq5ir
	HrNN5l+M3QJr7G1XouxoEAv8cT60QUz5E+vjxGrBYdt6ZdvNvdj8WrdAQ0FuTcpTaovHZq/GyRO
	+3Jkl8MzbW4NP29otPTX6Zdqwg0W1U2yqX2u+ENuK7xEuenKbYUnD2XxidtdnfN6rspzbFTb6vM
	Y0DjZOXL5q+RkZdyybkaC8YFbdCkUeJaQP/ejNKUXkq0tWoIlKNqZ/biICfCI4/n3O7Kvd7S0BG
	l/TI8UyvFD/V0Yp0OHwW4ZpY/IXHdta0t8rvBaRBuyik+SsSpgQStEtHd3o1GFrcqJq/x515r/s
	iP/cENkOeXCWigolNkazw2svvK9FpjKIUaeRsbc6nKZKS3ZglmRWQ1i0+Cv14RJKYIzYgli/+q0
	PMA==
X-Received: by 2002:a05:622a:190e:b0:55e:2ca9:478f with SMTP id d75a77b69052e-55eab5c48f9mr152674231cf.56.1797286728004;
        Mon, 14 Dec 2026 14:18:48 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:b40c:220d:309:2d4f])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56030f911e3sm467091cf.23.2026.12.14.14.18.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 14:18:47 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] NFSD: Remove stale default ACL on NFSv4 ACL replacement
Date: Mon, 14 Dec 2026 17:18:46 -0500
Message-ID: <20261214221846.50419-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

posix_state_to_acl() returns NULL as the default ACL when a
directory's NFSv4 ACL has no inheritable ACEs. nfsd_setattr() skips
the default ACL in this case, leaving the old default ACL on the
directory. Return an empty default ACL for directories, and have
nfsd_setattr() remove the default ACL only when get_inode_acl() finds
one.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog
with Claude Sonnet 5.5; I reviewed both of them.

Fixes: c0cbe70742f4 ("NFSD: add posix ACLs to struct nfsd_attrs")
Cc: <stable@vger.kernel.org> # depends on 345c4b7734e8
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Changes since v1: add the stable dependency Cc, use Chuck's comment
text, and remove the default ACL only when one exists.
v1: https://lore.kernel.org/all/20261213063053.29611-1-bugs@stellman-greene.com/

Tested on nfsd-next 6753463c9840 (arm64 QEMU, KASAN): ext4 removes the
old default ACL, and overlayfs with no default ACL succeeds (v1:
Input/output error).
Not tested: CREATE with an ACL, and a zero-length posix_default_acl
SETATTR.

A reproducer is available on request.

 fs/nfsd/nfs4acl.c | 14 +++++++++-----
 fs/nfsd/vfs.c     | 21 +++++++++++++++------
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/fs/nfsd/nfs4acl.c b/fs/nfsd/nfs4acl.c
index 94f6ad381ebe..a0cf164109f1 100644
--- a/fs/nfsd/nfs4acl.c
+++ b/fs/nfsd/nfs4acl.c
@@ -503,12 +503,16 @@ posix_state_to_acl(struct posix_acl_state *state, unsigned int flags)
 	int i;
 
 	/*
-	 * ACLs with no ACEs are treated differently in the inheritable
-	 * and effective cases: when there are no inheritable ACEs,
-	 * calls ->set_acl with a NULL ACL structure.
+	 * An empty default ACL tells nfsd_setattr() to remove a
+	 * directory's default ACL. nfsd_setattr() rejects any default
+	 * ACL on a non-directory, so return NULL there.
 	 */
-	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT))
-		return NULL;
+	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT)) {
+		if (!(flags & NFS4_ACL_DIR))
+			return NULL;
+		pacl = posix_acl_alloc(0, GFP_KERNEL);
+		return pacl ? pacl : ERR_PTR(-ENOMEM);
+	}
 
 	/*
 	 * When there are no effective ACEs, the following will end
diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index 6905d3285ce1..cbdb6c8ff98e 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -650,17 +650,26 @@ nfsd_setattr(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		attr->na_labelerr = security_inode_setsecctx(dentry,
 			attr->na_seclabel->data, attr->na_seclabel->len);
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && attr->na_dpacl) {
-		if (!S_ISDIR(inode->i_mode))
+		if (!S_ISDIR(inode->i_mode)) {
 			attr->na_dpaclerr = -EINVAL;
-		else if (attr->na_dpacl->a_count > 0)
+		} else if (attr->na_dpacl->a_count > 0) {
 			/* a_count == 0 means delete the ACL. */
 			attr->na_dpaclerr = set_posix_acl(&nop_mnt_idmap,
 						dentry, ACL_TYPE_DEFAULT,
 						attr->na_dpacl);
-		else
-			attr->na_dpaclerr = set_posix_acl(&nop_mnt_idmap,
-						dentry, ACL_TYPE_DEFAULT,
-						NULL);
+		} else {
+			struct posix_acl *acl;
+
+			acl = get_inode_acl(inode, ACL_TYPE_DEFAULT);
+			if (IS_ERR(acl)) {
+				attr->na_dpaclerr = PTR_ERR(acl);
+			} else if (acl) {
+				posix_acl_release(acl);
+				attr->na_dpaclerr = set_posix_acl(&nop_mnt_idmap,
+								  dentry, ACL_TYPE_DEFAULT,
+								  NULL);
+			}
+		}
 	}
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && attr->na_pacl) {
 		/*
-- 
2.53.0

