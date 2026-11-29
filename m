Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989354;
	b=vH6Bkr9bPAV59K2dTP7ylQdp6dtSeuTXj25vAMFQQq6/MTvLUfE7Zm4/2uJAaFSFMXqh
	 lytl7K9e1K/85DVr++lIU7Gf5ZwC2fhZ7+Ftr5MPJQw0fOb7vXpXEuHhNQqayMbgZC8tt
	 OOR/curP76Jo6iINE3lR0lNjHCokHPrFxvHK4Wac8GQ9ZQRqbicvT3XUVPyKPg89gNxxs
	 2JPBp6QjVZM1swA8QzpRrWJtGlDfzOQUGOEKA/4cf5TquPjdu0sU6kSVyncETHGbJlWN1
	 k8YSihEyMjKQ+ujY52FgK0d/Rj9T8cHPeigog4+BYPJK/CC9oQqHtT/E9zgUPvCy8ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0O4ChF+pVaXsPPtzv7gIhtOynFSCFstX76eVzakNTYM=;
	b=Esdyzu862wmzaaW2gxhnQJPfQfND6U9cTQCnoMLIB87koJ43Dc0rjFEBeeq7vMZzz/vl
	 ftHWk71luaap6af6jWAdCilG8uaz5bVBFK0Z/G16ViFZrlnYi1ddcorcZ7YdCwbPGjgIV
	 OrXjcyKl7Qa825eWQQo3ss+jhGB9xx9xXpHkzjaxqkxKgx8Z2CjrvhJkhdY95EhjRuHFw
	 vFLes/nvltN8P5EoJbMMqcFlqzo3rxschwdrhEty6cu2an3N+3Hsc985Q3sfiz9gAhkKU
	 ws4vm3VbwEiX6pc/i5blgbO3nNp1FQ5XgUPJ3fM5YBbZHBG4q45SkdZ5TdYLIE2c4Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+6oOtQI;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B561F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B561F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+6oOtQI
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2382bf051so4986426b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989353; x=1796594153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0O4ChF+pVaXsPPtzv7gIhtOynFSCFstX76eVzakNTYM=;
        b=h+6oOtQIXyapN3qD90lVMsodpBVInezBgYXnwvX6LMkGByQP0i+WC8gb3TRxCyV6C7
         0x2g2ZqIfvep8KssXWpAiTL772hNX1RzlyP8nBpG8YeEJBBskROMSblt/l6l/PVeD90t
         umfHHtuYOfW5KgwcRRMan6Wgm9FH8k0oqfwHysBcj5jJgXkP4BBbpU54p4XAPEXI9CDW
         n4HjrdQMfTPkPfQ3tgDCWANoJc2Eha8SU3HgzhzkTB0no2/Yvr56Im0eg7kuXt0JNvDu
         nC3DHveHKnP4U0PX8LYWk0OBYEVmL+Y6mqVkDTCwF1fEQ9nu7BTFB34nb3pTUymTieDY
         0YhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989353; x=1796594153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0O4ChF+pVaXsPPtzv7gIhtOynFSCFstX76eVzakNTYM=;
        b=c8rKTVWQHK/uFGaghlcLas9tB1vW+aavGrLBe+amQhRDqAJTBKkm+It22vN5Knr/nX
         v+jhVBnS8FBVZz0Gi+BUi5jVWkigoh93V30Jdsyajw9EUkDe+RgrPf40WxwayflDBXnX
         cg2DnER2s+FbPOzq+pYQU8Lm7Bb/e1kM8/CwDOlB/jkjg8dZJ6eG3bEMWyOfh6pdJVgB
         pltaG/agY03qnmqurecj1ZZenHMpFRa3/z/5hB13oTmcrcFyyo6dYrkyvSjBQ4TKnao8
         ahUNONN8Ifnye5/Iyc4YG4T1Jk2DtTfE6RpTqIl8T9+xFrwXYDIOwjBY117zPKPqJW1R
         7//g==
X-Gm-Message-State: APuU4Z8R8Ej4KzUpDYtUyY1gUSfVj7zqmvigwpAVtvSLxbmA5V4LSECj
	FTjZiDF8IgkWlV1lk8unL8pg/cd5YttKCtB7f00W1Lmhu7jO9a5LaVg5MAbgkQ==
