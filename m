Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780438;
	b=P5RzL63yXbysZ6/bQvV1SxRTCp2REMkNgR78In11K5n3R3Z9o3qwyQwuWmuyvtPz+2OB
	 aLMRyJuCKSa/AZmrL7UElwUsbvWFnz9QVtFNsECzdapRpECo7YHQgDmyE/FK18vAtxBSJ
	 /q27TlSe6chOqsnRvxmYMifovZFZnQaq7iMRD1qPNzUBG9xTInBrK2XxzZpDSbUbiVGX8
	 OiIZ23lpLlxhBd5jb9Jj6S1xA5cPBuhYPYqiCknrSoPHqiq2OH5/sTvFqKTwh5b56b+TX
	 4NXS+liddzmPR+YlKZ/yLyQk8ibyzrrAY/7P6rfISy7vPekJsJkl4rDbEMYkURwf8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
	b=yUVzgIK8Oh6suRkRpBJLKVqyS4ZKFnS6PSBHkj26YienfWhFsHwYjy4Fvz+Oa/lGB7jZ
	 3gOL8GaDqNw8tUX1kmwaOpcsQT0hrU6W7pwAyjPUiyGJpGFOzYCavoYNFECmytpp74JuN
	 +coPpt5u/Y1V6zERVkBSrUv9f5F1/goE2fXV81pz6UIQ7dhK8Z9YZGVb3zYqo8Lgd+at4
	 LtTtumCNojGT8t6vDKDcM4KVAHT3n6xWK1G/X5ibi/27Q8+Nl20bkDsvzWfGWU9NYeg4p
	 fhGRr74QakzOb6xhV+ERn0r8vzC3A6ZZCzpIiLMFiQ+0/+MRMZmkv9WRSeHQWm5oSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypd3kC3V;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE634606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE634606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypd3kC3V
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso277892a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780437; x=1797385237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
        b=ypd3kC3V6tqLVS7Kgiej2g6HKIPmofpOWe1BV4afZe1GH8a8BSF2KGBY9A8pzNi+hu
         9ujeRysRZb/idQGP4V/n9VmULAwbMYvCfy4zSG/WMLVmdwbtNTQn53liNP6lmh7V1LQp
         f4V7gXp7qjuzn7V8oD9IKMgO9/Ct2ucvqLYWZSfwhrGHqWHkMnu4lrhl5go9hLLcNE4r
         8XmFu4VTOMlYb0A7/HNZ0XkyeC7rDkzRKBgWJ2tH9lhnmTlmwlNQos0g/Wc0Cel9zz1k
         OmarU011TlfHqkvr9x0rtpwwStcQbVUnUBB6OLaC3sdA6Mw/0mCvdsTcQJvtQDRstJw3
         Zp5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780437; x=1797385237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
        b=KXP//+C9XSo65kQxdUVXdEPKSPX+C5NqZ49poLQ8MqV/DJU8PaE6V1xlisNS70tANR
         1CKd4YkedI5VQJBy8+6lHKil0gi3s2e1MHl+el7b2GiGACSn/qozYmV4ZAXAPkgGZ63L
         LRNgCAkLhaKgO+l6/UQLQeFa0cbjdor8v502G6AV+3+4FKSgWMbvtUWkACDu0Rl8dE5D
         gMt6G2t+NTH/anAhn1M98Ayy65mIiYFSqk6DUpAuUbB0epKyk0NByYRdVStFEJ+0hK8p
         qKKsPiScG2hruQN4DQrPSUl6B34xn9F6vBd8JJPPjUDRQ03ri2l8JPdiqEnTcAAw3SZl
         CXEw==
X-Forwarded-Encrypted: i=1; AL+hErE14SvYp97keq2ODj5GaQmMJBO/wQAzBoDhgetQgNxdnB5BR/KHXuzBSRUgPlc8uYtIkHW/s695MtkAH1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhD0FU4Xy3V94Dw5McQ0DV015BTidsgdj0MNxgPbE3B+vXlNwI
	xdoVzWdXnmRk9mpFyUSRkM4QVPBVisYpjK5oUqCTh/nWt5+UsFvuQfA798wPKA==
