Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473984;
	b=2pKKEneLca0qQP41Uu1SpCxv25DUM5fbqHSAS72PaVHDMAL6YVC/aCTisio7WXfA88M8
	 zqVHBMWfNIpUkpU6MruZ9M/o7XDkKdd0D1k/jycXMIUkIq5T0jwJsG/4cZTgdvSh3kZi1
	 nkhxIL/NIVfzK60cJIi4DDv3xFgpLwr4MjtiHXlmPt64IpLEie6HXxCB5WrpgsMY8sROe
	 xVK8xmNU8MCXJ6F6ajQ4t8npdQFh+ukLJFicgCK4unsQnZBlf5NP/Gda3FCA37pKGRyNj
	 Ko6ftChMaYR0aphAav88CkTyiMjYE09UxJ0iggibIvb2JQp68WrnsrzkGCqrRX6lPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=K+okfRjauOlpx67oGuoLJJNkXLg5+XWrCbkS7BQa6HA=;
	b=DEEYaoYkCA9KMMOlcsBpQ4tpZUNXAWiq+qpCxMeikUwnc1iy52YNbi1EYYnKPiWsUnL9
	 mggN7KLr80OUfALJ/IHqqfYEXZ5zLwKqCPxTgC7ClZ54mK7qjnNMmj0F9tfM8WECl0JjI
	 bcFD1+ff2M1laYYVXYnDaqmoCNhLd0GFTz5rhdtNh6F8RsCUms93VPvcPrdBH8x0u2JOv
	 uvbHE+TrWNfJbLPtClTNu/5xpg/ATIXXCDbVf/v5xNLdH885GONmKtFP/fSF02EWUUwhy
	 3mnTZA2BTiXF8i7KohPB7HqbeK5szZPhVrhpocb6ZWc7k5AnOFVjWcMjip8cOzXtlDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X9s3oq0/";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100FA606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9s3oq0/
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f1a4443407so1248995ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473983; x=1798078783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+okfRjauOlpx67oGuoLJJNkXLg5+XWrCbkS7BQa6HA=;
        b=X9s3oq0/7rqR4w7pc0wEnJj5dTnSnlO+duHAzjJxUzKBdmrNBBlfymzBbX76w+8Aox
         sfvGDjMbqhaqtf3QKmk77cRSp3gQkmws845W5upSojzyg30e8m6xoSCf66xrw57eVgEP
         PiOfW2vXMZHi0i01YvFWhYKB1A6h/T4RaixOqswwkHqeGrrDdcOeR/LQkJ7a6DlmbltH
         CepgtJzvAKrfwYyHZLBUuJ2GS93n9eGy+j2E7tgL1FV7dYhA3uy00aymCUb8si187MIR
         aOiegTyJ/G6ikNiraWOP3yl40OosKC0004Si0xrZ+d/6LvdRHHfJHE4+RFdah9EhaTmP
         hz2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473983; x=1798078783;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K+okfRjauOlpx67oGuoLJJNkXLg5+XWrCbkS7BQa6HA=;
        b=lLs4sHvbiPVw0eYKCqrDcFAkpN3kotLfLb2fd4An3ffCPKA2wkUNy50JMzstq3v29m
         vqVwHSncB9SobzTtfHVRaU6kQSfSKiMY5x7SLH9mQQA08Fu7VX4V4C3A6I3pRIxEcSfv
         msG6tL7lXP7ekzcILr07ZRbTGKVVCLPBMPPxct1vu8poNjH2VrUbevUAkIAaY7/Fdx1h
         B53kb9Cm0kTL4V1JCmKsp+qbGHaQPEqzzXEDEmVeCJFjAwH/qxjHNfT+f5xxqxfKZlEH
         SRAqPGvHLxr3+QQ+Dixpm+i8eIv83A67HL0708VCZp6sTk66SUUAXBDBgaqMnYNurt1a
         WcNg==
X-Forwarded-Encrypted: i=1; AL+hErGf+mCfQtI2+C3c9LlIL0mF6S4lYqrHXVljCrEb3+yEfzjLmV7Sf6mkkHuj5G8RLTT58cix7q0hqr4j0oI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJYayt6o/f4BDB++jnM/bN2qhfAduOlnJGd9+bmFuD9mhw/2xG
	9PRHLKUkQKfPj31g0DXlXQI7w89p0hvPTVLuxjWiKUjXuZK25X2/KUyD
X-Gm-Gg: AZFdTZdEM3XBEIrcyh0zmVxFdAUSd9Ul70DDf2ePeXn5+Ouskm+j8p6xn9gD+BPMft+
	SgIhvs0tnTM6CWla3thQT7/mugphxLGKkr/1RaBL+2rV/EYZmcBT3pcW5cWnBI8Bn/zrl9EkXFC
	sF2JpP327VKNGr1Zb2xL0Hdvu/MmKpJmHgt2dwi2nC6Z5btdSiyQ4pODWZic8oveWvaqxUfm9x/
	lEwfP6XhEQEdOXKzTv75j4JVr+Sjpg7B6H3y6TBbytkjrRnimG96sv+wN9/A2lDWLOAxUMg5KMl
	GzkZbpV58GikX5JR/33wwDBMjfV4AQzFTqwi59iBgkADAU4RKrtGtMfjC+OEHqwsJgDh9NT4v0O
	GwBFpKeRQj2wiXUHjacs+GUmm3oI3fZw0ppFJGbuOImdAz3QAoX50N7vS5Y+BW0/Vl9Y0qrwWYC
	ftMcF3b0W/i62kiW9jFkAEaPV1cg79J6LwircR3nY857IvVMDGB9ALw3J2t0uRSOubYBi1t5IfK
	gBIL3pspDU4Uj/kCgI9AiZ2WH9LjqETmYX59Z36RTV92ROD6FxwE67r1mayyufeD8NJA9NMNi3D
	HImJkTNeogV0i8t+EXVEiIVlZKOmApeO9qu4L1vNsJwW4g8y/2dJNY/pjvQF39ACMjKg1IULzO0
	p4JMEuhV04Kb0FIrJytKrTU5s/HA9M9isw1/2YCM92rWLpfmFD2phP8Z5YDkRu8BhkfEW
X-Received: by 2002:a17:903:1b48:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f548ff0762mr3836705ad.60.1797473983214;
        Wed, 16 Dec 2026 18:19:43 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:19:42 -0800 (PST)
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
Subject: [PATCH v2 0/3] rust_binder: fix error delivery to userspace
Date: Thu, 17 Dec 2026 10:19:22 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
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
LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/

Changes in v2:
- Remove empty lines between commit tags (Carlos).
- Add Carlos Llamas's Acked-by to all three patches.

v1: https://lore.kernel.org/all/20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com/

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

