Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633971;
	b=lcO6P2tW2f+60LGL8XzVowdxzTQH5Luhd+h0c8I8VOSZZhODdaM05Zukn9s7u9jkd/dm
	 huY8ENAJRyPQZODs0jZH47Da0SeGMUqexoqIczMZd57DGz3PBc/vzoYGsBwDbPPPQRRHW
	 gFPUT6Bu1MONJYOdDYESk3/LQKoJsNb69KxTuscR2N1945m/ChvHvhTuLt13FBVPykrSk
	 eTg3DwLQX6fXssaVHILxdBGYOTLkfuFGA41eUvVZUd1OvIHlr6jj+7BcWp3jZAoesFf9x
	 JqMYos0WmOy21xkYCVXvYfVH5g6MHriqnt5LRhmLOlXwa3bBod96EbzSjn3GJrbkU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
	b=cG5EdBykffr7bon4mKPMXIbiZ4FqHKBqQdk11U7A33a3gqXZ0dCQgrPJAuz7lPzbv1/v
	 W4ggROyimYG+IZPWGOcqyTMcYYlGVLlx9JSZt61/unLTg5W3EWH5kly3Mtx40Pi+pgnVQ
	 3JcCMbatyfzssM61Ny/xnv+VDkgYSg+HSqNUJT9N/yX/ao2YnT5IiMbeLDsJMHvjHJbHv
	 /iVe6QNbrnQVmkwpkWbzj+i+OA3m/Ec0tAze+XFuyk7sawKgy1ASH7QI+9o7ScJibP2xV
	 dkmaYiRcQF/LSZc2d7i0OHoKFrfxR0oonD+UJK+gGf81qByD9JWVm7Nf3iB/nqobNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcTAzNSA;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C5C606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C5C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcTAzNSA
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2050170b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633970; x=1797238770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
        b=UcTAzNSAtz6lCkLI5qjQ39DYJIOASlnJy5ZnKio80lw6qNxSKgS0XwIza4FZQs/Sku
         eMnL6TDv/Lhp1AryvYp+rnN3Fko9IfOOrsh9b+B/iPcNYde4OltUkv1v+kmjNgX8RbKG
         dgaplUWD5RUxMVgcNhw16OceVjk/f8TRKz1r+1+gInjz1IWqtoFLLrz85Of2Sd4rEo5m
         GcsCPi08FAARnXHVWq+x391UFsWemWfkOXeLre2jDLo56A3l16LtEq+SoHwLLd/gKU1H
         It7l2qaqZQpLLh4DA3RRZZjOjqofbjNVgHq8O03f8GLDQdb6kq5TvJ3KbtQ5AJubSZt0
         ZEZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633970; x=1797238770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
        b=rbyW2F8YeSRMeeYgOtfwD3BIlp6zqegXsQ5lUmPh7WzQLGYsz694PCFUTCaix+lxQT
         Fh9Okck4EJTspJ5YuJR3FDvqSmMCk922qfIAtPa0qRqPZHPWusBGOia9Aso0Aszo/ZhW
         OypWW7kWNmvwx5mMM7m7ce1d9X9PwUJ1PAfVZwVHkar3JGOvm02U0spEhCBQthz3DEaE
         f5SEENPwFPeqLL57olhC0Mx5jKSW97itqZU9gsYnSrYaV8ntvl6Sfe/Xtty1zItfglwb
         Hl/U642Ga96Sbu/28mWgh9r+4AkhIFkY0xu92iejRA2k1pu4d6eV2JL5gpfUXYSn0FRL
         S+PA==
X-Forwarded-Encrypted: i=1; AL+hErFtGcKLj9VkwjpmRnSFVp5HYOadtMMLnBugggF6q5mablFWc0H8JrdBvueqcjXF81jrVMwG8ztxj+8wcUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt996jMNIGlIL/hCVaYr8TuYOkdHw1WU8phJzLLPP/d5tZSFLe
	FgtFPUgfZxXyUVb9c3WivADuT376uVnyQgcZnFPho6hfvTcXxQkXnb/g
X-Gm-Gg: AZFdTZde3u8Hc8WD+32BciExqFmSraw2ATUt8p29MHoGRDkBP8AOChMpIX9jkqu4CaN
	bMdiuDAWfb9AHISQoNNJ86WAcNM/ocsPAOvERcqoy5EPeEyWbdfyMLuUA3sxOd7Vs2bKA2jzg6N
	VPZk6xrRXfg0tj1ooPTYucqS8m7klaZMEmlyTuuzT3fa8MsYrxTfJyWtrf6Cgpl3bIlkghXi6ts
	IxE2NrA+HSyPrv8GvF2qJbac4xazb/EygrjbkruEAR0jP2XDxvN3fj6Fqv0aBwWZO5EY6U6zM/J
	brFdAfrrrKhjIoaa1TtvcazFYI/yLgwv5sOOjH/yMN1Q/enWldW6Jop5ZfqDqHYaDJcTpHacIbf
	B4TB1Hp8HRlHTgitpifAESbGcJ36AYuv8JpsWA/p49BsudGwmlwukcjNDoUnvU/gJxEN7Z0fbGW
	ogQg4HfBjqO0v8ciTseF8LkW8sQy+NqKok3J4iDbli6eVihn8SdXRckbSlW63TdbT8O2+9iy5BU
	FgDFi+ogbrR6k5dygiBj+4E3Z66GzutyIJWUOZl6eWDGLJqrPSJKyik1iorjNXaHbPB5H0aPlST
	RETAKYbHgIQOUU2PQzKDkDfUhLVoe7Gja9Dlv+KtYV0kyUOdj/J1
X-Received: by 2002:a17:90b:35d2:b0:3b4:3d75:3acc with SMTP id 98e67ed59e1d1-3b5cbd25cdfmr9787457a91.52.1796633970369;
        Mon, 07 Dec 2026 00:59:30 -0800 (PST)
Received: from loongson_v3_patch2_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21366790a91.12.2026.12.07.00.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:30 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] dmaengine: loongson1: guard issue_pending against empty lli_list
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.16259198951903543691@gmail.com>
In-Reply-To: <<179663395238.19732.4617208337571372786@gmail.com>>
References: <<179663395238.19732.4617208337571372786@gmail.com>>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

ls1x_dma_issue_pending() calls list_first_entry() on desc->lli_list, which
can be empty and returns a wild pointer instead of NULL.

Use list_first_entry_or_null() and skip the transfer when the list is
empty.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
 drivers/dma/loongson/loongson1-apb-dma.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index d24331292d49..b0cf307631d4 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -476,8 +476,11 @@ static void ls1x_dma_issue_pending(struct dma_chan *dchan)
 			struct ls1x_dma_desc *desc = to_ls1x_dma_desc(vd);
 			struct ls1x_dma_lli *lli;
 
-			lli = list_first_entry(&desc->lli_list,
-					       struct ls1x_dma_lli, node);
+			lli = list_first_entry_or_null(&desc->lli_list,
+						       struct ls1x_dma_lli, node);
+			if (!lli)
+				return;
+
 			ls1x_dma_start(chan, &lli->phys);
 		}
 	}
