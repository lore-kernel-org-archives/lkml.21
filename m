Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865105;
	b=E50z5T6O0ptoQPpTDyAoHkWXEvDDFPOpHCL9VFW6KT5hoOI1hhwAse0Ww2CEvoB4qrIz
	 k0Wg/r06sKOTDvFCZkfPaqom0nG4jZXjisrF0QVBLd8G3EgbuYV2K5oLIV34Sq0e4MxH8
	 y8xLwzQlYicsqd8O2JPPqhSVMG6gp3zPESa0BFfmQQEEOtA+o/MAoHunSxhha8ZkI8cUC
	 8e9CVqlMHdHLAbisfELFfmWgeqjUaIfYAyMMIG3SruWYkoyzC2VRqiQ86uLHEFmAGSJ7H
	 oDVrMoXHYXQ8S4bwUXPlS/N9UWKOjwx0cArA2wUoMQvKe4gevRidf1an+B4yjwPtHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=WGjSUx47ovoeqW9PvKj98uB43GXsc6ZICLNrGxw4D70=;
	b=rB8nvJj0G62Irfj3NGbl1PmSlOvUOopASFqyVhB+Ec0jmeOhJgHt6p5pPrbkyTOfioj7
	 pHwLnSwfw3bgbZJGi4fPz8h+ve65HRhbdQrtJB+vJvdxggEpytuF1CNRiiFlSIDdghz0F
	 56vGOeq8WKJPhvtrLGIWhwnlhV7q71I/dnwNx5uj37xrDn/B5WDAllXwnqZqElxmAfw5O
	 uzn8i2rd7Tvpqo+C1LViv3BN8v5zSiYTOCKy3LvyAglr93p9PtAWmpF9ExZ2oXQrbnWB/
	 ds+XAKgtP14Rhl4NuAOp8PfY4bQ7YfiFLCJ0Iotpg6lJtcg2Dqs1QIR1jSM6xGsYzpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fI8YpKV2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303AB606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fI8YpKV2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so10412435e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797865103; x=1798469903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WGjSUx47ovoeqW9PvKj98uB43GXsc6ZICLNrGxw4D70=;
        b=fI8YpKV21uBRnJB6DjSY+E1toTAIRKP3pPOGmJtwAW+YmhJDsJBPBJCzjcG0L8jO3b
         oiXuSC7tS7aVz9f+zT9IxnzFf8j+sn7BqdCxBgr+G8MnrkVQ7g8hq/0YeOpi27m1TEOI
         or43Jfe9Ykf8d2TQlDtGGqUQSfahWrcK5NAgWqzV9DJaHo+YRzie+0Y7jAdxwz5+QsZY
         /xS24y1RGE6APtKsQ9k/dJXf986JAIY41QUAfGpRdspSb+QmY8QeqO+R6C0gnmqA/IeT
         MRdVQ5Y0N8rx9JBs+SyckjViwuAwnLul5HhdCabrFsJQg1Qg/Q9JI+BhBy5IJlA40y+h
         SItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865103; x=1798469903;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WGjSUx47ovoeqW9PvKj98uB43GXsc6ZICLNrGxw4D70=;
        b=vySU50TpQ+2caQ9b/2L9fMoADTuz70t4Y4ZC+/raycO/7qZAHVYn44Ho7ESvBtRg+F
         yimB17UUPVQ5h/oOyLc/IJHUpz2rnCJQ7a31qSrqg7fwSm7YSGfjLHDpT7k/oVP4kclJ
         0OkZndIdlZte4NmgIT8S5YmrSYbgHOYWnHPh6MyY5btDH9FMiZnwOWJBZ09cwB9JH4H2
         krtwUlv+hGzfZfywGHtCzUQ5Nkyo2eP0B3Qx6BwUqTlPDZn9QYBFsR5DLk2tDpBd7ibn
         r9vv4EBAex9VExtXMshvZ3OakyiEnhmHO3hqG3W/+1u47lSwPdYqy483MfIYnu37vMYm
         vr2Q==
X-Forwarded-Encrypted: i=1; AL+hErHiTpToOHuBqfdTuTvpHK83A0H+fQSNXrFDj7eNber6AUhRO2d98tNy5tLv9Fxv4x5SS+P8sfsPVJdVqXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZkXU+KmNZR+gjhWErS11UHSrMlwvmtJZ76ye6rXY2XKINUdgQ
	jgsCYF0sDQ1gOCh7mwC0x8P9OfpaK67CQWD8AGQ43w/ETtGtgJDVMo3pN4Cd9ImROmY=
