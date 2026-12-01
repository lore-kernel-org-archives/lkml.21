Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095216;
	b=Q9Zw4dkwZxOTlHw245BFS13BZ/1ouzbh4nubVZcs8NK1Hf6sovmbvUVkVOHu/dPsCYDA
	 WcecR0IPHxklOJYa9/UsLdB9qCIROxRUR2r3H+qKa+oAm4k3mOFxEMtM3DYU+DeuD4fpO
	 EW3RwDzyIVtMV7jB2y3E9wIHxqfmWJa/UEPCrVCttYk0ULfWUxTQKsouVKoZ1HFJCMKPQ
	 ZQie1mrXo6ViWLddoT7An0hG4DqTOjCKpblJPeCAu4P0SRMHIKGe5QyDLKfJeFSy5siTs
	 SVjGoCK5U3dZC6LDVOPZ3NUrFmDGtHdh2HP5oWbZCBwDDcIUcSw3W8mVHg2EZxhklew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=HTlXHhkby36jEU33KPpRfKYNQdM/jW2GmvSxL9k7esU=;
	b=w6gC25JHynKhD9lGJquhjGwnQ/kc9ntLniOspH46rl3qBVuMaIXV0FD4zPaxLuVzEY1N
	 6twhiA/SLDqMPYi93MLNsty045aNpsbyJoNSoDxpuhCUWixI3UrjAKKVtf3Ke1a+UjyvX
	 OoLP/4eTeL0pKE0e1VUsmm213/eU6dbSCC9eaJ7AdsMVwWx8+GCpkjY33bfI3kaSKsKru
	 bEX9oEgFWERc52Wb8UJ+ICg6IdUDjjXRmaeT8o6BgByz3UavyOt1N6NUbbRW96Zarskl7
	 QBtVE4IMYPZVkUB1e/KOgnrzY+qHfCpZAiIxh7VK6B+PUd2euHxd6qQZLrkqXfUTYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5RMYuAY;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF49C606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF49C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5RMYuAY
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb2893531bso5955314a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095215; x=1796700015; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HTlXHhkby36jEU33KPpRfKYNQdM/jW2GmvSxL9k7esU=;
        b=W5RMYuAY+jGgJjNdUqxAXf/9X6HOj3dOyQ3TdInamH9BhqZRWiQjI4g9LxJTjwBbxE
         QqCU9zjJrgp+5j9SsMOY7Jvrmh8bw0NnDdLLZCfNZzHJTIlHkWn6VeW6RYiFtOsYORb+
         kGjoAJABtvTDbD1hM0WFutv5imkku+h5+sUCjaU+CnPcbMpilrgJwE0A5SLVI2Oh6HHM
         ZFxBz0NLEHjWgiM513FK3U4Lhkec4DaKE5iCyKpW6WxmniCm8v5VLcWfmK84HVDlStVg
         DRL1Zs0zybxeYf+Pr99cSjfd1wkwIFqXivWmRzhRsEXSHQmmuujDyeT3QIpJ9gaxy51I
         xwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095215; x=1796700015;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HTlXHhkby36jEU33KPpRfKYNQdM/jW2GmvSxL9k7esU=;
        b=YaKeCgQaFgWo9gD6WWvz1FCDTKExb7diQLGAFymPT6CTGhVK5FjHj1vdS6CgOlkDqe
         t4fwovMgs7uuQx0YohoR5AiUNuNedbQJzzQL1iI6YlTqzauDZh29lSGYsI8DlIRIAuiD
         JHHC3v7ACCnhDW3NaWMoBPFqLd/+5retQ1+Zacr2/GCq73m4lWVfDt+8M8XA3LoO36Vo
         Gc+Bxr4F/yFO5PrUY+fHU4U0UhVLFiTEzbIfF/wYbgmCZqynO9wPOKdPbO1yikDSrgM3
         yJ1oItDa1mv9UmlRsyiXjQ1ZjZRqRSrpz+FsH7nAggB4JqeBnNdWJBJSelV++KiheNfT
         Cn9w==
X-Forwarded-Encrypted: i=1; AL+hErHNLHY1+YY9AgRrW0RRcowsX5l+9SW1qg3ty+lhMfpdeE1wmFrXYIsX/uDrRMNcnEHRDiaxu140DOaRw2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z89lM2nFbb7qp/ht2cduOOtUGrHn91hz8wkly3Ynn4lNYGg/nYe
	/0NcT3ASSbHpcxQ7+QncJJJ1l0SZBA/00lRMu24rtBnfTne0PVV1fEzl
