Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398984;
	b=sSGgpFeV3j4osE8SnRKCS3XFk+l6iZ8dUZWSisKGffr8Q+4VBhKj2vSWMI2Fz5iLjYdB
	 f3QVluymd9OXbLnDWeDN2eDDqaMsy1dNv5YjXkkjsjoFWIHA5qp5vGYRS7vWB6kWuP8GS
	 hcGjSaHrXYcDMWKMH81mIHz1+raIoxpr2w/Cvyd81/J8hw5hdxk0To1Qjnl2mPQptTLMs
	 UxceWwdBPitNGy0whSIujiy2RVVrQISU/x2PRgQnHJHkdaw4H6q9hdx5qBN8iO29gzg6E
	 9mVniFWoMxscs2N1h8Z5V/2jXKqPq0+UsbRD6xp7y4G2j5uXm0doiuLE42SIJD5BpQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
	b=CsejHFYtXZHez5eHlf5hx74jsZ3uQmvx/QqK5AlMWQUyDw9QPVkenTQ+x56PK4nXtgc1
	 cjSfW/pBIp5hJPMlY77Gi+XAYuEePvg9LF6xmi6u1+OFQO5A3pABvKhIYJ2GP4qTznurV
	 XQM9G/U30NMwJOjSExT7y3zfUjCX27eatF42+u9M5j5DA13TMHcJdG3QRuVwy84o4QZhc
	 kxbNfUpoo4iZnLdYtW4VUfniK9aDd58zu3jTDtREuKamhVLbhGSMZCEfpJ9E+HJ8Xfv/q
	 ZXgKoEVh87voPye2zMm9JiBaoJmGpBVeuYnBxCQIagonwKR04bYZvP94dY7iCAsW3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVWWPD+O;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C265E606A691
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C265E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVWWPD+O
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so7630105e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398982; x=1797003782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
        b=GVWWPD+OgrIwWgiLVMiQrumiwEDnYCcfa5NCY13tq5HiCIorgwY8dFk1kNxh1oW/Ha
         H10X3MpmGREeLYlFKIIPhOd7GQpFh30R/qiSnk0qB+WvErereTio2YX7We2CPQFu3icD
         G/NFcGq/IC7Xv+MkfFzcBKvC6o2vR7qgQdINhxyMuBYH0KEXr5lA9hmKwE42nBgnmtF2
         0OmEr5E4P7HK+O8G0FEFM84ryJTaFa3Qltmq4vayknRNReMb7R2PseAAu5RXd5nVKhaf
         CV1m8wXInJxbc5VxsQXTj5E4JLLI46SBlVzVA2r8wmeXVxyzLZDynxcBBN9p6ca+XwOD
         RmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398982; x=1797003782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
        b=rXgqboHl0aVpsHI3ixptZdfx5exASK43B/vGqy3nx1J6bBuixLJAXhxl8KJNzTgpDH
         EDo2Swg9evovOHx9lONZtXjr7zcn7yP1creZrxWZFQ7L6/zPDA6a6e36Bxy/WD7PCkZX
         q53Tgun3towpPrFZ78r4YlFgrkJJWHGTh1gSzCqrR9U1ebD5OTlO8KBf7cipbRxg9EiD
         xcUDS9BglEvJP4ENvp6JfTLHZSN6O8aml4bppQVwF+O6r+0VHeiDtEZRQKYKFwwYcV+g
         GysJOzp/xhNpswMEAHEvg0K7xPz5897qfW1HufqVwNBRZwgSI/dbVeRYq66rZVYgBrnV
         l3NA==
X-Forwarded-Encrypted: i=1; AL+hErHwVmtdahE4Tf2PWYo1EoOR75rfSYp1/5ocr6HmO5lm42shotP7cNkLno4c5xo9c5OacNTKCGsGtL2nBJU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NdYZRWNgyOSQZPBDAsEMhTg7iM+V8Ykw2f5OdDkNvF+NJYuUy
	mwKiKGb6lUkTMvQzboTfd3bElktXugosW0218WUxw+PmNpHlMEl9Rzox
X-Gm-Gg: AZFdTZfJTz5FBMWodza1flefCk3m2z6TURL6M00VtUEF1+BJrx81bYeqPzb3jJt7X9t
	kYTON0X3vrF+YBzQEFiaqeaWWES1tEbrDy8rTz0ExnvIYReNh+ar6sK/mTqawzRvLnSsyev0NCo
	n5AALIJtGxTpaDHGI6mycpoP/uMQNF4yWNpiO3grnd8OleWaYHSimG+/J5AkueTN36n4wv2L+1R
	sm6HVmug3QlMxzVExXbAh5D6gPCP/NgqW7mwkM+8txXc6Vl5sCrLDTO4dJ13jnM9uLfEie1zVWe
	glVe9y3vPCmTyahJBW63iyEVA34ZTHWFTv2V4MNd2uAmmvzjhLeVJRfRfDzF4E1A7dcKEjYGEtx
	L+Rko4aMGMuKtjopDdDPLYD1+GtjfHxm+00GkfGucpi/fSQuKxO8/DXIAnKVqt20zpZPAOG3a9l
	08WOhMFmb/65KpULPAv6aStFm60fkPEab5CjgPiUsvQeEDGdROsoeAa0JxvpPG083tyyQmlNSbU
	PF89gTEqiC8O7nUfCwebdLDhef6/FOtVQEWehiVutSf4+7n08f6GlPOybhBGC6GD1Z8QqWlPw7B
	F09PO5K8A3BeG+AyO4G+53LhyV6SrtGQWZaZh9j6HSpGXoX+ttp+qaBO9M9FqRUY0pi/
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr31288105e9.19.1796398982113;
        Fri, 04 Dec 2026 07:43:02 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 2/6] bpf: Don't allow the IMA helpers on inode_getxattr and inode_getattr
Date: Fri,  4 Dec 2026 15:54:32 +0000
Message-ID: <20261204155438.1413411-3-a.s.protopopov@gmail.com>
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

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers take
iint->mutex in __ima_inode_hash(). IMA takes iint->mutex before the
inode lock in process_measurement(). So a program which calls them
with the inode locked can deadlock against a concurrent open of the
file.

The inode_getxattr and inode_getattr hooks are sometimes called with
the inode locked. EVM reads xattrs with vfs_getxattr() to update
security.evm from the post setxattr, removexattr and setattr hooks,
which run with the inode locked. And nfsd_setattr() locks the inode
before fh_fill_pre_attrs() calls vfs_getattr(). IMA also verifies
security.evm with iint->mutex held and EVM reads the xattrs with
vfs_getxattr(). So a program on inode_getxattr can wait for the mutex
which its own task holds.

The hooks can't go to d_inode_locked_hooks as most callers don't hold
the lock. Don't allow the helpers on them.

Fixes: 423f16108c9d ("bpf: Augment the set of sleepable LSM hooks")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 1e2acb7581e7..608d188ffe0e 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -198,9 +198,17 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 	return ima_inode_hash(inode, dst, size);
 }
 
+/* Hooks which may be called with the inode locked or with iint->mutex held */
+BTF_SET_START(bpf_ima_inode_hash_denied_hooks)
+BTF_ID(func, bpf_lsm_inode_getattr)
+BTF_ID(func, bpf_lsm_inode_getxattr)
+BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
+
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !btf_id_set_contains(&bpf_ima_inode_hash_denied_hooks,
+				    prog->aux->attach_btf_id);
 }
 
 BTF_ID_LIST_SINGLE(bpf_ima_inode_hash_btf_ids, struct, inode)
-- 
2.43.0

