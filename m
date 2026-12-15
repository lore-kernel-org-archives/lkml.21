Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375354;
	b=H7B5rlrXCKPTBiUy5uq5qbAG4Nu2v6iCklsbofpUyAt2Vm/h4a78jBSFA9qw5sOwdU5Q
	 KdMycu2UokOmFXSbgyaHd3mQgDuLMf6Q7nlrO6HkCSE5vU47hscTa2hTHnUZx2G+S4iI5
	 N677MbrAhkNu0KIzEXvygNzgXoMgDOOSZ5N9irGpEo1gJTiywNYgCCW4A/CXQ1HL9CHdv
	 4H5OG62njYpCvEdHk6Bsr9Zot/HaSSoVsybIoL6kJdgZNkr1ANoX1dtOVxLrb+l41qZWk
	 h1y2wpvl5hTkodGuLt0yH846k+HGAVMmmw2hgY9D/pco/ir5SvgYFc0zUp2VIyxfiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=l3JGTp9U4YSR8bwzrEcqFG+LbLnXeYbbpSrxF2ri6YxKRMLFDn3BP7MAF3rmyjncRJWw
	 YCunLO+Gy50rLWfq5Us9asYSPYT1qfg6GFJSQupDzXjs6mBZlROVispoYe8BewWk3JBea
	 haNNw8rcXg/3PKNsBmu78RSsD+YROQm69aq7I/iFr9I7uX6m3lnWU+flI+1gnzRGcH881
	 xJ578Mx0HcTF8FmM0AKLWPE7OBh4zwz1aR/Gt0zrmyHx4G6Hz3fhI2xj+Xlv+K9OUcqv+
	 pJhBqNMi2ITqCHGxiMP3FS9d4EOGrLLDQWT02cGVEHHwId7IfQniQC2crxeFmaKZS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E23CJ7vu;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60991606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60991606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E23CJ7vu
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4af173320f9so806570b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375353; x=1797980153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=E23CJ7vu8OeMm585/BWJqSMbGm5xBLhWcZs5HJT7l02rR8YEZQdcUYU2acrPjSSN8h
         YjDsJuYZ291NQSkeo+vnJEsJ+0gP8BsneooEAhegdX+Id57Iu9vWOQIQQI49CmRz10JC
         qXi5AkXW39X8NpV5mmqX06ojI6VhVLAMxC+baeomNr9pq7ijcw75IALzYoPLfzB8KqSr
         Z4BrnvigVhg3aM58pEBTObAGsMwJRo2NnhCvTtbnqEwiCPC2qDwHqrGNMwRoVF1npEpD
         PBghS8XUyOhRVI9P/Iw544afV3JoDxoSVQgVaalGUud3/TCa6Kol3U6R99fXB7My9Wha
         sLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375353; x=1797980153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=tfrJPyXdoBdyOcwqNGbbICf3ow5+e6ETQXkYoeoxj3M9dh2ugwaHEwRXV4fHCisum8
         JCnEvMf0YDGIIL9NF03PnVY+vFmwUbmsJ7KC6PT6QeCOu6EqSEQ8WFr2tVn+UdykqXCk
         C38FD6G9JqUGH+8DahaionYOF3QoHzq+SFuIItfXO/pcrYVOdIHWZ6KSP3JxKTwCyyWb
         px3UnT7dhMdQvEy/+4cCcBO8IkYPN0TNYgkU5gCmhocMvbQfx1hfjUfvQutWiDP4r2B3
         iHImBTK28rL/TOXtqUIVET5nBcFQrchv+mR5c9orPitQW/d/ksM+KXKhNVKp3n6q5iQd
         mFQw==
X-Forwarded-Encrypted: i=1; AL+hErGY2eY9L8zR0d1W+ty8vF7CbS4EDSgbwtlXhXHqYJnIUiQfw4DPBvvqdMsaDJPYq6rEIPBDGDO88e952ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/pB/VxAHXPtZGRqPmvPe8VVYoZywF8XnvL6MCnqxdiRXhOIWO
	j1gjrYIUEU5go0E/GQsHKnM0ExHLLXsD43cn9gtPw6d8jlQwBRUdRxNy
X-Gm-Gg: AZFdTZfVF0WUn5FrYuGdjB7Wn+am0F64Jlr6aYB7MsXEHCabFTDp38EHKZn8MMb8d5+
	F2izbqRPMa+2Y+q/JCzegdxvTrhIKoMt3lam7HKClF3hbGCXUdUR7wmtgSWumkFunWU7b6G9giW
	iCwpLCb2RVosC/Xr9u+YvB6SW26P1rijaJrKLfFmjB+ZshLaFl3qfaxc/XunGfXzFJvB0PBzkP8
	+gpMcAtNyw6jthas/Sjdzg+HVVnzb2Clmc+9BO3lcYCGzBMJCi8Objw/BStxI2wOmadZ1c42hc3
	3k98E2u3lP+L4dfuipInImrKtc9FrFNSSUGvu9d6IbNKkjd+Y48BQG83zm9TBKHsKbqenizHUsx
	Fe+zzx9TS3SMyAgJ4PGV6SHwBWNCSyho8dOscKLhJFhOP9dO2OP2DYzTMc5QDtIlt79Ez/XcSH5
	J3ThT1R3FkB4XpUGqXnfpglDtcpDIntzRUYeYwDT/eeZOb3VyiAU4GkHk9agX0BE8tdk6WxDv50
	UTJeFYH5G8VTojSJv505XtswEhC6r9EoFR3DEPAmQ//IJF6IBOcCadljVdt4kOwhqZeFObvTS6V
	NDNYZeSDno8UmJGOLi4tddvtHBH+1kbcBtgwkgNjZ0ZyliusdqspqkbdoSlk7oHPTcQ/0pVYsBv
	Zqvq/u9684WoojfuPOXxnVmxnhSQ7xEacmLuXikL9D3NuRCIZy7XoplG4bUjE2I5mmYFmz9B9V/
	ldjtsV/Nziw85y4twsfALBYagukQNmt9+V3cN8otPAMuhEt5514R7KTQUgNFn81CvpaWp5mbz44
	aye
X-Received: by 2002:a05:6808:13d6:b0:4e9:3412:14ac with SMTP id 5614622812f47-582425eae3fmr290055b6e.33.1797375353372;
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:42 -0700
Subject: [PATCH v4 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-3-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

