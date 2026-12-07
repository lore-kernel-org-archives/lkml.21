Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623020;
	b=CyWyiE7sZ4zl9iAS4MtaEoM4vF4yNk/Wem5Cw/sH3ZxblcsblkkSnq8/GhkycnuBrJ9D
	 2xDHX3/V57LW7lMtv0rtXtYjHURr0BMvM6gvx3v7uQUk6xgKwLKkg+cekp19+V8Kwnkr/
	 +jcEM5fZQKNarOho/0FB3G5d0LDJ+OlsxgFU/B1kxv1NyoE2V+D+VVqjxvmrR95WtcQ2Q
	 gXoUxD610oyZQgge2WUjizn1n6v4TN61LaXWSQR21XQN+uoN8rAIJzTl2y/TYGwDUklQR
	 C3R0Gs7ZdMdhCDA9T/a0sy3KjQXy8EdwOqSF4P/ervRO4PB7KeBeJZwz5kBSoBEFh1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r3Om99WPnv+WnuIXGrvksJo+mGG8iTt9jnOc5hiXqg0=;
	b=D6sJLJIBY207LQ4GJF/Jm0l48w5KKIEo1TlAlruqfcMMAkVjVmVVw7lD8/4b6L2aGfhU
	 GtcvrNF4SSIO2Zys/9veXdIZIPnaWah83PEpO6xcB5eO1RpApdizpP8COcux2vea9LIb3
	 TJmaElBTp1mPQTCtmaBqM38OF23DPr8ThUFbVbbbJrMGOh9h2fpCpRNFm+2WBVbBM5blW
	 XZrvO23kA9qin83ac7pTiiSj3WafT2vIHapDg64ie/ifmbIFHz+ou0/Bs5jSDfReGPufS
	 F3GAvv+Afo23e9A28paVks8iqM41VWZl7rXIa0nKVXNtKOkZYQga16PQ5+ERaNQLvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1RsEF7+;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A1C606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1RsEF7+
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38753d0732aso1183433eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623019; x=1797227819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3Om99WPnv+WnuIXGrvksJo+mGG8iTt9jnOc5hiXqg0=;
        b=E1RsEF7+wDI8BEObjWHE2uKVuS3vN5G4Fn80Xq4BHfDhlrb4SQW3SZStCM753UUzeh
         ctEK489v1FjkkAU4ntJW2vPg9CapA26jJcnY0ybpIRzcVcH54pE4kqwC385Y3Pt+xz8S
         HDAiL9JlYryB9bRgGDXVH9C5DqATZpC+L2ETTav0mZz/MnyMqxXJ5nVKRabfrBEFi71x
         Kupbc5gkiPwqOy+y6OMP5xplCaFBc60xdQzXZzCfTGhN9pXoDKuR9L/kWi6Gl/3dUIFW
         VLV9OrvxRBhL27dBDk7Fh6FA5KUWcvZlXWiJzgNTP3AOzYjGrSJOoeXtW5begNjkvq/f
         Omdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623019; x=1797227819;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r3Om99WPnv+WnuIXGrvksJo+mGG8iTt9jnOc5hiXqg0=;
        b=aVAK5eOJxgQP8AQO6qnX5d4rejj/nQi3vvLv8NGW4zdBpr/NvZQBqzXVPT3xMS/q9M
         lx+2aAj3421GTwKLWtCds/Aza8QSKJyK8km7CanYwc37C/7snRzzBDDEt3GHuzOIdZVv
         mFP6573FiicmB6x7bNMWBBfRgq1/t8WrF8qnC5gBuVwJzG0ZsE9hGoVVrN11qTE9G+z9
         yETPnzERZl1xTfW0DOvpQ/UYIm/XvK8KYMx1ZtgprcT+nEJdGH2ZwLYogn1lwjobbc4V
         8X9s2qS/jrNqtbU50kjwRnMLZgDy0eQe1tWGDbk9No3erpzg8Q6h9wzgfUS1zwvFgUmU
         zeDQ==
X-Forwarded-Encrypted: i=1; AL+hErE/YbJnUQg8NxWsbYD0CqK/iY4wyvz2P5OU8jX54EH8Sae6lzzmFvIrMfGNomzUG6LHFrcKNY7Q7z1QUlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0NDsdMimJTFz79ij6jhSVp7+PaJUNccOp/9O8wvDtR0f1JDH+
	51ufDaPVCdAcig7wk+yiGZ0zcAJERkMuVNSehiW36mRTv1PCA6WdQimu
