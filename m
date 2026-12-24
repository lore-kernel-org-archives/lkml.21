Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105403;
	b=EGxxQqQo5SUEIjcunYNaAvhX/Er6yInCCmbtTosYPKcumpg/q0oGMC0+fqnEXH6JCKRR
	 TsgqtijDAnIkvxtxCQvxwm6yWoXtmhlo+xjNgvFbF9Q8jExnaS9BJrBSYzcy7r/fOCUxk
	 9NC9W/pWYzw4jf0O3PfQKsDtLQWn2oif7PZkFJUgp29BMMryiLHb3SrWFHDvlut/SpA5j
	 sWFEKz7tHiFmY/2O/y2hKG8h4nPkE9hffPP5OEzOWy5ZDLghx+4w31amZPlT7GmqihHLy
	 9mzWM3Bp41EWs/OtgzbeyM9Kb9hoRy/Ikm5HYTrhtf0wXR3vjI/B38JeyAcOnnXymZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
	b=VT0RLFUhYt5WUI4m149AkTluRUGAJSdAnw1af10jg6xizgLR5NC4uXdKQeqB/pUEc6s5
	 xTdaR9NGA0Pl3WVWVFxVFUYQd59iWnr0oBBDvH1e54JUQEMKlxxhP7K+4jz3Bp9vPuohW
	 1ZNgP4PuQhgoFKOUtvjYiYzJAK/mX0IhCtILr/33DQtNJ/DV3EcPtWxStjeoQYsVwULQr
	 GRXu/8ZwqUWMoKO7cWI1wJDc22Hde0tVFsbmtzFtcZF3P2T5cwGpzKmv7btdt0s/Wly73
	 XzhBsyqN42QXd6MHmjcdwONE1qn6otLIuP0Xh5NMrVX7SIdndmooKWBGZ2d8vSozhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HpquiB;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3475606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3475606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HpquiB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f59f770a06so15826185ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105402; x=1798710202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=s0HpquiBD/2d8R3BD+mHMiV57RCF6hqeP9EnBGgvG5gpj5qnSaRSmrgOrJrkNqNYVc
         DzfkwboAr/qFQogkzpdzCItNqnk2DkrwqI3q2Ys7OwPj8DMJbHGzdJKUYsYkTrEFKFME
         hf/FGOBJ0tAmgYjSnv99SaqqLrBQX4vRkaCog/G9J5c18vJG4Pf8WFQm8V952r+6I49L
         SHa2TM65kRVHuNwrJyKdv+TrgG5XK95MWqkrA3HI73qH8nXvGbtMLfG/0zfTGVbqec6e
         qM36lBKkkRbCQIb3PiRX35tf2jFhGUKLUF5EiI5XnazJTfHV+sgqfBfa6R2JmPZrGIzB
         bYgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105402; x=1798710202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=cTRPP0vpmSsUmsTpJRaypTeHH36eDCW9dBgEOnK/OTYogTF6fHHcSwByXQqytK1ys9
         YR5SWQuHoNIHdaqv2i8dF/84NNb38X5hjpJFNUMsaZYUUceAobH56cJFqDNWzdLsr1Mv
         uJBQE/V4KAC9yztMrTDlc8YjgKwrS/efJ+i/orUJhCNbd/l8ahkr9V1WOSPOwKRFRuTx
         zNGnxPDQ7OppPhC1cCvTPBxXGM363Hix8/R3UcV3oU29TM/W/xSnzJcEE9a3oqvKX4Bk
         LpdpVlnI7RbGiFELwaJjfFf3IosETChoD67q2oDfNBfCzjxqTQFasNcYRgkdDUQqpEry
         1gNA==
X-Forwarded-Encrypted: i=1; AL+hErFccowgfyrjwenXNthBSTaSgkRoxEOp+3rkHXPrnhw1BpSbLopfbwlvRZ0w9VOBB68LraXRvGwxmAPMWe8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5jsroiQ/2OkKeer15FRb7ROMijbCDvbHd2n4LQ6zdFXK+DYLG
	ZtNOinxTRYWAc/e/QxMmtXqHL6cE910/jW2zmFuLxUajOybzubl7za1q
