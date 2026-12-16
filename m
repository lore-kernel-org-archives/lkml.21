Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379424;
	b=D3UrOwMJwBmKCiTRTnl+m5NVJgvdOV1x/ZLE0MrcjCc3xnKPBaWJXbRfjoPKBU+QEuqB
	 /YCvcezxYzyrwIEkxXKdvXKRMpR6co0khmJGKBUXMSIDbcfV/xd+u9XaqrgcWsMKNOkEP
	 JAPP5PP/mg+TFnyuw+PcQ+dAE82OlGUC0W6wAvmjHfbmReoB3qcUz+/frnTWlW2kJ9XP/
	 DpsxqSCZ9jTxHZVjrBXUuaooQGtCOhgT2gjKwIoT4HJWRDnn3nlzjdGn1d6H7E/GqOQfM
	 CIwmUnKBjm877EVsyqS1Ri9YXCzjIjOqkPKO0n6chvSqfflQb3+Owt1OzUwFf/iaZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
	b=Ah2o5xTDO3Wr7G19wfpDeai0mIWmvb9PFMivCemnC/rvUWFyRRvWBYUAF/wMnCW93reJ
	 6QnuUlJxuU3JBaOdQC0kay0OcJsooINlFcVk2D08gfuuU5NSlz6zAuOTwHAXHciZnhxz0
	 SivEahWstJBQvkHT+St94+K37t5QCE5JY4lM+s5U9Euk+isv0xUXwJ/ogz8PoiVx/Klfw
	 z+1mWWERI2oYZIXtLgATp8tk8JMU/2AMMu1TEUp69urCyYkH+zDexZ8x4FKL1DMa7VTCF
	 UKoNj5SJ3DSUKTMsq+JcBBZcvJz3bTW8xjII+UUCjPoYUfLFV84juO7IXe2QHVEaNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEaPboHT;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F1C60A263C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F1C60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEaPboHT
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad099391dso892923eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379423; x=1797984223; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=LEaPboHTVSisTDKfGoR/Gg/xldRqlA7Lt4xkJLHr8vQIeSTQY5PCF0jBF3bnXQR0JY
         +Elyi51GPkxs+kEq2a6HEggIhICy9PdUaUKiMUgWjaLIyYBoHqrmUDhrfCaI8+fNx668
         xQah3mEnsnxHoHr/nJZeUz8QI3MNOOX6YEWDewR5mPt/Va6ufbAgGOQlN7jMOap+04NU
         hfQHkddze8P2LDX4jw2LqXwgFXF5FNILLl39f5ySo/8sYoHQ7bneXk8uXmtA9DSkKOA3
         xO8gzuJRdzU3EJLb7hdh/LrK09VRm2+qsgaO6LsL2pKFatIFggfk5flzH0qB65wl15iw
         bnOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379423; x=1797984223;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=N9LEDYhUyAn/+siwPKiC8XrSUf2ZZOHFzDEkr6Hp6QEZy6TRFaLdAQP0/eAksxYEfi
         lsA4AskGTYJilX9VKZR5IdekHNUExLZbuQLMNmbCwq8cvwLByD5LpAaDGf2p4tHQl0hN
         FKOt9f1im769dp2GRnx7hL8QoLBS4QkMvNqeQ0U7iOvs0u9j+pocAW3iSrlScQjoNoOX
         jN/pry2oNSgYGYdWc911MQqyYnGMe747YYNQnxoEj2umm+F2Lb/TU2fsBjk/KWEu357G
         eCkT7WqctQ4u05zN7Xyp2I4ICn/ecvzOpP8oOfexDo+iBJNxixilHfmf7JRX3wJLLFxt
         I1gQ==
X-Forwarded-Encrypted: i=1; AL+hErGspODNSOQKvV6YKk/fGv9sVwkVlGT8AHIGy33w2Ydz3f2ER5CDhPGP6nBPPIX1kSPoOZzFwNvs7glKDoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZbjZhGpfomGdekVUfU85wKbwVjLMR1XwOnLzITF/PKj7ORJab
	NCLPmD0emoTr4fL7p2nv06ExIB7dj/p4l60yZsgVpBQNLZ76xnKQ5Tn5
