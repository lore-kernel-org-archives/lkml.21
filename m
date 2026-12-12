Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086576;
	b=oQbONiU5lUwIk+lG2JG/LVbIEUPyP5hmgfRsU8LrgjUSGBxYQj5N8JV673AN6K8JLaLf
	 zldvTQihKGDElntT9PcVC0z7tFuaNf6lRXv3p6ibr8d4uCS0XyM1sUJ98HvWYfO/qLLUj
	 +RpoipjHldEJKTQ/Uw4YLLFgyUf4GEN0R/LvDDaNgZcsuy2NW2GUdd3hucmyY1AWpihoh
	 TQbAt7wONE+89a9klPOMw0skvEVBqm+S4PHXJVbVOZyLFcBqJ21H1a8EGy4MiooK3KJDX
	 7U/qmNiXOVuwMjCECros6Mj7P+r1CQi71g7SgoOZdq+Z1hoSqi6xtJeCaixWGEhyE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=EUwNZLKlEW02kmM2bkFY3AxZnFIacJLn13cP+XFI3eo=;
	b=Qi+CkpSDYCauNPN8VsS/Fquf8OWos98Y8ENUgt5i0Qmn01iswh0lis1opmtpWNPP55I/
	 pOLaq7HgvsRfglWEv73rF9qL8eLHBt3DRK3pnaYw5j5UJF6IWsc6En0DosHJ9/TQJkkXG
	 wnoZtZ+KN6lpCAHGOR8Z0frsxXAbiNeYZ66AOJf8WWbr02MIGiz4819wRgERUKIzVO661
	 QTe+UZYhgKw51GnoaDPU7os6UnO9dEJ7Fpx6dO86bOKPVyBaRvRXjkyLKpo4j8SiWcQ+H
	 TWUt+af2QvxvNcIoB6WMGJTQCI9JGzFgB2peXRJh0ag+PlaRc4eW+4rUV9sFKA0e/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9E95CkP;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC03D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC03D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9E95CkP
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so9721255ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086575; x=1797691375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUwNZLKlEW02kmM2bkFY3AxZnFIacJLn13cP+XFI3eo=;
        b=m9E95CkPSRNB0UfLPfARxp/WYTz+SbxFI4HJy3zC1rK8XeSS/GAl4KDtb1jOSnMU5p
         Sl6v3Sp6VtCqrqlJMz132jMbZ9rothSVc9JchJQ/vYXGhWC2NfLqE62knygTLnQh2msC
         7KZK6GyDt+HlFyjskyRTOtnrOJPuXg25eLS3EwgHIggR1oaXOk+YQhTPz03YfmLVhVWJ
         3mZJwZecjEqBFlAJZvj2hs6K1kYTXGeMqxcYV/FSAxWX5X+PwX/dXAd5TCEcfxvhhLv7
         u/TdqRsP3ffxZtdV0IuuEVCg7IifynlNTkoxBiKLdmQn/vzSIyVOKGU5J3mJLIA2lOMc
         SoQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086575; x=1797691375;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EUwNZLKlEW02kmM2bkFY3AxZnFIacJLn13cP+XFI3eo=;
        b=EeVtnzXA1OqC/V21Uluoqbn6ztZE4/PXkUSgZYfZ2xWtDUvmR5WTw4dYWWYA7FGkH7
         Ehhmmg9fMseJEgG5PVGNik8dROB7/q0AYgXp1uMPtrl23k4EZOeUxpDADAbdB08tE4Mu
         BnOAsAjzd/1JEv39Y/bm11gy/l666Omrnma4OV8qb6T/PXmB+klIP3o5U5stOKmJYUPK
         a8Nsu84ltYuvEF26QkHU/0nRDm+ko7qgXiWS13DK64BV6hhuwqhGzMA40P0CKR7SAPDR
         TjBO10RkBkOoE92lzEKBEhWKvsqQ8JpHX6mD1QcQ9SCD7Eu8ZzTBP5UJo01VgphUfS6K
         9NzQ==
