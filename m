Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398983;
	b=Sdz01b1PC8oiBjSzx7u9MpZCKW2HgzRpYvkpx5KHiDB/FP0a3xx00end/eIbP2AN1xNw
	 bf2yI32w1/+IbldoAY8Yk4TEs4TwQnMhW16KbzgQrDHDYO38vDSvfXFzh6YudmqJ6mDl4
	 j1bBn9u5mOUIgy+BIr/BujG4fvxIhtoL8+RscuOmCO4gEedF95V7v7RJgnHL0D1sVzq97
	 SymIv1EatbKF+ZwkFyVZBb15qKcB/NoD8TU7MpAX+23R2aHmFyMLDYj3fi2EI3vQyEq3Z
	 +CTDcHUnPewZaRv8KHS5xLjvZSlDf0T7sgjapduV3LiOXhc2iHfXW2GoMEPxcNeL4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
	b=dOZ5Hs90L/PqyHWcPNZD9mKoWjVwlnZxD6YVym1OzkbuSY0PD5nYDOraxvNTQFOiZopw
	 isNMojynQJBV1WwRjqmiRkiIdsRFJ1RNK8on1SdJYjSuIK1wkgjC4ccTLCuI1UTiEhJcc
	 GVWNXh1QsrQ0NdsAs29zL6YLBCOMDHYuFzqUeiSiKh8dNs7b3J8WnHzKIEsRc/3adpess
	 B2Nr1BYja1NAL65+zPF99zKcYau/Dv22HxfpRcU1FxwRrk6hiSGu4g6roL62ElQHeJ9ZZ
	 P1rmGT0wxmorr4exK1UXrMGbA2VfAL/HAHkK/fKaTNmNxiJK0u5Bij4Aa2nH9boYCGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFB1606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFB1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so877778f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398981; x=1797003781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=jf27eJh411hxuE4kSVL/DuMW4NRjLzwj+24fYyiQZqEWbYyWoENrm62p24seBRZbsS
         ETxz5XupRd9fYRuaAZN8Lh1Hp2iU+JXDH6jS1c6jPpVPS80x2ZEjFINdYgxBMNRSwGNV
         VOeThCxtROQxgx5/sMetjgDGbnHOu4At8WeM/OclyFeqf3jNkkFDR4FaJ81w4Grxs57h
         jOwnOXzdXXd2Yr4Dp/BEa9Y+MqFJjnLOhUd0AFS78X4okSkPIQplzMfJPlfcrTUA73BW
         sVwT2vM9QT5K9VcetUpIZzMxGfHLT4N0c8SthqJ0UW+zNgPjhYjADZ0OYW9MXY/d5pPf
         el5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398981; x=1797003781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=oQuy2pohxolmfyaJna3vYwGIag4YvYWSHpB3S0xRnxdn3GVpskA212zZCLJI4OwCor
         0fHOQKcOS1uAP4K8UoReOvxcpoyE9CpthDwyZTTn45tsEwNEv7oi6kxJkHd8buZjtrQw
         8NatXkRaT9eJzAG88ojnen6X/+JrUxiD3xK9eXk2tz+G3JYEg3iVRj7BOwJyvGIiJhZ5
         aUg9jth3vvR+DzoMRqFbvfZCZUJwlN46Q+6LhyUZyvHoW3RNmxGnmsYqrffNSZAQVjs8
         Wr3EAM/AhuRwAckjB8tShpssNe74UQcOXikVc59BxRpnlHIEvygi6jnzAC/wXMV7R8b6
         AH6A==
X-Forwarded-Encrypted: i=1; AL+hErFqIeokvhFwdA05pivwdLfceVRD0/oQIHnEyGtz37kbX9In966MiRYBUJ/mSHSyoKzsmVRki87QsGcxatY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+C5+o1EnQHOuQ4Mtp972aBK3/wuD6FfT9OdhKccXWnPpwnXGta
	AV6iqVe60B/JDqxQusgn8qa9Le86qG22oEcZ87l2NdqSigrQO6lxpXjh
X-Gm-Gg: AZFdTZdeaXB0se77SwDdXkfwCIZnzgO97hwvjU6ECRQyPJRaQTz1maD9GkLA69BOpP4
	tmRF+2OjTAIq9/SCLT4zmcUpkOBJ6nt5DxO0aKzHIndB5mIrhJgyTjybEH/WPGUh6tGhhl4Gz6F
	aiK3v81FSDPlABrPS/HlJy8AuCIgMocRZhZDNZ2Eom2ZWtZuDbLzDJkWMQBJiIpQRoz1LrK9+mA
	RdolGxSQSYeC0QUq+QBNPARPc0J8IA7MZsVUKnw7OCHePE2RTs+8gU56eiMez14Td0bqFyRWa2k
	59UkTQvzZLVEoUc8Exef8dwJL32mz81Vi8Phq94HDzkROdI9fEhLkmMpG8tKcxpCWC0qyMnxRF8
	lXJauBxQjEpTF9GokCRa7LH1n4JJ5QEX2DNiDpLJPZhk7S/UqoodQqbjCCUl6IYRF5smok3lGjW
	guukq6l3ZVbBk7dSvcxX53dtEOFU8yV6pe9ww0h7cFRl3bd8Dh1A+s+XYawAB56h/w/ekn6ln/k
	s1ZlpCCu2ga+d/l3Mg2I52g7vA1rdBpIbwfQX1EffHsRDNbbwXwobmYRq8UaJDzpHMi+x24Myu9
	AEUvZ7kPmQM4zVbZbKcPTRFbfSQPOgf56MuvJ1CApgqGKPw=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr44886045e9.26.1796398981033;
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:00 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	bpf@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 1/6] bpf: Add path_chmod and path_chown to d_inode_locked_hooks
Date: Fri,  4 Dec 2026 15:54:31 +0000
Message-ID: <20261204155438.1413411-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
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

The chmod_common() and chown_common() functions call the path_chmod
and path_chown hooks with the inode locked. Both hooks are sleepable
but not in d_inode_locked_hooks. A program can't call the xattr
setters there now because path->dentry is not a trusted pointer. But
the list names the hooks called with the inode locked, and the
verifier would pick the wrong setters if path->dentry became trusted.
Add the two hooks.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98a4de6..a512d449b54d 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -571,6 +571,10 @@ BTF_ID(func, bpf_lsm_inode_rmdir)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_unlink)
+#ifdef CONFIG_SECURITY_PATH
+BTF_ID(func, bpf_lsm_path_chmod)
+BTF_ID(func, bpf_lsm_path_chown)
+#endif
 BTF_SET_END(d_inode_locked_hooks)
 
 bool bpf_lsm_has_d_inode_locked(const struct bpf_prog *prog)
-- 
2.43.0

