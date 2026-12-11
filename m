Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994474;
	b=iEgxqbsk+cJ35erNlFPYbjPsiNonCqZlcIQHzKmC/De3lVXljbFtdm9uMn2Kg1Z9W6w9
	 Eh0IQvulT5l3Jwvwc9Vi2PlEFKieSQbET0xjWLZ133cISgDQwTyiCluFoP/44Q9J0hT3A
	 81c7Ay5YgulhpsW6+xkLAhJ3vNZtDUr5tBHxDGi/ylfKpR6M3NDtkOS3e7FL8wNB+IMB8
	 ur6MjWsGJUMRwYJtdhY1taQmWd2Ys+AhMw7Xmbr/bo/Jwb6mT9A/nipL2K/P3IkEgwG1/
	 JQo6dJVi2Y6X9uWV3lV7W41Cljz4AzIeJP0Xee4f5xGQViod7iik287Ho9dMJtwVc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
	b=bMJAyAyDHL1u94kMrOnZRiI2zfdVXck1W34FWZYYmqSFrsjm6NXdQHQfzq73t4MAbqdV
	 QJXBT1Tx6bzBheO2OJ6ip74c3W06RauVgRc5aVXzHWvabBxDmXL8pbVKOk4LwdV9UQg4N
	 0OUK/EiuLFAns7+fTyJcH+Zxu6TQnTzFc3LM4YMDGORhBGMP6rJ4f83cS/4VYlNUMi/9b
	 7NkmWQxdwmoYRg8MZApcRHPVeRotKo+TKYmhVWSM1ZEjGM5RURSPtdI3G7FERv4X0ISzx
	 rJzj/O71suq/rgIF2gkiTYhihzJqDyfhyq7rPUhob9Lvme2PMWH/+t2lOgfJT915VbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsKbfncX;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B15606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsKbfncX
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so575651b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994474; x=1797599274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=VsKbfncXKZ7/lRcNBi4xS9raMcCvPove4GOplNlSD+4IHDxqy4rosbfYz0CcEDuM4Q
         sNLaFKQX2c8HF9jWDlcWJUH9gnrh4tcEvUU+nwJJpwt1tf42+NOL+KBtKedXoL1iZyXA
         uUUsV+23c49cvTHgHQ2QOVtMN+XTYOC4BRMqX26Ht1pIoVP/9W2ogil72Qu1UXAng/T3
         tvSDVAHjGLDE+WAuDdPXfE9r5qM6fy1/cFY2E0nBqpArrbAi2ACO74xyawpb4JBKg06c
         9ADI6tiqshF6Ia7eI9wp2IFz1aVVEaPC4A1xJrNyDIN4y05hTo0veSv2hZJOpZ/0AsEQ
         6Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994474; x=1797599274;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=bMW10PdxFOYVDtTCOyi8fYIqv0tdQd8tD06rjD5qbHVcJM3GwyZWGEbLekfjcOSvdl
         ygcXdXXS67PE8koGH/ItMSsRP70xUBqqjX6wDiZY8LP/3qbAjJ1QpWA6KPh7Rgb2516Z
         My6a9l5IiiSbVTxoeDAkuLqAU5ITmqVyPTUsrBvCWnMMb6k4ipCh5gDTO5JtakhKZIU6
         kNZTvLft3Cyg7snfd00K/hmUZg4s/kqdT3AOfn2ZaNqhdv41WMjFWmUMWRZVRpjSX/Yh
         RDF+bax7DISzPB43ZU00Jpv8HkFBqK3ShWcI8b8FKnxtVjdTJwRWwfQNJ2SqahUje4p2
         LN6A==
X-Forwarded-Encrypted: i=1; AL+hErEO3T9rlB4MulYH6x6sJi2ZKA4rH8i+LVMZ81sjpxEk1Mh+0S32r38Lf2YElVwHMhL90n2vrU0dsk0jSm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkwtEVVbpZJK2IN/ZKfLWlAaGjCU8yzp74A05Odf+iQWsS+jzn
	/zGjCKnBw+Chig5qZKO/vc61bm+raCOCmciAjW05xtirHg1AngfX5bD4
X-Gm-Gg: AZFdTZcCFQUdGJv077lWpcPKYCqaCkj55CbhT8yo28Tj0jyKOqwiX2IppiK9MgATO69
	oCSDOweNkHsGFEvLhMXF3rfzhemi2KKXrh3eD44xwu0BTzX4krTK2Ecfa8HcKn7yoPrmZNGqICL
	lf/7S0kX7oNea7BE3fSDxAT8+dGqtP8urwyZCr4q05BI+wmACj+v/RXv1ZgtI6pmgi45oQZhkeg
	VLy3bsXk0zdQvHLnou/aQSDa+wy2gBfmFcHQVkf9b78HWsOHGXIfYeOU2mQliZlQ7z10UfOSrSi
	N4UbtjpzRNVLieMF/Rz+XXPRD4O9wuSEAYEv0qTU0jWIBjuXA7ANAyeYDdfJOpue6I1vgUfYCRU
	Zoz3LPl1vw54Z1OrFg3ZiETgtFfgUF4QgvBI4cbXpyO7pEbN/pywi6rjuUwhcjcfPS79PEe+iZC
	zaLdqA0GZJL1wxJ6HSRXDRr4K3sMcbTLjoweggIIQ0AXkudYRWEXfw8PoULWJvnch7rsdicnCen
	R4YmC8F5rwvnaVJmAkQ/d619iIVUS//mr7auoB6f5t7E6Wcw9MK9hBPiLBoXHzDem1d3lXrn/8q
	R2PCog3sfwp9Xu8JJPpobsSXi3T+ZwTzH7eqpiipLOB675aABt1/M86Yo2QIMS28XYYL1zW1pFe
	oH/hIaKURb/7OcxMZALhoNjHJAA==
X-Received: by 2002:a05:6a00:10d2:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8e7c8c4c363mr2968600b3a.37.1796994473660;
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm1767001b3a.43.2026.12.11.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Fri, 11 Dec 2026 21:07:42 +0800
Message-ID: <20261211-binder-review-24-v1-1-e6503ff49167@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261211-binder-review-24-80f854d97bc7
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

If prepare_file_list() fails while delivering a reply, Transaction's
scope guard cannot notify the waiting thread because reply transactions
have no target node. The reply is discarded and the thread can remain
blocked waiting for a response that will never arrive.

Write BR_FAILED_REPLY to the recipient's read buffer and end the read
when the failed transaction is a reply, matching C Binder. Retain the
existing scope guard handling for incoming synchronous transactions
and the existing cleanup for oneway transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0024
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/transaction.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
index 48ac942bb75a..bd93a1393c60 100644
--- a/drivers/android/binder/transaction.rs
+++ b/drivers/android/binder/transaction.rs
@@ -670,6 +670,12 @@ fn do_work(
                 self.data_size,
                 self.offsets_size
             );
+            // Reply transactions have no target node, so the scope guard cannot report
+            // this failure to the waiting thread.
+            if self.target_node.is_none() {
+                writer.write_code(BR_FAILED_REPLY)?;
+                return Ok(false);
+            }
             return Ok(true);
         };
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-24-80f854d97bc7

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

