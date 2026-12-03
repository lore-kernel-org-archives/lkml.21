Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293888;
	b=jxWMZ/RRn3ID4/VZvd0MlZFYw84uSn7F2pWI7C2wRmkZcKwpHDm4jxDtFRMzFIDnAddq
	 zqB2RvBgnZBfEb/w95/z1Pg/Pwq3q5f2cLZJCYeVOhyrLbl+kr17180W07NS6lvVArGC9
	 ZabI33YioCpoOKmxOt1ui7Rt8bkwmm6rkXm07Ci4fYMFMt1R/FJDZm76av3sW2O/Ewa9a
	 ybATEQmakRjJgCzuIee/9xkJ2dlzfPCzfp8Q3K6Ew5pYcPJNGqYvJpv7Jykqk/lkQooE5
	 lKc43jp7A1OoZZLlfyu5JlsMor8IgPCCL4oz2/LXU6Ee4wrMv+BiFaxFLeuxs6bvWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SlsmHcR4LuMzCx4iYhuWwuWPF30m2oVXxzQAT+vNa+0=;
	b=Fp9DPFGfzoSdMCcyZo4qQiBZ79Ph6E23IGSrqZXVlKtei5rEcmuXNIMKfD8b7e88aGxz
	 OprYxgwprmlwLBcC/ryswP7nkU/B+rg5bPuQTyISs8cZfC3ZpnGwqgVpVyeYIH+cf4FwX
	 cfIeXCFYOuYrBpwUN5/K6wxdJXYU3MowBQFoUiJpO3pUNVXyCafoHTyup0lGP09tskSpw
	 IfXzIwLZv6DgowuuPZWxJCPEqWn2HHa7OIHuUHFaJP2XxE1iQ2Eiswo3GIixRBUpFbvrA
	 xNUBWg3sBdAB+7VianidS6NlS6QogR8HjtqI7OYkbmtDA6M1DgoVlKxc+F6mo+K2+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04qVEuHP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B02606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04qVEuHP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so72436195e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293886; x=1796898686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlsmHcR4LuMzCx4iYhuWwuWPF30m2oVXxzQAT+vNa+0=;
        b=04qVEuHPwQCjgQJvH+rpsO+mOHf9/9I31Swx1wU20nO8jzVbq+ITiEXS/E4VcV1En9
         +Q7J0b4pp5tan9fRAXQNtpt5t3Bwi7d96OP251V3vs4uxvv/VqGL8OZncI5veD9J80Vy
         nt8wGUdqqoXh2f5Hd2kYcVxoQiznjgz30sIYDqAfOU4Utf3lwjcMrnLyx3y6unabXpdY
         OP8BoJqX9eTNjNmFzN70JcK7wSyrADnxX5fKMI9YpP876euXzX/yLN8t/oJTJtBHhQn3
         EXyUy6nlmQ1tLRijagMlmXZl/nqzL+bo9KyCPeCFU6qU6foz9IdzVdZzo6UcV/p3y5pN
         q2kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293886; x=1796898686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlsmHcR4LuMzCx4iYhuWwuWPF30m2oVXxzQAT+vNa+0=;
        b=CmOJxAQubcOP67CQCIeLwvg2kMo114q2fTyaf+eCmzt07GHJzsr/kN/rSly1fAlmuR
         8ts1bOLtDdzPxdPeS7/Om3g2XnGkPVHxWndbI/U4zU0v7q5AyhnikxCIhn9O20aNsWyC
         SEmvC1/75jVHbH+qOxgI9OAY+cibk83AclUEZLLyuCOuBb5vnQJGspQz7nLpFP/i/OvB
         15z0uUDRyNz/1pfxD3e6rHsuVk7e5kZRL9tYckcViWg3k04xOTFLEHVW78MPXeCsxmbK
         LQsMJA9Ai5UY1xqw7iNL77vP8XeBBsvIQvGcx/YEr1EMEyvrbVqcliHL3ccFCg4hgDci
         /ECg==
X-Forwarded-Encrypted: i=1; AL+hErEDnmyo2Z/t1WuqbJMv9E+LLYaUR9cxgxqHS6SWtvcu1+bqrckfufXWLaS50nTkIooQadHQofok+ot8Ycc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y3768h59IAgigU7ROlsn6SZkXPATCg4R5seVxfZIiDzxJWUhi
	wFdeDNWAiIiXTmOlPnCXIRljtS2jsS3kT4CC4noyZzzIQMdDNBSIgnoD
X-Gm-Gg: AZFdTZdYx1YFEU0veMne3reM1ohlR+qXS3G1jWL3AxKNix3IK0hbWJiKKtajtkctMVF
	kzQt6Z/aAAUD8+a7Cx5D/ZabF6rY0G+SV0FHi6feJw+DUn2qxidH3vf//FbY6S3snqFXZyd5cs4
	lVGqCEnmkRsOwgzdcWgTBTx8tJO9STk4xMwtY0W10KBbdz4LpphN0lvxd7+ini5LjEPVPi0bcUK
	aJCT9P+zboeZPGKDWOYZ0vYEty6743wsuHS3APGPoihb8tfyKfLShQrPNLR3g4kNM1+tkVXeojx
	kR8yOAeVO43ibeTDdVuwGIaacTtE/dIk5M5O2hzCyoJFXmmT78O0GjMoyFR+8TRanD5wZ9O7GB+
	U1jQm+cEi2Gph7/zGHnm/KElG51wT73aABkA288oMi5IcvwQL6nMcyQ6Vu2jL6Pdsz2iL+8QQSW
	XOrGAOr8dcIGuxWQ63OravYdCbEeB9jQ/jvGF8KdckhtLETUFWfpi29NrXUynsDd3odEhOKxwZ8
	iBishmx/59D5EdgtF2YwwCFnIsnj/fZ1IRyBnX1Hpygpz1/V2IA/Y8QCmuEJU1ARAjk+cqW9RL2
	F/gRfBYS9JJk7Pc7fdjStehP/2bZaFh8d5jwxh3jTVFv300S9QvpnILon5dzU9ROf1YzWQ==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr924684205e9.17.1796293886220;
        Thu, 03 Dec 2026 02:31:26 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f4bdsm58924375e9.9.2026.12.03.02.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:31:25 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	linux-unionfs@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
Date: Thu,  3 Dec 2026 10:42:43 +0000
Message-ID: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The security_inode_copy_up() function calls the inode_copy_up hook of
every LSM in turn and stops at the first error. SELinux and Smack
allocate new credentials with prepare_creds() and return them in
*new. If an LSM which runs after them fails the hook, for example a
BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
returns the error and the credentials leak. Nobody puts them: the
cleanup of the copy_up_creds class skips error pointers.

Put the credentials before returning the error. put_cred() accepts
NULL, so this is also right when no LSM allocated them.

Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook for unioned files")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/overlayfs/copy_up.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79..6195e5d47174 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_creds(struct dentry *dentry)
 	int err;
 
 	err = security_inode_copy_up(dentry, &copy_up_cred);
-	if (err < 0)
+	if (err < 0) {
+		put_cred(copy_up_cred);
 		return ERR_PTR(err);
+	}
 
 	if (!copy_up_cred)
 		return NULL;

base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
