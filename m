Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689740;
	b=AwZR+vTUb2jW5jtdVRdPp9j+K3JdLwm/ntBrYW7X1QViyvCR5csahDzR79tFFi8JsOKB
	 R2hQdIOw6fg42lm5a8XiLKi/HJQPnFBLh5ytMct4i10pTME2DJttoymq25akHouT8rQcv
	 2wkdb3sZNxLcuIz2v4oZuj8P1HvNuzznHbWcHPxlIyBkBMCEJTEj9qvH65v1GpjNG0i1H
	 cvUv3X4Xvi0p5DpPUwoywxw5ema5cdm6ixrZmlBM05EDj7Xa/WD8LczhlZI8TO5MF1yrz
	 GFW+1QUcBRbWD/rdxNC6RlsNUeOcSREE136dzL4woziM3KCJQvb2R0Am/SjCKk8kb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFBkQEj5GznEQYEdNNW0Z4u6IM3MHHsnFdi490TvAo4=;
	b=D6nKrcgvxHdgjZlLfKWCok6UwfdZfEJs87jIXitJcf3/aMmmBIPfXxWoeN7gS/1zzgOh
	 Dl4sliI1QXyB7iCqPAqAudgH9rm1rzb8TR3VhNv0e/Dre44sMi4IExWj7nWc1vLElkCS3
	 sIbcQiFe5uKmV0sszwFiUKq2Iscrqwu9gFBGUk6WYaVqnGV1AomFJ9WY3WFwg583NGPNT
	 ZFjMmnH+pVRJ3l6WgjU7D4Eg+Ck4H7MRM1M2Y2m4RtXMxyN/fRsNbJQsVG/O9bFMTNFxB
	 /+/OxSdoLAgqBAGpI1ZzAh8b217YdbJIGfeMApLvVlJ54OWzBPdg4FzOYcdpNP2PtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCM9hzTd;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFAD606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFAD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCM9hzTd
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f12565so2823248c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689739; x=1797294539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFBkQEj5GznEQYEdNNW0Z4u6IM3MHHsnFdi490TvAo4=;
        b=VCM9hzTdWnBoBtTXhFCLi6KMrq266ffiFfVRSvPLXjCZemX4O/w7Ur6twSMfV8dTrh
         pBm8UqflZreaHJ3aNgadA8qFWGT2+/HRPy6uHom41nJSLVVoDutc0+OhbuBsNF2NbPPW
         tLvsohe3kbeEMOPrv9uIcXZYwgxdroy7N6hkncost3FWAMEAi6JlTWld+WZMtQ/xPULS
         d+PW5nQ1htaeVTd7JnRJbrtgjZJDbeoMRnfReMD4mK+iZyLuBIo0s9lY/fxuZew84B+c
         xwoX637d91jId8FYExSjrqNxGiCGpqqBVOGH/68EMZ5S+blUgt8ydZLutBRcvz1gG8aG
         mkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689739; x=1797294539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFBkQEj5GznEQYEdNNW0Z4u6IM3MHHsnFdi490TvAo4=;
        b=rgvz+37Hhku3rA1WegkFzYwLcgXHdShFSNre1cAxG/sGW73A941KSrxtyfSpNRgFXm
         5G+oEjvQqIcR9jNNORZX3raVD0Y7rEygrYNIa9yKN4+TKFFmXjK5c7kzOwVYD1BUeHM0
         8cTo8FiCqHs9gqTbxVaFopULanQDWsVy1ucPsJbeu4IVfkDC0kNyYE7w3lf5NN3V+M9e
         qPESlCcGaLvS/R6LNJC80J4Uz1Dm4R3ayLUiq/BQtfbr5BC5Xon1Nq516UZBA8CCkXAA
         BWwmN8D4UVZYbkPH3aiByq0S28sLreez9BjCyVqtmsXLoAwTEq0j/votCy2p87S65tA8
         4Jtw==
X-Forwarded-Encrypted: i=1; AL+hErFS/J4cP/chdxD4h8OI94atxXlcvOSjFr9DBDAJFFG5oukwDURxJMoAD7YB6sIWGStb9e2/wR/bPoDJhqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b3FLkOo4W21B1GxYmPzhJ9/3MjXzmwbJVGCaFFDnsVGAwvm5O
	tB9d49vaVfIE/wNIBi61EojRvepp0HnAdbeVA7R+yf4GmmIRZpSNFZf+x05AtieZjRA=
