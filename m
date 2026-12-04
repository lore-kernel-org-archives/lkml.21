Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398985;
	b=jcbAdvE6odQTJmrnU5rqEcPS+t2X9YTq/ti+Q3AETk/Px8/i1lbcE7+dDSeRDNERpv0e
	 RwNvkJh2J2KPjS4Wuz+wrjRpw1QccJ6rxZco3YsZn/Kt4wxWJBq+SFf0tKoIJMd2XQgXM
	 akr8XYAOCz50Wgw9ZdoAwvhtR8TVFWoMpdScGb1cSKPoKAbHHiTILv/qJlZFAbPXFJmER
	 ZMLyktTSc66x34VWOThzy6Y4n34XIkFT1Ey7JhzSDklKEcQpBGHHG6DpqYkT/jTjX6XEe
	 sGCNMRzQUB/Zyei4ZRo5zZ20YI7Qt1AI8FZMLKSVQ6IXn7r3dTKuJzabR/SL1kggGcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
	b=T2+eXxpXFnwEpgk/FAZ/uruC7yH7qgpWgAOiq5DTMRnxqfijQQl82q1H958gRSRs+F/Y
	 xJQScffoUeU+UNLaY4+0Ma/Zm/AcK+IE/fmg0H6Y9gwEKtfCfiYH1k/359DYxlqtDNBef
	 c7IIzlUrMrIHnwsBI60INPKYAijn667ZQ6v/EPnGFH700GjOfQujcgIza0akKVxKkj6gm
	 P21pwfHIM9Ls61pNZbpHU37vJExXAA9G2jE2vqLYN3CjVOm0zmGoB2PH4PdFXOwjxk5zf
	 51xbQPJVL6Ymtqypx1v/jgddnGn+BwglzHYkGtwl5ZgkwJn7RqkgPTUn1I44yNLaPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5NNeqJJ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8FD606A6AA
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8FD606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5NNeqJJ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so10621305e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398984; x=1797003784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
        b=K5NNeqJJcECozUOrXJT1OAzYI9T266wqFXGsNEI0bH1xij1XD5N5fPMTrw8b7HXe5G
         +9lJH3uahWHRy0WSe7lxzOwODUGnHCkymcLzmhNoW/LnjX5Ty1BZKgDWWTUZeeAWa3hX
         4+IGDh6PAw+xrjTxrds9h/Srx9pTEByuLX+JcqGNB31yCkZKobM4g8iL865w2y9KvpGV
         rDT3DmqP1i+bpmQ3Ep/moMZA0OZZrZ3mkt//VwCLn54mOkC6jI1v8DSKnxAEkbW5NoH9
         DY/QJG7uMZ3yu7G9F4CaCS08foJTmgxnWkhOzoJa0ykpqTZMHYHgFqkGCWr1PQXBQdsn
         6+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398984; x=1797003784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
        b=EnBFKTXi2fqQ2p0xZuBd/0DmWNSSTVWz2cXKjqu/F7FVi1sj1p2znU+8J36sRCV4Be
         5rj0rNz7N1P5EZhPDMHKRsIr7srj5Y20HpI5kDM3rMQ+U4pF74Jco3u4qmTOJWVzHHGM
         hB1jFgRaWePKKLf7FmJaXYG9/bK2/hdB1/T4TF2NBwOBkrygdA4xfEfubEb4OKKHWRiD
         polPv7VWbI8pyrns8MSGnhmwTreGqs0p+Qfk1NfOxMGQwSXWwrenf3Us4suVVYgaM0l6
         UsaXAbkqB93Hhmj8YSn0AuSOi18P0coxFMmX4PSp1Zu1xdEctQkAMtTPZh6V3zD5McAy
         Jjhw==
X-Forwarded-Encrypted: i=1; AL+hErFc/xO7Xc6XW1FylKXjn1gLksZMRBJk+rXkbKM8B5ypS1Hz7MeDbAG1VBVVcOeVa62P++s8wQXmM5S7RNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LjINa5E2lvjmH74Ne5eOuh/EgQQeQm9vBwf5Vp5d1WkqQr+i/
	ekNl5v1XMhmFl08uLp232iHYyl1nF+ghjqhi1kLGihPzM4DNfFX+WXed
X-Gm-Gg: AZFdTZd2tmi1Z5/4hGDtPb8AueDHfoc5DFsi0t2ra8/KEZeqSnT3eXfxIJRBLgGYK9s
	G8TdinvrKyE2d/RvAJKSS0pCZT2vmOrVzvh37rTB9NRDALOjLyFjDdgCL8Y3iUHc4bl3MS2cBvJ
	ZCVdvASRyHYIb2wFuvdxwE+uzLHvEH1aVXHGdcr9scvkz2HkKWlkuO7CYQ6SRnIrWjM7ILwV4Vi
	K/2/4KnhewMK1cP8WoWb0OyxovCDUvTKQ+yfL4VddCYCJI235m7z64GmFIykC67WrT2xdg7Rnpv
	q149dxDkMJYZ1cggdhRZPqhZgtbMRX6iENaS1lfXz8tUIc8WHX7gZLTRM0/uIBWJNY+eZ2XW5xS
	2y24fQpKVqBdtGZigg3j0MVNMrscWinJbC1Uaa4Xlt2NNI08Ys96UChb5h0jfB1dGGUd9lk0iw8
	D9IFmoOqCk1lqcPC4amXbJcoWe0PUXWZzZOn4e3fGUve67HcetgkcGsgkvO4lL5EM+ycl8VwT2l
	mdEz+LUvjSWZJYGNQssUBuYhyJVz/gx6kj94gyjcdMsEENctb54XOJVzAZegmx2h9fxbdR28maJ
	e7Cf0A5cx7lY5kV+W5k8xMfvcbVSOdk5VPeuwx03l+OfQa8=
X-Received: by 2002:a05:600c:34d2:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bbeb6ef054mr49936735e9.4.1796398983474;
        Fri, 04 Dec 2026 07:43:03 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:03 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 3/6] bpf: Don't allow the IMA hash helpers on hooks with the inode locked
Date: Fri,  4 Dec 2026 15:54:33 +0000
Message-ID: <20261204155438.1413411-4-a.s.protopopov@gmail.com>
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

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers are allowed
on every sleepable LSM hook. Both take iint->mutex in
__ima_inode_hash(). IMA itself takes iint->mutex before the inode
lock: process_measurement() holds it and locks the inode to appraise
the file. IMA also holds it while it sets security.ima in
ima_fix_xattr() and ima_update_xattr().

So a program which calls the helpers on a hook called with the inode
locked can deadlock. On inode_setxattr, inode_removexattr,
inode_setattr, inode_unlink, path_chmod or path_chown it waits for
iint->mutex, while a concurrent open of the file holds it and waits
for the inode lock. On inode_post_setxattr it may wait for
iint->mutex which the task itself holds when IMA sets security.ima.

These hooks are in d_inode_locked_hooks. Don't allow the helpers
there.

Fixes: 27672f0d280a ("bpf: Add a BPF helper for getting the IMA hash of an inode")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 608d188ffe0e..6c79d4786f67 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -207,6 +207,7 @@ BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
 	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !bpf_lsm_has_d_inode_locked(prog) &&
 	       !btf_id_set_contains(&bpf_ima_inode_hash_denied_hooks,
 				    prog->aux->attach_btf_id);
 }
-- 
2.43.0

