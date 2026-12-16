Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385308;
	b=jhfWz1mCb5WdOQ0RdJ+K7verVMjvW4MsBAU0o2UnKpgxlF17KM/J6z0EUHf7Wwd1EgsV
	 j6LtXdoI3dRLMucgwgixegjZ9hH+sIrsofsEBqdv1j8LnTIr0B/FEARBC3pyLL+t/s4u9
	 hB5eUCTQIab1Yq5ZrKEaJIPtcLfV4/hQzlGzYym+rBOOk8V6Z5+pI/gZFi6DB35fIlM27
	 xt70dUJsQ7sPSQGN1g8I+Nv94naA62UgVdsv2ht3Ql018NXt+JXr6ETmF+H7t5BIQxRRl
	 Os8ZAd5Kh5AeLS9xXuWsaUkE1aqXC68wWD0gjTrukexj7giKKAcekfR4dkr9T51Jprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385308;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PTPf12C9D87VdGM8/8MBeuVxfwcUWSAKWL20HF27TMI=;
	b=MocXG4vOAOha1xs674htwQplXY3rib1w3tL9UYTzA2OCzwfU0QErouoIHZ9a/j0Rb9jd
	 NF21/Xnm6TlUY3niFA4Uck4J9pC0MmPTn6jrmtbjZ5CNmMlg46eH+iKohyP5B0puZeCJi
	 sIayRyxdTJeGG5Rvy9ZhRTsqLpLkYoaSqNyQq9gp+wHuNTa9Xt29y+XqoB9+GCfYOUvUb
	 3kLxHAf+n5Q+v6Alu+a0QQUrmraxhkui2Fstjs07bLaqJp4DNhqFScGa3Hnbi6z4c8kSB
	 7D1Lmcx1H0AnqVZK6ojJ76HXmWDeVj7XHrwXXCeuU4397qBIX1oEMfV1sYHYr3Gunig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D1F606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D1F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c96db5e9aso147038685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:41:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385307; x=1797990107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTPf12C9D87VdGM8/8MBeuVxfwcUWSAKWL20HF27TMI=;
        b=UB3pFUdi4o0+6tQsOxh5tvUICfcNgeuMFnYTA+sj+1FIqoQaJDCrpGqQye0AGM0+pL
         66ZifHoUWhXQ+FZC/cIcjtUhONl9gOq5H0C8LGf6L7yTrRH1Q7xKNFKHWfy/FvVOGTQz
         kWxhLRhJE7/MKfdsPq9VdSSIdv+xwjhtbVViaRCq1HBO1wJVxaJPyZSFA3awyz1AWqvG
         zK+iPQ/QfeSHHo58/8KFeXnSa1uFIySd2SaNr1bSGBGTi/meTVFpy8Rl0XfDsGtg62Lb
         rg+Tlx6dgNIxIEqizOJK/1kBSS/ykkkdBXG6yf0MOeoDEtPp01ujUtW7ZNukMT3wzhD4
         kK1g==
X-Forwarded-Encrypted: i=1; AL+hErE8t70qjB2NZVU4j9NTquNB5Gk4ZJZFr9zAHN4Pnd1H4JM0LJX9ILki3P1NFTSwNrpQP/28l4c2pKn8fcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpOxubKUyeEFcHzdtTxXRcVnpDS+c/qaKC8F6O/3VCaFiGxim9
	6o7uklSqQUHKtifwu7VUod9MMq+h737g2HghtJdpEzxJVi6CP3T1/vIO
X-Gm-Gg: AZFdTZemiP0uo88AqBBy0ccupZuuuCUQHfaCGXchWplFOtgmNJISr/PajgvsBUISqDp
	DjZIOGRE314inju/fkOTjNWPmxPSCOH2RK9CiaXMTbw8lT3cMgijqNjVk2gBeJL0ly43DynrFXn
	VF8X4ocAQaB9iLK/SW2Go9bNAJDfBMh6BnrJcrr78f1DidVNtBGPTm8GP6d+oruHwk96q1LA+V7
	MxlpDglNXlpiqafB5vkm9iEEeKxmPqtNnmE4odLnETP2tp1l0uHSWBJotSU/hZfCVD6qpCtJe1a
	4Yah0/T4PR/n5yKl9IK3r5hdo67wQIoOJ8efP+WaKjvYBB0DZhWKgDLlEUp6koK55ks8P1KGAvG
	VL6gzxpKPTL1d3O2eLV0Iy43gRX2Qlsq4H4wf5YJ8L3/1Nv1tdMKn8i43QHbYIxCR3HfNs/gegS
	cYaaBx7MQdpwq9KCB2zE2V6B3dk1TK97dr5joVNWKDr4E3y+fVkhq0cEetl5w6PWmHe+IMVlN6Q
	yC7DwKHmfWkNY5jX3EqdoaHgRBQKHYOgFIs1nIQoO1CkOUm7OEdQtCFtQhTN6Gz7PuUPZqiKR15
	LELtndfgQmHQ1MC3BiKOOgQ4d07HAxRZiIaNtmDa0jUHMspKA/WOFDwaz58iHQJnz0MOPQOtRND
	rOAZC6SUEWiLaNMCVv5IY1fvF83FXfpgIRXxUJLEY3LEEdAHyJ/f5AHp6WE4ftX0lR5LlWI9gEg
	==
