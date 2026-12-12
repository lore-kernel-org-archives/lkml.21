Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110719;
	b=26kTm64ihOF2nF/niROXbEuXE6136NdVkY7FHAFpAWezvU4z1ma7RrnThCd7yajV2J8Y
	 UI5lXE8fQo26MHJErrYhrqOn9zSUjI6imfkYbe2P1MmAfJxMCC+Slc4x2CIkQk46fPxgy
	 qLJxg6Lqs/cOQjzTSf2y6iu8FSbWealUyKNeIvH3jGM+5eXpziuMCuGFUtLWiyzMWJcnV
	 jjr01hWwhSvpAlNaS+9xTt0zy7GjNMRSIhFKMIXxALdzOe8BHN3uVNsIlITo5c54UAmU6
	 GEVOV0DilUK6+DIDnNLVZVgHHdWx0jWnTPmpo2dg2KxGALboI0XKYORgMLPvnUxh8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
	b=vn6BdjtXpTcqMN1N5IM/UHbhhcinEtxVsjbDeniIKfJPxiJSRi3xJP4NsrKznSFPDXtt
	 4P0pkdDydrzrq92rP4NScB+OAky3iU2UmO9yP7GwbCrhLSfduQ0hjVV+kUQsOr/UehRz1
	 ToQLFRiQy4vJpJO+bHxTD0tHBcu7nAh7wvyGVhHNEzCr7J+WVcbA3+udYdUHaPmY+Degv
	 lOdgJi+WA/6zZ2ZthgkVovkz7qOpYhvQ6Gcp4woo/PRYLLTb21b+cdCgeDJYYL4PMXmg8
	 Zubij+iraT+/DyFo22hej5tAnuqoMAvHaARvTu2rCLqrqZ8k7gmidPvypiSor5iPg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+wsXFDK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AC2606A331
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AC2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+wsXFDK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a8eed31158so171674f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110718; x=1797715518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=S+wsXFDK3Ox9SJs8Ie+Xz6riHsei/LwF7LQDg+/O8Aa3c09FnJnAYtfPZ7rwwZ2Iqr
         lIefP5l8hWQ0kSgFFZwTG7aT8IWyrd9bk6K0ZvTSpn2kwWKMZQlLlS0qDy7WXLSalgOP
         DhdPHtgO8/Q11TPaQ1Nyl7Jb9m+dBRSQp/NF051dFrsqFWxw+Q3vNdpmIi2KS+/x8cs+
         KVNKi3gjRaD50b+ohGsH/W1m6wOuI7Y3+7nJs3YMG+BAEb+LrlX1aLaT3ZaFJCK+0u8z
         UA7MGWFuPReeiw1iUMiPaQyaWKZ+VILMWEk9AU3FLD1Y8dhqROuRiZqmowVEWJHgD4f/
         zCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110718; x=1797715518;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=DyrQkqGNzqR1/gJzEnQXtVoBTuRbqSe+aB2EgngK58xtBw4Juy16UKP1N0r052HY1g
         9/bZi8B2E6PGl2WLvcNC3xNc2LL+JjmWlDYVm+nhEy/WsHuNhXrFxzjJN69z3owQ8qJJ
         h4pLdbxiF/pfaC5wb2yqWWLtGcwYVIioCOQgMm7q+6ngek92kOnyHTTwNe9DoS72b06y
         nL03dC1Dc31uj3/viEm9YAg36pgI54B5NRq8G8+5xfoZ+cfP1QesKLBBTFvM0Dx7Oyt8
         YhgM0Yl7WUqZpPOjCUBoaSVwr56uwxXwllrSlgRAI+53RxMuxALHNoSIOjvZsz7gVr9g
         0F6w==
X-Forwarded-Encrypted: i=1; AL+hErEZZ1+TAnUJEKfRMST35LHRuAIgMnRXg5PEYl9sglz5Ft+lO4SsdAcM1WH00LG32jOgjl5EZBQchYbh2ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqzIMqK3k1LjMFSthLHoNlRfmlfYkbfzYUhHErmtdka8Tmw0Kt
	/LPqfD3tKAyq2S/lNfvL86QcYDb00OH9pY8+rlgVTVozSlgwXDs1m3uy+x+xTisG
X-Gm-Gg: AZFdTZeyhoDANRQWwOZrs6Dp8xO8/ILtell6vm21RLiKecjur9/7722WNEzMFxfT9XK
	8nKTw+FNLc4Qs1e0Pq+Me5u161eBOlIb3w8GZNIk/ZuxWzdx2/gRPoBLJK8JiQniZY4qP2ouF2q
	0mVEyDWRCLUSJRQ7FthotRu5rjyxrLaEjAEr3/+00mXzDbYkXmcZXYzJpp4oV1/Fvf9aSA+04bM
	sCMCUR16jnXdAolcB2Ta/L8KAKZAuwwyd2WobE7vu9k/z0xTlwLsvW3M3tgAewTDVGOPFQEvxqL
	Pd2I0bOZgMAcgi+wD581G9ehPCM9oRMoleKENYw1bCtGGpKxctOjOnzzNMWez91cHSCtolpVKTm
	eamPJTjA1uUJ+Vr5xxpC0zv2vg1vhGNYmam/Ya5YQUar5tcObEygnDIMhYzwk5ukReoYfR/B6Uw
	MSTkU08KpzJt6r/FPGMSaahdj9kOkti/6JIQ3EPfEZLjlY4Bq+gKI3KFw4nHrm/Xyt2SnxJtXks
	j2OCufzfnDYTBdNCZO9/ds2sF+BcdHYnq3nBrRw17cYJOFAxc6TTef4LIaiuisetY0tkSwloOF6
	/fwoOIf+pVSdQwSQMMM0WUtY18RcMxqQXGeJJaALf76TeuFZLiUX7hb7cSE5gYISrEcttwnoN6r
	+UmA=
X-Received: by 2002:a05:6000:4913:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e4ada3487bmr5662623f8f.0.1797110717936;
        Sat, 12 Dec 2026 13:25:17 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:17 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
Date: Sun, 13 Dec 2026 00:25:13 +0300
Message-ID: <20261212212514.38464-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
References: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfcmrvl_probe() sets drv_data->priv only after
nfcmrvl_nci_register_dev() returns. By then nci_register_device() has
already registered the NFC device, so userspace can bring it up in
between. nfcmrvl_usb_nci_open() then submits the bulk URB, and
nfcmrvl_bulk_complete() dereferences drv_data->priv when the URB
completes successfully, while it may still be NULL.

nfcmrvl_usb_nci_open() gets priv as its argument, so set
drv_data->priv there, before any bulk URB is submitted. Bulk URBs are
only submitted from open and from resume. Resume gets drv_data through
usb_get_intfdata(), which probe sets after drv_data->priv, and it only
resubmits them after open. Keep the assignment in probe, since
nfcmrvl_disconnect() needs drv_data->priv also when the device was
never opened.

Compile tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..42e878df0c1d 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -167,6 +167,8 @@ static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
 	int err;
 
+	drv_data->priv = priv;
+
 	err = usb_autopm_get_interface(drv_data->intf);
 	if (err)
 		return err;
-- 
2.56.0

