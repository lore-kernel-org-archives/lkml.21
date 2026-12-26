Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798261300;
	b=CBzJ9lktv04+H6IJcG5tScm/E1owbFbK+mnFo5REQTfFM7dFSsPrg+DrYYsNIgQdURev
	 34XW2Iml9NaBhqi9vbhGoX+N0qqeoytLKO0grsi2DOWOGVWBh8fTit7UHB+9Gm1NtXr/I
	 3lHSxTZiKgmaOv7BHNotk8LX5IcOuVySrw4Z7XB+BhS/x0cGpbpxiPHeyDVY6tNxYfZwQ
	 yCNdLdP3bV2r/wnLaVMzw1P+RNNLSbcuNikxhTDcWV8CpvB+kpIdtgk1BACXIM4pFed7r
	 DlEtG9mgIDiXWBjDIjY6mirlR+44FopRC4KOg1HX/tf3zJvRixbkquyjf4paNMG53IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
	b=BUPJM7h7qJODyXhhE7+A6jSyBng1WrLUXfqmR9gm6BDEP1co9aA+3psoqjWhr9yUZrAC
	 R6VGn8Gmz3hyM8ABOWEMUwMsUw4B3CrG1Sd1YwbuPcDyaAJSnsmiJWJM+vefoP5GhSVdo
	 McQZi57QHqimImruU7lRhfKBvFxhhgo/vli5TIugNSryqLXvDjAGdG8yyrrLAXWMULTqn
	 NbTOx9dX/IEh8cc3fo5YL57HmEThf4tdAXtTqxV/fyLdNyeARI2d5cDjVU0/iNGvMl5kZ
	 ODEcFsrmGbNs2WkD3wte8ueI9ciP6m+/EIfnOts5owAOHiggMzeA20OqkDhzPTi29rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozEqF5nt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.68
