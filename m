Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375491;
	b=j6hUV5PaDrOfyqCaaUt5qoNuUQFO4etnI7nBx6kQnTVp6x6X52mTc+R1VzQatXSrIVCJ
	 SaMmHSwpz3erebdCfnmX0RzMPH+T2D+bObHc0ucxs4kMDFyyiT2nRcamMFgQ/3/R39Iiz
	 z0x+16zwBai9AREyEux7gF9q62XtSoK31R27oi+YwbGT343ZfkrY7gioG6NCjtDNMHQeg
	 kAfu9aTiLrvZZQNQRdHJMgvY6lcAMEz6hWOzKizuU+2DQFhsd0a94pSizrzFpB6MSmXX7
	 ywcVYbxNcmKpN4lwMFmJVMjYxT18YbYL4TDsNBPf+I0XLEq0HiR4H58bTUXtEHHwgbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375491;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=;
	b=pokV+DqOeLXtkHKCEppKB+Joil6HGeqgZIti/3Z3GTRPRj/94cP/XXbWwyHi/yqkitmM
	 ST8Yie4kT+KFkT8wLXRmvh4bijh1d14+hlaEz9C74FAkXzJkVh9B+kKQxOymwkEj+GnVO
	 lhery0M98o4R3ad5oHdIIzueyS7APhbycxPx2SbzEM8Rugvqr63H3x6kAF6KGRqtL3H11
	 Hw/aJR2Dg7LiafzWnTF/cTe12NsKlJ6gL5/YD1/mN3nSwTCFxjM2uA1kWHmdxIpyf1y8t
	 wox+3uUGz134ZQiP317o0jt+9r/mVRHldPbBjSBDZPEY/Sy9sRrHVaDlfGJxsrY6Buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DABC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DABC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so13329225e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:58:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375490; x=1797980290;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=;
        b=t5cL/WZwaqTq/buyUljv2YZ64Hq3XWvr6MSiPzY+02/3T1xz8FAcRMIBrYAqPKhfrn
         vzAs56GFON32W+0YAprAiFAvO9pZrNQ5+weOQ4EfZAs497uCv+8WG1lN+LWqJRlVBdQz
         D6+Hn2Gv4AScZt0W4bjy0RfBJoFVwB59jqLUn5rkOWE8kpwEt/ViTw0LduauRfoHDaSJ
         csER3MIG2EdCEAKxj/wEBNE/lsbb3jGqZ4IYC6LlfzVFnN8rB6UWhGZnXy5jHLtQXRQl
         A6oZf0ecjHoDOuktNyq4XZEa/tdx+RgXZxRml4xWCVnEbqIexLQg6qyET8XYmX4AOtX/
         DyFA==
X-Forwarded-Encrypted: i=1; AL+hErGnDITLIwRQoelF9u6+ymuDiOXSaa8IPnjI6NTbO/Q6NilsuNE9DpIWKC9foNhqOo0ooJ8RzFrV4DPSFqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi6VHk5k6wXj1+loglWivDv1nw9ZpeOgQ5lIHnV3JlnuvEBclg
	jJ8zt95WFMquGhcEQDnwn9vbDqlZEHg9MagQ9Kg24MFsdlNWkBSePwwE
X-Gm-Gg: AZFdTZc8sdZBpt3Gb9/rpm7zKsDvyLVcX7ZyYHKSxYhNjlCeVRq24lq49xFsPhYE+9g
	6rCOMUtXpjBeF/BH9t4r5vb2MRFfrr6DLaB4uQhbaeeYMsdhPS0CQGgIHZS1om2G7RlsKykGMlC
	77o0W3xlf9h5+UEtGcMrr/5x7vHyYXncJw4d3F6mOoltvX/726r+EKWTHH/++UIrTj8mDhuSdG/
	vJsjOy5rAGMPWIU9ZHmLouhxniOZP08v54NoJr7HEnjweItJ336Z4i/i+5ICRoSXauXZEUV9v1y
	w8d1+6GU8+vn0xA0jKi2LdMAc4bxIQiNFmC4k6hAbJiyFWatUonGh5eymILKwxiTcS94+XVpZ6V
	ILTK8RrmUBeX9maeeuNk0HVzPA2+CXetEb87Y2uy6hkeSgRJvorxpechWGHJyeEvLfmK9wKMIdt
	UkKkCtQmkvA0OrkpPsgRqT3DMcWmoDGscwllS5+rD8JI2sxqgvgRl5AnoN5boTBoJaM5Eox0K0z
	jn2d/I6X1VfRsfwdBGDn2iOvUXukt1N42bJwCM5H1IR6CpsGO5xk1JGYU7EsaKoi3vl5S5e3PR7
	rvJB8UlozdUVVtluVAH+oeqPQgohskvRS3F6Dv+I2fS9ztrsnK1BROckyFJlhQV/EAzicOFZIhI
	HbERPDKzaJrJcT7MT8uhGbSkC
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr7355895e9.29.1797375489682;
        Tue, 15 Dec 2026 14:58:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273577235e9.4.2026.12.15.14.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:58:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Andrew Murray <amurray@thegoodpenguin.co.uk>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Date: Tue, 15 Dec 2026 22:58:03 +0000
Message-ID: <20261215225803.459886-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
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

Hi Igor,

I tested v2 on a Khadas VIM4 (Amlogic T7), on next-20261215 with my
unsent T7 PCIe support on top, and a Samsung NVMe on the M.2 slot.

With pm_test=platform, genpd switches the T7 PCIE domain off (its idle
count goes up by one) and resume works: the link trains again at Gen2 x1,
the NVMe comes back, and the first 64 MiB of the disk read back with the
same SHA-1 as before the suspend. No errors in the log.

One thing: suspend always prints

  meson-pcie f5000000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14

0x14 is L1 idle; ASPM L1 is enabled on this link. So the pulse on bit 12
of PCIE_CFG0 does not take the link to L2 here, and the DWC core goes on
after the timeout. The T7 datasheet I have does not describe the
PCIE_CFG registers, so I cannot say whether bit 12 is the same on the
T7. If you want me to test something for v3, I can.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas
