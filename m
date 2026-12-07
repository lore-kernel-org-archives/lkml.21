Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675715;
	b=l88qS/WfTWw5liYcx96Yc8E2LDWhD5YC/yoBMLxmo2tuhAH5Ancr5LQKjGM5NAUScnc6
	 RoDhc4NiSJBXpje0yYcORUJdSQ+kByj3sPHXVT6jwTWCAxldZ6aphytSg+EkBjyBuGzUs
	 hfOeITdoh3KdhDhNITtjZS8xq48NU0ZDnebCaoHr00wd1RfObVCB7MWXwz9F934nNVR1A
	 SIwNNJShM35oudPUC94Rva+dkLLEaIZ1l6a7fX2IKo6djqrf3TFbpTHFf19II9Iv31g2C
	 ZNZ/RiodOg3BFHTbJ4+UErrVEMKUe65rc0GFiIpRor6uAeLCiNJwg5rjnb0SrBlIOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
	b=DieS3yunlpOSS4eh49OF5vfZ1O+flc3nPsOfX5J8DA8Wb7JNoYj9zG6PrvT36ZlOZ7hu
	 uOeDirF5ESURbMsoHK3RK0a0WFXKTLRWtYcMLnxFxGFWHk/iAQzxN4SwaCS0NRccYep/X
	 Jy1ZYFhAV0e8dETlWyvE72tEbbG3/eNbtOlfx1eJvoWIm7fQDWWKYEH8abw/Y/zp+0t1V
	 Sk2gWt8L56YCI1pEMhUcoeK85OxYXYGxH8xWouA8/rm0BAzrbr5YIS5iY3DDNxHk2+p5z
	 BQIkTBmxeJPLXI+Jz2cZ+yl8eRNM89EdowVuAwo4evw8Cn7P0jNj/4KW1SIh4MWs24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nCioaCU7;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CFA606A69E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CFA606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nCioaCU7
Received: by mail-yx2-f8.google.com with SMTP id 00721157ae682-8b35e6f613dso8868037b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675714; x=1797280514; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
        b=nCioaCU7XCE6RGlgtkRKDj9TzzXclMMvRzP5JM5sVpPmUK/aoyU8NqDn8k3KdzssGs
         L7pwecQtWUq7v4tFEP22mNWbcGncJPgZSCj65cL24jn9lVX3WnKkBRotQJwQqami/eCB
         b2QzX2AW3ozh4aHZE/uw69+AKKhUDwfKu1f30=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675714; x=1797280514;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
        b=KZKGI4Wb9iKOIExP2km3w0Fn7ILN9vEToYm9Hfy0KtL0TKC5IZ07/1HHPvJwXKyvY7
         UAuGnjJnm6I9v4Lj6oUZzmwXYvDe2Ge+AIGXSicbNy3HY20u4vkTLVp6Ha/gKVf0P/Bf
         H/rDzXDR9TlF4BqlreILAGwF6pbpujwVgR24THfVxZh+5dV3QyHL2TVPYEe6nSs/YacF
         hYgpRS0ZkiRbXfZXYZQVyS2Uqcga5fYEA2pnnFJIGvAV2WdNG+bFh3MLe8MuZmKXMOXN
         NUuRjMdIUzrKQflGXJMrBPwE6NXMJ22DUY1+YY1qv+AOMonVEcZqq60XAxwRuzN0sc2f
         BlTw==
X-Forwarded-Encrypted: i=1; AL+hErHeZSSn/TEMBZKULjwXc7n/CNKW4kJZ9FqWdhWF8dEdh7wUqhV46hHNGpz5zHD46ATEvpLeUZr7I8rWiMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2M7J/JUePMashcG/C8LCSwAlyy6SiD36pLn7z1rCdSkKd16k1
	J3bZNG5omaKJWGOrUGfcth3waAHSLg3s8AI1DPmn4ikfeW7zRs6KleLF/Oiki4TNMac=
