Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987328;
	b=RDVJYTT3Y/K7e7O/pURT+fVEKEhTIsMBO13P+NtoqSpeXJgtclTZrZRgoYVtqOkTisni
	 GYnYaSrsbYbi/OFSHv4pQN+7Hf/uKz+WXnsj76xIhEMHbLWJ6TS55ljfqkmvOu8NhG0aZ
	 Y7RavGMYmjHovHWkURI4hZ5+9a7a9iofcO2OF4fK7P7kbA84b79Ypl7eAFGEA55p8c+2R
	 w8SF69yCEniYpowE2sp9042Lznc9dOB9TsAdT5fP3X5qfJIwz/5eYxvkZ39Gw5AOXscoQ
	 BZ/rJY8fOpVIvNJ+3W0DHFXZLXQVyYZxPSATIhZHtz5zmamdUAcsyBeQXBPaCKfyjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nSwZcHPVgJZoB7hA8ONcfgHGle36DdLcRus7/kfNtfM=;
	b=m2syWcyp9GdHFSOy06f+ZaHRLyJrb8KYfjGF5uGispDqTemewHMYogWCNrA5zlMFr/jN
	 cvb+JiyousSOwCc4JZxuJng3eO48QJg7AnSDguOhO/sD9/3rM4vvjIj5Fu+vtyjoUthCH
	 C96da/MPUqP/mQ7sSwLp5QcoZNfhw0zusOTfxvCdkqlkN7jTE3qm96HruL/w3/hZPuSyg
	 UAWn5/4NG5VcXPNTNxP21Tpe6IEiMNClOLaFATFzaSBEzus0FcVFgOEaP2gkzA/xM1Nbk
	 NfZZPFYHO0RVfQZzzrOvz71hhBjhlZQu6Xgmns5MyW3p170Eo79MIsUPW0BJlxEGvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrBmTlY;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC0D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrBmTlY
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so487288b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987327; x=1798592127; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSwZcHPVgJZoB7hA8ONcfgHGle36DdLcRus7/kfNtfM=;
        b=dcrBmTlYoxoE6J+Q8DijupGWC7fS6ZEOtaI/alRyQbrbu8gFMNh3SDa+SKiriGSIC1
         SE6mX/WUNEI6n/PTOJEaEsjcJYDFRI6bdkuNf0vcCxWyt/uEfMO6PMlK81BVHCt7SlPP
         Ur9WOL25Ugjn2Gy8ASeSlvicxexZ468tRcV3Ok6N85bvp5tTWB2cMatKO1mK665FvJ41
         eymxC9VBnvmxJMd3z2Zgi0bYPACV+gSALWyvCfZSJDMYv06aU1+EA4k20Zj2Jl7Lyaj9
         57jU9eBCs96XtPsdgi+z9Xyr+pb+zODwnk8OEjvkR68tQVMHIkeFwYrAeNFYBIi/8zC0
         4LWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987327; x=1798592127;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSwZcHPVgJZoB7hA8ONcfgHGle36DdLcRus7/kfNtfM=;
        b=OF5XY35e0FTaibvhX7WFGXMjT3w+dxwf8s5mOPdNkHF3xoRPT0G1oHuaS2BS2+eXoc
         9EvY4Anwn38Dg+Noxzf91Q6ZqD+5EkP54clQywGqWl3kRSHHHvyhTNdJ/qTGlgPtNeSg
         l3nph5jwZkmW//kkVEs3aCjDxLC8wxFRNwSqXfEnEtFskJqdQfNoKrSttNHqhO7eOzdv
         lEJWUCAJIj5GYEMGLIFO4UoA3Skz+/Mdm8he7mZafLL42yM+7G31XpUNNeadvkoNoEcn
         H11HGyS8ivSkqKdTZ3YOF3lpej3bwxQ0IXsi8XSL0i3OGgPLbx7O9OlzESdG9f0QLCYb
         h+ag==
X-Forwarded-Encrypted: i=1; AL+hErHaRD0KCAwWdJif8GJeYMNxE8K2Xo8Oxgbyelp11xMcjV0vUgmqXTbi1ttFP984QLT0l+3o3wXQCOvb/2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIiVcJv56OUcIIpOeB+Vw4Oob2WpfJHBtVBtCUIuQizvrp1Muh
	ujXfpPtBeq91XLlamJ6IESu5cOcQvQyC5ojeCnKYM9IXLcmOZ7poNQCo
