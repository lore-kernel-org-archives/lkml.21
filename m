Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086594;
	b=MRl/+hCpu5/tzp1MJR8L6tRm3v9MaAjlnZGWpgq+hIivh9kU3uR9Jqtw8rhgYH9XDcbY
	 L0UTHhLuhd0/U43dClJuV5oA3H64eVVPYdjt8ZXcAdk0nzvdKGbXmiKXS+V9Xj+B9BUxm
	 dcTmTflz2cnoCaXg21/Tl9St+r5UCHY3akKgplpGDG0ngNU3FNW8VTFOboCth+xRDnRiP
	 cA0largnNk/Zd697BIBTkrMzWsyA3IJ2jDZ8VWN5yjkzifR+OxIVZHtzBcMtMAvVsjbxC
	 MDADNjMPCFeT+6MbLhcuM6pfz1iofuFMFUarHLNHDs7kpgK4XnCeHhf9lL/uMadLZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=qjw579lkuVmrdI7VuecWCiV0+4SR5xnTksiMLjcFTEY=;
	b=SUO6NNfm4pEGISNKWhw/RoSQF2s9Bo/ewBjvWgJ4RIGPR5/nzYflXBSowxCla5VAFXFq
	 1ELft/1dJF1+e6yEjjM+DpwVvy+nGr1+k4EmAO7jUOC6Rag0ZhKp9NjWCG8mTBcdNUR/U
	 yMXTF64eARPLMJMAVuz94st5jslOfMmT/nRzdDBI7FtT7QVPb6M5hVjNieEpvJDULbrMj
	 lR9WGGtotLQxI26G3TNiEqiURYaHdtr25pTgdMH97UXP1PkA4yP7XZXYnuVC1zLwtE0YZ
	 yaJjMaTMRShX3i/3r7ZM/gP+x6Ix+laikVvYDXlcn8Cu7h2FmSHDGoOhEwELDtom6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDudsw3l;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80794606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80794606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDudsw3l
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a86637fso9610225ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086594; x=1797691394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qjw579lkuVmrdI7VuecWCiV0+4SR5xnTksiMLjcFTEY=;
        b=FDudsw3lviq+0rVkYYojqHZRPTw38rIVxqSSBm3aCeDJTqLkuT+6hAH38wy7sBlYVN
         nvZ2Q4yBdxmrEFLxt2kG791tN3GFaSp+Gzg/cefCkJhxNpRnuak8y+Wwfvm459mQ2ciI
         rIlRtDc10YnqEAX4IUQoTZ2Q/9wFfN0ZrDb4tuvUCBX/xE93rtz92qtOzSrY4LpGCsuO
         ef502iV/YZQd/QrNTSyzGFqXPrGG3kQ2I/bsBulUM6h18NdXXqKlV+uT3PeOs039ib1j
         Pab9qFn3vz/2639UG+5zLWGejnGwEhiFBFRnkgRowKjD4zHG0opPNTPG/1jdpPy4Lfxb
         k7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086594; x=1797691394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjw579lkuVmrdI7VuecWCiV0+4SR5xnTksiMLjcFTEY=;
        b=qkqvDUBr/V7aFdpO+Y5Tggu98T9UvVPRtCKcYUpjawcB9IEKCEykTz5jw/TcIGnpyJ
         eYzYG/Fa3UwmifpZh50cH/BzVU6zUGvPbUI0p7uxcw4mDlV0kQLDJCSFhcpYicfrGWgc
         qSFuUdrltOBZHTrMnGVIhH7iy06KjgLbTLdTgcwAuquWbBUkTUA8QwBiqNEbgZFi5gWf
         mhyMlvljV9XWGYV5vaIgq80zgXeZZX8RTHJQlQchEFEPVX6paBSZLv0A5x/Nf4LgvkK6
         lqho14X0+FXqiJDX8RcTQDO6Q90VzuOOquGq+6SZplNg92GTizWMyy/tGLBQGR0jVGsH
         wODQ==
X-Forwarded-Encrypted: i=1; AL+hErH8zimMsbgH9ZTDjaFAO8qG+OQ2qQt4bGRueZD+Ei2RTD7JqJnC6yPAbdeAZ7PzipwGZpPlR57UiOEDBOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLgv8L6KH/IABXfBMudw/GlMjIdAl7G2zRg649y/YajsO+BR82
	DlI4Sfjq/7Xj+q5/EeLoVbI7e+H+POmp06G5iGjOI47lGNBXVYDm8aah
X-Gm-Gg: AZFdTZfT8E5deK0YIWS1G1WgcvmCLMgEfElE2lq12b3eXHzHCEWXiSgfcjhljmdjKuA
	1Q5TfgJb22fu9nSWrKxyLR13yVx8LzxoWyGFynLdyKotY4jMdceqHFLb8VQ+XzwEzH3ot1Sm0fu
	0zfNPsBhmMAB2v2ayIXlJXf7twldSHAQsahCBg8lVMmG5hWC7Az6OQTleVNgghYMz1Gpnm6x474
	yVNwC13ovjO9yrbwGW9CTGG+XBMLqHiFtQI5QKAcS/5dqQJkg5uJHK+Ii3wm64hI53mEx1feZHs
	P6HZuocTX3fUDgkrF8WP+sQ/PrIbN+XUwOpm+VooKCczTDIRW5ntxf6QWBOg7610rc82s1ss+YA
	6fqUWrkS0aQml0R6IGC0fESEdbTAopl5mpyRNn+W71opSu545p9cB5pZIKzjoTLSWOYNsxrv4QW
	C4M7lGdNBqkOtvFBEdC0hJMQ1MWlQwdIwYrLI2Zr7b6xphYBGDmpA0Q0lN8dDh8VnQivKU4yYqk
	LRfyuIU+mpeG5NWvmbYE1pfGsdtGG33m3EYya/z1/GuBnHd/4fcfGNh1a1t31Xp3UuX+O5bBsCH
	E0nWgt17owvbi2D3Wl2Lxc4Cvp+n6n0nke80uyeMxBEvBkdEV+rAFp6E042Ul2OMfVVADN2HB6z
	q7cPyaH6GUi7WZP5IbBlt6YcqLtSUReuilYG9qpU2jiAN2A==
X-Received: by 2002:a17:903:22ce:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f49f5fd2d6mr16000705ad.62.1797086593877;
        Sat, 12 Dec 2026 06:43:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:43:13 -0800 (PST)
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
Subject: [PATCH 3/3] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Sat, 12 Dec 2026 22:42:47 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-3-4b0c320f9aec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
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

