Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020600;
	b=NRtgMIjwCz2c8B7zekKJax0VcnimQ8GkhxWY73HzQYis+VNVcFEu0So4L91MA80JHlyY
	 IL4zarD0YsC/V9S7VsO94q9uDrYSaBYyqdRHS8fPsoEa+U8EskM+IL7pJ0Oipmb7lxQo9
	 vYUYjx6vrL6Oqh/OLmnUdM4e0+ze/qW70GCUP26UTfZgZJY7xY79mOPhtMVQcvhuEf02A
	 17o4kglxb1AZ1hUlyjvTnQxHxCcuJaf94d5HSS6mosBrmC9V10BYnqo16Vipy1t5fhAx5
	 td1DUvJNF0/zKtkT6FqSd4v6QTXAc2Krgq0A4x4sRB5EvrobSCf4HF1lHyWdB1x8Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
	b=EUQ1Uhbmdk+M3L7Hr3hc3Ww8M8I6watNBiJq/zsqfG/vZSNmHAHL05cqw0YNgW5plxMF
	 IqXDGgDZ1XqNh8HToj2RKuPv/w6q7/hPlT7HJwHYuovrdS0KHP149SqX1IyTbk6lQkmIa
	 G1CPKcjeMjV7FAdNDfNgFnFJg6ZRk7czYvCSMbjbJBYHCMMI3+FwLphSGjfYKvs7HNRld
	 tjxX6VlVsCNNh6V8PbkqSbdOmKyi23cKHA1ogw8G0zOMHEHndyNDxElg6X3AtAeyJOpxT
	 qVtK+2Q5mWpoY9PolvzkVxYCrlXuU0NYPBSKDAFYk4N851nZXEEP/ei1nmTQsK2uZxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2166606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2166606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso4877574a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=FgYdMJa5pyiQzWpEgX0lCj9/E7rz8gJlEqU9wwWZpRU9IF5fM+McdzbkVRm6asEeeD
         QUccAjl9kDxJptrEiFmxC6tcWRXWI/V2MvQoCGPPnVFRO/Gm0V/xlkc4ZA1uT36HIHqu
         RXZD/HSDAEfpClas2EYqK+i/ylcffOeSfRSursOo8GFJMMemOnk5XTgI7X/nUFVyYVCf
         0X4U+GuPu7rYJq2jB2FfawZBbhZbqbYTsFED3nfTAL5ZZDtYH6wu93ccV7MKAF5gAVN7
         JvxXgco865WVU4R8MiW2isTW7hy4172hUybaKeFsTGHuBo1mf5OE+UDhHw54f9A8ozCQ
         Zz2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=CR/cynkaTEBNz2FtMTxr2JrNY+zS+R+UN/9SmLQCp8iS6Fsc/QcBtD6BgAscliPjp4
         7karELWtAT/ryk3JdoWqJcEKFxGKygUmebUCAM6eB4gKaC/EnzzAlkNxXd0Zgi20yoNo
         sytGkDEQI8YIl6a0Nk0zjCkMZsASqJ6azDXfPq4QZ6ELQgEoqgWDy5uBggkR2Rb/dx7R
         KCc/memYK5nYHALwVqjKI1MGH/afeK/ndA7v+b4U8PBo0WImxyJ2MX2pLAzWuEA8jx+m
         /4OjOE9l9P25Pam9NKzLpZOVGmtQiUEIQLMUaU5k6k0C2zZc3Uu+NoQX3C5iNuuf24xW
         +IkQ==
X-Forwarded-Encrypted: i=1; AL+hErG/WXI+mHNN+Wqyhw+ngTr7aeQOaEiD0k44ZFRhbLf3dgqk8r43VH8iAnlfBOssTp6hVJqKEeDyr+6H2Dk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jX+rspZeSvoi13DnGFQcXH5yaBBl8y5JV8xo5hemxUUo/KWhS
	HOqqzWBjXK/sc6eSteBQUiI0xLlPH2d9cvcOHcOvIVzWRqTTh7Q+nyGk
X-Gm-Gg: AZFdTZfb2hpRkuj92LvYoLONw0GiS6ExTKW26kMlATc0VvXF3HwAGWONzeWnqNI1tqR
	PH3aCePRwNRbxNEOQfQWt0JPYUYbjZTvVucYi5TmlTI0imEs+wDocK6tlOhgcS/8Pfq0SLq9pzz
	p+zSLa9UU+6X6+1HFIAYPajFK5cF4UKjRv7HL60wqKvRSwP2aTW5z9twuydronWWD2FAxIMunXo
	kgauZLXUg4FSRYcNZKmvCd+JMFq5SO3mHFsqacqkr2vMYYfdsBxELG1aJj5DvIgx+VPPgCXqOmb
	qjkJBTSUM6zFfM1bZYXlIcTMYZPUoI9Xtm8aysfgTewE/0F8D3YuYnOsIhJx3zZfNHSx8Rf7JMC
	SNQN3uZ6tq+B6m0QrHhnWlnqgCXID48sZo08fFDgIBixeWGIVp3FSryYnC/heAC0lzgQ5wJzbtp
	N1S2BKrt3TfgBTKFZLFtoRU8biawQ093q2lBEWF/5r5DZbRvaeIZBJCr1fBhZjkkrt78nGXtLPT
	G8JVm0JCiTFdc0Yjd+P4I2l4XZJA8Tw5dRaMMwg+gAlcfGplISo8H1ILc+wp5rAKEILyNLUBH2n
	mORiALmAZBXm6C7MTJYCUUKfgNM=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1

