Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949423;
	b=OXAusGye39v9JUOJixsYED6EB6vA6vNTJdApwZpP0883R0WEJNZg9xU/DAZHByl0Dyi5
	 CSBAqbRqDKOvFooQLWP1yrQIML7pxQEEpsWiqvjJVvBiOojuwpkzcx6485rDp416q7jbN
	 y1MQl+SJ7WBNbmHUzIXQMnXZvPz6e1MB958bad6FucjRE+Wiaw29PCKUGHhw+VePGPn7S
	 /KLBt4u6pi+HGHUDLjeVhg+m9gtaeyUskxi+555dADL3Wl0DWPuOb6Iw6MmEq6F9mR+cs
	 w57uP4nRl+m1ats1l0pi4h3KKwa5kFCOp/Yr3eCyHlE7KUgYhbATk4B4r4q1crnzQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cFA/lKtQz1BgA0+nvnY7snHqlROl6lkluuPut++SGNI=;
	b=JDpRkjwYEK/FRJETwFFU5bWXSf2KP5Ej3Pt3LXrC0+pgA/b4ffYV3+cmKhfJB9C12R6X
	 j/AdeSbMl9HnNOkOCzR20kuCqzMR1xS5ooggzCUS4UkoBvBvgSOiUjmDhrsHXrfs0Ph9k
	 48rOkzGalTTI4Bc2eWMwSio7BmI5BT1kArv1rpG+YEHwEbsK/UBU3AOXzcF+VjL/x7H13
	 xYxDySoN59Fgu9BTUbgnP47uKNm2B5twNEXk4bEJG+ZgXjbDhfiiuNHwo/bskP5ulpNj5
	 iDXNajG74PERH+AmjVTyHRe1yWrn8EJfunf9jwYyq9cPZ6RTHC7sbpxCuEAnkZTJQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZ+WLzZ9;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998C6606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998C6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZ+WLzZ9
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so72616a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949422; x=1797554222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFA/lKtQz1BgA0+nvnY7snHqlROl6lkluuPut++SGNI=;
        b=kZ+WLzZ9mXBt0wlyx8kO6/x4RjdxVtZdEAXLazMhLjbk8LO00F3k8hFKVx6hHh0XYF
         nDN/BrFuit5r9B4k5YqI82oyy86DBwoJ5CcThtKblihKvg40bpyjpd3nV+8p3udBPcc0
         3cDQTFLfXuK8OmAQVMRz0p/d3heRmSKf0GkHM4o/NfXj1MN6w51bgyDK3/RTSXIBQKLM
         GbA6Kc5MtQRvYUybA2SSvJ4C4OMxWvVFQEWtog3yNPc81gmCkhkJDqTSmcBqZ40aoUF1
         TOq0X5b1vnjOGt2Kpa7mpZvvXTCQSOGKS31wKko5UN8VGYwXSGpqeDo4Ten7yraNyU5R
         CqGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949422; x=1797554222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cFA/lKtQz1BgA0+nvnY7snHqlROl6lkluuPut++SGNI=;
        b=LQRT0j7c4IfkvMaQsg0EqzdoMRyUwv9L09PR68EXoQw8L2oKQ+7b9b0IN7rHkEyURc
         NmjdYxB38AqQOifG+VGRUL9hBAYewgYfM9hfxxlFeX7I+oD5wfdVUiTxNIbe76vrYn5O
         oqnDyvBmFHal8WNhfE0o//y20PSFYf4xvN3vM6w+wetb0kPUOK/ODRLun07yhT+Lsdh2
         igyttZK6y9iwMULBVfYeudTtIXvXf3DAmlMa4njiHmuGLbztkA2G2/jVN1p0kRi9001o
         LOhxjzTuaWyCV3prXhniPBFf3xM8BaFkUtQf8qNtbwMCcJ8YXHfPREBNnLZ8r/tjZmJs
         Vocw==