X-Gm-Gg: AZFdTZf1mogNZyVLDEJ1/juFR/u5tsAAeLeb/Sazxs5YnrtFXkTjaZc9v/2nbFBA2lT
	h5inwdDVDWf5WTgVl5/393uDqqWWk05A+QEOZrnbnYVlDa88ZW+QDmGJPulKpKhol6JnEGFNJ2R
	1tFjL2Egk/F27UcUb4YwOzXRKkxoGAasHx3ao1CCQ+bE85GJPXGbpbUSo4pzaIDad0uG8Lvp4AP
	754p8SnVw/+tFNeBE7eWEH7Vv00bOqOLUOlM5Qk5YM7Mz7qTVRL3UpxCSVxS39rYub3BFiMg4Of
	Yw+jWkpbA2YXI/lzsnqPZDIi3YpObCt0sAEJDXIXS18mtTJD/OzIL/RVjAUHIcc3TICSh2ykspQ
	YyURNYgJZY4AUhi0bp+kfPfmhG/vYeJyDTyj57jwb4TufByI3o0d+s2bAXRGuMEVFD9Evk3/FpH
	ffse/gw7WKD/9GyB1lumB/Bz74hfRmJ7GgSk10svQsjko8HJY+rkwPKHajbZNBIB4rX50gDiOw4
	T/2YIsraGcmRK5EeU75uH4cKwoysI+89I+QtlhOhaE5TK3OLE87syeQ1eJRBYPCKTpDG6oVI1hO
	wvxE4C22GG6XaLX1GBDEYFkLV2L3tB4IOScSiTraED7xAAKQXxsF6Gk=
X-Received: by 2002:aa7:8883:0:b0:8f2:2cb8:2f8e with SMTP id d2e1a72fcca58-8f274c1076fmr2971422b3a.1.1797987327254;
        Tue, 22 Dec 2026 16:55:27 -0800 (PST)
Received: from [127.0.1.1] ([137.132.214.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm9361411b3a.30.2026.12.22.16.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:55:26 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
 linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: avoid unnecessary copy-up on failed setxattr
Date: Wed, 23 Dec 2026 08:55:23 +0800
Message-ID: <179798732325.516773.5336241394289926312@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Calling setxattr() or fsetxattr() on a lower-layer file with XATTR_CREATE
when a user.* attribute already exists, or with XATTR_REPLACE when it
does not exist, fails with -EEXIST or -ENODATA as expected, yet
ovl_xattr_set() triggers a full copy-up before discovering the error. On
a failing call, the file is copied to the upper layer, st_ctime changes,
and under default index=off a multi-hard-link lower file is silently
split into two separate inodes (st_nlink drops from 2 to 1 on the target
path while the sibling link keeps st_nlink=2), diverging from ext4, XFS,
Btrfs, and overlayfs's own removexattr() path.

Before calling ovl_copy_up() for an upper-absent inode when exactly one
of XATTR_CREATE or XATTR_REPLACE is specified for a non-private user.*
attribute, probe the lower inode with __vfs_getxattr() under
with_ovl_creds() so the existence check does not introduce a MAY_READ or
LSM getxattr permission check on a write path. Limiting this pre-check
to non-private user.* attributes avoids altering semantics for namespaces
such as security.* where LSM hooks (e.g. security_inode_copy_up_xattr())
may discard lower attributes or create new ones during copy-up.

Return -EEXIST immediately if the attribute already exists for
XATTR_CREATE, or -ENODATA if it is missing for XATTR_REPLACE. If the
lower filesystem returns -EOPNOTSUPP (for example, a lower filesystem
without xattr support under an xattr-capable upper filesystem), fall
through to copy-up so the upper layer returns its expected result instead
of turning XATTR_REPLACE -ENODATA into -EOPNOTSUPP. The existing !value
removexattr() path and post-operation ovl_copyattr() call remain
unchanged.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index 8f3d3f5..dd59611 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -42,12 +42,31 @@ static int ovl_xattr_set(struct dentry *dentry, struct inode *inode, const char
 	struct dentry *realdentry = upperdentry ?: ovl_dentry_lower(dentry);
 	struct path realpath;
 
-	if (!value && !upperdentry) {
-		ovl_path_lower(dentry, &realpath);
-		with_ovl_creds(dentry->d_sb)
-			err = vfs_getxattr(mnt_idmap(realpath.mnt), realdentry, name, NULL, 0);
-		if (err < 0)
-			goto out;
+	if (!upperdentry) {
+		int mode = flags & (XATTR_CREATE | XATTR_REPLACE);
+
+		if (!value) {
+			ovl_path_lower(dentry, &realpath);
+			with_ovl_creds(dentry->d_sb)
+				err = vfs_getxattr(mnt_idmap(realpath.mnt),
+						   realdentry, name, NULL, 0);
+			if (err < 0)
+				goto out;
+		} else if ((mode == XATTR_CREATE || mode == XATTR_REPLACE) &&
+			   strncmp(name, XATTR_USER_PREFIX,
+				   XATTR_USER_PREFIX_LEN) == 0 &&
+			   !ovl_is_private_xattr(dentry->d_sb, name)) {
+			with_ovl_creds(dentry->d_sb)
+				err = __vfs_getxattr(realdentry,
+						     d_inode(realdentry),
+						     name, NULL, 0);
+			if (err >= 0 && mode == XATTR_CREATE) {
+				err = -EEXIST;
+				goto out;
+			}
+			if (err == -ENODATA && mode == XATTR_REPLACE)
+				goto out;
+		}
 	}
 
 	if (!upperdentry) {

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
