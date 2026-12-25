Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218774;
	b=US9T3l8NUCcaJCwwprOJbUHhgauiSwkPStSato/38xmJqYBtTT8hQxStkrnn0EMi7zP2
	 CDZl6iQyg4JQ0DxDkrU3rrwReZrU9ElsK/vAb03QePjy7dCegEJ3VwG1pUz7CwxItghkm
	 EZ0xpNa3a5eKtpKPbrqqu4C7CkfKgRyg77kGb3OAedCaKT5I0y0V0fSsF/x10gyFzJSsv
	 5QfJsMqu7FeZZFZSHv6Tek59tb0PeIosVsCnVLAxzsQV3GKMKIeJTPYfw7SQfiDOISgXt
	 xbvTU+/rcRXD3SWZfVtVtKylZWQgnTvcTgv8HwevRvXjpzqUe1T2LYIjDcx1Y8Fwhbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
	b=VI9rF53gTiECBjVcbibwE4TyMe37LIOfZORi+cEKRDffhGVqDhMwjJK5QYwpLTrct0/7
	 BdeTUGmYmPZVfCa1KM3M69fAVQLIDSRmYuP2TBMxbhoXMoh0C0iktJ21rUWRqmcswxgDn
	 Koklr00rbq5PO7zOGCUI5R31V8R52UkLPCWQLqgPnbltLWzdCVPFciVkjEzVm8Qc2d7hc
	 dNGzqiVd9qYSrwJnuesGzzFl15ddcshZoN8wRIV3G5VsKnpT6EUKBsFiGOpAgBCrd7W/c
	 qGMNC4j1dx0Bouwfn6l88S7xiXUNMvf0KYGq2Hyt1bO1YR8DdD7b21pMKNDVrtFv2gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX3o0XZ3;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC5E606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX3o0XZ3
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2159788a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218773; x=1798823573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
        b=ZX3o0XZ3rCH+xCdnwsHJ4SifaaIJtbvyccukGPl2LsTzb6chfrOsQUM+E75BlDF2Uu
         GO94X+U3tDpiVsmhlZYoANfD5sZjdDsFQuHSbPjc3bHiyXB1hTi8OyYFJ9Aux3nHaRho
         QjXBX2GIxRduj2WOlMAOrMOeyYhRV0m8y2OliRiWhnNQgpkct5V7Cj5IYondy1FziqjY
         Eso+9H3UXECAN+JEBuz0ZDE48PFWfZ9B80Eq0IMoFyF9zdYO0J4QHTah8j2tsrEO95gY
         FziaWiatafSnM5eXITJba1w15vGjgxouOwNURBNApkZKjGNSXsVXOAQ+9cCNVlwAt8Ru
         LFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218773; x=1798823573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
        b=S780GvyiGk7qmjMujPod35oMkM2kaZ8UQ6rDTd2Om03a5IJqQ9Hg/zkfTn7DhFr2rv
         dUoT9UxSj6zuaz9H/J9QwOYUvcKSMZIJjWDKsbSwZZ/SPH6jdg2eXtIRxHgtm5xZNPXj
         SSwq4P/I6bGAiefltCSicji0mlKH0UfeThKWhNdrvafNcPdWbzTpcz6rwM6peEwCe8rT
         uA/ahU8xARw6dlf2yMdEEZdXtIhCEQne3gcWel/BBBgbIb5rElew89eO5We8O4ilvaHl
         hCOuBgRXfEiT+xzqbmDSGBXAiX/T1z/nvWNziO7LCx3lMU3ZOVoxXzB4ycMuztd5alt4
         STJA==
X-Forwarded-Encrypted: i=1; AL+hErFDjZF8hynV8ROb49ed+NMF4sQvacBzoKgwFZSHXzS/W/HGeuaqTkSHdHXu/ms8F3sa8kT98invnuu0Ht8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5r4mL2TImIKrjgUKRpsqW3Sm178syJllqUviwP3uckFpzZQXB
	PFU3x4GTln8hLAP7DphkjVtIwt+zhi+cbN3HH5s0w7qVIUYlRXN5yiFh
X-Gm-Gg: AZFdTZf+V/FVR9sKHwYstqW3nSvksvzlnJ6CUnOXGbmcrum3AZcEKB9teRF9S46oSlj
	2z/zJeRsRnEZK9yYqJTqaf7VIJ2loMacyCeeyNjm9uzfC3KbM94J3tWD3pG4iZxg93WKyZxOHYD
	2TI06vsrZGcLLbQMClEcHlJGgg1EenE8PJpGntJ+5k59ZFLWy8LUucE3L6k4OZO3fTw7qzk2/v4
	3k6VedQRr9RIAD8LWwBzWv4e2APteGVHC1KGAPIVCWEOKNZC/QlmgghKNcizPx76LHY76PMNy2g
	dgG7pwFyImLHYjRHXkC4rxxCAdqyruRLGeMhYJL8lna0RaF+7lF6HQrC4yaU53JwOSkQ8Q94sWM
	hXECFYrS7c+Rw/92kpETEqC5560zrib7Uk6Ne8cfrQ7Un1isRsXP5M9SwyZ8HeqZmUq1SwqAZZN
	Qtt/Vb5bVgejkTUILaGsLKM1YOno8fXaqVHc8W4eoxHrPhVTzvjuEIBz8ogsiVjFH42tvmaYl43
	0mWJJh5nxW7a5KeF1IJ/pMggjq/NStJ73k74TT913rSNgrxRcyFS+d1eS82e7z9nmyX9HLBx3Mk
	U5iNOvErEPxbEb1Be/WJlpWtjmy7UbagSW8UL4q/K9PuqoLDD2/swgfVw7E=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id 98e67ed59e1d1-3bc0bb70779mr5317753a91.25.1798218773026;
        Fri, 25 Dec 2026 09:12:53 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm27902764a91.14.2026.12.25.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:12:52 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	jonathan.corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] rust: quick-start: document MODVERSIONS interaction with CONFIG_RUST
Date: Fri, 25 Dec 2026 22:12:34 +0500
Message-ID: <20261225171234.91156-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

An existing .config with CONFIG_MODVERSIONS=y hides CONFIG_RUST unless
CONFIG_GENDWARFKSYMS=y is enabled, since CONFIG_RUST depends on
!MODVERSIONS || GENDWARFKSYMS. Document this in the quick start guide.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/482
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 Documentation/rust/quick-start.rst | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/rust/quick-start.rst b/Documentation/rust/quick-start.rst
index f79aa3c..35698c1 100644
--- a/Documentation/rust/quick-start.rst
+++ b/Documentation/rust/quick-start.rst
@@ -325,6 +325,9 @@ menu. The option is only shown if a suitable Rust toolchain is found (see
 above), as long as the other requirements are met. In turn, this will make
 visible the rest of options that depend on Rust.
 
+If an existing ``.config`` has ``CONFIG_MODVERSIONS=y``, ``CONFIG_RUST`` is
+hidden unless ``CONFIG_GENDWARFKSYMS=y`` is also enabled.
+
 Afterwards, go to::
 
 	Kernel hacking
-- 
2.98.0

