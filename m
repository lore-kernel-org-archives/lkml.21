Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635037;
	b=of4BFlMNKzRICYn295IP+I2HGnFTg1omNWOrz1DY+GILv302F65s1qKAojXdZu0j5g1i
	 JNJaqeT/AB7gk/5bymaokhYRZ0qvmY3nFRHWbt0TaxoxaYM0zQxZfKOjMjYH13oRsvaSS
	 CfTRlTE/sasR00X4klV5ulr5bP4+vDJRUWkXxuiyWPX1x463hZS8ww9xztoj6MEue565t
	 wlFnlJjACopnIn/o/oeAgrjrgcJrQpJTIa0LqXhPJmJDA8+GbGO70MfRLNunBTj4L7cBY
	 PSX8+RFADaERUEKQpAxuTSS9qWHAJdXws/znOo9hMnhXIq1wUpK5TeSM57qNghPJVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=238qFgEGI3kQtlPEVTdbDHGjQvxgBQaTlM+FhwHeVGU=;
	b=EnqkKJA2XmVMSj9io0s7kQd9wXzKXmPE8X8PEcgWJ4B70b5tBcQ5Ok0VDOyGc9qJ4fDw
	 4/3MglcGsuO+mgzXD41Tu0QzHjdtrSqPOajaPHkg6vNGAYDvXz6zQHhxfPDwG0LQd7jLz
	 z4DyOpsLaz/LU3Nx3j/jH/CBLI/icU8OfrKBnIyLweXIktxn1fPacpldUqiVl3ZbbrCIA
	 70j9cHsXL5FSSour0Cj0Cs3nIuOJ/VVN+RJB8PM6Rva3XL9uRdJ9p1bSQX1TF2XU6mplM
	 6hvB9+Dle9QiU17Ys/qpiTyszvxraG6tPuZjY46qy2LeILd0dh1jY12E7E8TJVMfrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P9s1UaRe;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72328606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72328606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P9s1UaRe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so65022525e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635036; x=1799239836; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=238qFgEGI3kQtlPEVTdbDHGjQvxgBQaTlM+FhwHeVGU=;
        b=P9s1UaReLQsAuBqdVCPRB/z5cZS9dgWzGbvIthCoTt3qCvQSixLlujiNjgtuEEqNjv
         wyDB6SuUN6SOyUlqbvJiYPGiwXjpquJdnvAvMK394cvqOQKNUmd82S9Hv+M0UysFY1GR
         CtDmYS+n0VP8OD2ujtQCdnZnPVOQ5tDmxaNfuiNVJhij3zVSYkEa7/tp/tfJWhZDEtA6
         d5AAkfjpTdPd99ZSNUqlLbCUlRnXksz9A22OqpzIPt6Ur1B3GLO6F2J5IXVuiU7yPQft
         ng6BU8uHN/3/6Z+2EYw1bpYrDZBNtNJeU03WQXZDUnDUeSVFWbpbAk5IwWmioyRjI9mE
         FJfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635036; x=1799239836;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=238qFgEGI3kQtlPEVTdbDHGjQvxgBQaTlM+FhwHeVGU=;
        b=ne/zAn5n2bYwfg2i7CyRPRQJ9UVhTwrNnXSnJnKY1FRDdh+ymH+Utv2jmhR6TG036n
         6Z5GC7dvKaBBTneLlsVlZlUDUE/Uo3FyyZvC+hmkn1cxBDlSD9smXWodQLG6zw18RmaF
         cBcHviKBG5egtmYqrPea3DcpUUk878ZlhUIkN6lGswFbhALDCkwLFytAHbbgMBEHH4B8
         aad+phU+L5wSCjUpLVAHFkGelZXykk17GObz26CGq0hFwMQ2olIazA0seYvXek/0/EBe
         yAMr8AOJGRwS3zE4ehWG6HYey+F2AGXPLQz2NITvj4zRoJavqvbm7SekCtWjMJjUypx3
         mbPg==
X-Forwarded-Encrypted: i=1; AL+hErHo9ueUfHuqBTHBf2XKfek9x6woy5JDRUpmyIP72hWoYGEJ2CEE3yONCvt4Mtm+ZFD1C1IKm39AV1img1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn7gLAJt5dbCBSA5QfzJ8qHqt2CWlhO/Og+NNLgkM+uEEYkgIz
	RlA1NplcJFexSReyh/7GO/BiE1CTAg1h3uhKI5cb18r7QIZJV0KTfwk+N07fI0NKJEopnPVfBYD
	rDGfn7v0=
X-Gm-Gg: AZFdTZcmMNlmUx7e5OruNusPBCVz+M4adgI2B6PYVH24IxsgNzAj1o2kifQR5RuL3xt
	Iir3+GWkRE41C71uVdXpDrUHt9bpTNMj2b3erFSpWDSW/40uo3OjCct6qPmnBZmT1eHuBHKnorm
	ucJv8KLiUKCRNpONd2IDpVY0oGzdjxjInxIR8T/I9RDi+rdVBBk5m3eI0z5dA25InCOx+UX4gRe
	iExL2kFYDwSm6kZcThp8O6ZM/0KkCv4GKn1L4dntcW9AHWBYfDoB4GT4AuRkNK5QQtcj6O2hWIk
	ibIFdv8hCEWsd0smMan+wmnjcSSA2a37yiwKrdEzG6rdBxEQLpdzyQ6RNnBNIp2Nr7A7VaW/pzj
	O9yiyO1v/e54AdiauhKyxPUCREEyVUCYd/7p++D5fmxRYvkWwbi2FpVi44tcuhEH4KXp6mpi5me
	1IPv2tmfctfgL1uXhmzGQZ4V+Q/0Yx+eudZcFjkRWGss0u1PeyQ+5hMdfv2q59tyRslqen+UcPl
	xmJC6b4fxOqJarbst8ZtoDpgIzyuJgdAPs947UdIoG9mlQcE+vJcyzAvhG4IGsstCZIAw7x5CwF
	Zw4mo5MzygnSEq8gMeyflighiXSFQA6/xqUwFL7s
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bdcf895613mr423630095e9.6.1798635035724;
        Wed, 30 Dec 2026 04:50:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm512387115e9.4.2026.12.30.04.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:35 -0800 (PST)
Date: Wed, 30 Dec 2026 15:50:31 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Alexander Winkowski <dereference23@outlook.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Dom Cobley <popcornmix@gmail.com>
Subject: [PATCH] platform/raspberrypi: vc-sm-cma: fix error pointer
 dereferences in error path
Message-ID: <azT-F0J711lSrwJt@stanley.mountain>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

If dma_buf_attach() or dma_buf_map_sgt_unlocked() fail, then the error
handling checks "attach" and "sgt" for NULL and passes the error
pointers to dma_buf_detach() and dma_buf_unmap_sgt_unlocked().  Set
them to NULL before the goto.

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
index 7ba6e1f2aa6aa..d9535b88f936e 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -431,12 +431,14 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
 	attach = dma_buf_attach(dma_buf, &sm_state->device->dev);
 	if (IS_ERR(attach)) {
 		ret = PTR_ERR(attach);
+		attach = NULL;
 		goto error;
 	}
 
 	sgt = dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
+		sgt = NULL;
 		goto error;
 	}
 
-- 
2.55.0

