Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267263;
	b=RikoU2pU8cInHPsqCKMdUMc9s2bLy/iqj5nKxuPsbBNuu4b+0tZfgKbl5KJwxHaCMW7H
	 tDuaNi/y6oqTKZLsgqTUF+6sLMzHaa3jHmpKC62Ec6mYQBxu1mxm7UGclqUAW2rYVNWT8
	 NzRS/XOu35gcoRaT3hOnyOdDNz1Xv4wC/C1wvqb5fux7j6lLPFh5Kh1P0/LV96gqNwyb5
	 Z6SRKR0yFiY7ojBtJDoekyDGjyL22XisefbO5EyEkO2tTmkKRGIaklbAOhhbdLw++KltR
	 qMg9BF+kxFGNlwO1wRt1+whQV0Ua4uqo+t49rfFLsb/FOgplFPVvP4/klcuEUhr9lDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
	b=0ERrsmdGpZX9//jtUYeuypU4peoBN3Nto/SSz6vkoRX02nVqY7T1TVk68JDvnKEhQlI8
	 vHC/4vwh3kypqRDR/XFjDHFNa6o1vE6lgF2XUUyHyR2G/BaOuYrxItQS9HEci3yxOTw3T
	 EaFZq61qQwjA63RdeA1lkVrnZFXC2D1D2O0KXqVQ+Y4lpMkqrTlwbX0SLFKNSeS5YOjEE
	 m6K2/mVbXTftvcPQKegMnV34UfNRg3LyfiAw89rrGMv6pI37zBITb9SjgSdj111c8r1OT
	 syVT2Twt6I4KgWnmgUjArcVn9yJQhOz/sO3wJIt9kmFa3z6DbI1S3zzmYoJd8uIQ2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0XtrP0;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F91606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F91606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0XtrP0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f717c96531so23643815ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267261; x=1798872061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
        b=hw0XtrP0jj3M+5Z8xckcH7IGp6wUjaIuponMK1g+KUg92q0lSOGLHn5a47tlkcY/z9
         iDTLT0nVmbKoTQz+bqsRmX+unfvosQprNKpzCXK1AhMedCYveEEw2CJQNyfGUpU6+pGD
         vd4T1oX8hHn1PpqCzZChN6EA/yqOM4r5DKQ+116uuhHhiGcWHWvBGKZbzli1UuYYuJwc
         Fvx5W8W0VMOsdj2djS0q9cRgueXDy54Dywk+3FiEg3g9FBsOmagXkbYRkghBitNGDSRN
         4sZZggspvujiCyxUNX5PCYKJJjFAyLHXKHsmnrpnd6vRxpM74A1NopGWogHTJuK5DJq/
         m1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267261; x=1798872061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
        b=nhStGjZDo1f+Rudok0zzZVkqhasonHgNlIVgIKlUD7MESHpDPPNIKK9S8m/BnPHonD
         PXwlRofeoH6lOn/ZDY2nO37FQ2rwm7BYKtDNI6qkbJyy3DTW1JrWYAWxMaE5QmWzfqgI
         hJYaJ5bNioGs6HJwVg1zJPSovbq5xABQkr/8v+M+mBnGComqhhjB/jjAbOVz5Qhxs8Vb
         B1cODgxzZu/kQo0nm1jOBXsj6oJJuGXDkBDq/1DoxvO+wrtm2o9fTZ+zMpk1FhFaYkoI
         hLYsS+hlki8P6KI8rhzlPNbhenHszHKA1Xnu9kq85zyzt0Cnp+0iwcP1Z0NwnIkm6YGd
         2ZEw==
X-Forwarded-Encrypted: i=1; AL+hErFfD7vkhcE3SwMPueQrQsnKzAnKv9Wt2A1rz67QPdHX+fx/dxlI+kMWkUO8E3nW49Ol6UehV3u6AdXae/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Rao7qS91wWKzqIEzGi6bRJzpll3ceSn8YfRuCzbRLEICNmgV
	xV8Bzo914JcKoKsCqWD+hziGn0Ce52nF/br7EldgNARnur+isgWzEFGT
