Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582613;
	b=0hAnnVy/2YIU9BJTZehFNoXz2543/yZrgPazPYOg44ONyIyIhx/b1ChbfvjCYcguy2OV
	 6GwsCVDCe1AE0buzIKWumGeF9uJ8TMpCo0RcQpYIKo0GPsGVfB5nHyDj7vUq9vsWX4qkB
	 RrweP9VEUfY9nqUY63qc9tNwYKGB2/0dVrIHShBeYAiT1McWaJTve0VgyzhfJ68F0kn2r
	 UInP4F1FDgLIblTCAYCL4Aayz4ZprNp2Kw9vlehY2IxdslYRJcHPudThm9xWRBP5f7c6z
	 JSYg0x809Rq1yK2/gp0Ag7bqJjq29PaXPZZkHXfUNQ20WcQt4/JgFQwg70/ACytAyAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
	b=LUoVLhxslre0hhZxs+XoiqYxXpODb10eTH2VxP39ZjbgNCP6g16L0DswYRSI5Cm3h4TA
	 a9fYcPs5sjqh5eiKnu4unDPVeDOWSteg7e1afk4vCtirnzGi259tQSzWu7PJ79GhWV+iH
	 zjLEXTDl+wKILxaUPJFQGjTIRojw8qbpmRcTw9HQ/r7iAbgV9ibahFhkeqiJoHTNlLPQ1
	 j9dxzWDMh4wcn0qjqKbVDrQwblYTpfNJ4tyk2oCpyFgRgAqfHv0LSWSLrD0WUclqfzkdh
	 mdhRos8VeYSghCFWPTv5yM5DZ6HHTATYixaRpAbcrE69SUGZsz95sRbC8MgkZdzj11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhLYGlKv;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C06F606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C06F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhLYGlKv
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so823252b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582612; x=1798187412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
        b=nhLYGlKvHasuO/vDcHCxumo2QZ6gri7ganNx6sFTCKXacvgk7o2P3uR09og6Dqlrmb
         zOWRq3AIPoW4gfcLfHVJNsCD+YrZoJh2re8m0EGSojY1J9UhdzIq7btyp+wniJyBGK6o
         RcsnL8Ff8MGQcAiL+Bb0MfmA3d1tb1TEuz7r+2xvZ3HylDGli1vWBiCgypyJHgRW0eAY
         ZwSqUOj1OCJy+nZoR2cLKnb1S9AIYxhpiAY7He/HmevJN0+OE9qpUeC53gfxT7rnIdcn
         1gENYQFWE2OeWlKcQ4GCKsxt6Bu0J+5HMhIjqOuGd6L7H2nVWGtYtLJ4kM35REVJa9A4
         EnZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582612; x=1798187412;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
        b=iv5KKhAoD4wj8G0MxcX0qVDB1nq71YLKJG9D8LNukyRUyqizfBUM22L5HCjEwcSYVc
         oCX5bNkq/TTAt2obH+hFCKiuuluvZPrmCZnala9EVWWVGPrwAveuqZRYUnbda6bNWyYE
         BXwdXeiO/TRCjsDN/0LK5JJklz8I0TzIXXvs0NJ05d8cRMRkFcKB6XhGwM/1zpHOhupe
         yEghBtmVwgCyOsGZlTuUFao2swRUj0fMAfq3i3gBWqQn9PIjmEqv3Z4BLRHmnQQUHyTn
         u0Ddma7qI9jlKLiNpWNzb/ElxEwfrYwxzJFuEQwrfJ8fcQvZUoSoY3CLreeRsY8lI2iq
         9Tcg==
X-Forwarded-Encrypted: i=1; AL+hErEE8p07WnsSaKgWiYoOCz+e5GNIxBTPb2bEalMxfTWqHUAP+FpISJWY/x+wAGT0p+z27y6XKYDwNFPtAGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhw+3KE3Ls1qwzmSDVqzaBzlwC6YKOh5gPvz4LB3W/CjzbDj3o
	3Zw9jeVIzhLz20OplAo7xGE+s3JpVsV2TQA+3XZJiVFU6VamMn9wK9u4
