Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733566;
	b=ehNVMJQO3apm8RuFk5g5M1AdQJom6+ZnmetprNznZ+Zhn0AcQQEGnnGxs2P/IyZrrFO0
	 R9aXFuvURTWeU81igSzKZXdQ+AhIrE6mJdSMpI5v+CfBxWLoUZgTt+qa2GW7EO0leAM6f
	 NKw3kmnHwZSDm5rYD7k6eD0+ZA5ZrB9vUy1aws4Mr+dZQpW2Lj1sTJ9Y5a8wKtT9Mfnoh
	 URt4GRuNjIkmdlGvmmhDGFrcrqyWKzPaC20U0Y8n55QyMx/CKQPrWG2Vc9dJzNXrrHb91
	 KG/3yS2g8S0mtOEjkjkt2UPCBd9KTtObK5oq/FZQrUrHVtVKwnhfBuhTULffs6wUJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
	b=e1qbVjtgGS0ihIGBNun1tpfgfCYGKZju4RhISmYQS0lvQa8z0F1VQMNRaIHMceHrbE/V
	 i7pjckXtJdQ8BW0u5GIZbN4Wbf6yHIaJ57z/5LLl4svALqZq5az4rMzJO3LZ6S4TZ18VD
	 srN/mQYGmH6WT7P4/bEw4sU2mv/iVQIZG5+rNrdDNWbYigYJzesQIfWr5h1HAsAWksifG
	 b+1iVGRXLyHm7F5dPkkE64I9aPacpTHadyriZxsmiIlXLaT80qEcQ3xg0MZ8iIBlxrCeH
	 j4SZAhvwhfPe0ZOfSiHTEA7nqYIMIVdsc6OZjEdQk95ZEhVrHOZvknkMY4/sGQK3iCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBferbDZ;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F276F606A6B8
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F276F606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBferbDZ
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86652a70a63so5395073a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733565; x=1799338365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=bBferbDZNk5u9xMuWhjAk8tTIoasnJNrCv3GSKC2PfwJ65g4KiVLbY+sXTDOGTGX3/
         ZBreklmPkKLhUBltuqFTtKYllKr4cgxFbiGTfuewOyZsmHhGUowHVFEgGpVwb/jmTzCj
         BQr5p6ZCvqJe9kqEiluDzzclnJKpxVj423Rx5VDKz+so/1Ef0xk9yqcgOCZaFBbzuVou
         i3IXt2NbWveXWwPGnJHMU63Xv4NFtaAnmB/sDdPmWHCSoAEwa9pHF+b2UUK0TjiFX2vW
         JD1KS7PVlezGT19KvTlyAZ1//nCGp7vElD6nitjBrB6mwR0ktTHjhnzIfrUHtbbdWM86
         hJtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733565; x=1799338365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=0iIshie843h3QKXiyz588ML7QdMHxP0TwY0JdkxA0DSVQP8luJ8ylbVL5BFXioxeD9
         onlFtA2U9vKV47itGsboitN+OkWLKN3lp5PVjLfhyuxPfa+nz3aINAGZoWAOREX6zuxQ
         BQS2U1amyWGl9BP4XlOSS98WH9LiXIFNlx8eoLmAHnS0y9yHxeXnfHMW0g/IZFcRVtN5
         UZ2AVXFGN/twp906Ne09hhi39Y+Uepjw76Zr/rDp0+QuGs9JI8DxDkGzl9RHkwlZJ7MM
         Nkhsn8sF0xLognnIZGgvz743qehLgLqQ8H7HRSZ0NEy9TaPSh34woJNpwtDZa9bT18Ju
         K3DA==
X-Forwarded-Encrypted: i=1; AL+hErGRQTjG6BFd08S9Tw3mj9JtBZgSREUr3dPsD6sVysFcwMIjvHtxaLdUIKObUTAxXLSrppw8+Sp9jkLD4G8=@vger.kernel.org
X-Gm-Message-State: AB4q+uELYnJu2Qpy+5MAlgESqQm8O10Y25DzvEtwLfBF4/ApJJW50BYu
	hcLOAw81WCsYuh6GnDGk7Lk9lntAfc2XmiiJBAx0ZCvathTEleIfIux+
X-Gm-Gg: AZFdTZd8DvxWO4DdcvasKYCzRPIxKbmaatUENXnmY8toAZHRfF8KOYOdM/Bg23Xpr6F
	FqsP9d1aZoqahV2bMmyadr0D+mGz7q2XhOFl5OOOylEwBqLm/mIjMR0BRQRdgZUikVqkeMVpVHu
	cKZbfN6lnMLyn4Jh7CMQUawfhxifQwZ33af/cbQiucCuuFkw/aVSGuTL6/3bYWHrkRHItNhaKWS
	J+9++fx95T4GrqbbP+fEVrbAcXsSbsDplbQFb8DT/dxaGsWiud6rUarXh6rpsjXiMhfW6EhJ1be
	4GXXxad516lC5Rs0twdQSfYKznmYo5kGjilZRjA7kN2G07hPTAFYkziDGPgqQBPmmboMMe2xkpC
	2qfY4EM4HWbT8XJEKupmfemYzR9qBNd4Wd8pjpwSNmTeGKSJVF/4bAdNb9CEHdY0+0+HNu1sb/P
	y+J+rveSWd6bWZn4JS1zYTuTVa6sQDZPmElq4NfdzZR9Raso47gJVAlkuKNPHyWO4zjC+U9PEx8
	J1UuXhPZoTXEhWucAk34m7R6SYcmKZsa+6+bE33jNk1Zud5BbB2etwJUzk8CUt45wFywOBPRv+Z
	U0Z5jNa1fwvNz9WG3S+tKM+nB+qLDqXGATGHm55ht6avtWtgutgpJAYhmqFovNhmyNnR63/UtoC
	9wXrKkIvJ4gubUR+gHgVcnAsjEs64fC8H9+hiHgDeAALyUU021eYUTT4cXjlqAoRukjzoln2fC7
	xqGZT78Wv3/tCKAfvyxncxAP1OgCfYeAnuuYCEN1fSWz5dhWK/YI0vFEc4q1BR0D3/fBjo7UX3g
	VYI
X-Received: by 2002:a05:6830:2695:b0:868:7443:f83b with SMTP id 46e09a7af769-8687443fde1mr6809876a34.8.1798733564992;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:35 -0700
Subject: [PATCH v7 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-6-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Detach the active cyclic descriptor from the issued list and retain it
with vchan_terminate_vdesc() until callbacks drain. Then use
vchan_terminate_engine_owned_descriptors() to cancel any pending cyclic
callback and collect other engine-owned descriptors for immediate
reclamation, so repeated non-cyclic aborts do not accumulate them.
Leave prepared descriptors with the client. A non-cyclic callback
already running owns its descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..5c79645f4fc4 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	if (retained) {
+		list_del(&retained->node);
+		vchan_terminate_vdesc(retained);
+	}
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1301,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0

