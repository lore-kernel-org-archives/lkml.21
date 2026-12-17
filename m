Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474016;
	b=UIoGMUWXh4XKVUq3a4wbPZ4RSL9xvfIoBDmI8yXKRL7JcPNGsvKIPmte4ajs+uwJ6WdM
	 1fFQX3mci9LtXpCGXRoQZ9+FFwQEsFOXHzJK9nxglztL402gqvagkT/hLObrzza8sNccn
	 xVC7MCfsZsz9ynBqzHIv2d03Zj6hxM0IkNedvgZKPDdMcskK0cDdgFM4zgkZloSg9jcbd
	 QZX9c4oKXK9UVXYxAASlxU3/fi5vFI2nHH0xfVX1F+0b2QDr26PdtX/bCwiIA+Sa93y5G
	 72i07KABfFY5wE+wYbrYNTHuJIxvIDgzUeJO2zGspIJnaDbhMhivOHseg5lHTZNk01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=TSHX73GW/T0y4sBWJR3XgE1CE1xdJlTDogIA5gH+wWs=;
	b=SBF4QGZB63YrIKJ8C9s0v6ZP2VHRGy3jTl038JB2gVgNluwRhQtZdaPZi3GmTKlDShPC
	 tL8cH9Or1+SjAAkaQtNZQyvHF07IDD0esnOwNr3LMSLEtsZ1vNLnv356JJVnsgtiQifQN
	 1kEMIa93Wv9Gsh5+V4pNMpPgzWYQB/6tY/Xyt24c0I23blesMzqGYBOVwzEzFv3ibKOC/
	 U3nw4Di6ZPqV+PLyVyejYV5abDlhDz+YzFRkm1qp2dCwtqJx33pCD2tH3NDVSSzpB2q/7
	 jweR0FM3yzExrnseVFhN5WYFnXhKShgu+EK9aFzxoWiji3pZt+NRFWXQ3bqF/sRxIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8oSk6lx;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5579F606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5579F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8oSk6lx
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f066274caeso1403985ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474016; x=1798078816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TSHX73GW/T0y4sBWJR3XgE1CE1xdJlTDogIA5gH+wWs=;
        b=r8oSk6lxQVQ6AKuQufjmDLrIw9Vef9HKIkqfYNnHoc0SU7r8cSzuigcKrODvLlke5/
         iLklHy2n1UTrWwpIpIzG4M7ITkctwnWfmD0pxOj3KL++v3EvkIzPSgXn3k+vU71MeswH
         qh2c3ZAaLP75c7wey3KZsIhHZw/PNSbtSlfG4rEl7Z1Kc/p4IBBwnZST78fhKLfKmVGK
         O48DPqGbTjT1uH+9iMWeqHSs9cYnkiH7j4+w9GsPipl42EbKRRMBNtNywfJ2o/FxpLzd
         R2l+sExJNktjlbtb2y9wMoSzwxviIQFOMAJrqyWkreE3PNzl6gzUI8ujEOO3BydjtiKF
         a5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474016; x=1798078816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSHX73GW/T0y4sBWJR3XgE1CE1xdJlTDogIA5gH+wWs=;
        b=VUUfLhgsv9qocOImezh3J46AOzssPAan8aUbWGeej2hajTpETgQiaTDNz0lbHev1E4
         rR7zjUztnFaCFL7bo4kqqkIITXK0nfFJ9mse/Q0JMCfnjWaPCHoxJinINqe75cn76r0R
         wbmFxcj/SSlR1i/O2w2jD+JJIWirphK5GfyegpvgXKcuF4IIBPg7Qj7eMlpVedlUOIEn
         Kni8VdP1VJUTt/gsIwPFQeOz+Sbiz4NFw8iYF4pkfg12LRRC6ZEboBE8ADBiw7O7nlDO
         LLpa90TC7Jx8gE5vhVy3arfx4yHy1eIbVVutPFEWSrguxMkgRuFtMnGJyI9vCz82iOxq
         cKtQ==
X-Forwarded-Encrypted: i=1; AL+hErHvIgBxoAql36hKxGC4q3xQwuEvMOGaRHnU1j/98hPmJpvrb9r4dmMcNOwY6MAnmCSul9vbGDs0RT5adJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkmFWvAKxSBeJVjlDmt8PnAZriFYSq0o9LhL3coCXwzUCMj1m2
	s5n4SgtWk3Tj4pftPJlsAvKe41o/jB4ptT6+XeF0XOC0eNl1laJB+3LN
X-Gm-Gg: AZFdTZee1cHEB6OJa/9eVWv9NRFz7C5Z/CwsWhvlvnhT8uGESN9CzjmVj7JFpaJqdwl
	HvUW3W31CeI68otlvzcXiv6BHyKx3OIhujRXaaoYvjXIRZtBrw3+rA8RFOeQXmWZx+6Acx8jyvd
	12388PK9jOCbItWm7kCKj7wUNgpZ6jF7M+4iiL9bzodmP2iYeeYCmJU+fUdKG6mNAUE6+csRWMm
	OZy00ifUtCmI8HY/veYoMi5msxWs8+qpJ/kwg0/g15YQF58XXkXymZ/MN/yAeXwlncVjVqDMvjh
	LFGs9dnSvZX9OOFXn4KlbdJgdz0sRMKqClZ8xurMU9r1VFxge1AcpNgJcYDz2nhx/tfspEPPWtG
	SqCFfgB18g6sBLJZxQuDEjnAu7dqClrVs6qKnDwvEs9416yrSOr1Z0HWZZlaaEXD4hsHzls7xPw
	hjpzmB9O71N1FFIXi9g+wg5cTauFw2H5C599ZNy9M6CPmgW50HQiNnZCuG8Q8R3a5Am6mE38/GP
	x0fqogjBt8bIJCwegQPzke79XcvDhnPTvcqDQyIBYfpxaIqXik2ElQBW+MVJBLBb8adzBVyO77/
	Wcod5PNNNELfdSLu2PVl3raxkQGQdV21G0sn8Oyo1s4fkdpPEyb5T89LGophAyAr3g/iF4I5a51
	1SxdErVEIuw+x0/znOBtOJwJlZ7mb/k+AJfedUfmCNtdp2MY=
X-Received: by 2002:a17:902:e851:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f548b6c25amr4052215ad.13.1797474015553;
        Wed, 16 Dec 2026 18:20:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:20:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>
Cc: Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Thu, 17 Dec 2026 10:19:25 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-3-c3e885630874@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
References: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

If prepare_file_list() fails while delivering a reply, Transaction's
scope guard cannot notify the waiting thread because reply transactions
have no target node. The reply is discarded and the thread can remain
blocked waiting for a response that will never arrive.

Write BR_FAILED_REPLY to the recipient's read buffer and end the read
when the failed transaction is a reply, matching C Binder. Retain the
existing scope guard handling for incoming synchronous transactions and
the existing cleanup for oneway transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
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
 

-- 
2.43.0

