Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621167;
	b=Mv9OheKpRAWQ1M7R740S3XzKMFVC9u9OJ/1pRdCTdLmYgIrU9c06iL9MMiC1U8fuCJKv
	 s4oHTT/fs89W8MJ/7O1qIaRy3fhuB4St3VGR+QRQSfQPQdzcOsFy/NsdDnN0ezh+MO2RK
	 yoXE5P8DIEb9dzPR6CHEo4NQi2CSDaFkK1LybQAi/IYTzf4frFi39tjEtNkzsPsvz+axd
	 qOi+kScoBeQHFQVDycpT4vIVBMeLEkSOtGFJ+wLFrwhpkPpebCE+gKPyOyCo9K48vIFBe
	 FiKoN0QWIAEkvRYNZBc1ao08Ic6Laq34g/60/tijJ+HXjtwrqGZyWGD2vRGuLvP5V2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
	b=sMyjC0LgF+y4Rr/65MtZnSG9EZqCkDLL+1qLWzDOJLgdMuiaC+FVWsQeIr/2lPtR8X4c
	 xVMoP3QPyVcsho5wf24NMwqWBlhcCW8GKqdRQDqoy3kHdxN/K1In9KPHFs9cpppCqU7y7
	 c5vM0kfR+KTb51c8kBeScja50/N8o8Am0jTbzzzcmreZMemxTMa4t2GouxxJVbawrRGgH
	 2fgQGSqQ4ouLCu3H3V16dLW6Tpsd3/H8IJ1SPv2KJB/VQ2pFfta3PE6H2RFvpUKxUCggD
	 eBTCnOVN8cWYvij195qSusyidfeWucMk00DopQOtAx55TdR4/NY7522p2Z1zX1iGzxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD0US5Ip;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199E8606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD0US5Ip
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f01f296937so21308285ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621166; x=1797225966; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
        b=MD0US5Ip95RRUmzp3ZU4EBun27yawGez+p6Pcu+eGu3tWwGNEH4oD9KNDLBiQgZJ4o
         Gw/3G3q8+Y41hZFWS7vhy4cHAbV844XlO0NXlOAG7/Xh7yGqo55AemB+ywGt2P8kJn+o
         c+2KHsx0Mp6CLyxWVCfAb1rXgiGRJlT3hx5egNmRE/ZI4vjiAt6qx3ZhzzT/EGMOagmU
         m0UdjDVf6tYE9foTTfUGlfRYA5V1ojtSr2FufALAffnSaaaIr26KEe4+xlsEhirnoDWm
         t4Wy8vq7s6gK3k4ozqFpkqjWMuTYwyutyIWKkVy5aBJnredA2c2Tq3zridNI6ptdNakW
         u3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621166; x=1797225966;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
        b=aUGba0uSW+F+3NMBvMkVjRZF/MqP7SSNsiCGG5iMSUHJa0SlPhSp0OBPdPexXvMg9I
         4ce/PzOQM+kgHp0I+N9u/7A4VI3CRJgwjfR/QW5r6d8eVY8AadRuolSODeBmC0RSB6Jk
         XyTSKJcp0bp7Kb7wYpt3RR6XutWFVTBgshhaukFPHEUX4HUIkHUpVlE6kwDPgEmVPkfJ
         VoItqp6LdEai4gomq+EO0Ot/ScMisLjDao7Atxby5PpVCu4ZsSuABdI+c5RbvJfLXnm4
         2O2H9sGEgPO9J3NKMHWP5TLzJwXMaTOJcYi/G4He804zIc8no8P4iKrihmFQG3WAu3rQ
         8j5g==
X-Forwarded-Encrypted: i=1; AL+hErET8BXKQk+yrdBZJdqcy9IVdtf3cAdPmGHjJWx9/cLAHrt/lGVO2TNItyRm5Tt2L255YlpNLEhdqtWPesg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhQI5uR29KlN5QrrfS/xZ/6QYH5ZN28sHrqoeie73csQRy2xn3
	WVVhubNWyei9UZ7lOWuNcQSFSRmRbRrDm4qU7f93bSmNjXXjHCjYypY9Lx5ZpQ==