X-Gm-Gg: AZFdTZdbrvD0FB/6/BRHs4eIoSBkyXuQBEHKD7ujNjTtl6Lfew1KUv1VqoIvwQB4cgm
	LyET2ByIYGFWS4X3msZtJ5zkcrJtH+5PrGv+/vMACmZDqWRATEvsBwnRc1w5+l6NmBn+y+6nVEc
	pMifn/l8HHC6cTnythhQd5TDcU+gBqYl6CTkM3at1lEbZ+ph9j+f6AtmaOD5YVdMYFhRnQBvIah
	ZgQEkJfrpNImZe9ARmBMd2gNH67q4UkYM7wsnnSRax4mS1c840/9dK/n+IOkjgfNguReYGMD0bT
	TR4nn4VmWCXGXrpfRR/+vTAhzVKc9q7NKYltXR9tXgbfYL+XdHjYIgpv0UpkZeXC4kGLdMDjYIA
	nQ4NAQKCio0xEDGjdGo38lUhHNRus3HgD7DnyhuBCUzfYqYXH/Wf1CjFS1aq9ZpVCxwfVWDY7Il
	vDCEVhLs+ycMppMVt7mKk+3X2t9TpcpOPcU8fg9bH8N5kyMKLU4w1sV7JlX1V/JofJ6QaKKM0dr
	l5OxF5J7qiVcz/J//6flUmtg4U5bnI+MccResMh4t7QymQV1xlWtbpGsRbEsjkIXfkcE9kJcfok
	LBY2YoFHAlJOp5J7o0Cujrt9fesMGoTe94j6NWHzWEXh7ljk/HCqpWcor2sR5vteGK5U7D/YVt3
	oyAFBCPiV9c76yD2BOD4S/G9kacAsZ6zt1g1l3HfqFImz/+j4hNjBA0PD2GrH+TYwkPwVkBdXBw
	+trA==
X-Received: by 2002:a05:6a00:4299:b0:8a0:7dc4:95c0 with SMTP id d2e1a72fcca58-8c87b8da5a6mr30058000b3a.15.1795989353000;
        Sun, 29 Nov 2026 13:55:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm13073852b3a.25.2026.11.29.13.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:55:52 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Srinivas Kandagatla <srini@kernel.org>,
	egc112@msn.com,
	Rosen Penev <rosenp@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: [PATCH v2] nvmem: brcm_nvram: don't cut NVRAM data shorter than its header length
Date: Sun, 29 Nov 2026 13:55:51 -0800
Message-ID: <20261129215551.20747-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

brcm_nvram_copy_data() sizes the data by stripping trailing bytes that
equal the last byte of the region. NVRAM content itself ends with NUL
bytes, so when the region is padded with 0x00 instead of erased 0xff,
the loop also strips the end of the content. Since
commit a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data")
the header length is checked against that size, and such NVRAM is now
rejected. On an ASUS RT-N16, whose CFE pads NVRAM with zeros:

  brcm_nvram 1dff8000.nvram: NVRAM length (2600) exceeds data size (2596)

Extend the data to the length in the header when that fits in the
mapped region. The buffer still covers every byte the parser reads,
so the out-of-bounds protection is kept.

Fixes: a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v2: remove Assisted-By tag
 drivers/nvmem/brcm_nvram.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/nvmem/brcm_nvram.c b/drivers/nvmem/brcm_nvram.c
index 1935fe64e7ae..e0ed18890f83 100644
--- a/drivers/nvmem/brcm_nvram.c
+++ b/drivers/nvmem/brcm_nvram.c
@@ -66,8 +66,10 @@ static int brcm_nvram_read(void *context, unsigned int offset, void *val,
 
 static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platform_device *pdev)
 {
+	struct brcm_nvram_header header;
 	struct resource *res;
 	void __iomem *base;
+	size_t len;
 
 	base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (IS_ERR(base))
@@ -89,6 +91,16 @@ static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platform_device
 		return -EINVAL;
 	}
 
+	/*
+	 * NVRAM content ends with NUL bytes, so when the padding is 0x00 (as
+	 * written by CFE) the loop above also strips the end of the content.
+	 * Don't cut the data shorter than the length in its header.
+	 */
+	memcpy_fromio(&header, base, sizeof(header));
+	len = le32_to_cpu(header.len);
+	if (len > priv->data_len && len <= priv->nvmem_size)
+		priv->data_len = len;
+
 	priv->data = devm_kzalloc(priv->dev, priv->data_len, GFP_KERNEL);
 	if (!priv->data)
 		return -ENOMEM;
-- 
2.56.1

