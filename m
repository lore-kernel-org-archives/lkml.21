Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174406;
	b=5TrRbMSBLCQ2d9j7eeNV4+xWa0eXvmtKkDaJBDiSwU0uC+WVlou4dUq8HscY0rs94Do1
	 1rPvO1Big/UdVNpcNqvY1W4D6Ep/vjeVr3aJvwhJytTDRcP9Niy6AGdxbyF0ioHxm8BPg
	 DwP2RE7JzuY4apPihg9c8JMoqlbkXsQ4WGYo6ZlJrS8c18zNmob42XVpE/COvtXyymkdE
	 N9pxe6e4sFUtC6gTgCdduT16QpESmZpI0I+4zajJ/aNgcXQdeFezbWIOn0rT1IBWggFRS
	 QXcndIgOZv78e3N9MEYh6vFaa2C/FcM1BW2empzyd1mUlzvkENT4bw5vj0JRZLedOxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GWcQQ9HUHv30QwKaZfZwTRgR914+raOkscTPEXqn1ZU=;
	b=Jt1lGX2kRuKnzCmUraa1VTkS1ZKNynzC8/SExpvRHWsV+pXqkNXuSDx6TCXbDTlVWf1N
	 1+wqoRdNEZLT8ISODFX9i+6QD+Y0qj87ttm1k5+5qvBroZoCrrVXlj4I7i6t2NVtlSuaB
	 l7wsn3vAXp60QkXAJLh6OiqfrTBEkujb2f7zjj9Vpm8NihZcQAveH4CFZO6NzHf/uUj3/
	 Cv504mJuou0aYJOeziWL8BH2U31Zse3RcXwXbZgmvxHcCA4MtJ/wwoTnaB+RRP7D1kg6F
	 KFC1LOOHOSRvp1bDBl7clmVhgdJTp9RxtO1OApJFI8YDX0iS2KbufxsZQOZS5KeiB9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=C1Kcxtfd;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71142606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71142606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=C1Kcxtfd
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so4005191eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174404; x=1798779204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWcQQ9HUHv30QwKaZfZwTRgR914+raOkscTPEXqn1ZU=;
        b=C1KcxtfdpM16yH2LDSSv7S3rumdCNQausMKXLQpXO/rbvvbvfBE8uHpejdLlyuJcvA
         7nyxVYCPXp3dB1VVewyG2sEs5CGYQtYAYZMnppIIocknC2d6tOo1YIu80SMEh+uoL+oV
         VGQrBcFMNNmY79cJ3tr4UDDpp/h7EqGlMMU0bPPU4PRWelU4Wimr9Sp84c8OlRh8C/B5
         qW7lDzmxrQsblHZKoD+z1theojiWjsTmWBaxsbTDj5caNpCtiA7gZUK+VnSkxqPb4XgQ
         bCe0jAIdivWADaBM97wmiNiVv+pDGS47W4vF1OQlw/1ERORHKFrzdw/niswbiRbknqsd
         8QQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174404; x=1798779204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GWcQQ9HUHv30QwKaZfZwTRgR914+raOkscTPEXqn1ZU=;
        b=grtwLeLS/AtQIftkECgztrCjEX+X2x7kmGXvllE74OPmahxCSzgWDlwYVD/1b0+9d1
         Y/CB6+Az0qQJvfyLwW9tl9lNIldEdXGdmuJhl5myZ+ASgDD6eblzuXLmLguiUQdIHto7
         kqipChqohBwu9zfeZx2UCFDN1ulxRxGQnuM9cwv2ofrevC7MCEDqtzhXFIVlsAdPuQTo
         qCQ+4YG45o6ujxFS68xIbTDHTra4gpS0sygDpEkgUZ+8Ma9xgsY9be3h92FHRIDOGy7G
         RpFSRKT8+nyM9mEqSAr8DR+pbU8tdrGFlkSIqeaPv3nfXKjLEdHb4rSePRhHYtoNDwz6
         v6yA==