X-Gm-Gg: AZFdTZc7OKOKEVOE/aliFxI7bKwZTUl6aGtF9mi/v0ZcmowkWFgzxv6t6mGWqlU9AHT
	mOy5pyfNLAmcPzWb2ToLaJb4o1kUZXnOxLMgdVgQm9GtT50/Gawk7h+ZUuJBRCMwpctuM5N2gje
	X2snfor1B9Bjhtq2mpjsKN5a28hk+67SR/Cwe/+D4UXUg61D5iTTYaSULQT9Y2UOdAlYnWw7kJW
	QjfGnKU1ZRY0WL2h8rYEuZPv559RaTA64k8eaY0AQpZzqP68wsvK2MGZyh51eZV/MJUYGzDvuVs
	3qi/g4ENyUN96YvFfsQZ5VdFn221VEFzy1Q237Y4dL5Cj/yqQy1GYnXMTEIQzGNv6s3cOllcDbO
	5IpEe82Eh6ruDveccQpTJJCwGBXkaUlyrY06efEWQCmkSstsPQXdnaLMsaN4IEOusFHWEy1ZMXR
	/y2m+yaGm45tq2Tr81Wa68ROOA3D/qUTc0dT86EQGZcrvgvBBBtjGLgEWAThYNgz+HdFTQLD3Ky
	DMfHd94nvY3dy+aktlzyHdG4z1Vo3l9Ej4fCmwGDGcLGd2Jv3n3q2WUtxFdi5jO4LtIBy3zM6E1
	RMRr1fISY3uUbJv8o4GvATHT6T04dWW05TaStL2kn12pn38EDQ+ZDNNryfyukIQA98xaeVRU44V
	B6ThWuaDeC876JuNuAFwfGk6jHbXYi57lkA==
X-Received: by 2002:a17:902:d50b:b0:2e4:b112:14d with SMTP id d9443c01a7336-2f1ba225b6cmr93334555ad.54.1796621165970;
        Sun, 06 Dec 2026 21:26:05 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm42468695ad.34.2026.12.06.21.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:26:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 05:26:05 +0000
Message-Id: <DNE91T23H6MF.38J1IOZR57FV0@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Samuel Wu"
 <wusamuel@google.com>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next 2/3] libbpf: Load objects with weak typed ksyms
 on kernels without BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <gg@condado.dev>, =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?=
 <devnull+gg.condado.dev@kernel.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
References: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev> <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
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

On Sat, Dec 05, 2026 at 01:28 PM Geyslan Gregório via B4 Relay <devnull+gg.condado.dev@kernel.org> wrote:
> Have obj_needs_vmlinux_btf() tell whether vmlinux BTF is required, or
> optional because weak typed ksyms are its only users. When it is
> optional and libbpf finds no usable kernel BTF, go on without it.
> bpf_object__resolve_externs() then skips the typed ksym lookup, and the
> ksyms stay unresolved.

No need for the enum.
bpf_object__resolve_externs() already rejects unresolved strong ksyms.
So the ksym lookup can load vmlinux BTF itself and ignore -ESRCH.

-ESRCH is also the error when the kernel has the kfuncs, but the process
doesn't see /sys/kernel/btf. So keep the pr_warn().

Reduce the selftest in patch 3 to bare minimum.
Use proper kernel style comments.

The diff on top of patch 1:

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e6..595a865 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -3740,7 +3740,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 {
 	struct bpf_program *prog;
 	struct bpf_map *map;
-	int i;
 
 	/* CO-RE relocations need kernel BTF, only when btf_custom_path
 	 * is not specified
@@ -3748,15 +3747,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 	if (obj->btf_ext && obj->btf_ext->core_relo_info.len && !obj->btf_custom_path)
 		return true;
 
-	/* Support for typed ksyms needs kernel BTF */
-	for (i = 0; i < obj->nr_extern; i++) {
-		const struct extern_desc *ext;
-
-		ext = &obj->externs[i];
-		if (ext->type == EXT_KSYM && ext->ksym.type_id)
-			return true;
-	}
-
 	bpf_object__for_each_program(prog, obj) {
 		if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_DISABLED)
 			continue;
@@ -9968,6 +9958,11 @@ static int bpf_object__resolve_ksyms_btf_id(struct bpf_object *obj)
 	struct extern_desc *ext;
 	int i, err;
 
+	/* no kernel BTF: typed ksyms stay unresolved, the caller rejects strong ones */
+	err = bpf_object__load_vmlinux_btf(obj, true);
+	if (err)
+		return err == -ESRCH ? 0 : err;
+
 	for (i = 0; i < obj->nr_extern; i++) {
 		ext = &obj->externs[i];
 		if (ext->type != EXT_KSYM || !ext->ksym.type_id)

pw-bot: cr
