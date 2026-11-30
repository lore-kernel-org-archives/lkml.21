Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067359;
	b=yW1fNAB8qMqVp9KH4GO44EDdFsOQDyVvqI8SzEKlzccn1dVir2iRrqWBadnQ6Td6pl1L
	 KIrH0Ic8U7ZHYl/PaGCcQebbeczyVc3s3WvakKQcCeZcizKB3VGL1ftkRUAscWrtUiB7+
	 b1YvZ2w+Y0tu2C6KmJlyAZgND+L1MiZggtwF53mQcSQt1byArk8CivXkUCPCwZNbg4LPL
	 KhTl3fQSOe75tJDIRT3Y5y0IbTnq34pAUKthYS+WcMVCe1U11/+zA5TMmQq6uK6qBl/aU
	 wCBVOQt+RQ8/VSWjzzDUXD0cf+6dzlmxbkmxs4AulBON9zKhF1vGuiOknR9WOZHzJjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
	b=PVRu4FuCNuAd0ujwpJsJY8QDGKyKORHM/bwFZovfo5PAbF40Z8yGYRT2U6OSH66UNd78
	 DXsnAM4W58rJhjBBr9fp5Auk0ndfz19UdyHjMYT6GSxR3iERoV7RpIpCX+PDn+PFjaqaj
	 rtG8vUKYd+PBRKNuiUNaDqPsvJsbA4YID0BWwjwOPmbuPZPYsh4OMl0BbZi5pmmgwNGLl
	 pwKEZvjRQQkMo4gUSoYlBcJUUBjb4WQaAOrZyWQ/Gj5EctaXT/RnPMZVSoM5++Ci62Whe
	 s6NdOD5cstzO4z1IGGedwyheIDIF6Y5v9ApkOj0vJ0F7iyYZTxD0YNGf/MhlJEyQTKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRk5VduN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFF4606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRk5VduN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so4832815e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067357; x=1796672157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
        b=ZRk5VduNrol0grNIGdpmpHz1JjRtnARP4ItWFLuDwTX+xB1LG+n1haVTCA+cHxpuId
         dlvkhbiEZfkQMx7+AXEIoTVpLGeQkKGtT4+fUHxIuh/fiSanyXHYgTuGq7utN1gIZW8C
         aar2utFOnFPmpjcQ197XZKsYKjfZjX84M20yldCVE9eTtKQ8ard1YPGEympz4jbj14ap
         KaNXjcer34JFvk5vhTWjQDL8fw6mukz0SsBXkuMAKlLXL7ht5Fn86ry5zYBDXpW84Krf
         ybQY5G1zYm776tBP9zh+s3TOZA5jB25KT+dyOFhGIySwgPaIlScwYtYyIZCyDXbNkCKu
         yN/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067357; x=1796672157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
        b=MPyOMopXX/vvtm8e+ESBX2hxq12RiNNBZnFB+gkFw5M7Yq4EwafAdHGvI+DL4CjmKo
         Ktfayb9O0Oqhb8g1y0muNcbQ91cz9lUwPmysv2Hk3GarVpiV7UuIep72WTa5ZmSzTdhX
         tFpWWze1LlMaoEEDfHSyLYEdxpX5YNdL/rLCLKvqq2EaCkDsvuqgaopKGtVmICAW0iIw
         ATe21CxKo/OyEEDByBJnNp9dKBgHNqAQgOpuc5WbIAKt2uuRhjisFddwN7tP/41ulCL1
         vhp0t0ZBqzeotN/Ik1yCiVQrdl7dCjRtU8ZC+AJ14ZzZW+aFT9SGKVf+j/huyIneF2pM
         HzQw==
X-Forwarded-Encrypted: i=1; AL+hErF04Vp2ALgavegHFEaG81DChSO1IFvmJDha0nhHnB2eBThSoVfU7G3AP1oWcvDL6qlETXodZHkj2etmzTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Er86TPVr702OliQrF9f62cDJ+L3jz5xlwON7ng/rC8KO52lhI
	iiVbb4asyHSVCcfAqsgze/GLPjIDndZf1cTskBuxxL0TDFx7bXkq0Dau
X-Gm-Gg: AZFdTZfpsNclhOk/NpL7nFrB4WhgsAMZJO62PGqqhXfYJ47Rr7eRgIqYxp3KWUoa+vO
	dJk+YlExBxH33vE8FPYwUITB4BkH3zIn0oM3v7T3UsVSfJoDBMhNK4cksCp95EGQo54CD4RuHnC
	ETLATDnEZ0u/AESukZLGLx+3MM5lzAWWqDa3fw5NGIu5PKCMg/bGOnYjh1vPz7RJGdCWMNeUKop
	bIOh4OEV8yQdE6NgHecVvZHLuABLbL0oP9NG+2VRmmZ2FmJD0si+K6y8bgFS0H7WlsEl9S/mdQb
	wpRVTAHakXu4pEyUhJ3S0kWW/d6X8b2WamPYAms/KgpWfi1YGH2ZiQlimBIqmr2/225913OWZNc
	HoB5LzOH8kTWyVTpiSow+ZM66ypr5tC6tj5rKAbjrmzCYNl5MgZtOZNiFgtW/kZOEIvkQOpQSSq
	Xy4p7aLljW1/RRatknGhLCvLFkpv9WpZzt84fisd6N/6HiR9fy870dcBt4s2SkbWdaVOVb4LV/m
	ArVYxnowlLIkBiJEDLGkTaYSsqn8emClum8gjLJ+w+O6gOYvIfwzn+AvejPvrR46kOogoZPaaKH
	FcAg48vYKN061QKWUuOmLiGbPNIkslzLRrFOHBlAEG9x6lTEGyulElm30Vperj25sXI9MVU96cL
	NrPKgAIMFtQzSHkQDygDpEQ7gZWjQKO69e8C/cciLI0J80Q==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr478676045e9.2.1796067356839;
        Mon, 30 Nov 2026 11:35:56 -0800 (PST)
Received: from windows (mm-184-41-213-37.mogilev.dynamic.pppoe.byfly.by. [37.213.41.184])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1731150645e9.4.2026.11.30.11.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:35:56 -0800 (PST)
From: Gleb Titov <dexield.community@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	ac100@lists.launchpad.net,
	Gleb Titov <dexield.community@gmail.com>
Subject: [PATCH] staging: nvec: use dev_err_probe() for reset control error
Date: Mon, 30 Nov 2026 22:35:40 +0300
Message-ID: <20261130193540.1510-1-dexield.community@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

Signed-off-by: Gleb Titov <dexield.community@gmail.com>
---
 drivers/staging/nvec/nvec.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/nvec/nvec.c b/drivers/staging/nvec/nvec.c
index b4ad6cb27..7f3b39e7a 100644
--- a/drivers/staging/nvec/nvec.c
+++ b/drivers/staging/nvec/nvec.c
@@ -823,10 +823,9 @@ static int tegra_nvec_probe(struct platform_device *pdev)
 				     "failed to get controller clock\n");
 
 	nvec->rst = devm_reset_control_get_exclusive(dev, "i2c");
-	if (IS_ERR(nvec->rst)) {
-		dev_err(dev, "failed to get controller reset\n");
-		return PTR_ERR(nvec->rst);
-	}
+	if (IS_ERR(nvec->rst))
+		return dev_err_probe(dev, PTR_ERR(nvec->rst),
+				     "failed to get controller reset\n");
 
 	nvec->base = base;
 	nvec->i2c_clk = i2c_clk;
