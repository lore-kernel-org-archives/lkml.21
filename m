Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733563;
	b=LYEHeg+f/qPYpJncyYkByT/dNYx0553IC7aah1JtJLKlxVx0jEA7nNnBYtDvkCPiOR94
	 KERkaezK7E+GCStOb5pWK8rSsTGn5FOTmm8CynC6q4UZYrEjryOTPUByxQlHb9E++diF6
	 SuFL7XonDrZ3OjN3tVxug4sQBebCntwYmc59hOs7blRxPdXFovf91/CCRlqwsrIYDJkvJ
	 pNn59FyIQ/Or/t4g2kAN7HXAZjzkkYA5kGY+yQwx18GLnYbEW1uTYdYbmUodb+7Cwgyei
	 fTIsjrBq9zQ1xT/EuGloX3FLOkORr4OmJhPEeQYs19dLYw4uIkIpRRynz2hbgIVQsWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=pd3uzNqTkURNGiFFYCzw0/5NlR71dQ1/9dIGX+9J6mQ0WSQHgYyFbMga4CfEF0Ms94GK
	 5PyLRZykrJaoi21cnttoJX4fpR7YRhooCIxNHBXyaome4GovTUxJXEbDtgrvy1RPZO/99
	 NhOVahSZYsnrbZ6XlK5PuevZDSXC94T68Ph2zY3+74rCB7JW2qnz/3DDx0wEE3aUievVD
	 28lBJ+E0qHP35YJmFb+z6ScdIOKc+6DhcRGAqBkgfdp8RyBsUWW62dEXY+1XVGF92C85z
	 zuSazbo5ohIdUjZrECNB6JSRWPYlvFMoHn6HhcNFI8/UJd8P6pXL5L1dyLNHzbxhJdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W66369yJ;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9D0606A69D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9D0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W66369yJ
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866c0001811so3495691a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733562; x=1799338362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=W66369yJGuuGE/zpSIzsTDyzkV2pOcKDTFMyRtovcyZMbc7g9qjwuo69C7f21lszHE
         06OyAkTuVY5uaSXu5YTayB9tqDdW4AXpiuRldx6oQXOquvwZb1pZUDIlXwPHorfEQMcj
         zdhFmU6mckJZ6ywP2Xjss28+F5sHO7QxT/XByCfSAJFaQEpA7mlm1R2GzB3WJPz/YWN0
         CaYB7MnpyHlCsPJoBWy904pxlepxNA7DnxjEdwLqKd3dELT9LcbnOM5hWzNItWcsi4Zq
         dONy9937OYuruMSP5zqXWCt4XJFvu0xCyg1tCgNCpKhwz4K7wklqkXE90aQcsSWECx9C
         uWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733562; x=1799338362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=hQkC7tHZN8pNHsw+4SDdfnO5qq3gWPdc8pm5iVc+U6pW9Dc3mUg5vXCU8S3OfnHxWt
         L2a5OaRuCiYZbec7SYrfs7/2mNMK/L5bxIwk8NLE2pr+s/ZRoRXG9RxvYUs2fF1UijBb
         jkyyyItlzNQY/LJ1KzkBj9SiPcuZdEgpTlHM7RXd6hRqwOVR3jaoLIYtUMe3u8Yzx5Bi
         su/mJXRkgUrWQYtD0HD4cRCM67Sted+/1KW8boVoroj04Rp0v3zeBs8Ee2QTZuwLmBet
         IbxfPZHp660k2rxMiN4X4RJAZzmV4UqvzLabSHGgiUo2VJfvFpahQgoP93tnlr/fS91c
         /6zA==
X-Forwarded-Encrypted: i=1; AL+hErHBTdunhiECgSPeo6Uv9H7kq4BaSv2SIed0CU7yXlVv1UGIJEpkVj5anYsIUlLao2czrKuPuveLWq/11H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVK1Ps7D7mNjF8JOnE8p8apjNvCSaQC9mJiYekLMznC9YDWna+
	iM6J+GRhgxZ09hVgiesoKN/3ecBTtvZ0WPqYoM8+dHdv5sc4n4cuXd0v
X-Gm-Gg: AZFdTZdNRj8qHGWiGl1KDhwPYb6vpggbUI4bQl280ZuVBGvz+tS5/4pCA622eDINRr/
	rcg2aot2Yno/L5mJlH+t46kMZJ5Gk3V9FajTC1fAcUZ9CZ/QyVFd3Wko+yEtB/if2vnMasyGaxn
	MO4FOF/32+5pFtO0egiuOHMyjzbTUR0Tq1z8grsJZTvdpQPvvJg93xCuyJFj7+p89AG2of8oHt/
	MUl2hHh2CbbG7+EUqdwkS8RFXOUvDiAsLsOdebB2P3A0Hrg/5b/hot4CwUgNkYWBAuO7eQlXuQO
	jx+H2iUpMXGHeatZx9Powa6GF2QpabPmIZSQNzL0oDJBxXdxUetkMnOTEiiCkupfl9H3MHcXsUl
	1SR8kfZqMPYUqVZkQCJqjb7V2Q8Ys8p5Z7/5euEbBF6bCK1HIQAl9GBvgRI+mE40BEH7nmgHGtI
	is+uY0EsMf5NuxEKpVB5XukJ8u8Ei4/iriquY1JzOH83TheB99Jv+tS0cJMrXngrqGPwDLlmwNE
	8FzvCjl9DDeSSo7Q8JNTnj6FS7rXOlDZqGypaWtnlEoz/cbmGRXujYWsDYA5mr7s/Xd6qYG1xBz
	iEXJKbTCbfMJayuUioP6iYX6LfUCVlyO741SLfVarmLuZP4MrjRdcrpquiieRbhIH2lAZwlMNTR
	tQziEhh/qGF75iFjPCkLyOkXrCkBvNvxa+++G4R/sWIJeR1uY5I8gdJ8dyTPCtC/abkXOyTCoVB
	2G0MgKjwv886EjhptrRTQ3L4jEfTGGNcjJnTEaezTlVP9GkC9w1XbLVE3lltF7LX71FMaHt4UrZ
	77K
X-Received: by 2002:a05:6830:25c4:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-86684021a89mr25429146a34.18.1798733562103;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:32 -0700
Subject: [PATCH v7 3/8] dmaengine: sun4i: keep active byte count out of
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-3-3f2a538ef0fa@gmail.com>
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