X-Gm-Gg: AZFdTZcZdo7n+HIXBB4fVCYoF1QL0P7ukBwLTErA0+fe0oNRoHAo/k1q77QEZueZE3K
	rPYlKY6pX03Y9JkXmXp/IJz94AkvzBWBydNnUHqjV9dJ41FcwxDQ53mxGKMmd9zjhCieGV2eer/
	KlC40hC2/vo01eSRk4TizlhLbfsdyzPZhzB1Y5F3Z43UUaNDWTKc5UBZdiJsEhvYbzZ4lau9PJO
	F32ZtHfiMlXRCNVthjMUFDPemxQI3GFnS2UK6yuGjFxVN3tVBAPhsk4+C9tizoY355fEcA0k3lL
	QaszKeuA/5SMXUjVOWL7/heU3vU1xUfZ2D6WrXgwAJLszmCCcVZVtzoZBqa9Ddt53hkyjeQsSmH
	XQ429ySR3wXMTrue05mZYq13psnj/nXs1+tcm4AEmO78gfCKor0IcGL+qDN2VdBNcTfhL/jUSZ1
	veFOFYnTVIw0ODKfTq1xLg14SNo/96le7tegkZe++HdlbvUmH5kvn/JS4hPtsMicOl+q9N9gDdF
	yIwcBxTh2LGh14p066HInAfw5Q8UFL+8NAvF2Txts4LPDM54EOpW/iLG8oY5krgylXw3pXm6MAH
	Wjd4StU10FZ3P2tfoE6EN5N/dMocAgcd6fWvHG/qB//SjwX7iwvwLJcXtD9ilztPSxg14OF/4oQ
	jkIJGkTcBPIZQIzL22Mr+QGziR4fCtProkse5C9F1kRvFhCcxXofxhknQjk9Ip1D4XjFNwbWvIF
	alIc+0hqwUMKDEpwJM79EJ/vwhRpEik9dLHbGSYOV2mDqSSxKfYETVGmk+ToTelPPfi7Y02ksay
	oc=
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-71f690b4987mr696069eaf.48.1797379422855;
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:09 -0700
Subject: [PATCH v5 10/16] dmaengine: sun6i: track paused virtual channels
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-10-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If a transfer completes while its virtual channel is paused, the
allocator can start the next descriptor before the client resumes
the channel. A new issue_pending() can also put a paused channel
back on the pending list. Conversely, resuming an unassigned channel
can leave it waiting indefinitely if no other transfer completes.

Track the pause state under the channel-assignment lock. Keep paused
channels off the pending list and retain their queued descriptors
until resume. If the active descriptor completes, clear the hardware
pause request and release the physical channel for another user.

Read back the pause register before returning so the posted write
has reached the controller when the client inspects the transfer.
This does not confirm that outstanding data transfers have finished.

On resume, requeue an unassigned channel with issued work only once
and schedule the allocator. Clear the pause state on termination.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 9273bd438764..892db173a061 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -552,13 +553,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 		pchan = vchan->phy;
 
 		if (pchan && !pchan->desc) {
-			if (sun6i_dma_start_desc(vchan)) {
+			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
 				 */
 				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
 					pchan->idx);
 
+				/* The next owner must not inherit a pause request. */
+				if (vchan->paused)
+					writel(DMA_CHAN_PAUSE_RESUME,
+					       pchan->base + DMA_CHAN_PAUSE);
+
 				/* Mark this channel free */
 				vchan->phy = NULL;
 				pchan->vchan = NULL;
@@ -949,10 +955,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
+		/* Flush the request before clients inspect the transfer. */
+		readl(pchan->base + DMA_CHAN_PAUSE);
 	} else {
 		list_del_init(&vchan->node);
 	}
@@ -974,11 +983,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 	pchan = vchan->phy;
 
+	vchan->paused = false;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
-	} else if (!list_empty(&vchan->vc.desc_issued)) {
+	} else if (!list_empty(&vchan->vc.desc_issued) && list_empty(&vchan->node)) {
 		list_add_tail(&vchan->node, &sdev->pending);
+		sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);
@@ -1008,6 +1019,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1088,7 +1100,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0

