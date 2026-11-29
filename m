Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995786;
	b=nB/vB6vljXyFIKQr8Rnr9MVQ3AOxacHXoGYcQCsx87A59NiMup9WBkJh02Ow3tQbqRer
	 g5fdWFnu2n3a2VaLDjRDyiw71h1bMjCUQbxT7FW6+0DhlAcL81mwHE3iTM90ryWm1LUu5
	 3Jfv/ltEtXoML/hE7uhHmrns34D4iFjr68MmFHJyBGr8mGBxGFIU7/iXCq86MSlleWTMm
	 bJAcz1vBgDHTy3i/dYOipKIhARwX2+q9thvFzdLiR18dyXsQ8KEx/vnzvBS7qmydBcfk6
	 BgIbiKf8TvxJ6yZkOct65iP94/2rW6NVPCJFCzJNGjde+UJC+Ct8OuV823QENXOxqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
	b=g0uNJxNEB3ztWYIlNzk/WrFwRaZVy1vR7UEAJ1PWCXMD0eaC6p4uyckx5dZExJ8xYxcn
	 7fp1TN9kIGqK5YMB0zQw8wNWQ/H/R7LHf8BsSaqNBeNNChKpgR2OUSXvvNp2+6Aos1GQ7
	 lwCiH/Eqk4OiFcWORFlNsM50WGKzTD2JeP7B57EAxHe92Kz05YByPDR4McZjTKM0PArvy
	 mAjVBiQv5bfpMmtP/SX6O+3bEellln8WTZR1FG6dfKfRoTHwlD7kuMQxmqqUndW3mJ0mf
	 IUqAICynsdlgcbYqlQNTsXp5Cfiuy8fKhU0cb7EiYSPwZzCZc2f0p+/pAqYjIjdnPNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVpHdUB7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDE9606A682
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDE9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVpHdUB7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so79649615e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995784; x=1796600584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
        b=AVpHdUB77M78TSt6/o2H0FGhCoPHW7eFwR8aUQJRqzRZAsjxM6pTasztxsD6VZb9Zi
         v++lzLMFD8Xa3J/2aDu09K/Q/Ox2cUXzdivdxnIVjTkWh7anOwaiHNQ0WiSSdnQ9XAxx
         ttKOWqKwwVolnVkmhQ9VT+hhofoSXcjqhWujK49dZCqfhhlUafrRMCvTNrVHEzhtb5JF
         jQBfnjdzPgfSddQTFmJaf0sUTnCy7LGaSfDt9n2PjhB4BgdwbQAq0U6cd6+RkK/xE7jT
         r/7iCHjOzrn2zC1RBhoUrKloySAtbo3vCjpUN6Qo1mjnzDN7+OKAOEh4u7McgBHGMsCL
         9fmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995784; x=1796600584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
        b=jBxG9brNxEvJmYrNcuzTWzhm62M3nkxG17aLrys2qYDNhAMRQtksyV7oRv/OJZFT+f
         YbT9eaRcnM/+f9g7iPV3wzvoLFUjtgizDHx8WJJm1Oz3S6pKhdZIlCfZNXkJVc09nax9
         1dvIh8zqpVZ1qKIORs61jnNUGCw+0tSGfKl0TgMxKuNWorTMW6FCFEsgAOQ3i85a9BRo
         p9+OyuvOyU/5wZHUfTk5GlTmqzQEfspiqTCG22+dNnQqhIDIWb//LGPnXhrZbZAQGJ5/
         0Y/fOQlAChzB2aQjYW7qEf1nmxFNCDDAB/kBR8JB0lxsQWSmU09PMB6Yheu8BHkCfZXA
         l2/A==
X-Forwarded-Encrypted: i=1; AL+hErFI0wKSmc0RTdXCh/YCC8CBNK77IgbXj/X+Cwc3zerTd3qWESbc37YhDQCvzYkMQu6rF6gdu0ucl1qmdJk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SC+eWfjRfrQYS8Hze1IP5PsgIOHzHEiGadwCnk49cj/iE87NW
	sDTshSZbWoYgbhU46ucMDOlZgaVnEyYAyXHLCJrYPvARm9oOI+HJmoQR
X-Gm-Gg: AZFdTZcJW6Wb6FAI1rJxclrVIfJmLKpQXpE/tP2ouMuunTvauftzOKTjHqaU9EXaCt/
	rUfQltEVZ3pkXMKnNtd7JM4hckpnH0VkTlQSq7mcfMRAUTnVNRl9oiqhzKtb6c6WQpATxbeeE9Z
	LiQ4uvfsHg4qMfF1WDR7ZZb0VZNcPS6VpdvLB+mUCcjZkzbAdwrX+WrNRd+fsCc2mRg3+r68ySx
	eHTA+v1kWHW1AUT/AXSD2RXvPBTRAL+CuFHZBw3OIkYlnQqxPZqUAWdsBgXaKBa26jGLpVWhL54
	+Rtrk6f+BJyTo2Nes/L2DOWsiyInHMECyKFq40GkjAMKBN1Z348u+TJI3Agai3usFEH5Z/EqrXl
	IQQtycZ2/Ir4vWBpDL8olthmJZ0Yc78dX8MO+avloubQXR49r1mc42/+5zICV/8Mup2lLqkoHL4
	RqecRfuVa3CPvhEB3MkF115krUICKbVCmqghD5UCSBZNjQvUaaJnwStY7IOsSeAXQrdCvy7FXAh
	kYWqh5kCCDIzKUpD+Etm9Z7zWywFBjlEMZXyQm+f2b6RpIE2slutfRyaAe/qqE52oe5gdGlf9iV
	NPHI0Xt9RUOB+Vzwrv8s
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr68792465e9.29.1795995783790;
        Sun, 29 Nov 2026 15:43:03 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:43:03 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
Date: Sun, 29 Nov 2026 23:42:07 +0000
Message-ID: <20261129234207.138115-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-1-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com>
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

The SY7636A is no longer bound through an MFD.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 arch/arm/configs/imx_v6_v7_defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/configs/imx_v6_v7_defconfig b/arch/arm/configs/imx_v6_v7_defconfig
index ed588add8d31..f02b5605e533 100644
--- a/arch/arm/configs/imx_v6_v7_defconfig
+++ b/arch/arm/configs/imx_v6_v7_defconfig
@@ -239,7 +239,6 @@ CONFIG_MFD_DA9062=y
 CONFIG_MFD_DA9063=y
 CONFIG_MFD_MC13XXX_SPI=y
 CONFIG_MFD_MC13XXX_I2C=y
-CONFIG_MFD_SY7636A=y
 CONFIG_MFD_RN5T618=y
 CONFIG_MFD_STMPE=y
 CONFIG_MFD_ROHM_BD71828=y
-- 
2.52.1