X-Gm-Gg: AZFdTZdBttjMDKX3J0478Z/jlH7JXbuirgoJ2J1iT6Qd9Cy8ujcsiEmPFFPVCcHLfyj
	FnqS9PDIv3BsLCP6DvVLcxPuiQwjPUE/zKOgprozNNmfr+mIuYpOwA0gjbh0N0/2GiHYW+WeNbq
	qCKDkf3J6U8qc9RmAePF/9/6lrU4DJgpskvMkRMdYYwFC1FlYVbDPBv+VDBFryCW5KzREjaJpgg
	Pfgzkfl7Pf9LeyYRk8PK/fYN2O0/R1WaKStfjYJxA6ym2+pg2dtAVjGxZCQ4qB6Ob+CW0rCKagN
	Z8VOlfg3g4fxYejdosOScstRaeo0rTFPWPdr2QceXjGRpdlru0Eo3Jb1ikGqbWQaqR92/G0C7/D
	h/X0iKa5EpRagjMWKtob8+hNZTUmzrDCIPMc8uz92g9Pux+ypd13VMgKy1iTyg5Zb8LKLC4vAQq
	VPg8tcZajY3rNcnH3x7Xd/Gd+rQwX+5twFXsFcYiGwCVFM+LsWtFK+BLzfyP4+vcszQwtaZ9vVy
	/EMzrEA45exu4fAB75d2qQXR/710/7ZU//vrtfRGbzGXbHZ7gscpMBijv0UnIPBu7HNdwOwX4qK
	AUOJWXUYhctxEW9Ip0g++tFAfjpI+jSNJYFWoQNKQZGclCmmP4h/dKEuBqxTAG40/JJkBG+0bsV
	+rN8Oze0=
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr13495754eec.22.1796623019232;
        Sun, 06 Dec 2026 21:56:59 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm41814488eec.25.2026.12.06.21.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:56:58 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Mon,  7 Dec 2026 05:56:52 +0000
Message-ID: <20261207055655.3554582-1-youzih27@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The misaligned store emulation decodes the c.fsdsp encoding without
checking for Zcd. Zcmp reuses that encoding, so on a hart with Zcmp a
cm.push with a misaligned sp is emulated as c.fsdsp: eight bytes of f16
are stored instead of the register list, sp is not adjusted, and the
task continues without a signal. Patch 1 accepts the encoding as c.fsdsp
only when Zcd is present. Patch 2 adds the reproducer as a selftest.

Changes in v2:
- Add the selftest (Clément)
- Rebase on v7.4-rc6, patch 1 is unchanged
- Drop the Assisted-by line, see the note at the end

v1: https://lore.kernel.org/all/20261203053317.24927-1-youzih27@gmail.com/

Testing was done on Spike (rv64imafd_zicsr_zifencei_zicntr_zihpm_zca_zcmp,
no C or Zcd) with OpenSBI master, and v7.4-rc6 built with
RISCV_ISA_C=n and RISCV_SBI_FWFT_DELEGATE_MISALIGNED=y, so that the
kernel emulates misaligned stores. A libc built with C does not run on
this hart, so the selftest was built with nolibc and -march=rv64imafd:

  v7.4-rc6:            not ok 1 misaligned cm.push (sp unchanged, ra not stored)
  v7.4-rc6 + patch 1:  ok 1 misaligned cm.push: SIGBUS

With Zicclsm, where the hart handles the misaligned store itself, the
test passes with "ra pushed". It is skipped on a hart with C (Zcd) and
on a hart without Zcmp. Not tested on hardware.

The patches and the testing above were done with the help of an AI
coding assistant (Claude, claude-opus-5-5).

Zihui Guo (2):
  riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
  selftests: riscv: Add a test for misaligned cm.push

 arch/riscv/kernel/traps_misaligned.c          |   4 +-
 tools/testing/selftests/riscv/Makefile        |   2 +-
 .../selftests/riscv/misaligned/.gitignore     |   1 +
 .../selftests/riscv/misaligned/Makefile       |  10 ++
 .../selftests/riscv/misaligned/cm_push.c      | 107 ++++++++++++++++++
 5 files changed, 122 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/riscv/misaligned/.gitignore
 create mode 100644 tools/testing/selftests/riscv/misaligned/Makefile
 create mode 100644 tools/testing/selftests/riscv/misaligned/cm_push.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

