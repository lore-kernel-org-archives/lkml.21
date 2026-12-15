Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335861;
	b=y7bJYw7vy8JPx6+tb5cXBdmxdb8OSTyNmWbrL4fBzZf8S3wnSTDtuuNykRWzZa2IZTRy
	 PHQuW0IJmLv4r4KelZeHIbm9LE0+KpkYEtt9e2/SHlyWjqwFxdfQR5x6xc77J5fnwax4T
	 2XymUTWSLIsWK3FMJK2XeBhpi1wKKAxXUOCSNAlSu1BVRdRr2Dlr0LUrIf5oTfCeSxBXV
	 OQk6KhZqFCqaZoestU25g+h5neCsXMtUJITKDyt4jtvkWGg9WrtTC4wj+9haPi9Cm3H9t
	 mGPOC4Pj2gEta85p5vvT7sovOL7kJzXBTt438Sui0Gn0lUm7yCZhvtmlGu97nOGRsKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZErKBKYgyZXxhzUBkLRHXz3Lrj4sCuW0MwpLkUeFBPI=;
	b=wAcH2c1aeHrQ6XKXBRSyG13m5caPMDYtfeDyKuLm49d/oSGnwaTXiszXllGTQBh/Jvf3
	 hpIzkcQPkTbh8NNhPoY6eb9zVukMF6DrjoYBgrOZZMPf+pHKwSKbRa7oVencirFi76FvP
	 DFprWJw1Kir1wffLIrZS3U7Ax6T9gwhLXkqCOsxyVsSOuISmMdT3FnUTgt8hVIhRxazAw
	 Yno7dQBnXWKDFWw3ZpRqsjC1vnAP8KscNquESTA0mPDZF0L2/ORPKHf7DIAAdQKbxRpPK
	 yMDFiXEIIVF9LLuVxABPYyd9iAAtzmLhyEX5iCQpiH7LUPAyEAa0vkhlKsWfxFggfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TsyWktdC;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F0A606A6A6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F0A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TsyWktdC
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4903fc8537aso526398f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335859; x=1797940659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZErKBKYgyZXxhzUBkLRHXz3Lrj4sCuW0MwpLkUeFBPI=;
        b=TsyWktdCi1KgP9o2vcgr/GuNgSWwcwfSx2FsnwGY1M48pu9K0Ro/fBzAvxh2pLB+4Y
         CdsHSXzgaN7DuanXPAvSeIZb73jEPjBNhIdIWtb7VlREBaSy9r0Am0sPZ6mky+mexfE7
         K4LB3NKSrD7NyKu26kNXIABHG1matiSI61+LpQo4QjRoaTyjjWiQPStm2wYylEf3tX6u
         +4GTHS5kc4q2n2sQvsqgqaJLXVVn0AcT6gQreYuA5OoLmjTTZN4GFLnKrIy4gQgEzcJq
         1HqVQBnh8yRAj50sRUqbAbx2Vt8vBpl3qmvsM3L5gyvE/hgUIAw3eV8jsJGtmxYTrGxw
         l52A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335859; x=1797940659;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZErKBKYgyZXxhzUBkLRHXz3Lrj4sCuW0MwpLkUeFBPI=;
        b=OSmY5O3ZrS7QfgSicmUcpNrDyqNz14KeDeefpJjIAfHnemx+amf8C8JoW3Cd7YMh3c
         RxN1nZhXLjmDfn5maXeDf+I5r8e8/j49ysqmmq/K4KXvFgsWUFhc/U51qWNr+I2H1UjQ
         C0fbuZjkylpqNa2E8PBUKNHraxVM83pQY92aN+zgf1yfsFdgD/BwhbV1mLCaxBJwYiI0
         wlIIdrjorE9uuavIEj5EAeYvGec1cob2DBVSSJ/YCqH70QaoJlfu55BNUao1mbztd184
         Ac477Thj538X/vXADoPzUWEn4sQ3GF2QLDvN2z8LxsKncbQTANI/9opvtGuNhe8dWlg+
         dwRw==
X-Forwarded-Encrypted: i=1; AL+hErELhMAqqK+kg7sOHF0xQWFWUxGrCsb+wPuQevl/hon30wITFWfDOq8vKVZjhu2Mjl/BDRDy2Ft2tCay6/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEBhg5J3e0jjdHJRtcMoHbFlajp2tFG0G3kwAHXMcO1Apdz1WD
	nX9MN2TVLdt4oF1pSericYM1y014Q5lzdC8hMu+1sz/osd3ycWhVXc1OwFinxyQJIX+k1soIiPW
	RoAIVnMVjOuvbObQkKw==
X-Received: from wrmj17.prod.google.com ([2002:adf:e511:0:b0:4a3:6d62:8105])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:8:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bd8c1011aamr27573235e9.1.1797335858845;
 Tue, 15 Dec 2026 03:57:38 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:25 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=7E75Ekt+pC+BkqMwu/hN4UDOpDtk+BYJ0n9g8Drwvs8=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISst+xB45CrYTEyaq9DokobKF5B3lH1Wcqoiw
 4W/YM9FDuWJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 RgPGD/oDAAuu7Apr1KhW0uM7FnJXNr92PDgxok+n4a0wSNG1Ly0nH0iwefUVDUY/WnZpKrHwr3h
 yYRQShdKcFZ4nOgd32LJFYWPtAsqPKKnRlhvvOFrvW68/QyiecAKRIOQHRtGSiX9R819Pe6f75Z
 Ekv1omGMK5t9tfh22996DkEW+L5eukkpYlh+OIyxOt72s6MqsgPvlMb7ETNsFtIv9C/oEvVFFLR
 AtKYSocojdOleNiOCj//1to4emDTh1twPTZERGF9Ysaj6ze55PneI+FDXTVEuhmyk8zYh/fd6sa
 xavN9zRINQIIIuK1yQXYp+bPaFK7bhM3FTIlhrJOIlM3/jbXdrrEuTjU1cJH6DOuWA1brFfFd3F
 EFPcVrurOxQOKlOhbkyuWzeUeAK+RsT0q0tHBo5PL0kMwwLfEhE38CX6bOC5NNDb5jR8zUgS2dq
 o9Ga2Y/gnN3fMI2tySioQrCDPKWcPDVvtekDNWnZZqQnvdD95SWSRebhbMqvKg1gk0t03E5OXS4
 BRnXoNPIyR2YZZL01Sm59PJpAE3fqEwp+lnzg1SaG7+CdZBE/dxrmf6/X6mVAzMBv3E5jy8B/Sz
 fO852njv7zljdhRtgvypJd+XFzjkatLc8yUjogi2SNLWv2aahmDnkKsPCiCPq7c/eabZvSX9ev+ Yj4v3Q36pbOvXCQ==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-3-9143688862d7@google.com>
Subject: [PATCH v6 3/5] rust: workqueue: create workqueue subdirectory
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following patch will implement a workqueue builder in a separate
file. To prepare for that, create a rust/kernel/workqueue subdirectory
and move the existing file.

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 MAINTAINERS                                    | 1 +
 rust/kernel/{workqueue.rs =3D> workqueue/mod.rs} | 0
 2 files changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..13c0ef4301e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30271,6 +30271,7 @@ F:	Documentation/core-api/workqueue.rst
 F:	include/linux/workqueue.h
 F:	kernel/workqueue.c
 F:	kernel/workqueue_internal.h
+F:	rust/kernel/workqueue/
=20
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue/mod.rs
similarity index 100%
rename from rust/kernel/workqueue.rs
rename to rust/kernel/workqueue/mod.rs

--=20
2.56.1.987.g2ec0ab4260-goog

