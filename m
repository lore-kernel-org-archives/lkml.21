Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402006;
	b=iN092AeYMCBpUrU9IJW2kQSGhsC3wgiWsAMMMHkIEkOdZt/ktWmdXeRY1KNHYWW/PXqO
	 xUx91zjN+qPoIDO2egPBqjNOt8AnQrKXUU+dakQXkk/gj+f1cELUAceL8CtbJvwwBiU2a
	 sCoLeExzQ6QPgFvoypQt61dO8eCnDqXE50JMbcVlIeoz4JDyGvkAVjkmph+8CYkbKmDF2
	 TlmOkqkCidm06jCGzh3t9L1seySX/FsUAPiUI5GNReIi99Tw8pYoITAvTxj7wjua7oVX9
	 dHvddoULoS60ep+72krBIdsyf/7u0yfW55huLaQFZeFBhnmyrL3+liAdsAYoTiSYo/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b2D9VPqOttOTAkGCv1upd7IkDrChtuC1AKJeCEm4DMM=;
	b=r7hf/qNpPmlq017+B7qign5O4Amd5UumwxUHowAKBDc51S8E8ZQE8FxvafrO4Nxlp7aX
	 izhcWRy5FNUvDfZIibQSshLCM7dv7+gG5mvt0fJRFA6vqxtdgd81Io/c8HP3DwzoQGteK
	 hFlgscHh+AQIlYXcIzNc8SPn0TKeVzH/+S7ed2wO5TJ3ksd8EVFAEOdGXDSpYF4ZM03qN
	 l0dIgJKtAoHvQOKDKBRYwAUEdDKSwlH1vXff4xmy1TkwFHci9BCQtrmWFTUKDT2+pbFhN
	 4YPlnry4Wx8VfJ+CAd0Rc8Asp1hNXm6dvyas3R1Yi8BTyUw6JdjKpAWwdSjs6UvtTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGDdzLLt;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8E4606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGDdzLLt
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso62553c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402005; x=1797006805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2D9VPqOttOTAkGCv1upd7IkDrChtuC1AKJeCEm4DMM=;
        b=GGDdzLLtTNGtDo97LQms+grwjsjVcUyasJ24dTz5IcfdiRi7CpuqO9FDdfItRDnw+q
         Q6k40JzMJ5TskRiCbCk0rM39YuRc2GkwVblc3Gj+1YjP06gzMJNWN9PnNTbwVWryaHgo
         tfJrKnjkLQI4rgzaEvCTsRjPIfZNAXY98yJowzwkULjzU+kFO0AvOc3D+r+5dV4WRL80
         dq8fmdPRQsiOYITyyh4Ip/DAjII3tvsTB4dl01m5qA7F2LMAJ4BszdDkVXIHWikm9666
         DvjGJ2+aIRsx+euzy7mS6tSSWbqzDYIGo7VrA2+LLoPdP7boKW5Z3yF1+HwHtmS9jq1Y
         9aUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402005; x=1797006805;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2D9VPqOttOTAkGCv1upd7IkDrChtuC1AKJeCEm4DMM=;
        b=jjsBJUzxNUFojpaZyoxwVu+zi1TI0cKqgE+SirgwHFiBzIuq6pxF9QEHiMF3GGp2vv
         5oovPuZXP6rf4DSL6dw6DPiqnYWn7puYwrzVuDqIh0/yX91+IcI9TzPAB8fXnzJIXxgn
         rOf0aur1WW69ZJxBdiCCDajrJN9Z8QE2q1zSWhlqYNo3N6nCPvzWJsaM7f0ut5TJzqpe
         py5gmhz0ZKc7/H1jVkrMe9xsY58kHOgtJt2+EZCwwCNnStQOdPLkvH3m59lmkKfUlynz
         oC20mwrKDVCUIG5YHg3dWqWonPeryc1Dmzzra51WKi0xKeFLRLFxy9aVyWl8swjWDFhq
         omvA==
X-Forwarded-Encrypted: i=1; AL+hErFxIuWuYzXDoi71A9Ng4i7IYShu3iQVyDU3mgR6yVneIrPY/VJAfFKzCyLBy5+pvnMlU/tu7RbhJjo4kLU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Mh64BwTATgR7vV9MuVTemjR0gvB2kV0XIxA6kiPsGj8IvPDj
	up2V40TFcidLEzV5fHsJcVh3LF4YUPnMNXjz107zD/nNScjCFGzU/maH
