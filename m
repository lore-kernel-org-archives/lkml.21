Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730034;
	b=kJn6Cq0B6l4ZDd+XW3Wq0NsxYDQmueTdJ+j5UHVwQzxJGJTUfLRcns8yZInE9ssGiTm/
	 c9R+dJHvjZH59fOleOp37/rvRgEVbvLCqc6SIIyxIiRa8tJmeRV/E+LrIRB18bNk5FNb9
	 unwxgP4X+KRhEJHztJ+Nb7x0WQE8yB6g851yN8R3L7y7NcfK9AX1TjNWERr5k4rsXiehd
	 G9kaNve5myR24hTIZF3cwly+l1OsJORw/BrCl7sQYgzLT09Tst6STdBn7YQ3k5CcOqesC
	 VhqYWc+lTj1XbSiK3kdlsOKDZCxU9xHt6ZpAgTzdAJONCSNWEBesthXWZNhoSvkUzug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
	b=HyJ4kSblfU7rMuniOdG4bQRfm6BPTCiBLdcB7LOQPuwtTrSmAhni4u5sPgXJaOlLVBIj
	 JOTRPaUmZt1ruz5X57LGkxwMnX6zggAFOtrJz1eW6c43sBGZXOa6sF8wbOqEp70XpLLYB
	 RoBXqcT2sP3Xp7vil1X1duwnlGsVoANW2FhzfIdcPBzEmrHc/NzPAaii43pL5zLZl88vT
	 C5mjyPJkp8xYr1CBojGAdLCnekjTzv1accOW5ni/uDAwn0QNW3ZTAFe92dEMnqY4lMpAH
	 miBOJyBfkKvVhmangjE3NJwPULax39Y46t3T1cxc7UbKiZr9xybbuir5KK0rrqsZcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBPKV7r1;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BAE606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BAE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBPKV7r1
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-720bbdbdbfbso1907457eaf.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730033; x=1798334833; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=TBPKV7r1GWp1v1/QUOzcA6QR8L7dT/VbzGE+5OxbnKM6KAz6nNWnR+2+PbvOIivICo
         mcnppA06vvuht6qI6Bd3uBZrwUa8LNuou35MWqd3pl0knIVTQ0SDxMwfBf4zorcPEgsz
         z/eJ32lumefl2gntfoGGw7/8JVj7Ko2lm36lMTus9DHn91X6bNT4w5yYjAZ5qXZQD/Ca
         fvpo1g4+2Wg2bPwV54E6Znf7i/zpRTksSJ/hp2okrbtaGqVkleIobUzXYQ9l6mT3ikv7
         syl4bTS7RoUU5hJjAE3bl9fT+tJLHSsjPxB3uH+hCNrC8WMlWDiB63rjcgtXMHXef9w7
         L8Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730033; x=1798334833;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=cGmCFFqm1WTVNj6vN2w9LwwMToVpMDdJLEncAJTqtHXtggszsMtoWpOpZV8VxWeU7K
         B+EKJ6eaCO5/nTLvkj3vu7Dhimgad5GcEsQLOnNemDFQOyZS1fNsV1fAmXrJWUf235qi
         EF6PEgKqinWQ+49gbGIqI99rHhtkHyBP2Ba2fG3s/aimVKtPSui1TFzDFcvgX1z5PJ97
         wcd18YI8p0qm1yHWgkS7e8LUnN/YzfheLidfv4OPC2c4jS6cO/qtQKuQbmO9Yx0SuyUo
         /mTeSFFDo2+8X9iuGk7GrBt6+5ePh2G98RmsMKYCylHS17ZaendpXp00tJZPUKjxvolE
         waRg==
X-Forwarded-Encrypted: i=1; AL+hErHoxkK48FgHiruvXhTpHtHfh8YmMCD2LOu9H0Ei6HYpZmz2kZKWzZsefvZjb/PM0U03Eb88TzeTNjlEdF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj81R1e6iAaaRuEcndDMVQSAhLMtYYiJ6wbG6B9rmENOKMr6Sn
	VyyyxX+/qwM0ZObK4lDgYP7L4SpLo2PXbcQX6gwjvDE/3xN5275lQRLT
X-Gm-Gg: AZFdTZf0rBY1vTqH18+YoI7/Aa1sMl2u9vcJMWtpOfsFDsP/yugmkQ8lVq0zOFE5NWy
	afkjvXLlZRCtpOd/W3szYEm0g+0TkC61E7ZcXzhT6y2UQB9j8YIe5QuCwSdJLWoJO7WKfJCdbsi
	WBXohqkNEGpXre/pVlcRIjGbNr26XCcQ94ctuZR0u302cr8mYoNxsT0jr7zYNkQHnCGG4Hl8Mjp
	9+8LZjkmdja6N8AZqMnALrYkF8HrDM3C1Bu52Pn/hL+4X32qOmdeNYPDpTgzWwY7JiC0cOPIwWQ
	C4v5o+53nCY7tsggZ5uSIN2qx7A9YuGJCj+4WLqDckazgmqwT9yH32Cke5ypxMjKWP4QpAB146f
	I5eMdX1JbLIaob+lOrV6pnLF2geKS49BIka8HrSzWh9BlSlbgaabsEsF/LU5XY51eVAW5QGycqF
	pdx9RAP4zEbER2/raIxFN21uHAH5UvrxEvv66twiGVK+LiiF62PTZ/rfl9DG26bzTH+rtLI6fRh
	VL45MkAKqKkW4+jUan6L7oH2WsOD+dDDnuCNDX/MRNk7vrXsWz0Xt83F99FQNrx43QGYNIRjDIY
	NoXYKf0p4O7nHA33014Vmv1y9txw5boIv5EdOSxyKclbBQaytCbNKxPpA0v0bG+BTQIoFwvEMH6
	eiLxz62Xtsv5LuapzRavr5F+n9DkRrXLkBQ0v+nqu5cS9S7or+SzNGtHg5Qnj2Bq4S+bNIHVDCg
	rMapEU6mV1t/pxown+JaT/jUcrm29ZvziUoTtbNLqgZbxtva3Pjo/M7zAxuxHJq4s549GrLTiGq
	YFx
X-Received: by 2002:a05:6820:1899:b0:71a:fec1:da41 with SMTP id 006d021491bc7-72ecad222e9mr1850713eaf.37.1797730032971;
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:25 -0700
Subject: [PATCH v6 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-16-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 71761f549de2..9ca4d32db6f2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -973,6 +975,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -983,6 +986,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1094,15 +1098,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1117,8 +1119,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0

