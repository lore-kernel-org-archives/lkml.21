Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556729;
	b=psVk7VKJOKnk8uQiEKoYUxt/6MaaGf6eCj8WnWVe2i5HrbO0YO5OtaoSazLs12sP+IOr
	 SUmE9cLLeZ6RcKgELr6vVXicuyZhkc5MP8fKBGe/La/m2YGh9C0uobwT5paTnLT4eY5CW
	 PGheZJzNOdKmV9veGfCOANE6u7EACMMyRzXhigYBQ75Xwt0QA0rNkHeF7LRdEnfcta4ht
	 6yp/Dc4XS01iPTc0xcVMTOWQXoItlvBGte+ufLxwFWwSY9wvckLd3hHtBLtmAcfZCA3PR
	 wwRUV8a17Ie/wKTAT9EjnrcGU1xQLbD3uSV3nbb4DpNRUXg+c/FLUEKiTDwE/ukmccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
	b=BEeUQ9BGgxjedX3BsTKcDjijaLCc64oEPeS2d7Rgpn0ukIgkAICnZaCuMhQM6ehfBTWX
	 kHtkb9hIKNAA8nYwhJ4poTwnz75a4LgXgkKODrQeBEVY4qXGakWokdTQvVHg/qS7YX1C5
	 +XJfY5QHy00JKXAvwPj4vlDSYozl3YR030cWJNutKYhpt+2nrPJNXQKeYwG9npxdlfU+b
	 JPs19UwNRImbwJdgupxGrtc17RL1j74w5vL3f2KfWQozb92ytNahrbXH82uwH6T6sSEUg
	 eK3vohmho++Kouz+nlIdU6b4uGBto60YUVrFayOYw8EPZSW95WyQMuBqubsSmQE8VqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeuoZERv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF40D606A6A8
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF40D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeuoZERv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so58919205e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556727; x=1799161527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=aeuoZERvxTQKoTkObdimH3nKvvyvF4KegqNaEXgyoWCLfu3zTh/0F5NyJuuI1SdqZq
         tQd7rOa4IXLTBQqjQtnwlh73ufixnwFW9vu9YI9k3CGaMV1UoCM5/u0FbxUcfpx8jwsg
         kkMoG9vg7HB3uEBtQJ32KoGf3Gd1EEMzfpOP5Gvp1u+IoVmo6Ee3yM5JhGpG1DruPJtQ
         wli1pbVTBgZtkBOLwR7/EBABze9M1pp4ZmfoApB29ZZGTjtCgpVa0Tto4fxT/S/veCnu
         bzb16QGc54/82487ZA2tMLfmcwaNmhi65dGS326wLLAzZe6LKTyMK6FyUBrjSGgDmJLX
         pz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556727; x=1799161527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=oleHS06+TrOyV1zSRBm2QCE7lBuPSwjgsDmCTiojYENWwCo6wI+xfX9i1doFHeEUYk
         3EfpTb0Pcy86VUtYnn/G7cFwdAqcfLf+4/6q9Rps3qGPXqZzI5NC8jag7QQ3ssFGA8TS
         ZdXzC2I/cNa4aLumNDjNM9BASs/zSUgzf6NEMCxBa4SlHLl25rw6ljuWgPA2u3q4oLVz
         xdFmA7da8hM8RAHX2Khi+l5bVNH/Q3ScHqPrA12u0RepNIWpAqmeN5QKPA0xTbm4DK7V
         K4LG+Fy0Gp9Yn1C5DlWvKcBpjYXowjBo6a/+7RGYjY/46bKnChwMhLFcMqLqeyr1wmmA
         l9qg==
X-Forwarded-Encrypted: i=1; AL+hErGCIhIcMT/O+OK8eeZ78vLyGTSHWehgCyV/QCm4XaRuXHDiCUomZgR9A2+w7jltL/HFW8zn6yYHBCIpX9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfAqVSWAtNwaldSvkQ/e2Oz4pL+Mf585iodNLFTzTKjmg0KVX
	Tzq57Q4dej5bgCVGXOnx8O/rQSV1Df7xIydFhU+Bfc3fCjQGm2nHirDm
X-Gm-Gg: AZFdTZfv8xHQ7hp82wDyaoUy1aBDy5INh7Zcy4sQOQNZGi1kPtS5UaBFKkFIvWZuxH2
	qI/ItH7lkg/6jiO6/7X9J7767OH7PbmEFfl2W7XEbmnoeagaVfsyZ9zyUUuxheXJKpbgml9zCp7
	N5Nl1Pvtg9EtFKVfFQVSjlB7q3cAhg1NbH2ZEg/TB80A2ZUXIl2nSS5JtUovMRRATves0EPo2bu
	xR7KdOkbQBBJUnxcYjAAGDRWHJHUH+Juay/iEFVXaSeaqia8e4fN1ECVH9Edd7KSmTONuTsjjce
	7ZefuFHt6sV1hSEvF1FAJ6ZTjTmQriduk5gNajRKdhuiBM8TPGWpasB35K0/iBRrc1QdLV0Tptu
	PCPfQedquwpuqWbARKtPkG8mQ45m9ojfcAoI58oWj9OODYRWGV7T0IHWXmS+lOKLMjMgwkODnYF
	OQv1PU0PcoVuvdanKcYWyp7Id42b3qwilPbcrSJcqZYwlmTrqt7jn8OAIEStKmE1WczUzDZyLcp
	wn+6hUuBAgEAI4RRXbDCD1oOfo8TorygX2ZfUUAthd408h6vi+wjcWy21o0sn9ywPH1r/L00aXR
	X/PAtjn6Kw2uRGBITOS7onMEaO72pB8eMl26ZUMsSR/ISSxdk4Qw8LsxxvNBOauRmrFwY+BStGt
	elw4So+U/pLh7OuGzHQ0ZjMIdoSsv8kj+97JQSVxnKvZcxa2EQJLDSJXaBS19EeGCMppQWZKVkQ
	==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr380875615e9.0.1798556727039;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:26 -0800 (PST)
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
Subject: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot memory range
Date: Tue, 29 Dec 2026 17:05:05 +0200
Message-ID: <20261229150506.1644-3-kazuruuni@gmail.com>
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

early_init_dt_check_kho() returns before kho_populate() when
"linux,kho-bootmem" is missing, so the compatible string is never
checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
arm64, a kexec from v7.3 then boots as if from a cold boot, and the
preserved state is lost without a message.

Print a warning when "linux,kho-fdt" is present and
"linux,kho-bootmem" is not.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 drivers/of/fdt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..01c82770d 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		pr_warn("linux,kho-fdt without linux,kho-bootmem, ignoring KHO data\n");
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
-- 
2.43.0