X-Gm-Gg: AZFdTZdi0iJv0G6XIx5ZMjlFYd9CmhMTwcSFi8US7pUzedG2krMMqd4fl9n101GT7fg
	JIKxOzFNK4wbw44j69t0Ucbp9gb4K9TAWMbUZiDxGFUwWaEGTU6AGKa2l1lln9aKXoj/w1OYywi
	3O3M5gjdD6QeGHqoEMFeba+Mw+myYkkB7veHcaUtzdx2xdCvlhGbkIIa3JSSdZMUqzL+xnUmc/h
	nOGuZSmTKtkWbRJu5KzkVTqIM8G/Zj9vkETS/OVw173DRnYVPsPnarkHTDttWIeiNqCGgzCzcyY
	TijGUZpPqTXY3Sj1ejXlttlXcmx6wkQ6I6zPndaKulX2rbkryHhYR76lzLXH+AMT53O24HVoJqS
	COPpr2lgOEmuG7WFJW+ht8Dfr6H7G4QZK83yPFRiqKIkkJ246Y7YelfYlMqgO2gnw7V1AnXmg3n
	O1NMAwuAnSE60LuboAfshrlptkH/u1k4rvfwGdAPa1sDgIeYJMdwReMhTKRnNqHPQ18V9ffw318
	y1ZlQxNc9VTrwYRNK/BLVPmPonhBRHvxpsw39C1tERn0pOlisGDp22Awx+7zPhBV3S0/w+m26ND
	Rb2MDqsYl2xVO5JMPiiyX40BJUEFuPY3Gom3NZaGi7rmrM0kVFJKkWEV3l+o5QT3MJIsKPRYDLX
	7x4wulQstZJIDn8tXeSy/ft7W9TWTcTPee25etDpcxFof0uc=
X-Received: by 2002:a17:90b:2811:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b96f59cbaemr3361896a91.4.1797582611624;
        Fri, 18 Dec 2026 00:30:11 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:11 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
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
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] rust_binder: correct binderfs magic and transaction input errors
Date: Fri, 18 Dec 2026 16:29:33 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
X-Change-ID: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

These three patches correct the binderfs filesystem identifier and
invalid transaction input errors in Rust Binder.

Patch 1 uses the UAPI BINDERFS_SUPER_MAGIC value for binderfs.
Patch 2 returns EINVAL when the transaction-size sum overflows.
Patch 3 returns EPROTO for transaction-stack protocol violations,
which are visible through BINDER_GET_EXTENDED_ERROR.

This series applies to v7.4-rc5.

Build-tested the three-patch series on x86_64 with LLVM=1 and CLIPPY=1
for rust/helpers/helpers.o, rust/kernel.o and drivers/android/binder/.
Seven source-derived host tests pass transaction-size boundary and
transaction-stack error cases. A source check confirms that binderfs
uses the UAPI magic value. The exported patch emails pass
git am --whitespace=error on a clean base.

Changes in v3:
- Drop the ioctl copy-error conversion patch and retain EFAULT (Carlos).
- Add Carlos Llamas's Acked-by to the three remaining patches.
- Respin the series as three patches against v7.4-rc5 (Greg).
- Rebuild and retest the revised series.

v2: https://lore.kernel.org/all/20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com/
v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/

---
Shengqiang Zeng (3):
      rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
      rust_binder: return EINVAL for overflowing transaction sizes
      rust_binder: report EPROTO for transaction-stack protocol errors

 drivers/android/binder/rust_binder_internal.h |  2 --
 drivers/android/binder/rust_binderfs.c        |  2 +-
 drivers/android/binder/thread.rs              | 12 ++++++------
 3 files changed, 7 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