X-Gm-Gg: AZFdTZcq9a1TQ9SYKjdLIQNwVOoTeJy/Ae8SFHRqwxHZ+8G0VC5sKzhlrL7rrDShEX6
	/dySGBtwbmdmls9Sw7ZtcvsZpYVDPXupyf7fBkOFSxz9jkdhFvyNTfw/3br4sj5upLJN+fin79C
	CwDJnDqVSojMKNgSr9Y4tgChB0fLhmIV+c2Y1trY68fXJT1J6c/E8fRGOHVu0JdJcdV9wz+jmdq
	iCwKPSWoOXROm6/UhIA25w55AeyzNgFkJIvPHXECRM4x/T+ujG268EHXnhDzkNHbhSwCEZTxKnK
	n0/n947c5uESj15yfOLWARH7OzcPEy07uFraLkWEiOo4QM3Kpfea8zdclMswxhNZwN6LUM50ikj
	XMUi97zHKMtLElbKUNrphxnoCCyGJuEewxkGNGf23uQEZXV6rR9yzVcj0GGxyYwnBAq80wgXk+8
	Vo0dc/cok7L1Wzgf7WcOc/wxYaDIUaEdZVcCTZEvVTQcJeTuZVRKaj4tpMY3Jn9Hm/i4daNIccH
	Q2EcIAeVLVRinSlUW0tgriWhHGA3WDsmm2fP5L4VLTr91iK1mGyCKHtX0r5zay5F8GsuLAAwgF9
	D2immBq/uzBxZPIIX1w/QD518RHL56LFD1AIrlxMu1K7WRzFiCiIisxeTOYFE6K+Sj6KF1IPgAj
	i22XzkAblgp5Z/izAaU6fnxidsPrC7TAtINC/4bXqBUy73ZOJg/J0q6tgTeQKVpiMAbD/Cg23MS
	qduhFoQVRydRw6j+5+pj09+R+EFliJfyR7c/GTevCOQg==
X-Received: by 2002:a05:701a:c9c1:10b0:1af:2ba7:e44b with SMTP id a92af1059eb24-1b5d706b2f0mr2247365c88.3.1796402005108;
        Fri, 04 Dec 2026 08:33:25 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm7844767c88.3.2026.12.04.08.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:33:24 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yury Norov <yury.norov@gmail.com>
Cc: Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Jonathan Cameron <jic23@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 0/2] bitfield: fix FIELD_FIT() for values that overflow the shift
Date: Fri,  4 Dec 2026 22:03:10 +0530
Message-ID: <20261204163317.924658-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

FIELD_FIT() shifts the value up into the field before checking it, so
high bits that fall off the top of the mask's type are lost and a value
that is too big passes. On 32-bit, FIELD_FIT(GENMASK(9, 8), BIT(24)) and
FIELD_FIT(GENMASK(9, 8), INT_MIN) are true; on 64-bit the same happens
with a u32 mask. This came up in the aw96103 v2 review on linux-iio,
where Jonathan suggested shifting the mask down instead and asked
whether the compiler still produces good code.

1: shift the mask down and compare, as FIELD_MAX() does.
2: kunit cases that fail before patch 1 (on um and i386) and pass after.

Code generation, FIELD_FIT(GENMASK(9, 8), int):
- gcc -m32 -O2: cmpl $3 + setbe (was a test against 0x00fffffc, which
  is the bug)
- clang ARMv7 -O2: cmp #4 + movwlo
- gcc x86-64 -O2: one instruction shorter than before

Not changed: the value is still cast to the mask's type first, so with
a u8 or u16 mask a wider value is still truncated (FIELD_FIT((u8)0xf0,
0x100) is true). Casting to u64 instead fixes that as well, but gcc -m32
then emits 12 instructions instead of 4 for an int value, so I left it
out; happy to add it if you prefer.

Tested with kunit (bitfields suite) on um and i386, and W=1 builds of
every non-arch FIELD_FIT() user (allmodconfig, x86_64) with no new
warnings.

Arnav Kapoor (2):
  bitfield: make FIELD_FIT() check the value, not the shifted value
  bitfield: kunit: test FIELD_FIT() with values that overflow the shift

 include/linux/bitfield.h   |  2 +-
 lib/tests/bitfield_kunit.c | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)


base-commit: 209e46e8890d3618ed883eaf816625d9f22df52f
-- 
2.53.0