Received: from mail-lr2-f4.google.com (mail-lr2-f4.google.com [74.125.230.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413D2606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozEqF5nt
Received: by mail-lr2-f4.google.com with SMTP id 38308e7fff4ca-3c2789ca991so20555271fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:01:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798261298; cv=none;
        d=google.com; s=arc-20260327;
        b=QKGozzMzbuBDLMscI6irXjmPuCBQfQrf72teyjvPZoP/IuaGrHPJSMfji+8vR4DDl9
         +/VGt1kmiHdEXXRnU+vAVHzEfowa9zM5vsz12FB3W3wzJbFHljFD0zv/kC0uXiojC3j6
         IerTE96A3grHUnGM1p42zgtGiOEpT6QDmFNdHHZW+Q2JbTPiMzSVAdPFIMhWdVaaHO9b
         7cPg4wRjoCJN/sK2Zv7Etv9mtvHbmr7NEdS7VqQold7ZkS3BmeCvOJyukDyBS2yxR1CR
         edH9xoeQMACrfQEObOQbQ1t+NwszGntv7Tcn3/fz8pzieOXGIybOOQWoc6kC4JV9Rfge
         N3UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
        fh=Pl/mc9ymCAKbXGMVzLdR2Bhg9D7VtlSd1S90HTYZSxY=;
        b=IM2S2ugYPIb5gNJn61fTC4eTayoN0yHtFCHjK4HN4TiBmAL+Z6qJKx3sIeWZBKkRKU
         T7hBwfxZITcDjONghdOp0PTbrJyrKZVx2J+Ps0bMqj7ub2t3DGvUWZfDFv/TEdqmapvS
         44O1hi0byBT0RxRuHymj2lKN78C8XBjTS33aFU2RSuV4LRw4TTaSKNuxRn/YiE9F3Fu0
         CDq/86MYsfJhjPTX9BQ3g0t7Sqr795caIX8gohKoHORAfT5QMYH+vn0l7G9735k8JBeD
         XmeaPLKyCY69uDR9mkIuQEq1NzAr4DfCgtR+VBDSY7s95NU7Jh+89tw8ZKR1RrpjWhrW
         KpUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261298; x=1798866098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
        b=ozEqF5nt6hc6HzZFK/gkgxzq6Y9fDBZFBnPBovDHO6021tSmByktDmjSSY8zDQjsaP
         LF4eY490guW1cU8+WclXP9cOfd2+mK4tBAMmmrSXPAxeCBIGX5zufkNoKAqww/l7NUmx
         z7Nid/MaLpkeW3iUuLd5SerjHu3q9YF0xrlZk/us65xiS5IEQC0OSb5wS0POSiRXBUfR
         jznpaGyySCeNyVKqf9YFZwA1kX34z3JBw+/9KmulBeNDgus3YlxP+sl5t7fFc4yC9lIa
         V80AuWFDfjkChmSwi+2snWnVAiFstJvkP0XuHEQsOulZzdaVGK07CYuL6Z+fhE9Y5TFX
         mteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261298; x=1798866098;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
        b=NaobqR4HAKz4FFQ7IqGJVLS6wFSTuYjx2TvjuowvpC8H0LxRG5f2Zp7DuWHPM+qam8
         hNET/bc2EaW6XAgjz/2hKlW4B2kvJLucPKFZGDaeMUHPx9gKZoEDFIPtcfpNdmVKwEZw
         vfG2cz6feLyGZ/grH/dsTChzgC4TqYV+SU9hirbflHtSRiJioitZY+xGByRIZzwK6pgz
         PNWKIIjnTkXK3Wh95ihpcRZeANsNguABF3dDaGDlsXS/BhjkYTKn4tr/Fk4KRuch1Qdj
         zAs08z6B5KVujWcjZRIBJTTOCoZinkPCPzR/i76j1QqXjG5WQMolnJd5T2Zzc/vJG9hb
         JWJw==
X-Forwarded-Encrypted: i=1; AL+hErE9kO8AbWpVpebu3mcqE7mTtawI6UNkldB14pm2H0dpMIvz6BmsMCYgknsCYVIdFw24t4pSJfz9mnb3PNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzAgBrMhWnzFKQfN05BZ4g0lb9Qhse8TZ3Ma/Oim94ptHH8POL
	3y4/Itju2xVCCkXUSqZCShrnPbCbX/ZfxKedH1PpPlmtiJgBUqA1jxxsQ3x90+XkRDikFyRXPie
	pwOF0Ai7fVQaN9peBhEQOSBUvkNGqs90QvmDnmJPX49qSUFQ=
X-Gm-Gg: AZFdTZey6BW3ixCsmrxweuIvtp2Ef0msrhrO2Rw/yZr+D8pqXE5E30HLeI78jqoEgk+
	6ofMptc/nAjuImkcyIbpD825VJG0Ktb6w7PlGLdoewH5Liqb9v6OguOinsm6p6lCxNaIVVO5yUp
	Zw5Z+fQAv72bWhQzLIx/GtD7K0Fkz40rO94MLY4lKBgDUy95p/Dv+Fs+KK0AniNN/e0lLuoiOY4
	vcsT9K9AVNaeIUFLLSoQAs7wkSHs3FsNrtnN9a4hf1B7o0/7MSP3CFX+7rGCuwhxYgAg18uO4qn
	t5qL2Fbiy51rR1wB/Em6MIm8QNQ72cfw6SnThFxsfcHM1qBc3KGNpy96cpSee24j1CKlRnvn4MY
	8uCT1D+0LQi6j6wCgX5skUpxZob+CZsQFf/uwDqh22hW1nISALKfCZgbwiZ71mEYZXrqVQishjq
	u/5hJyX6xBMb6GLEKRIpz2ssUzoB13lHHdx/2LAkqgPjJlaCdp
X-Received: by 2002:a05:651c:a10c:10b0:3af:f419:970f with SMTP id
 38308e7fff4ca-3c254721a17mr19025651fa.23.1798261298239; Fri, 25 Dec 2026
 21:01:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:01:37 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:01:37 -0600
X-Gm-Features: Aa3M54q-qzaD9mEpEZm5e6GnwPIgANA9WvNBQUvwol7CVXjt918-fj_-ZOJfx28
Message-ID: <CAKoTxXOxxhoyP4WLdRqheXURumq3nq+uMaxd6NPfLzqJmnKpVQ@mail.gmail.com>
Subject: [PATCH] bpf: fix NULL name passed to snprintf() in iter_destroy_kfunc()
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btf_name_by_offset() can return NULL, but iter_destroy_kfunc() passes
the result to snprintf() as a %s argument without checking it. With
W=1 and CONFIG_WERROR=y this breaks the build:

  kernel/bpf/pads.c:223:39: error: '%s' directive argument is null

Check the type lookup and the returned name, and return -ENOENT if
either is missing.

Fixes: d8ce9b3b2a37 ("bpf: Release iterators and dynptrs in landing pads")
Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 kernel/bpf/pads.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index b7cb5186fd8c..cee2a58f9c14 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -210,6 +210,7 @@ static s32 iter_destroy_kfunc(struct
bpf_verifier_env *env, const struct bpf_reg
 {
 	const struct btf *btf = iter->iter.btf;
 	const struct btf_type *t = btf_type_by_id(btf, iter->iter.btf_id);
+	const char *tname;
 	struct bpf_call_arg_meta meta;
 	char name[128];

@@ -220,7 +221,12 @@ static s32 iter_destroy_kfunc(struct
bpf_verifier_env *env, const struct bpf_reg
 			return -ENOENT;
 		*off = insn->off;
 	}
-	snprintf(name, sizeof(name), "%s_destroy", btf_name_by_offset(btf,
t->name_off));
+	if (!t)
+		return -ENOENT;
+	tname = btf_name_by_offset(btf, t->name_off);
+	if (!tname)
+		return -ENOENT;
+	snprintf(name, sizeof(name), "%s_destroy", tname);
 	return btf_find_by_name_kind(btf, name, BTF_KIND_FUNC);
 }

-- 
2.56.1