X-Gm-Gg: AZFdTZc73A+P6gIJl0mewXhDWR8ekgdozj1Pbi5kDSTAZph4prfJAYYq0Xq980SwQcj
	oVFL1/vp1SfPco3KceLxBdcHNbOjjAjLQXM/2WmZ0P17RdKYVSCqz2dblftgyjSnFRDL3vvdp7O
	hZZUNXOdzg9YrQKzT9HwrDX61QMPd0/u+TSh+WEXCUsPveci86Oyx5GDKVCkl7Y3QfayCHTkMMX
	ds6LXGhxxMP4kDCWDnMKPOteNEuYNgaFfFNxJuqXHApTErH2DhTyvehYdNWpdlQ//MibKErPuCf
	o2VzoOk4nmkC2A+eEBWSkA8UB3F27Fbc+XfJn0iPd9ZMoxBGYQbWMVOCzqwGChtDPjijFBr3q38
	t1uhP+BZpwKNtXgaQgyE2S7jTTK5jRkf4NJ+rU5khgYkt/clYBLHzmOEtdW755Sm2YUqgGT4tCC
	/9DA4oxx8H3HfqBw0QViEBjpfwTAPwq5zqCa1F/soVlgENYzE/e+ulg8PXmufmiAXzHnK1JTMIR
	gPCNvdc+iU6BofV31ylsmY8bfR7CKCF+cKHyQUWBT4PiZrvFmKXW8y22a6yoKibCeDuZRBWJ1UJ
	3o6dJupsvymtYuOgcn8y/7f3sizqV1qTioW0QyyK2m8KZeXYkycFr0kt9gY/M9ZWQIoR3A2ehw0
	IJF/5+bvCEUmU5fT5/i78BAIXEfPYIDVrHMjOxIT7+oejWspnKvl4F3v2scGQ8tcc/yiy8QdW3a
	Q76D+SmrhQXPUU9MeRplEaloPc6IT++xazcTSjEkYL+fM/Fjw+ufdk/Ae2QPyDm/nig2C3xbW88
	Y9Gf5JYHLSTFschkyODseIgM5PzahF2FP2Mt/oTNNpc
X-Received: by 2002:a05:690c:6d0e:b0:8b5:bc99:8603 with SMTP id 00721157ae682-8b660d97a17mr51168997b3.53.1796675713953;
        Mon, 07 Dec 2026 12:35:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm51070957b3.37.2026.12.07.12.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:13 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:11 -0800
Message-ID: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/3] crash: Restore 1M crashkernel offsets on x86 and
	report misaligned ones
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since v6.7, crashkernel=size@offset on x86 only reserves anything when
offset is a multiple of 16M, and the kernel just says that the memory is
in use otherwise. Before that, any 1M-aligned offset worked. The result
is that unfortunately, some existing crashkernel configs stopped working.
Of course, they are in the minority, since usually most sensible people
would set it to powers of two above 16M... but anyway.

Patch 1 fixes that by asking for 1M alignment again for an explicit
offset on x86. This is the one that probably should go to stable, given
this is a somewhat unintended behaviour change.

Patch 2 reports misalignment, since previously we just write that it
failed, with no docs or message to really help the user understand why.
The new message gives the alignment the offset has to meet, instead of
claiming that the memory is in use.

Patch 3 documents the alignment. kdump.rst currently says that a
misaligned offset only wastes the memory below the alignment point, but
on x86, arm64, riscv and loongarch nothing is reserved at all.

Patches 2 and 3 build on patch 1, but don't need to go to stable.

v2:

- Fix the s390 note in kdump.rst (Sashiko)

v1: https://lore.kernel.org/r/cover.1796416344.git.chris@chrisdown.name

Chris Down (3):
  x86/crash: Reserve crashkernel=size@offset at 1M-aligned offsets again
  crash: Don't report a misaligned crashkernel offset as memory in use
  Documentation: kdump: Mention that the crashkernel offset must be
    aligned

 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 arch/x86/include/asm/crash_reserve.h            |  2 ++
 include/linux/crash_reserve.h                   |  3 +++
 kernel/crash_reserve.c                          |  9 ++++++++-
 5 files changed, 26 insertions(+), 7 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