X-Gm-Gg: AZFdTZf0uT98ZoMtIlrV/iT7wD3xRxonSAZUuRJusZPl/7DPDO1cHeZ7kTk6z1D15Df
	mdPl2EGfZPVwZ/mCBMWmxyb9mOkWppZF8Yg1tgRhRawkRD+nvwYJtYTRyWUNo7Pq2QJxgBkFZ4P
	cD0AabRbFpYUGU14QXFO3EvdNirJ9hxgsAZKkOTt53MiwJml+MRzfnaIdLHOz9OAy7X5zGh8MBE
	WNO+h8WX36+dkrPg4ZekQCMdfVMEfmJbGSr0yCaLvoc8tPtqd7uAGV100YAiANh8oSQro/WskyN
	OzZhS1lUuV3BQMxAe0oeP8yy8JtzVqSG2KSqs/SK7PkP0Ppo5nUQ68SRbAW9wUmBhqQoUa2fZTJ
	U27QAzNpqwJ+Am3SWrRmwm40T/y7SL1403JBuNAL5hOfjvnX4MCCweWmc69nii+7ZBDi9R3Xji2
	afDXp3APu8yhqaUeBkdeFz13nyIrSMR2ZnVnXB1Xae94HMZZBKjiKcGkiti5H/m8goIBft6caEA
	7v0YIhGm+TDUQOd+TOzP2dHLH+QM12VQVLrP5z0notUdDhfNEQwDYVr4maGBZ0pEWmr2dZbAFbp
	+Xh6FJNDnELW6VCtkJje3pcc+QIvHxFgrWplUgHcGnU8UL3V/Q==
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr1490484a91.25.1796780436850;
        Tue, 08 Dec 2026 17:40:36 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fd2ddsm653117b3a.8.2026.12.08.17.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:40:36 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id CA7D9413607B;
	Wed,  9 Dec 2026 09:40:33 +0800 (CST)
To: Michael Walle <mwalle@kernel.org>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Wed,  9 Dec 2026 09:40:28 +0800
Message-Id: <20261209014028.233661-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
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

Hi Michael,

On v7.4-rc6, writes to a MX25U51245G are lost without any error, and
I tracked it down to this patch, now commit 68d7115d77a8.

Setup: Zynq-7000 board, the flash on an octal-capable spi-mem
controller with spi-tx-bus-width = <8> and spi-rx-bus-width = <8>.

The MX25U51245G (c2 25 3a) is a quad flash. Its SFDP is rev 1.6
(JESD216B, BFPT of 16 DWORDs) and its 4BAIT DWORD1 reads 0xffff8f7f.
Bits 31:20 are all set because they are reserved in JESD216B, so
bits 23 and 24 now look like 1-1-8 and 1-8-8 page program support.

debugfs shows:

  protocols
   read       1S-4S-4S
   write      1S-8S-8S
   register   1S-1S-1S
  opcodes
   read       0xec
   program    0x8e

The flash ignores 0x8e. A full chip test (erase, write 64 MiB of
random data, read back) gives:

  erase:  OK, reads back as all 0xff
  write:  mtd_debug returns 0, no kernel message
  verify: the whole chip still reads back as 0xff

Reads are not affected. The BFPT parser stops before DWORD17 on a
JESD216B flash, so 1-1-8 and 1-8-8 reads never enter
params->hwcaps.mask, and the 4BAIT read bits are ANDed with that mask.
The page program bits are taken from 4BAIT alone, with no revision
check.

Since these bits do not exist in JESD216B, I think they should only
be trusted on a newer SFDP revision. As a fix I tried ignoring 4BAIT
DWORD1 bits 24:20 when the BFPT is JESD216B or older, the same check
the BFPT parser already uses for the octal reads in DWORD17. With it
the write protocol goes back to 1S-4S-4S (0x3e) and the full chip
write/verify passes.

Does gating on the BFPT revision look right to you, or would you
prefer another way? I can send a patch once we agree on the approach.

#regzbot introduced: 68d7115d77a8

Thanks,
Cheng Ming Lin