X-Gm-Gg: AZFdTZdyAKv/Hrim+EnrVM9gn19gZS7nJbgJ4pNAOWqV6l1wud2LTIAcQh7FUGdxcgx
	73yIIq2sOoYu7Q/Z1UC3hkWHl+uqXthxrhUB+YmKzSFWbmQkqh4Fn23TsoRw0Za8fBnftlXuAEH
	JWJIsV8mfcbgE4BCaaB+mdV5y4tt3EbDApWQGUsJGwV6lQLS+dvHKkuLUQkGmGln5R3f1gHTbf2
	gi0OAeXlpRjMViKbsfmxgmmw9xgg+P/3wG/9pRq/hyZvOyhPi/9Sf50Cyv7OPxIhhETKgnX6xax
	DlHFlB/RYA4/GZ0SBp2lYopRC1SXfwFZspgGX3TLJVm1G5fTmYrLsEfg2G0Hxezko9KKx/28i43
	M6Wf8+NoV9JKAuuGIESX4fja3kLxcTlywkFxt62gw/koZWAuyr3V7TVY8CiMIyKJmUIlRxJDBeo
	ZdEwA3lDIimrrMu4zJdnwaegtSXvlWGuewMsUkY427bCGROlrla1opSqzIMoP/8e1esR2Xj7K2R
	PVzKtB2FSvyeURVXTcPSbOypoBoek+gT1lZmao578deaWZVHWucRvjBGOhMUFE/OmrhMM3FCWcY
	JNiYG5CPxqWgvOjbDFt7aV7rqk3aPswdPJ1qGePlVd25vGO0sZHBY6Mt2+lfSV3kwgzw2iLryZ7
	Gh5HBcQJMVxQaUTHPPnfl
X-Received: by 2002:a17:903:2cb:b0:2f7:1f0c:8fdb with SMTP id d9443c01a7336-2f77216027cmr101387645ad.62.1798267260603;
        Fri, 25 Dec 2026 22:41:00 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:00 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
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
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 1/2] bpf: Expose expected_attach_type in bpf_prog_info
Date: Sat, 26 Dec 2026 14:38:46 +0800
Message-ID: <20261226063847.400359-2-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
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

A process reopening a pinned program may need to attach it without
access to the original ELF object. For example, a regular kprobe and
a multi-kprobe both report BPF_PROG_TYPE_KPROBE, but require different
attachment mechanisms.

Expose prog->expected_attach_type through bpf_prog_info so userspace
can determine how to attach an already loaded program.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 include/uapi/linux/bpf.h                               | 1 +
 kernel/bpf/syscall.c                                   | 3 ++-
 tools/include/uapi/linux/bpf.h                         | 1 +
 tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c | 2 +-
 tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c | 2 ++
 5 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 4cc342c8163a..d88261897f85 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -6919,6 +6919,7 @@ struct bpf_prog_info {
 	__u32 attach_btf_obj_id;
 	__u32 attach_btf_id;
 	__u32 owner_prog_id; /* the program that has the code, see struct bpf_prog_entry */
+	__u32 expected_attach_type;
 } __attribute__((aligned(8)));
 
 struct bpf_map_info {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c840fc..800e7548bdfa 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5468,7 +5468,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 	u32 ulen, len;
 	int err;
 
-	len = offsetofend(struct bpf_prog_info, owner_prog_id);
+	len = offsetofend(struct bpf_prog_info, expected_attach_type);
 	err = bpf_check_uarg_tail_zero(USER_BPFPTR(uinfo), len, info_len);
 	if (err)
 		return err;
@@ -5479,6 +5479,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 		return -EFAULT;
 
 	info.type = prog->type;
+	info.expected_attach_type = prog->expected_attach_type;
 	info.id = prog->aux->id;
 	info.load_time = prog->aux->load_time;
 	info.created_by_uid = from_kuid_munged(current_user_ns(),
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 4cc342c8163a..d88261897f85 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -6919,6 +6919,7 @@ struct bpf_prog_info {
 	__u32 attach_btf_obj_id;
 	__u32 attach_btf_id;
 	__u32 owner_prog_id; /* the program that has the code, see struct bpf_prog_entry */
+	__u32 expected_attach_type;
 } __attribute__((aligned(8)));
 
 struct bpf_map_info {
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c b/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
index 559e4aa5f56d..2b58c6fea011 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
@@ -93,7 +93,7 @@ static void test_prog_info_tail_zero(void)
 		BPF_EXIT_INSN(),
 	};
 	struct bpf_prog_info_fake {
-		__u8 info[offsetofend(struct bpf_prog_info, owner_prog_id)];
+		__u8 info[offsetofend(struct bpf_prog_info, expected_attach_type)];
 		__u32 pad;
 	} info = {
 		.pad = 1,
diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
index d2f2dcc0f2e1..648a38ce1f70 100644
--- a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
@@ -538,6 +538,8 @@ static void test_fentry_to_cgroup_bpf(void)
 		  "bpf_prog_get_info_by_fd");
 
 	ASSERT_EQ(info.btf_id, 0, "info.btf_id");
+	ASSERT_EQ(info.expected_attach_type, BPF_TRACE_FENTRY,
+		  "info.expected_attach_type");
 	ASSERT_EQ(info.attach_btf_id, btf_id, "info.attach_btf_id");
 	ASSERT_GT(info.attach_btf_obj_id, 0, "info.attach_btf_obj_id");
 
-- 
2.43.0