X-Forwarded-Encrypted: i=1; AL+hErHJB6V/fiTPjS1BhhTUnG4/vNmaf33iLaBmMn7Q5OloyqS8dLkbjYxGlUlkh7vlc9R5JiKZ38k3+otfXp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGliqzAugOGKuqSl8oWUzvYtYbyomo/0VkJJ8LkofCuU1YqlnG+
	BB0vM3Bl5npdPYmveGbn6qMCvO/L8OqNP+Gde3Fu8wrRrPPmzUnvi11W0rocFahRnCg56rlu1KY
	aEZJu8tmbwg==
X-Gm-Gg: AZFdTZf4W21WKqUZxjoaPcBiYFS9MZkyW7b/BPo3VppH3w9vUju7X96TYZ7TIU1uJD4
	N6Kgi1CPHOiBN5bn63U8YdlBl9oP9hVw3WZzC52/hI1m7IZ+q4cxU9BoHaYc1uCi2ig/nhDb5Bn
	6wPqWHLlSiSAw9eDbWxZJKjSU/IEY9W9bgGPugy4NyhVGj5YeEmu0jNTF/YIGadIikm/G/dP3nc
	8XBHNdsPVKpzSBHUWOKX3CInOeqFaB8y9aE0MO2XcAHitNMLS0vJtdsPnPYAAXfTxepqT9JFaVS
	pPhPnWEec09FlRx0VpdlJWcVneCuVnQcSfuMyYF1b/YZcywr3OXabr9FHUWjUKA7JP5Anl6vpYY
	zCMWfUNhVNVMZ8RgfGKkmKzCRxme9OaPHyhYkHMRAvHRM5xytWkgCSA36duxAY/rXT7n1PgLAfo
	K9LiBk25WumEcxqggSPp9lvZKLHcjydabMyFeW1yjntlnWek6TQSfYX4486R6ERzuz3goqHEUig
	1MrGSI9okoeuxD2j2vE0OJ3PFlc7gCnjc+ra5cHwkJY20Z3zIuuQXvg3W66jsBZAUW5W3PWndzU
	71octgokHT5z4/Kg+abemRHDnrUQ9C+/wnX7D6s4DOgosQctFqAAALGiionQy2PTsjgFXCfay6s
	LRv4yQ10n79M7Qw==
X-Received: by 2002:a05:7300:434b:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38b278cf54fmr16757954eec.5.1798174404354;
        Thu, 24 Dec 2026 20:53:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:23 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 0/4] riscv: lib: Optimize memory and string routines
Date: Fri, 25 Dec 2026 12:53:05 +0800
Message-Id: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add RISC-V assembly implementations of memchr() and RV64 memcmp().
Unroll large memmove() copies and use Zbb to scan aligned words
in strchr() and strrchr().

On RV64, the memcmp() patch reduced BPF hash map lookup time by
about 28% for 1 KiB keys. The memmove(), strchr(), and strrchr()
timings come from direct calls to the RV64 assembly in user space.

Yunhui Cui (4):
  riscv: lib: Implement memchr() with Zbb word scanning
  riscv: lib: Implement memcmp() in RV64 assembly
  riscv: lib: Optimize large memmove() copies
  riscv: lib: Optimize strchr() and strrchr() with Zbb

 arch/riscv/include/asm/string.h |  11 ++++
 arch/riscv/lib/Makefile         |   4 ++
 arch/riscv/lib/memchr.S         |  79 +++++++++++++++++++++++++
 arch/riscv/lib/memcmp.S         | 101 ++++++++++++++++++++++++++++++++
 arch/riscv/lib/memmove.S        |  82 +++++++++++++++++++++++++-
 arch/riscv/lib/strchr.S         |  57 +++++++++++++++++-
 arch/riscv/lib/strrchr.S        |  83 ++++++++++++++++++++++++--
 7 files changed, 408 insertions(+), 9 deletions(-)
 create mode 100644 arch/riscv/lib/memchr.S
 create mode 100644 arch/riscv/lib/memcmp.S


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.2 (Apple Git-143)

