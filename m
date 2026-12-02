Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234825;
	b=eKXmhZZ2wyjQH0uOeyW8Aj2pORYp4G1jBdXnHW1wzxVcUyqcS9EejV9rcLqZG/j3f0V2
	 6dVxhDKmPs2h33RbyLN0X0Q1YNTL5HOhWUhxNzJ49QwdI3wCmuBlrMJGOAjBdbbOby3UX
	 qtVUip9cPe+A3V5divxc0hs/O7oAUXToM94PA2GjEwpYYe5jKNGyx5yEyRCjYJEoboLVr
	 phrh26RLe+qiQkhaJP8lxVXwRKd15wLooxz2VnX3k9CmyKmLnLGW3/hsslZFO/UFmNNJn
	 PlOCVO7edQaJS5epowZgMx/rMD5B8NCe1Dujx+DTWSa1lEGwEjThD+OYJ7Q4A9uKFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YG8cXQXXXnNo0CZAgT/X2LIWHghAQ+09vBkCYtmQNVo=;
	b=RE5GjuZmv10J8XnN3zAlZzFCuC4ZM0qC704GGdu7GoYpX9/2k0cUQsrPkZKerq59tFX7
	 IyDdboDd4w9D7NfeB155eL4t505zKk7rbmpQM434XOKVfVnkFOKT2KMO1oarI97P3XEsr
	 lRDqk4Sp9Ms2JrOMik8qDj8JBVqgWRh3/egG/0aiEDICNSLSc/JlYwqdXGyn6LyGjzk7e
	 /IGZ3M3dhRSa8pdG9Q0+ypDIeievWrTFDsub5xhx7mw2Krf9Arhi7Bxe9XKpwtlECXv1p
	 682lOOnvfHoyF7+zgPH8vAvUaX63PQgu+PBg3wPJ9QXIHQd+fuKd5FTTNXK/H+Q5mFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="obm/KIQE";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C11A606A697
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C11A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obm/KIQE
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab4f652f9bso8809133b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796234823; x=1796839623; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YG8cXQXXXnNo0CZAgT/X2LIWHghAQ+09vBkCYtmQNVo=;
        b=obm/KIQEJa02dMh5grWkWlsRQ/MUqQnVl5ryKtSjKh+DO2gE7rkGUMQD1vuWHhEYqS
         6mpPX8HvXlIIyYeUsYWDNSYvBLUxHsBNn1bYGHK/7rxekT3jQRR0fzrFec3dhVSNGlHj
         bVOhao5oil+sj+SWZLGL7nXlKqR/rZ8zBKGn3GyvBbwOxAHsHE1tTEE/CAhqfrNGCx6t
         iWqNvlhdYe7Fa0xrNRc3F9HPH7GF+4iDInof3dB1rgKWu0PiCzEyOEh/LygJ9bqlsyRa
         Ekl8hnumrB6jzXDlgBbOBXH0Vth+LJV7o0iA/oAkD0SccpLwiigBBriRpB6g7cjGamCH
         C32w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234823; x=1796839623;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YG8cXQXXXnNo0CZAgT/X2LIWHghAQ+09vBkCYtmQNVo=;
        b=NEIuurp5W7ZoMfgwa56XfLdp2TR640XSU6YL7mu6A5RW68lb5nPjsW4ibpYqJDS+SS
         kAVHqED6/PHd1dNc+ZNF8dUkqiwQC07pSF5yW5HkivYWbJYUoTS9S+NJHa0OrmW1f5xH
         DF4hebwfFbdhZvIqrFYo/2p23f1RZb0Lm4I/JXIMoGXwSzGg4Q85Oaty3GMk4fPvJeIV
         KtRicmhL64GtwF11j0gDT1WApKaUw8kKyKWVmRUR5zoSivX+ILfS64/wdSEVNJEmhPyG
         q+u5SraN4ATOVPo5/uXJKTb1Bz1QP78NBEgIRL81VuH16bUNuoCIsxJ+2b/yAjxr5KNS
         6rgA==
X-Forwarded-Encrypted: i=1; AL+hErEB18OHxYL4fWOX/Hvs+1gMlhXiFKi3LB7NhKlmb6YHvU1DUpqeuXsLkoFcZfrmbM7xoG8wbjdYdoUhLyo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YNRdDAMBjyPbtHukj2atXmVNN5XVuAvIiE7s1l/+4iynOJyNY
	RHx8+GUmtENWzwkkyilDjdNEL+n4oo2Pck2UVCpvEBA/LizLWT130VMLMoN73t4ZjT0gxwUBCXy
	96qOANirmJA==
X-Received: from ioo23-n2.prod.google.com ([2002:a05:6602:8657:20b0:9ca:dc6e:2262])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f48:b0:573:6ee8:2399
 with SMTP id 5614622812f47-57a0a211c71mr44021422b6e.19.1796234822791; Wed, 02
 Dec 2026 10:07:02 -0800 (PST)
Date: Wed,  2 Dec 2026 10:06:59 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202180700.3830233-1-bgardon@google.com>
Subject: [PATCH bpf] libbpf: fix return value on memory allocation failure
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Yafang Shao <laoar.shao@gmail.com>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

bpf_map__attach_struct_ops() returns -EINVAL instead of -ENOMEM
on the memory allocation failure. Fix it.

Fixes: 590a00888250 ("bpf: libbpf: Add STRUCT_OPS support")
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Acked-by: Yafang Shao <laoar.shao@gmail.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
Split out from the BPF OOM series as a standalone fix.
v3: https://lore.kernel.org/all/20260127024421.494929-4-roman.gushchin@linux.dev/

 tools/lib/bpf/libbpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index fb8a1f07c5b6..e47544c4a0d2 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -14724,7 +14724,7 @@ struct bpf_link *bpf_map__attach_struct_ops(const struct bpf_map *map)
 
 	link = calloc(1, sizeof(*link));
 	if (!link)
-		return libbpf_err_ptr(-EINVAL);
+		return libbpf_err_ptr(-ENOMEM);
 
 	/* kern_vdata should be prepared during the loading phase. */
 	err = bpf_map_update_elem(map->fd, &zero, map->st_ops->kern_vdata, 0);
-- 
2.56.1.911.g883d8bcb20-goog

