Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556724;
	b=lL/dIzOG9XCiPKawa8a3Ha2s5GcpQY0+XMSJaEIKY/YiU6F0Q9p8gYH9B87f7UkJ/47k
	 Pjm9P47kTyq/bGIJULdE/lQ+FTNdDkKl0CdkPzIp///l3M2AwFenuMYelOS97ursFmQKB
	 CFkB7rZ5p5l8iHr2fhhg0K8aoGkAICVp/QbmFh9C28OxQuRh2VIF63aLZledaD05tgg9v
	 V8nFrWbSMjgrCSrcbiHU/eJj8k18J2n9hAHRTotxZT/kTA8RwyOUgP/AQsHDtwx9HTpgR
	 VCDpSoy5xGHBdxe3ykgYXvwKh2BGiUreAfMFlqKFkpV6Rbi78uGlwPW0CmYdKTXX/Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
	b=WKJAT7fT7p10x6Zt0xwhTMYvJ0mfvXO5n4GzEruUTFmWEZ90XUae8BZhxDGY2gE20KoI
	 Y+jvBtdK7wvptQwgfDIvegvUOtGRc4aL4SrKQAJyTYHdUlG66Glvx+yltz7pQYSqsJmKg
	 D4KbuNVw7W6OWbhjNw1bC7uFAEWYWPQyqgxPZYHu8xL9Jdzjno0FCAHrCLkWAlQtXM0zj
	 Z9RX3VX5JFAOgeXlwGsAkkdbo5kbZhpepfY65TCdsc0/or2Jb9Y89DJP5R8Ecja44Mkfn
	 /rHvW/MTHY91RCByg7MgmXqdhYoSRtcMBd9EvLT9Ri75tKKc7TCdN0k/caDHYjx5ftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPviVDso;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B39A606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B39A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPviVDso
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so43930095e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556722; x=1799161522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=hPviVDsoe1FfU7uDWP/v6ldq8BFWGLLH2yHD0mcvXjRk+N+gVuoGMT9Ic6P+LOukx9
         gRYDVlxrxNTH2PBy6xYN1mQ/CH1TSx2wqhaa83r3+YtIl/5n6rwtzTPV1116WGdcATJ8
         +3/1Tk863wFhxK3c/Q78cHUVTiXp1Q63MAq77Fo3tQicu/dEtfAbA/iLLJ4yDJIbYJjf
         wFQOvqzZCWhlWrnRGXqMWfFlXT6QruA8YNgtbhBDknpcuDdEfzZMwzeFkM5+apCRqtaP
         fNIkYNVwScg8qbAocycM9LDFpGEptnw09Nt5kZ3tA83Ds/K+6Lku2aJ6KQjliqYAiZmT
         TAqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556722; x=1799161522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=FpKC2iPsCPkS+aHTy6u/tjsdTdYNBqnNj3f7h3q4Ae9DDr0ixj3XeIdKsvLnb/lCP2
         mQ4zm8Uo+MtP8aCWr3iCMm8TUVl9/nSs6pExKTijcqY8L7MAwUhkYJJ2AJjOOQCRq3nL
         EjvxH3lUDOVS0TQ9+P+XUVeefSlEVvouoUjKJey9ke5Iym5jZwh3mRkvJzQQvg5KFour
         ObOcWXzuY9RCbdGolsfYHcpQ5TFWn+TdwIz5PwngQm3gkeXDfLL3q2AspzxDTEbqQlfY
         r//KRprvLTQLpyxVBhZI866FsQaqgeHGatSD+J+Kl1figXjDMBl30n5cBJqoJAcwcTiv
         R1ww==
X-Forwarded-Encrypted: i=1; AL+hErHNAb07487yqd/eBz5vIrMZxmfL5/gZfEgIf0yNnlgVkt2mDKE4mB++ez4Am0Jot7ifuRfNqrqe30AYuTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK90aRvJo4x3niW4FwPKk0OEJi3INQwXdIvAvevGkmZ8c9T2It
	m0v9a8TTW0pd4ZR6xiZONBEUf7xHEbJYyxhusuC3MjHNp1eTuYdKKCTG
X-Gm-Gg: AZFdTZdfPvAS9NnoL4IQ1ZIiCUCdierkR4oXeGi0+A8PY3bF66eZMFry0sGEqcKro+T
	6iBJKcYup5ukHtqcGRJBCVwHyoWMKuDRKWdR9OWOic3kLFJywfcJw8B2N/MvSBuHyUNTaATPWwY
	PjLXOJnOp70Y54Aog83Z1aY2XFnCc30reVNXqqCxDXhNljbp4LjSUPuihzCo+5BIyQ2b1hxI9lk
	GFNlabsEYdzcqQlbKA5eyYEo06o+ppYYV3oHVApBvwyJf9QJNvJwQkDstoIJgmQrmN2Q08nEptQ
	KaLlH78/AYBbFrF1eAl7hBSYqt/ZtnB6cbXmDTq2IbwiF3FfXWuZ1971rs9Fk20Hc9l/Q3l7Arm
	C5dHXzULzbTPz8O8nzmIaWq6pgDLftHau27EGakguTOv4k8/VqJ/60xy1SAanACQzDJ4zCdmbt2
	AaGPi/rfKbV8HVVXNLzgDiYvSSPgEFPE1WHs+rB46oij1dYy5trEWCmXpgMxUkNHqeTBGtBmkCB
	++xN0GluYOxw2S7qC5y0Du57p6WTqL9uSwuFj996oixgGGQdoNiqheNDQzCzhclHBt0EItGeZPQ
	Xet28JzZ9mCo1knA3W2i8k4j/gr3M/3ii9wmjoN6WBG4TWeyWPyDxruRRilSzXiayPbBFvr5Mme
	KoItRjcjRY13RaOX7/7Rtxxht5HVwhoOBSPHjfAfIyVUcdQDicmB3WlOcEW0ubEvei97GTZ/VDQ
	==
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr368175965e9.11.1798556722462;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:04 +0200
Message-ID: <20261229150506.1644-2-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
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

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") renamed
the /chosen property that carries the KHO boot memory range from
"linux,kho-scratch" to "linux,kho-bootmem", but left the compatible
string at "kho-v4". A v7.3 and a v7.4 kernel therefore claim the same
ABI version, while on device tree platforms neither finds the range the
other one passes.

Change the string to "kho-v5". The comment above it still said
"kho-v3"; update it as well.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 include/linux/kho/abi/kexec_handover.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
index 2f4fb9c63..6f12f5037 100644
--- a/include/linux/kho/abi/kexec_handover.h
+++ b/include/linux/kho/abi/kexec_handover.h
@@ -41,7 +41,7 @@
  *   restore the preserved data.::
  *
  *     / {
- *         compatible = "kho-v3";
+ *         compatible = "kho-v5";
  *
  *         preserved-memory-map = <0x...>;
  *
@@ -62,7 +62,7 @@
  *     };
  *
  *   Root KHO Node (/):
- *     - compatible: "kho-v3"
+ *     - compatible: "kho-v5"
  *
  *       Identifies the overall KHO ABI version.
  *
@@ -90,7 +90,7 @@
  */
 
 /* The compatible string for the KHO FDT root node. */
-#define KHO_FDT_COMPATIBLE "kho-v4"
+#define KHO_FDT_COMPATIBLE "kho-v5"
 
 /* The FDT property for the preserved memory map. */
 #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
-- 
2.43.0