X-Gm-Gg: AZFdTZd0nof2HMLxPJDJbyd/ZNDboyJAUxnesgBmlZwKqgHta2wO5hCUw5gdZXB+qFz
	7sZS9qWyRISPncE4MYqunNfU7+lJUFifotajbSq10TWVtzW7AqLeiHoe6d9k85c6o84/zEqEXO6
	30YrrYnTBpcq+9cx91DeGy39OZDPYtZDf4U4eKMXLcyqzxXVo+rM38/XruD2x7G9b41YM/9yUWr
	Bb7ttJsqzDKoF0wcVtXoVFwicBaGGd4r5w3jF9rbwKksec7jlHR5u/xAZ+/AU6/mlPxcQoY+7Nr
	jNBCTW4cKe1UC8RlkBVocbjeawbzLr8s2d6ECly/3XDhM9oT0Y3YYoAwB7MrUV6fncSmGHzykDG
	FfvQi8bBvMcnFUUXK19z1CRQ5lBitmZmIE+CccirYd8DwNRHn4fDc1way/2yEWTYNCt4/panC0W
	+8NzqIJP+TUe9cnFU5vwVEnZfnMp96N6QH3PafL34+mxCmHMF3QLi+k+ZY46Pkx16pIK/68XFPX
	XXd+rP96V/+paRbMpiB+yPMCbLvXaZhnVdIFTgxk8Xf2VH4B2QHdDb3jC1yVnkPlXWQOIg+wF3h
	F8VZZyScLqDMbwyts2Y7Tz0QPqngnhZYQ0VA/zGjKYb274mbUR5pi8UgN24/Qn/ZG4MKPUJoT8l
	U8qVRa9XLI4RSylCw2JXqmBWy+jFfmg==
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr70402005ad.5.1798105401966;
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 0/2] RISC-V: KVM: Add PMU event filter support
Date: Thu, 24 Dec 2026 17:43:09 +0800
Message-Id: <20261224094311.1032167-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series adds VM-scoped SBI PMU event filtering to RISC-V KVM.  The
filter lets a userspace VMM restrict the SBI PMU events a guest may
configure.

The v3 UAPI stores event_idx and event_data together in each filter entry,
following Anup Patel's review that the v2 event-index-only representation
could not distinguish SBI RAW and RAWv2 events.  RAW and RAWv2 entries
require an event code of zero and compare their valid event_data bits.
Hardware, cache, firmware, and reserved event encodings are validated on
both the ioctl and Guest SBI request paths.

Firmware event handling follows the SBI PMU event table.  Codes 0-21 are
standard events, 22-255 are reserved, and 256-65534 are
implementation-specific.  Code 65535 is the platform event.  Non-platform
firmware event_data must be zero.  Legal implementation-specific and
platform encodings may be stored in the filter.  The current KVM
firmware-counter implementation returns SBI_ERR_NOT_SUPPORTED for Guest
requests it cannot execute, before filter matching.

Changes since v2:
- Store event_idx and event_data together in each filter entry.
- Validate complete SBI event encodings, including RAW/RAWv2 and firmware
  ranges, on both host and Guest paths.
- Add SRCU-protected VM filter replacement and preserve ALLOW/DENY
  semantics.
- Extend the selftest for Instructions, RAW/RAWv2 identity, firmware
  ranges, invalid inputs, and failed filter replacement state preservation.

Testing:
- W=1 CONFIG_KVM=y Image build passed.
- W=1 CONFIG_KVM=m Image/modules, modpost, Module.symvers, and kvm.ko
  passed.
- RISC-V KVM selftest built with the cross compiler and ran statically in
  QEMU 10.1.5 TCG with both built-in and module KVM.
- Instructions, RAW, RAWv2, and Standard Firmware Event ALLOW/DENY tests
  passed.  Firmware boundary and invalid Guest request tests passed.
- RV32 and RV64 UAPI layout static assertions passed.

Tool-use disclosure:

The original v2 implementation included assistance from
YuanSheng:deepseek-v4-pro.

For this v3 revision, Codex was used to assist with kernel implementation
changes and KVM selftest development.  ChatGPT was used for design
discussions, technical review, and test planning.

The submitter is responsible for reviewing the resulting changes, ensuring
their correctness, and taking full responsibility for the submitted patch
series.

Based on 4f069ab1ec243e6b60dc438772905855c60774e8.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