X-Gm-Gg: AZFdTZeR+M/vJbwSEjXdNoAqfp+kutmX4aRDf4T3vBO8zHXKnDlLYZGUPRUMxBXIsOc
	nhYpf06H9iKXlt7Xw5Fm4MCfBKKPrCGzMxO0vRRd/fjLI7prP7PKV3iWa0sc0pdr9FrN39oWfXc
	T4pNFnVhsOw4KbIb0feM+ZxMO6jO1phN+n1/haDJDEt0DB0bnFatqW/2FspTKowo66feOxZqHvJ
	9mDT2YMpjpb6WeDkltWGxLRL/wTbxPcv3NmjGfNpxmOJR1+DWdHuhp/JpJ45Q0ELzTTuzn/GvV5
	qUD1k2pqNqErCCB8Qz5zJ5/MZjRxJFm/X/xJ22ODCM23MORz6n8eNelk/kSlzITWGuqwkl0C5qh
	/5s9bRJ5JT9Y/8YvOeYjVZrt4qakNvlQdhJJV0omQzHrcZPzg8zlH0iPTM88ID+Szec4zzGMOek
	CRkmsM/heXJulzhAduMWJbqEWr+rd4Ma9gF0HK0dP7V7fhYm8ertw6fIsrgHzEbqqoPmIL/7bGw
	aImWXdGJYTbZn2dZcUnboLVzjoUw0OSOhC8sGEvSxUvGxOs47CMARcDMUlUIsZyBNIHpsvfcMCj
	WrLQHKxPDZBVzJxHQWcm0eK1TfNjHd8p6wPWcja93BCJHX1D01Bd4nf23WiwiDFPaf2D6b2/IB2
	zq1GqbRwBJbM=
X-Received: by 2002:a05:600d:82e8:b0:4bc:9068:fc4f with SMTP id 5b1f17b1804b1-4bdb2552e1emr120921055e9.17.1797865103472;
        Mon, 21 Dec 2026 06:58:23 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm227180695e9.5.2026.12.21.06.58.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:58:23 -0800 (PST)
Message-ID: <96b57d36-67d9-464c-af2a-e3cbd191b11a@suse.com>
Date: Mon, 21 Dec 2026 15:58:22 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, Alejandro Colomar <alx@kernel.org>,
 Markus Rankl <markus.rankl@mesutronic.de>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
From: Petr Pavlu <petr.pavlu@suse.com>
Subject: [GIT PULL] Modules changes for v7.5-rc1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/modules/linux.git/ tags/modules-7.5-rc1

for you to fetch changes up to d23daa5be1191f38eb780cb88e7119164817828e:

  test_kmod: Stop worker threads outside thread_mutex (2026-12-14 13:46:21 +0100)

----------------------------------------------------------------
Modules changes for v7.4-rc1

- Fix two issues in module decompression: correct the address passed to
  kunmap_local() in the gzip path to avoid unmapping the wrong highmem
  page, and use the proper type for the zstd decompressed size to prevent
  narrowing issues when the size is 2 GiB or larger.

- Fix a use-after-free in the module_put() tracepoint that can occur when
  it races with free_module().

- Fix two issues in tracking unloaded tainted modules: correct duplicate
  entry detection so all taint flags are recorded, and address a race on
  the counter that could cause torn reads on 32-bit systems.

- Fix a deadlock when stopping test_kmod worker threads.

- Add kernel/module/stubs.c for CONFIG_MODULES=n to hold more complex stubs
  that don't fit in module.h.

- The remaining changes are other small fixes and cleanups.

----------------------------------------------------------------
Aaron Tomlin (1):
      module: Fix use-after-free in module_put() tracepoint

Alejandro Colomar (1):
      module/kallsyms: Add missing const

Markus Rankl (1):
      module/decompress: fix kunmap_local() address in gzip path

Paul Menzel (1):
      module/decompress: Use ssize_t for the zstd decompressed size

Petr Pavlu (6):
      module: Remove obsolete __MODULE_STRING()
      module: Fix missing taint flags for unloaded modules
      module: Fix data race on mod_unload_taint::count
      module: Move mod_unload_taint to tracking.c
      module: Add stubs.c for CONFIG_MODULES=n module_put_and_kthread_exit()
      module: Clarify purpose and description of elf_validity_cache_copy()

Tian Xuechen (1):
      test_kmod: Stop worker threads outside thread_mutex

 include/linux/module.h     | 13 ++------
 kernel/Makefile            |  2 +-
 kernel/bpf/verifier.c      |  2 --
 kernel/module/Makefile     |  4 +++
 kernel/module/decompress.c | 10 +++---
 kernel/module/internal.h   |  7 ----
 kernel/module/kallsyms.c   |  2 +-
 kernel/module/main.c       | 40 ++++++++++++++---------
 kernel/module/stubs.c      | 16 +++++++++
 kernel/module/tracking.c   | 28 ++++++++++++----
 lib/test_kmod.c            | 81 ++++++++++++++--------------------------------
 11 files changed, 103 insertions(+), 102 deletions(-)
 create mode 100644 kernel/module/stubs.c