X-Received: by 2002:a05:620a:1729:b0:94c:8daf:e8c with SMTP id af79cd13be357-94d47cfb5a6mr243166185a.34.1797385307144;
        Tue, 15 Dec 2026 17:41:47 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm75654385a.33.2026.12.15.17.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:46 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:08 -0500
Subject: [PATCH bpf-next v4 1/5] bpf: user_ringbuf: Handle position wrap
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-1-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2799; i=tamird@kernel.org;
 h=from:subject:message-id; bh=lHLIpEvgO6Rx56Ol0h7bjxFS7T3zyWEm/k08L58h0lQ=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKb/yNtSKZDLLe1d8//vPbrw8axTq/Nq1x2X5mvlgGG
 3/CpRNtHRNZGMS4GCzFFFkSRQ/tTU+9vUc2891xmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHQMeYgYtTAKb64E9Ghs+H2Nf2fy8rrp735lXylITr6ZHNjo1hVxzt1i53mvFA6TLD/7K9xwL
 T0jw+FvSp8vRoXf2oPp1RtNbB7sVx8SU8k5658wMA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

User ring buffer positions are unsigned long counters, but
__bpf_user_ringbuf_peek() widens them to u64 before comparing and
subtracting them. On 32-bit systems, producer_pos wrapping below
consumer_pos therefore appears to move backwards and permanently stalls
the ring.

Keep the positions word-sized and derive the available data with
word-sized subtraction so the arithmetic wraps with the counters. Treat
a zero span as empty and reuse the distance for the advertised-window
check. Validate sample sizes before rejecting a window larger than the
ring, preserving the documented -E2BIG result for oversized samples.

Fixes: 205715673844 ("bpf: Add bpf_user_ringbuf_drain() helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/20260614020552.022A11F000E9@smtp.kernel.org/
Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 kernel/bpf/ringbuf.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index f3c16a464c71..ebd8516dd082 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -748,9 +748,9 @@ const struct bpf_func_proto bpf_ringbuf_discard_dynptr_proto = {
 
 static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *size)
 {
+	unsigned long avail, cons_pos, prod_pos;
 	int err;
 	u32 hdr_len, sample_len, total_len, flags, *hdr;
-	u64 cons_pos, prod_pos;
 
 	/* Synchronizes with smp_store_release() in user-space producer. */
 	prod_pos = smp_load_acquire(&rb->producer_pos);
@@ -759,7 +759,8 @@ static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *s
 
 	/* Synchronizes with smp_store_release() in __bpf_user_ringbuf_sample_release() */
 	cons_pos = smp_load_acquire(&rb->consumer_pos);
-	if (cons_pos >= prod_pos)
+	avail = prod_pos - cons_pos;
+	if (!avail)
 		return -ENODATA;
 
 	hdr = (u32 *)((uintptr_t)rb->data + (uintptr_t)(cons_pos & rb->mask));
@@ -770,7 +771,7 @@ static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *s
 	total_len = round_up(sample_len + BPF_RINGBUF_HDR_SZ, 8);
 
 	/* The sample must fit within the region advertised by the producer position. */
-	if (total_len > prod_pos - cons_pos)
+	if (total_len > avail)
 		return -EINVAL;
 
 	/* The sample must fit within the data region of the ring buffer. */
@@ -782,6 +783,10 @@ static int __bpf_user_ringbuf_peek(struct bpf_ringbuf *rb, void **sample, u32 *s
 	if (err)
 		return -E2BIG;
 
+	/* The advertised window must also fit within the ring buffer. */
+	if (avail > ringbuf_total_data_sz(rb))
+		return -EINVAL;
+
 	if (flags & BPF_RINGBUF_DISCARD_BIT) {
 		/* If the discard bit is set, the sample should be skipped.
 		 *

-- 
2.56.1