X-Forwarded-Encrypted: i=1; AL+hErFPWo1NXIdXm4SgUg4/S+q79v4nzC0Fd2yhVMPsCFsgrqTtFlXl4NaPDNdu/OvzCJFlKf521v3sjQE1MLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV3hoz6S7ohzahgio8YQV97EB4dCLI+MfI+7r/PyMFCn1U+I7M
	wRvCLIJ9FDUo4tOPwMIw7tOrIqdB5yQycBuVM0vn7fEx64IOdecODYSx
X-Gm-Gg: AZFdTZdkV7gsHyFoPKT7pRf+dfUHXU7GomwTO580wAd+Eiu7JN5/JTqfHJ58iQ0pOE4
	/ztP7/HHyA2lZkdkqAJLTQAiKvTy2FrqqCgr61TN6oaKZxeTGgbFGNpYnLDu4WtZBQwWBOzvCHC
	jJ+zIyb8a5dDP+KKpHSnUfmNVw1Bq2Qzhy9kw5diMcnmZGVB7WbFhFn6dCT/PkMcwGA3DAVGaXK
	CbCNY31IvEwLUUMuJbehtdumtOGVP4/2ywbsUKVyDX9uzfbj0/wQnldXZeALTrwhyvvBXQM2pn8
	BnnJt+CFCxvwPsIn4+XJYXnjKfLHj1PK/yposiYl32yHY1vgshEYy+IfL6KBy7RyPaDZSqF89v2
	YAFaFZOxpn1JOZa5t+9S/a2xXyXqHS1KilRv7xHW5D6xInnZ7/f+UG+1s4Hk6iO0yXVlFZpKhTj
	kJFr2stZe0norR1h0x+/GRy/2Go/2DYFzgoNHhOJBGUtfphNFB3dXlLUXc0yWEM0Id4MSBmFWvS
	doYQIzJaM/kXK1Zgl02Exf+wmRV4gE2npe6Ht/iZVdpTYZc/pbwActIPprmpLRLFLU1dRgDDPfj
	txH7SQHJXDQLX+WSqdQJmdNNKfjFUHvrqHPpnWxHCYIeEBAlS0PdeevD+GFQPtB1F6coR6xC51r
	TUmIaT69w566CpexBxu2y5Y4t
X-Received: by 2002:a17:903:2acb:b0:2f0:43fa:566e with SMTP id d9443c01a7336-2f49f388d7dmr13349645ad.10.1797086575031;
        Sat, 12 Dec 2026 06:42:55 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:54 -0800 (PST)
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
Subject: [PATCH 0/3] rust_binder: fix error delivery to userspace
Date: Sat, 12 Dec 2026 22:42:44 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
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
X-Change-ID: 20261212-binder-batch3-1-functional-v1-20261212-2866e46ad0d8
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

These three commits address failures that Rust Binder must report to
userspace through the Binder protocol and extended error interface.

Patch 1 reports death-notification allocation failures through BR_ERROR
without also aborting the ioctl before its read phase can deliver it.
Patch 2 records failures without an errno source in ExtendedError,
while retaining BR_OK for queued frozen transactions.
Patch 3 delivers BR_FAILED_REPLY when reply fd translation fails, so
the waiting thread receives a failure instead of losing its reply.

This series applies directly to v7.4-rc5.

The exported emails pass git am --whitespace=error on a clean base.
The same patch changes were previously build-tested on x86_64 with
LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory. This
three-patch grouping has not been rebuilt separately.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/
---
Shengqiang Zeng (3):
      rust_binder: report death notification allocation failure via BR_ERROR
      rust_binder: record extended error for failures without errno
      rust_binder: report BR_FAILED_REPLY when reply fd fixups fail

 drivers/android/binder/process.rs     | 6 ++++--
 drivers/android/binder/thread.rs      | 6 +++++-
 drivers/android/binder/transaction.rs | 6 ++++++
 3 files changed, 15 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-1-functional-v1-20261212-2866e46ad0d8

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

