Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376952;
	b=xUY6luiON/7KX/cREcobdSbITfkbpafQMCe2G+PTK42H3coW1kztk7nf8yGVY0EQMK6a
	 XYCKlYRw6kZJ3/PfOvWP5dwIvYCHH+YnvPquYSJEARAqLvUthsJg2j2cRJvsTHS+VFfqE
	 Uf0ZmHg1aCJLhpZGNk48fd/sQdui1vTkWRvQlCatEYE4WsQA8L4DnE4SCMGW2kjs1vec1
	 S+OMzRv/ob7V8SKZJy7AIyXZclGYqO733RT0dB+JbDFW0PMWNgebZLjq3jbGTrl+fI7Ti
	 OqqSUONb1ETrsFYGYJ1UE1XsY8cUkKoERgkwCyC3QlQD73YZL9/tfdedMmeWbbCe/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
	b=GgolkoSutUcYYZTVQwJZDX/NEwkFtpakFO1pBL1ye+a6NtvPS6deyYMYEohTEWjMO1Wo
	 4rIPQrpwiaRp/pHsun9uxC34z4VYnRFn2KSUylwJle91aXgZz9jqfUwN/eI1oxuRwylY+
	 u+ygDx78rrGXOLrh3KlIgWKl+s6PapsYbfiLTvk6JZDGXZzlI5kzRsBz2Z9anOEvBTztv
	 gXqrMa1KiOnaiQ6jKKiKeh1UWPRRVMLtY5ZLM8YMORLSdaxECcwhlj3lzjg+oBloqIPMT
	 Dr3KDHOOfDILdLnbE/zoEcoZq3X6umtoL7PlLjNFAQKcPaVu4uykBTMZ8rxzvN0e9mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8e4XMrn;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357D3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8e4XMrn
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so847093f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376950; x=1797981750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
        b=S8e4XMrnQvQvaJNt708EDS5SpjNNwFeiEFsZ3FvjZhq2X5qMPwSrLYm5FoYy4Eez+H
         GkRJqjUMVRAPCEdnd77vEfiSpjTIiS1+SYkCSSXCJNvpil57P30DQ5brltAwKbPAXxNp
         46SHDyXhqmIWW88Sj450ma0FBZnMY44F8CUUcWy0tyNWibUTGnjW8KA7RP0raOTs6Y4j
         FpCvNU4RyQTa84640QYyhbt4Fo0TSwjm8jj9tbSyfMRIrMRvKYTXEtvuob2NzRCnPXKQ
         DsUynjuHCE4AHEDRJuOWMUpvljKSahHuTnwkwBhpshyGAt18+v/58ENn8jVVALGQtesE
         tEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376950; x=1797981750;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
        b=CPkwzV3OwtbT6KM994etbN6bZeDVXQSQBeM9fIBR8Onz58gigaz3WKntbeHJGoe1ir
         LBT1JTIXK+15q7kvkQ398EpvYEnuGrWEEV9TZ7+lXkfHmof59e5l5sGXozoyidvBAOnM
         twbEBb4sc+YvI9aNCBafOFnFeXM4qJ8mhXv6kabAP3X9Be3OxU6G69c066FokVeVNt1u
         jeL4FB1BcXCrQnbPABMDl9m0dsRP3zV8LoUiY4bZerG99weI7FuG1hbPVUO+dqbZhXzS
         f9sOa9OXCM3SD+qDA8YFiqouwqCv4Qc2FzU1jMxrOmyTZkILEzzwU9N+j4DPuZb+fVNk
         JQGA==
X-Forwarded-Encrypted: i=1; AL+hErE6oj26qNvIVrjUnLkSGBPLz/4RuQ/4XSLOqvGxjuTERr4SgJ+gpCDtrsS03GFaQUtMh4XM4PRrHfXMR30=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnIgxXE9B2AajOYFsrsuZnBQ2Y9kPAUW83bjb+oScqmrOatVGU
	/a5GBBGEhZlGaUUmK8ZrBnPBxb6RSnWFXzP4AULPKcBmVNRarzBEWGpH
