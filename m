Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405599;
	b=msO2VNFgw4nLWiHb/coM8IfbntZOlgbM8NCl5Yux23NFHW6ulOxNayzkjT+I1XA1y2YI
	 aRFSiM+iPcIZpLZUZXqcGkZGf5fGOLh9afH8CWHZ89wd0w3+gEZ2oEoa5LdZ/fIpa4IND
	 UQ25IlHnSrM0Tzlp12r3CyaxjhT8d+YoMcUamE/z0f6Yy3QrhhVDnvhsd9PqMkCylmX9J
	 s/Ri8OUQQOHXiibfmrDlf1CuZ/OTCP/wL0L7Ck0C7GTmldPZxHR6HcbcLD0P/Ois4DoA5
	 /0cIU7HBrM8xDOpZkTYvQY2FaacG2ICAjf9l1z2/VENTHppXMUOcizir2P+8gqZabxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQCZrXRhKJZr4DOFroL58V1vdV83lzoq9kpenPxOvfw=;
	b=JRoT8KZ+9rIQ5x/eACiE76HAHeOgxKTlSrvFOBLpammLu8s3gyAQ7BDWOA41hFviOYkr
	 FmfoSum+N4gDxJY/s6GfluOTlrb0WbjINVlYxwrhg0RHsJQhnpNAYiw+WeQqdLoaooGpu
	 3JQyk0QnyE84Ixf7tfDtAIGTuT77nuujNHUdjtv0qAZNyMUc62HsXSl3/OdlaQGhGKqIq
	 YYehLe5woEcLb+uU81xtEWkD+GZDXMoHkWTAzDPUvm8lx1/JxH3RSaoJNiSZPJG/cPiTa
	 yazE4kIwADX3oLb3SlGt3D228MSd6Qzq6ZtQaHnMze16NdCQRO2G+uthp6KzhIouegw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSwx7cd6;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B58E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B58E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSwx7cd6
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso8363995e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405598; x=1797010398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQCZrXRhKJZr4DOFroL58V1vdV83lzoq9kpenPxOvfw=;
        b=mSwx7cd6FI/Uf0nDAmW2T70EIvvPmqIdkfRpTk+V/+rbwXfqir1pmaqYjRotWQMgii
         Z6AhLMCTjWOY0s5rTTP/vGITZ8X5dc2ZADP8jgtgW1Cvjd3DXNFGUb+h2f5TPOMNN+Ij
         X2GvWcqpKCbnKwW+KEA4k8VqOlWAKdp9B80q0rAbIreJSjEK9s/5ZtPOhokTYVWQaJkb
         45FcKFyQkfz3vlSRgCjIfTsvzfE5dnDQKbx6LQHwUbHcHDAdYhNEV55TSQrZTTx1/2ba
         Y47o8OGkdo1c4d1X0TNiE/m18zsyl20N6uqmvnScu/ku4Njkd13MUejDrDoQGSxZE89E
         XeBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405598; x=1797010398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQCZrXRhKJZr4DOFroL58V1vdV83lzoq9kpenPxOvfw=;
        b=J4cSvzvFioFyFQsIjgHgNY2rRIHRzzJ5thtinIarhYsa5bR26ssjF6mXOWGBp+uCsn
         GB8UIB7EN89JZv/qrtZ4ww5DALABi9PpqWBuq7UnWf3D6fm9pGAlhSfhOex9sMaEZqgq
         2HfVlUCKDPCyROjoggO06r25a1jLZDK4/IuqL63PBTpiOR529sn/xB6eQK/rc1R57l5V
         ilhr5ABHYBlgOUQpLhaKA8tF8pD4L1Xy5ESLwp+Ds9jJQT1uZw4k2wHJRVzqutzCD+Qp
         6vUUAv7s/yxkyotBcY9YKEb5rZsmVsivCuqq4tSJyED4QtUj9rMy77toRydkQ3KRs8Hm
         aabw==
X-Forwarded-Encrypted: i=1; AL+hErGBnitL/mNsQc9rD2X0ID54mUxgGEuNCnfz16cZYYmWi1ogItzg4tlIeyucUfZyGMtSHbhS9mzrTEaYSnc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wPdSzkK2SITWN+r0VMEwyrBQngEun8hZJ5RnTemcfzkPBpvFx
	P3OqHZnBWnaQB8RHV0xNJZa1Ngi7Kx+yIUVBBLGkb6HZ8wJiRaqeCzdg2cjwDg==
X-Gm-Gg: AZFdTZcDS5gmLyNIhCpSp2EofPCTI7KmYJHR1FNHbVEpwCYqfZd7YJzUmcRS+WTCHz2
	SeV/VtQ5FPghqFad/UoeiDYyGL7TNnJ9uC1hjBh+EwfrjgF/WwkGxBNd6igbtdudqm7/Ciqe0r9
	KBKBvlzmfjVf/vG71m5PWaJWmybLE+990uADKre6N+uHzj+JL9iY80ouDunZn7RmHCgkYkuy0vl
	B8msi4Y96eIW8SsbrKLUoVNuM0h4b48joRw/HAuVuh2O6Kz5bFpRFf5DpoSslFrjmvka1b7hNUn
	cWWhCfsMgtoI2MErGvrci3Q/3YamTc1wOAbMvr0gCuyaO0UwYqQynk3fn87hAh7TKSQ6Iro4QKd
	TdI/OREl4gWtLb5NZ1Njbl+a93Nblt64CmwCtezrLqsz4ljUMZQOV+t+4K6KtJ2DXcxMZ7WQgTI
	GM3dplKp1P99b+/Ca6ysWBcC97DfXvzhogLyzgl/3vZ1LimSvD+4ka/jRdS4xPDNQ9RHzpP7NMZ
	WGZy3nvRpx5+PsWsIldG9HLIibbA3zVztgYzPJvfYT6uiJ7BxbptMHaY74+OIPaswLvwAU78KsD
	SKl2Q9fKu+CDF94j0J0NB5QT93KdhkKLa6wR+tYED3NIb3VJvCGdo1LropIqXsJtTjnNAIhkda0
	+v68J2TOQwyn2BFc=
X-Received: by 2002:a05:600c:a48:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bbeb8f8306mr53574805e9.34.1796405597305;
        Fri, 04 Dec 2026 09:33:17 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm6404830f8f.0.2026.12.04.09.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:33:16 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: david@kernel.org
Cc: muchun.song@linux.dev,
	osalvador@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 22/35] mm/hugetlb: serialize private faults with truncation
Date: Fri,  4 Dec 2026 17:33:14 +0000
Message-ID: <20261204173314.142518-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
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

Hi David,

What about the case where a page cache folio already exists? For a write
fault in a MAP_PRIVATE VMA, hugetlb_no_page() maps it and calls
hugetlb_wp() without the invalidate lock or an EOF recheck. If truncation
runs after the lookup, the folio is found unmapped afterwards and the anon
copy stays mapped beyond EOF.

Taking the invalidate lock before filemap_lock_hugetlb_folio() for private
mappings would cover it, what do you think?

Cheers
