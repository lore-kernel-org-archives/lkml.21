Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267777;
	b=PfZx/8pbxEzi7we6mLufIfYAph8XWhK+pbHBMMHRKE9M3NAkh2wu9f6i61SCXULuGnz5
	 EwHs2Mdj3idsoRoymzVkuO4OFPTOi65ftV/4v5AoehHfkoUNX7tHqfFEJMA/krwKA8Jx0
	 GpVbtXg6i1Xc8YHXAZCTJ2upL0BDyazY/oHhqZzPrYkvIhZ3cxgYHvtjKbpNqOJkeADmR
	 7QcG6ql/DD0XJz3HGOi/lQdRa1alOIT6zpv5ADHDNT35xINZtn0+3svBmX27iuPIn3uHe
	 sXsZRz2ZaNr6lNhiMdwIp5ishGAOqgZIah7kLyN/EeAZOE1G6s2THd5jpUXTCdAyBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
	b=RFqhdqWdrZrHN0akdKAe1068W1LSpz8Q5WYHKcbjqEN10PqLPlOiUJZW2KTmZ26tDUEI
	 2LuTj1L6HqGHAe12qRg/uFIKnTSFVjWqo/U3yFbsEXYUiP9sQbZjHo+cT3zGfjCNyhMpC
	 quLre7TUw7U8DZ2t7AXMkW4V4NxJ5F/kmRFdxxBl5RVYZT0MkFDAqgudoNbRPj2VnOJRv
	 zgTnPY3lgMZNWRcd1nkOtnDlBRR9IQquMesA8bb8fbQW7WmzlZZv4GPpwDDbCxjmpudGu
	 h4OJTroc/qY4eAL0SMbehI3nDi9TNPc9arHsZ5goBQ3CcYjy0QekGGrMTzkAkOrDF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRh3ojFF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CEB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CEB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRh3ojFF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1907877eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267776; x=1797872576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=MRh3ojFFNElpntZVMRl5DqI7Cdy3WCU1T7g1RJFkQvS0EjbsKJNG1F6/2kef60NdM3
         urv8p0a6Xh3TAhhtU4O0cAh7/px/G514gL/RSnyxypTk3b1XoQs7RMRFlJ4U8Ap5L6BW
         s8QR8iLXd3bODPxXUo2CuE6c9rHO4d7HCnnMJwuJYzlrVDvKg8/yooj0mBgU7HX5GM38
         ClEkAHzOBEmB+0Flc98czWinvzpXn129BOIPHaWR59jLvDEWu9dk5VDOnWn3RtLjx+mX
         gJlpJCctn8YEVp20o8bRRIlg7vsmzDnIF+0wiB9rcInlISMUEQVmwJjjZGUzHcHO53uC
         tZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267776; x=1797872576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=m+mDRpo1OzYGrOnyvsChK1cth0rlmV6L8qaFaXvyrQf6TPvbzWn1DsLVQuCRvyCS7Z
         j8l5AmXr5mjiwW9SICKfsBZyeQHzRHRikwSqnUGexYKVKwTQs8Hel1+mBkz+TsMQVJzb
         GDWqhYhMM0UR9H5agOlkM9n8XauZYuo+5IjQYX9UUjkluw37zUbFOZ0/K9SQbAcNRxuo
         foncMCZ36+XOfR+6Ok1mK79tfUMOOv0PpIhwSa7Cc5VPZ0SKcfDwuoqs+sbM3IkW59lw
         8oZdtzp4Ehiq6Brg9aS62kCcRVWghpwA4+WzxHcZY+t13MXMdeSRVIhz/qIDBpiq1YH4
         TfWg==
X-Forwarded-Encrypted: i=1; AL+hErE/xNkvjX/myD/G7+alWy/7bd6khUJHra1n1asCYRd5Qbi7x2j3gD3bC/c7GDYJ2mwUNuEofDUojE3kv/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DuUdfmTLtr+T/LZYDoqHwrsPAebDfhN5F4JjAWYIqPUYX64iK
	A1qr2fHyEsjQPD6BKp7f3SAUgj+xDysIA4Yn/8Su8/QskiZ/7DXfGvfh
X-Gm-Gg: AZFdTZfttcX23/pEBxZAB4N2vRf8bUAbFBirYdHpzPU5zpzhyYuXCMLYO+EX5LUt6r0
	qg5sREmrhucxZbSHUOoV2xFCyFiyy2EGz8hx6gpxg4ylb3MgMqXn9C9IzILBk9XZCfSKzPrjoBv
	cU5X+ZtMb2B5bPcG2IKOeckzf06Mn/uawGahuCUx/7kS85EhfqQtBJMsqZ5LKO380ga+LvmjQEL
	yEsheB1HKTk0cylf6SU3/8Fv6kAecrUJbRgwijPRoAAoTTi7qC5+HQazfovY6loo+m4HaSYufcO
	gbaMuauZ4vEX+WpMHx7HCMXVv8hhPByI54yCTKztre11zExXP+1C0g4TKU0vqWjqrfEwCIrF1z1
	prTH7hPIFkxsfUCYwbur760nnB2yS5bKkVxVh8ooKoK3+pqSdbM9tyOYZPdWtL8Mj0UsuuHc+/U
	f0hlk9uuGqkPgZCqDECLaZKW1qnszgqAkTFiiYvyh71OOgq32/6RqKfpm3FpO2yKY6Mmzx8rVx3
	ASeeuUpU27r36LgqRyokuZKNuw2VJl/8VNUaiatWbgBK3V+B+7gJxTnKLFh2zlfvYfG4beiTTQ1
	sEKNS8BSJT7+9SH0E64S7iU=
X-Received: by 2002:a05:7300:f10a:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-389fc803ae9mr7401655eec.1.1797267775247;
        Mon, 14 Dec 2026 09:02:55 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:02:54 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] riscv: release shadow stack on failed fork
Date: Mon, 14 Dec 2026 14:02:48 -0300
Message-ID: <20261214170250.341275-1-ivanrwcm25@gmail.com>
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

RISC-V half of v3. The arm64 half landed (078e122f3bf0). Catalin said
this part should go through the riscv tree.

copy_thread() maps a CLONE_VM shadow stack. A later failure calls
exit_thread(), which riscv does not implement, so the VMA stays in the
parent's mm. The args->fn path (io_uring, vhost) inherits that base
and vm_munmap()s the parent's shadow stack on worker exit.

Zong Li sent the worker half and dropped it in favor of this series.
The only difference is set_active_shstk(p, 0). shstk_release() unmaps
from the base, so a zero base is enough.

v3: https://lore.kernel.org/linux-riscv/20261028154315.1272705-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (2):
  riscv/shstk: release shadow stack on failed fork
  selftests/riscv: shadow stack must not leak on a failed clone3

 arch/riscv/Kconfig                            |   1 +
 arch/riscv/kernel/process.c                   |   9 +
 tools/testing/selftests/riscv/cfi/Makefile    |   5 +-
 .../selftests/riscv/cfi/shstk-clone-pidfd.c   | 173 ++++++++++++++++++
 4 files changed, 187 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c

-- 
2.43.0