X-Gm-Gg: AZFdTZfjVTxi4qpfhYXqRZa/Lo4wrtt6oWmblr6h8pfA5Y6PL83u/AArd4UrE+5r4Z6
	yCLYt6oWO1cL5O4qj0vMgxoomqPSqag/G2jlJGLPCgDNOMPs/a+aVExjKfP8U+D3l7WP1Sl/NfW
	lolfF+Fp6PzIpOknKTNhvOgDrPXnSjqnM35J20XqEd/BmvozV6v/mB5k8BYLNHsIq5TZSK0iyAM
	wGG7JUpP2Y2Fch+d3gIP439oiQ/KQlpR1ZxwpI4JWNDqtPX2oNy2A6RZdlao8zPN0XjychfJIdt
	8Jqmr0qQ86fZoTOGwORXE+CkrSvD8YUJ/2gV1nXAF9JbObLZYqr3ReHqEi96Jnk6RbxQY4RtWES
	tYM/2EbonenT6TNEobrGGal4idsG41l2KwuCue2Y5upgP2jqyIdERAmYa8Yj2rErQrriJYKMidN
	GXyO0AG7s2kuVX1dUV8FEgmaNsBrKJYfyB42jEZ9buFj/3FpMuI/0DJ4a3xXDfyb5GAfDONEHEb
	iH1V6WySQbeuLlF56CLjinnDdl4N9VR1ovDxeMutstPCx96Esp6fi/d48KnM9odn26Y9qU4Ff2g
	cALl+zASy6I9iVBsiD1M1Z9CVziihdLQthGxjuKctQS68t6/0As3O8piHJ8CVHqQ6YM7SkG9Oou
	rqw4ILSGqYT/quZaYC3e+FLZm0MqL0vDHXV03ZJ/bxGJgOU18I1NUnTRtyLjSEVb7MtPqmzVJLS
	bWtTlgDkxyg1xSkxo72Q==
X-Received: by 2002:a05:7022:b18c:20b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1b5d6fd6067mr11508768c88.0.1796689738572;
        Mon, 07 Dec 2026 16:28:58 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36201550c88.10.2026.12.07.16.28.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:28:58 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	olteanv@gmail.com,
	andrew@lunn.ch,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8 2/2] net: dsa: sja1105: keep pin function on PEROUT disable
Date: Mon,  7 Dec 2026 16:28:52 -0800
Message-ID: <20261208002852.27463-3-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
References: <20261208002852.27463-1-ahmadexp@gmail.com>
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

Stopping periodic output currently switches the shared PTP_CLK pin
to output even if it is configured for EXTTS. Select output mode
only on an enable request, after validating the period and writing
ptppinst and ptppindur. Keep the existing stop command.

An invalid period or a failure reading the PHC or writing either
timing register now leaves the pin function untouched. A failure
of the final start command after the mux switch is unchanged.

The early mux switch on failed enable requests was identified in the
review forwarded by Simon Horman. A standalone test executes the
driver callback with modeled clock and SPI operations and injected
failures. It fails with the old ordering and passes with this change.
No physical switch was tested.

Fixes: 747e5eb31d59 ("net: dsa: sja1105: configure the PTP_CLK pin as EXT_TS or PER_OUT")
Link: https://patchwork.kernel.org/comment/27445068/
Link: https://patchwork.kernel.org/comment/27445090/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/net/dsa/sja1105/sja1105_ptp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index da35805152e05..62e0563fba259 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -733,10 +733,6 @@ static int sja1105_per_out_enable(struct sja1105_private *priv,
 
 	mutex_lock(&ptp_data->lock);
 
-	rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT);
-	if (rc)
-		goto out;
-
 	if (on) {
 		struct timespec64 pin_duration_ts = {
 			.tv_sec = perout->period.sec,
@@ -785,6 +781,10 @@ static int sja1105_per_out_enable(struct sja1105_private *priv,
 				      &pin_duration32, NULL);
 		if (rc < 0)
 			goto out;
+
+		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT);
+		if (rc)
+			goto out;
 	}
 
 	if (on)