X-Gm-Gg: AZFdTZfuKLfS7FI1MT2XPmJrWVXca3xKuK4UpeT4F6S+Blp50w2qX4tAChIC+XtIAJ3
	9iX962SWjPNTLS9yjgJJaWhZO2gzf/k6eFxk+5roCTMeYo/Krhp0Ac68D41/Qpj1M4pT4JnLC9A
	i4cZjeEWtjj/8o8EqS7YlRUSQz37elwszsjxk6qgp6qkrVfot2qU3bnzKnM7Gv7tzRdsjuY/pWb
	3Ov0slahKTmIbakvSGubCYFSiVc/7QAoRFNszzVmkVW990vRJgXOBZupF75CJmfdguc0nLXKjQH
	nHxo66AgBM6ePb0EyGXetUCy9+dxvb7NCQV7hAX+G/cP3W5viu0Ct++SzVJsAyFt92wIOFgAR+w
	w+2UpBAcmiGtZk0gQ0K4JR6ULra5+4ga0bRlUrPcxcacBwixZ3xu24WNdKDMt16FVUlmsK8LEtf
	biDblHYpa2yKsQjE6u0AG0uRgkd4/HMvyJ4U5cs4pPy9YGigTDraGlI8nq6QwIH6SbNed7NQgwq
	xI4kJUgxaMnMNTwtbV7qPqAk+lV8dvd5iSf22DUvb9ThjBsmN9sV8RB39Q0Jmk0uGHwv4urxsUn
	CZCb8Q/Ij4aamkVaARke/aEp2eNRP/WkTmarY8t79/g00dKyEjRKuXEeQg3qYIcubilS3M0oJOt
	/Qjd7fU7J0HlZF5sLDaM0/tahvWrpP8wer9SrQuJmtuloLnCQdpEkUAppWaLb2ELxuTSD643WFJ
	uCyV0e7Jik/wfVRtfvkhkXqnbz
X-Received: by 2002:a05:6000:1445:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4ea7ad5e69amr745351f8f.3.1797376950488;
        Tue, 15 Dec 2026 15:22:30 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm1559812f8f.39.2026.12.15.15.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:22:30 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
Date: Wed, 16 Dec 2026 00:22:27 +0100
Message-ID: <20261215232227.2415847-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Intel LPSS, the DMA channels of the SPI controller come from idma64.
If both drivers are modules, spi-pxa2xx-platform may probe the controller
before idma64 is loaded. As it requests the DMA channels only when it
probes, the controller then stays in PIO mode:

  pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO

This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
idma64 about three seconds later from the root file system.

In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.

The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
mode: it drops the end of a reply that is read with pauses or at less
than about 4 MHz.

intel-lpss has a soft dependency on idma64, but this has no effect if
intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
with an LPSS SPI controller are probably affected, too.

Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it is
loaded first and gets added to the initramfs, too.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Tested with 7.4-rc5 and the Fedora config on a MateBook 16s: no PIO
message any more, and the reader works.

The times per byte were measured with spidev and SPI_LOOP, 4000 bytes per
transfer (PIO forced by binding pxa2xx-spi.5 while idma64.5 was unbound):

          DMA      PIO
 1 MHz   8.06 us  8.02 us
 5 MHz   1.63 us  4.52 us
10 MHz   0.80 us  4.47 us

The data was correct in all cases.

 drivers/spi/spi-pxa2xx-platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-platform.c b/drivers/spi/spi-pxa2xx-platform.c
index f59079824520..f58c67b8d047 100644
--- a/drivers/spi/spi-pxa2xx-platform.c
+++ b/drivers/spi/spi-pxa2xx-platform.c
@@ -215,4 +215,4 @@ MODULE_DESCRIPTION("PXA2xx SSP SPI Controller platform driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("SPI_PXA2xx");
 MODULE_ALIAS("platform:pxa2xx-spi");
-MODULE_SOFTDEP("pre: dw_dmac");
+MODULE_SOFTDEP("pre: dw_dmac idma64");

base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.56.1