X-Forwarded-Encrypted: i=1; AL+hErGiisRPj/I7QDElp+cO3mhwU0Fy1nSfalqE8WdPTj7VX/SDQxzxsqUoo0OsMAnofqyzOZsDcGaCkGTXIT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSrqeli3aeMj6VlPsYWDDMDs8tN1dK3vLOA5YR/0XWgvN3OFfV
	0ntcr8CErJv1UlcO4AICL3+A9WZ3o3j6yBtgh+4TSjKUbBF/uFzvUGPm
X-Gm-Gg: AZFdTZcatrTW/G4i0RO+fknqLtvBFWCqvV/zwrKEGXxNkOh2eKoaMp2yw/lo89T9UUA
	Ye5yuxO9bccpxVCvzHv0Oz4EpjSyhlrzOBGdOzX0jiNaU0X+Y2Lf96jFR/fTEG9jVgrH3hmYwNz
	kqV5aXQD0JilAsZf8RhycGUu8EkgilEh0/bTlsSwFpV5HKTEegE4xlAeuJ1lb7jf/68UT2mQOpX
	VyFbV26MEfNXl5XXiTNEobcg6DCoIzuceartaKJlj0EoM7wEJWOJHIcv5Cn34VyZJ2FnM/xz/vg
	TcGtZzzJZ6k6HR1xaSHVUbz4/QRAdRaY+u6VTEcdUR6FwIbUCp64t3PdLI18/eCEFqIFQ1podIP
	0UxDEYDw0vXtco0+bIftflM+SH2YSJnHjmy9qViRFzY5GGKj6TlmgFFD1QEeh7Dibrb2XFshCHs
	+WkyV9NKafikxd+5LSAYVBAG4Ds/M1MgMhIh7h3gKZgjYwEq34utKd1qybHuo0JwwZtA/ZjmVRS
	np4/05KxKRakck4xCxXftbqKqKz3rsSmLpCr0B0+J11luMA914w1W7bsIi7LoDji4vGIgreC3ZO
	8XNQNs2frnWnUNHp+bd0fH8qEZpxgent1xo2ZijR7Ax4gmaAFUyT+QRutnr+nWvAKQ9zHA==
X-Received: by 2002:a17:90b:6cc:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8be9d501dmr220726a91.29.1796949421774;
        Thu, 10 Dec 2026 16:37:01 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:37:01 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2 Gb parts
Date: Fri, 11 Dec 2026 08:36:17 +0800
Message-ID: <20261211003619.178630-2-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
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

The post_sfdp fixups of the s25hx_t and s28hx_t families set n_dice to 2
on 2 Gb parts, because those parts advertise four dice in SFDP. The
assignment also raises the count when SFDP describes fewer dice, for
example a table with an SCCR map but no SCCR multi-chip map. Then
vreg_offset holds a single entry, and the per-die loops (page size
detection and status checks) read vreg_offset[1], which was never
written, and use it as a register address. The volatile quad enable and
octal DTR setup loops use the same entry (from reading the code).

Only apply the override when it lowers the count.

devres rounds the allocation up to the kmalloc bucket, so the read stays
inside the object: KASAN does not report it, KMSAN does.

The problem was found with an AI coding assistant reviewing the SPI NOR
code.

Fixes: df6def86b9dc ("mtd: spi-nor: spansion: Add support for s25hl02gt and s25hs02gt")
Fixes: 68a86d183390 ("mtd: spi-nor: spansion: add support for S28HS02GT")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
 drivers/mtd/spi-nor/spansion.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index b1b14ed0f..172629afb 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -645,7 +645,7 @@ static int s25hx_t_post_sfdp_fixup(struct spi_nor *nor)
 	}
 
 	/* The 2 Gb parts duplicate info and advertise 4 dice instead of 2. */
-	if (params->size == SZ_256M)
+	if (params->size == SZ_256M && params->n_dice > 2)
 		params->n_dice = 2;
 
 	/*
@@ -716,7 +716,7 @@ static int s28hx_t_post_sfdp_fixup(struct spi_nor *nor)
 	}
 
 	/* The 2 Gb parts duplicate info and advertise 4 dice instead of 2. */
-	if (params->size == SZ_256M)
+	if (params->size == SZ_256M && params->n_dice > 2)
 		params->n_dice = 2;
 
 	/*
-- 
2.53.0

