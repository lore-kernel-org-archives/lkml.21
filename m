Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945593;
	b=z9001C0f3o0FTFP3eHhC/hudxMM9l1DvCXen8j+UqHDkhNtqOrI8KnQYpXQCqAsPQcy1
	 StotzYlQtlaKPLbVpc+5RvGriXYH9B/u9ShnKGhhe70wZzdS8tlVkkW/ef8E5EhDjeW0e
	 ZnbgtKdBwChT7aV6iSJc5s+IoRVAU1InA3xFgPyve+nD91ogGL8mM1DziEv5ZnCnFZhSl
	 eKTlaJKulLKgLbBk7l2oKnZQTJt3ALZ/HSoVmkei/kl/GTtd5nQ/JxQWz+F0ykwiLo+GO
	 qMFsQwHH2mqAwyqbArcK7pCZBU3iOcWXBseCnu3V8NdUN3rVdRitJdfjEQrQyhqV+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
	b=QDHtLsSNsOqpdBWq9evSRtMZPEk1wyr1ehximuE9tgueMH6nMfvWYc8jPvcmTQvE2aRQ
	 3HdBlp2crL7y/5a9qEVJ2JIEwK7nC9ALWY1sg5laIcjalDqtxI5Vic1DrnLEdjktvKmOH
	 4sVwSvzDki/Q5f9DBQjyLvQ/+tPtxklFji5zshHZZV782i2i3JM/koG1nErrJVOB4+3om
	 2v8lv4hgkVKYvkRxas7XJtMYY4aLYic49wA3htTO1bvqRPtZ48CkxLFn7tOauhWgt64RP
	 NSATEkwua2QYuTBHlrAF+fzfjJ9sb6bl5cF1bzBVtEuieA/pOQiZCesUgIFSRdozrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTDon32E;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA2606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DA2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTDon32E
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso395085ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796945592; x=1797550392; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=KTDon32Ex8iT+/TbmZWSHwY4lZ47u3nlM2G+y4hgSUwc1BMVR5x5BPcLILBXj3eCyX
         LjZkRD/KWZHw29I1A+PdV+dIoVdB3u8dspURsUEhjGxW+2DV/tAPQkm1zIJQkTYEYyNX
         1tKLYXVCXRtiSUhasFdWkGsdoeNhW4FrPaFKbgio42DIN4YXbxIncx39LvIlNlQbgwmA
         qsJgVqrrlwJuPoCtCKHhhswodXHmE16slRzs9SzEEWVpyK5DgB6DEeVnDZAGChLMTig7
         P/u+hZGk+GP70MXbFyVPpRJghIGXz6Aw3AoV1I9EhNAsIUsed6Prz4PFTi8hF5ggiV6V
         hk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945592; x=1797550392;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=ifsMoYrsxAHSHu1kJ32ioGwaGaDIKPnSVrf4r3yf2r1JaUriVzTwkzh81rLgmGak6l
         EF0E7UkZF8hXWu+e+qMRNhpvFRNVEp5Aj+gOODCyi/e6WAXOUDHiAPnyWkVzAaJjZg4i
         oqwuOzK7K4qE2v4tcV5f6omYkbe7qZbijDynuyFuOPt22zqR28To5WdJB4+FOzlLtdlE
         Z4mzjoqOBw2MN0i0RH6ytKNtiqSel3IJv2OgM7nylsFQsNULAWvklypJbj/4QiGMmOk/
         HxqJxR7ssH8uwVlBDCbASPvEsLAKQKtI/HQBixs/9O2A4NRT17Y3DG/0HMUHEv4mhpqO
         WKRQ==
X-Forwarded-Encrypted: i=1; AL+hErGo+AKWb8DhpAEa+Sx03w14P1bKZ6CvW78IjhiUzvHagUuQtU39HRlxnB1gpUzqKJFt6t4zdMHCh5c9qnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdm4QjJBvb3FPWBBwwA/0GIaWnW9Qc2s2WjFUQcWUZoGQEq38S
	C3yYvs6fykUwW521cxPdifrhLgpT98W/FRugVJR7zGf7rYCTzUMpxK5u/48NCVA9Hg8=
X-Gm-Gg: AZFdTZczaRNJI6Kq1N2jW6yIEU//v+E7707Zq2ys4AShr0JVNYfCImVSRjmLd4mAF1t
	hp0E3yxj9k7rUs0JjAh47YsxH39QQGzBh2Xfpe20niyet1Asmmtk5t/NSP7KivLOMj0Sgn9VXuu
	2/Ipw0tplUPiJH41aXrNs+Kp4LNl8GejcpoglQwppJ+9ZZzYZsmkBL9f0zklwXKj9YKDYU1B05Z
	UvdK0775/PEclcYQey+FXiuAGQk3hq+GKjKOmBGq5dyefbCGadAOq51ULmBMR5TQEYzsRPwg3nK
	Sy8JVBNYezTHp2oEVPdKmDEGc04AiesHj98PQMzS4yACHyahh/Cu/OAfm/1dFJc3be4rzaJ5ArN
	snh4c3vZz3X1zSY9BzzEbtSSUQL5vMpVf/4BBcXW56NdMhchdQ8u4Nn4GrlsGe/s+NB2b8uBfLB
	QOuhyieUbmplInzi7P64mC8tHuLXzN98LrFJxNPx/xCnwKlyP668T7VDApFC7sihb7spPA9txfs
	QrDzaSHorPhob/qu5WDAdJyVetS3rm2ADxa+D4M1pvqMfhthvbGpQFKGCe2zV7MgYL/0qKK45lI
	CPu57k28OyXoljsu0GyAkd+f1A==
X-Received: by 2002:a17:903:3504:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f47d36a88dmr4079415ad.14.1796945591773;
        Thu, 10 Dec 2026 15:33:11 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d9b8413sm2766425ad.75.2026.12.10.15.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:33:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yixun Lan <dlan@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 15:33:10 -0800
Message-ID: <7hecbon22x.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yixun Lan <dlan@kernel.org> writes:

[...]

> The DTS patch has been set in this series [2], Please grab and apply
> if want to test.

[...]

> Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]

Tested this series with the v6 DTS patch [2] on a K3 Pico-ITX: the
controller probes, the link comes up at HS-Gear 3 x2, and reads work
fine (~550 MiB/s).

Tested-by: Kevin Hilman <khilman@baylibre.com>
