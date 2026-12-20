Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730018;
	b=nU/7ZYxUkl3wwV/MK6qwy7xMymTh0Lt4nfvnJSnlzb8tJGWDJ1v6knEXckU0yN3kpjlA
	 ZXj2Sh4yuvCNJrFTLUefQ4ZqDGNLAIKOw6zZ0nWlQznR1s4noht3owRKNueosIWVepd3d
	 p00JrbXdy/Kwd46pMSdyfrVQ6VzA7F1fH5aOK/w9hLdoeUeqxxafKXqhbeWfDMRp7+14a
	 sbSlM+sAM/CCyD40J04IKZArC+J/hRjRg1qPj0biMKrMhVgoqMU2jIJnnykgBleWicBEt
	 s3eX/0aRsBbQnWqpLf94tCbd0Ac3NJ+awXl0uyT6AuKpvnxsY0ZG6IJSu8yiS7lDDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
	b=Qud3CZCZd83iYcEEke2x4W+xgA2osogmHnwlQgtuvjPzlcJzhZjYPaY95Snp4WTJDuOD
	 zMkgwvTGgtJ4nNfpsunlpprlox22ikusv0EHWoKUp2iYvTfeAsiGh+FAZZuEBFvkEHiZj
	 Tfx8PEjpN/5jQTzSOM7gTHLSnl46V4RvXzn6QkcV9CysQrQjB9ZACgkrUI+97a1htIILO
	 qy8ZdzAYdV+bBRtQfBRcPVyXs3M7KAQ/SDBHnpHm/h/zBhH+aBmCBgAALa9SvGQvf/2uC
	 cRPEhGnbdXLCKR6ydvOswuER3uSVeh7mN0mw1M0qkEMaSiMPXzgTrXPJxHWaz+6xGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rQDyxDa;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D066C606A68E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D066C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rQDyxDa
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-50a5ee7e950so1515013fac.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730017; x=1798334817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=0rQDyxDanK59njb/Kd/DtnH9hkwG2JAXQCFUa69G3pQqb4AP63nwhe3JCgWgnn9Y8d
         cVJHOyp5hmE1dB7ZT6nDCpCX7eOlTmZpfJLmHdJh2CslLJT+9ctWUyNFv4qbdS2zD5eE
         0j7Lr1UvL826+l34z3myNqiSQCuMoPyjecW29pZ+gJiarbinV+HgV3GS9SN0m/16Prpj
         /Ao5Jgtw+3TNRBuNC0gyaBKLe3gIchPCfLiBk3kniBU5k8oRRUc4pKg4T84hgsARy+VS
         mpdSa6ryPH3SB58IIU1SL2VTNm9++pP1xZfiYi6Wbba4g2gPC/SPWTem1IAETYZT21eQ
         CbqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730017; x=1798334817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=g9yBA3Aba+sW7VPO8iCuJDcKDMj/lIvY4AhIUNlxkRSlucPVJecjYEFF1AkgXWVVzi
         iAtch4evhcpq7cJNtad0wtbeQbr7B7FSm0tgri1s7b+NKdYRYaNNDvkr6YZLtAh+RCPW
         D7jYKHF9LMVkmhjLtzZnvzOmqXXqtsuJUkXK5UywOXIPBbHph5Gszm1+07PRRAcCkEMk
         R//snaKxuoF1Wvyyma5/vy2r7T9KNtfX8X1xNMDANX/p5P6iCz3AtJa8H8+/wDWHl6Z/
         0q566OsLwMUu9lenKQ+Qo4A7SK+I3bd9EXfeXzDsT3PwUehNcA6w3Z667q7asS1SJdz2
         FQ0Q==
X-Forwarded-Encrypted: i=1; AL+hErEtFGeJeAzqiNDlnYPyLoGDZ28N7jBtorTuj3JAW09inSwqFJqXvaV4ERxGL2dmm5KTXCIXtgRiy2V4/lI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1s0TYKN6MowdW8V1eLcLefiiOauJP64v+RKMtp9VIHRO7k3kf
	vpIBMv2yrKQQg00VtDPcTJz+8d5MmYx04LQzmohJY756ByhosdTLtl7m
X-Gm-Gg: AZFdTZevCRKbRM/gS5dwVeSKRRMc7uPoUQJ3lbZPnD48ebBDjqRsOFKKgLeTZZdtOcc
	QExl3SmLaV4m1BovkaKl2OeWCCOr4QV12s/3JnjOnDJfQC2yAXSXc+0kUj5Q5rHuS7q3dKE964u
	Db2aw1SVmwZBLtGbSo7EWF4DJiO/wr9ANzt7PeEHI/DgVQ5ZU1uvBf8LZ5wJMgGFJV9Y8d59tuY
	AJ/dr06CQjNNTUVx2nX2pCuCTQHznU0bsrF/dTpxsx/LK9VPee1wmMEllOenavk0nCfotuj+JAO
	DJvhw+hA4qRsd1M9+WfgpyTbkkWPuBKSuEvDSZgsczQVormVQwpYd+UHLpqxbYauxadLm5alOtV
	Dnmwi95A/hjc0KqGekEV4GmxVdMpzNojR96ZGyM9P1C995+2+hLMWt9Sd9t3zoQQokCogn0gU7Y
	o72uEmrxzPXjBn8jiW65XktqK5KNShIUfHC+TvSqoB4wTgFlh6Onmd5GofYF3Qp/taTyLw8EpJU
	evEar3MGZ/CZOYuDPLGV3xj3Tp+i33dN4Rir+L3A9xlHmbjyi7GZilpC+gXCqMnB8aPyaJ3Ag3d
	vMTTPfH4QHz8OuYYASMZ9MoXZ2C/JM9ndieBM07OOm0KaqMQB+SwTv8WWsTCKuNlsTVD8Gap0AB
	e2zV4beGBSSn+3BTiA1splCDa72lhS26ShWjtO/LLh+ocInKXJblCGESIz5e6Y37vdO+abfZ6a9
	et9y9OouRnyxycM8gZ9dPBSUsyvuNINTcWCEGfsV4Kbv6lxbDFu0yJTu9lsQUWfyCPlIbiHJpjH
	tS/
X-Received: by 2002:a05:6820:188e:b0:726:96af:b8d with SMTP id 006d021491bc7-72ee2be37fbmr1629063eaf.85.1797730016675;
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:11 -0700
Subject: [PATCH v6 02/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-2-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..6fc3a587d622 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