X-Gm-Gg: AZFdTZcH+gkF098tCDK4QkklYzFp4kTF+ouRB7PqXaOCte9Q6AbaIHV7N7mO2FwNDyt
	8oNJjDYo70mqsAwdAH1atMV8UtBkvWE9ycjvO+mY3X9twhTeBNX6WCn0O0U3sRuHqWBFjnfUwE0
	pyFRM2+FUJYZROeunezJvNbbCVbv2zMPwLGCMxfXYbx7AAEwxWIvCJ6hoInZ3kw25eRPuti/rb4
	BLqs+874tIMcLqwVo7uN/vi06T44cZ2ILfyUNBPBYB/fz8XvRVX149Jmkar1FBAFJ0pmgfKDRnS
	EZqLEKk0fKp2jffyRMU/FBmpQxyqmi89YUQVHJ4LJN//JhBy261DvwC3e8Oy1zv8TTWErD0m9x/
	uBJBxj1a+jmxs28V+ROZsEFF11hcdVhAldBDGTE550IycP/WMlUMLQZzELpUUJv3iwNKiAakuy8
	++zEQGejkfYe3JzjCGFrGCCaaYCGFc3EY1YCF/IfwWMEghIA6Y42+v5u5k5bdnbTH5/X7NlQqXf
	n+jC8xKx4sNTAnHnV0FlfzhCzOyfCeIYq+ckLG0uMLgJVQItSL2ARTQkZnf2bbdjDP0lmZ+G03H
	TnmAdWHfN5+8g2ZRzbAwq6D4gV/7vxf0gCOEMCXVfKuw8NQAxmzfiw1y0n/HkP2YZ7KltapzuZ9
	eQ6FyqmKPW4KZvMRwYYArMqYxlKP4pdAL1WQ=
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b41c9493ccmr35917807a91.50.1796095214877;
        Mon, 30 Nov 2026 19:20:14 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm9207255a12.25.2026.11.30.19.20.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:20:14 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:20:14 +0000
Message-Id: <DN92M6I4LTVS.G22ON77JZ6KQ@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Song Liu" <song@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Stanislav Fomichev" <sdf@fomichev.me>
Subject: Re: [BUG] KASAN: slab-use-after-free in bpf_skc_to_* via fexit on
 sk_common_release
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "MahnurA" <s.mahnur.a@gmail.com>, <bpf@vger.kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261130151212.504961-1-s.mahnur.a@gmail.com>
References: <20261130151212.504961-1-s.mahnur.a@gmail.com>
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

Not a new issue. I guess it's time to close it.
How about something like this:

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 50b3f8ab9720..5562e5d746e7 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1739,6 +1739,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			    const struct bpf_prog *tgt_prog,
 			    u32 btf_id,
 			    struct bpf_attach_target_info *tgt_info);
+bool bpf_prog_args_freed(const struct bpf_prog *prog);
 int bpf_check_ext_prologue(struct bpf_verifier_log *log,
 			   const struct bpf_prog *tgt_prog, u32 btf_id);
 void bpf_free_kfunc_btf_tab(struct bpf_kfunc_btf_tab *tab);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index f2d2f4fdeca5..0e400d63a994 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7285,6 +7285,40 @@ static bool prog_args_trusted(const struct bpf_prog *prog)
 	}
 }
 
+/* Functions that can free the socket that they take as an argument */
+static const char * const sk_free_funcs[] = {
+	"__sk_free",
+	"__vsock_release",
+	"dgram_close",
+	"l2tp_ip6_close",
+	"l2tp_ip_close",
+	"mctp_sk_close",
+	"pep_sock_close",
+	"ping_close",
+	"pn_sock_close",
+	"raw_close",
+	"rawv6_close",
+	"sctp_close",
+	"sk_common_release",
+	"sk_destruct",
+	"sk_free",
+	"sk_prot_free",
+	"sock_gen_put",
+	"udp_lib_close",
+	"unix_release_sock",
+};
+
+bool bpf_prog_args_freed(const struct bpf_prog *prog)
+{
+	enum bpf_attach_type atype = prog->expected_attach_type;
+
+	if (prog->type != BPF_PROG_TYPE_TRACING || prog->aux->saved_dst_prog_type ||
+	    (atype != BPF_TRACE_FEXIT && atype != BPF_TRACE_FSESSION))
+		return false;
+	return match_string(sk_free_funcs, ARRAY_SIZE(sk_free_funcs),
+			    prog->aux->attach_func_name) >= 0;
+}
+
 int btf_ctx_arg_offset(const struct btf *btf, const struct btf_type *func_proto,
 		       u32 arg_no)
 {
@@ -7680,6 +7714,8 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 	info->reg_type = PTR_TO_BTF_ID;
 	if (prog_args_trusted(prog))
 		info->reg_type |= PTR_TRUSTED;
+	else if (bpf_prog_args_freed(prog))
+		info->reg_type |= PTR_UNTRUSTED;
 
 	if (btf_param_match_suffix(btf, &args[arg], "__nullable"))
 		info->reg_type |= PTR_MAYBE_NULL;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..ec4dd50d2f1a 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2881,6 +2881,8 @@ static u64 bpf_prog_hook_key(const struct bpf_prog *fp)
 {
 	if (IS_ENABLED(CONFIG_BPF_SYSCALL) && fp->aux->attach_btf_trace)
 		return btf_raw_tp_null_mask(fp);
+	if (IS_ENABLED(CONFIG_BPF_SYSCALL) && bpf_prog_args_freed(fp))
+		return U64_MAX;
 	if (fp->type == BPF_PROG_TYPE_TRACING && fp->expected_attach_type != BPF_TRACE_ITER)
 		return fp->aux->saved_dst_ctx_type;
 	if (fp->type == BPF_PROG_TYPE_TRACING || fp->type == BPF_PROG_TYPE_LSM)

