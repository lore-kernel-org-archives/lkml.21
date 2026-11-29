Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911596;
	b=Xma9tYS5E7n6pUt4S50WEnl6ERIY5R3+LaEE7Q3r1wamBYwPujbtsLXirWHKAabNAvUN
	 ffpmWHOO6RvWCimAhwvuHJ7NeSGS8PMCEzJI5ViahbYAs8wk2o404g+OMMHweFSqX0JWz
	 wUOInH2chWV6gp19cqJgh7OPvyxwCVEJ1vVQdtE2E/v76xGGhq/J9AEV8+UDgRZriYj6M
	 Tr93BbF2P7jlW6znXJLWkHI9bgLrM24hiWsDqzLTw1s93JuTvB4InPKwARs7NyqY+sJ3p
	 yNt1m2n7sP/4o0iQgqow8ld19+ChBBuXE+XkFOFLUs/Po3/07s3eiuprfSWqpgS9Z/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
	b=E7X6BtKjEp9LW4Ytcb3hBXvu8qrV2VJmCTjkTP96N5KxAkKEIi3mDPQnlqB1/GnI8ugA
	 HidJ+MTjymKvjiIxKZnlcJ5307OuQ5KNMSoj9WVlHFWyV7R5BjGVuaePx5jE7SlCEo1RX
	 cnrV9m4ausAD2DwvcLY2Atl8GYDW2DPC7ze50EhWYyCrjJslVSIMSHWUV2ZzKQCuhXvir
	 VuhXOMqyrrpofso37ca50JvBCVgVJd0lxIpaXpVa9rnYURDBFfjIMo1D+rUN4fhGY5pLl
	 JxgZseYY6FVLn89/OZVz1NPRzV8T3XOMJpTrmQuTxAKs3A2BzCR8aUa87N6mbKOBOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N6RyA/En";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860AF606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860AF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6RyA/En
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so89698735e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911594; x=1796516394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=N6RyA/EnaIjGIKOru2P4iCqv5Bj4SRZKXU5Z7Wo6LgQzSaFF+7NFrm8dXOFTI7DBeb
         PHBZTH+5SMKPD28o4m+nMpb4Sv33AkGgcTZ78HfnwETa/Jwj6YTbY6TUcoP/VyOgt9V6
         vXvJdsABi1Mk4Ae/CHJ8URQL3fgxz5s3iz49wuxImp7Y54hDnq/rpwCJSBlt23UQJ2kS
         fvp1iYZUNCyR4YZkqzEtSrYv6wAM0pcwi9CvODlhSuCimuvCFhvxugboTCoT6YzDqyci
         6PHgRgQ5OpSMEV4fRJcfvawWA1/XeYDi9jPxX6X5CAq5wDhYyxEd1bZXugnZAFVOLAw0
         S45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911594; x=1796516394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=c03/eRSJFkuMv29HSV+VX4TkzZA+Duf63NvqgZ6JYFcB7vd9bi1mOyROz+WZX+Im4p
         tSpFGCMy3qlX8lEiwPRTZmXL9m6BXDoyJZ1vn8UzmVjqAiv25Om8KdI9LE7DtjK7Wp5S
         ohlKD5E4iiO86RyunBHhkspmgEh76eCCuLchJ7xXD+hQ8hVpJRgV9bVDFisbmcAOkOEO
         D2XGUNDvvJbJRJfRnbvCmsbxO2c9/eTKJX9Tz3eed3Rfvv9yUOlA8/CH+8P1fJudEU7J
         eCWreNOXoIIYHBG30RzXOlUKrelX27XyLo/swFz0lZ+KWyAeSqnBSdSmXox5epFDIVLm
         lZyg==
X-Forwarded-Encrypted: i=1; AL+hErFmcgdHruV8uNO3It+om5w6lgWiee1yV+0xymO0JpEq/t7cALGo3JtjlmRXKD/QzAJGm9mvq+jZKQvO1S0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JEZWkvoEpsfSEZoGP2KchOUKs0lEcqmUClExrK2c59gQ7+kFm
	p8xR1zeKCtqAEIdO811ZPaC1QpJtLrMpO3xCTyuC8KpR94jN+6MW+0sN
X-Gm-Gg: AZFdTZf1sHZFP8oV1YI+lFpBrEWdwVRMdhHX4f2lUQG362iMz/OPuaw17Ah4+s30cbl
	qEQDK451ONPckk9ecpDcPG5HD3vjGIWCQE5X4EoQQBNWv40vq9kR7mPk4LLq/mg0i7+cNSBF3Jk
	mCqvrxXXAQxpEoRLx09qtiSIGhySVf1cRRGn71aQqSdUa/XcsgkQ8st6Xj9Wdss0fxi/au8s/hF
	fcn6wpki6FbVChOWZzIsVliB4eb1P5zn2VsvRXmJ+TFmWQUZhswbv+99Z1vis/+FLXUDXb4gwTP
	8XWHcBqJfBX0lsx9+YuM9X0EXNdgv7bV65UssnayjxidZSTbEXqgF0EDKL5Jf6p2F7oHPU/1j+j
	9Aky2OwQTcV9rJSdXVXNfTftfcF28dvSBN8BL4y7glWjOstkss0JPzHACW89Deoi33dZqwXb4Tf
	cvWVH+SbNHAUytiYqHkjxFg2BxqwtJ49NPNNE+nqAriGgEWhorYSRh82vCjxxriVuX/vqdv3NFd
	wNBLJLAExuqqO6qge5C1+b0JpigZw8v9P/VtrIRLLkHekE3SKSwoxdZMFGs77I+P0jcbyfVWAi7
	wIDR3HaurPZnEDBe2iJOhOgEYVbF3rYCrT48d6G8tyDcz9eIhVLlBi8fgJGfA0OHro6bqpBlgfg
	=
X-Received: by 2002:a05:600c:c168:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bb889238f1mr572775485e9.20.1795911594049;
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:53 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 03:19:50 +0300
Message-ID: <20261129001951.991080-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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

Both q6asm_write_async() and q6asm_read() increment port->dsp_buf and
release ac->lock before calling apr_send_pkt(). If apr_send_pkt() fails
(for instance with -EAGAIN when the SMD FIFO is full), port->dsp_buf
has already advanced past the unsent period, leaving subsequent retries
permanently off by one period in the ring buffer.

apr_send_pkt() is already atomic-safe (it only takes the leaf
adev->svc.lock around rpmsg_trysend()). Keep ac->lock held across
apr_send_pkt() and advance port->dsp_buf only when the packet is
successfully queued.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add support to audio stream apis")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..d4c1cff3f 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -1552,17 +1552,17 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 	read->seq_id = port->dsp_buf;
 	pkt->hdr.token = port->dsp_buf;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
-	else
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	} else {
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
@@ -1673,15 +1673,15 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	write->flags = wflags;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0

