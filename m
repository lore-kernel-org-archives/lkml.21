Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402579;
	b=Zmk/nUBY2IqpOWlnKgJvJS8aH6a0qbBA/ZQHKFJIRDX4m9Vcn9v++sfSuiITWTu4CVyT
	 qvzIPF4BrHD3s0xoLhDJMdFPMhSXy+QjhH751LUKSyfztrtB6j2fA0/1WhX5vlvFQe9Qz
	 l9IEnotS25vdnCkNpy6wvFrZGWy7/ogfRDPllaoI4dS01NdSC1656dt7qOeoYgcRvmj5c
	 LRk4e2HXuNnV40dzzzx9OtY2bENN7cYmLykrgNMgIpP+IdHdZaDtg0bKX574aoflpHCJW
	 zind77HPRw8mj4V+ji4fiEzJaigj5hg5qoIfmhNkgzGvdOxnFx9pum17ZeLPagkN1xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
	b=i2N+TrNsamn1q0cn7+qBOQ+4bR1HWzf/A+zx6ZV3vzMuS+Tdu4DUXKPdWcynuKF7jZR3
	 qeedSJ94VleFawlEMcQKXPlIcZIGyyLiC4330BJEoyirZIrkJblnyMPLCFy+c19lvwVtt
	 ThiurAJfeFtQjThNiZIO4zkS2+5BZfV2k4EVZjJGjPeK10D7IEZBp6otCUAJOZMaI3Es6
	 NUnkm4pvkiY8EabWyhmoNzZVVVMUh2hyzEhkifhEdM1suilW32TfEZlADEi3c9BhHnQU6
	 u80MkKl+ZoiI6iO5n/bQ6aiv7pAl5UJenODKvqAhiZEj7/3Jj/LQ+GhLQT5lsxqYsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ujGoN/fh";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5DF606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5DF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujGoN/fh
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so2894484f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402577; x=1799007377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
        b=ujGoN/fhV+r8iW+NjIlRjQXllWRuOpbeVrGM4u6wiyTl4tzorLSwtHm0qrb33MWQ/S
         Wa0QRPOnnXQuf1J0/bQEcPwctBf2OGXmE7/M5Q6RocguPdzLX2fyK1STs/mikUa/NiuJ
         VwJMJ3Q0Mqa6r21+EYb5uv+JmJRshUV28N/LDLKqRz0d5ZZvHYjUHpIED/t93KhxFVIq
         uE312+v+YXZIi4e2+PvtPcDvYCHZV+e9JuPkNXFRlLqYF/7pKdHoQw4dlme5Zqu7jBYr
         JD1zeatxuh60iFzVsonlUMLNgNr0TYjOz1tm3//zg/XSOce9P+oW+49LveObA5bunyGN
         seJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402577; x=1799007377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
        b=iVqmO45RDr9ezj7rwACP1skeagyzGtc5FPG3h7TkT2tZrOG13gJiYHJvmKpH/02n+F
         tarmjOBgC8081bbAExdY1wgNcIoccikflR/BzjW2gVT2Ls4LFPNLlsvZqx6T7YOfSshX
         ptl3ViNca4RZA2CDWXW+BQLKQSmq2CNE4/FnaIf0rKGTZ94GTKp+QbmCrV2pm9UMxLtd
         H6UTZONUB4c1uwd8TQa8K0MdhnORvu1nug66SSECGv4km1LkDFR661r+L9Tcg62mlpk2
         RwERP5MqR8f+JYx01iZVHV6ybxkObfHhaEWqVOFnVShnwCmzYsfE/NRGibX4qr9jfpnj
         iydQ==
X-Forwarded-Encrypted: i=1; AL+hErEDRQd6f2yUVEVFf8QA3Y3NxnVK0qxsZ3fkDBhYsJLZ08dD6FXPLm4qNYt+f7FLXkEOceEizWo/k0aKQ/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXZyvk582SjgkcRm5mkkUs232WaJqriwsVBii4l4PBaj42zPk9
	qk8ClHSa4AIEbcbM64Rv1LYFsRbTdXwGL3Tv76g6ZxlzioHrCaFVxCQX
X-Gm-Gg: AZFdTZdGcdl/jlPIw3NMtPDQbYB/SiRxCske8vPIbwHtE53soOV81KNXN1cQp0y0Y87
	tzQvSaU8JHR+6R/xBmbKT2MslcfY/pWYH/lfYt07KvSFGWHBLoQGkTQxCQvbpbdC8jL5Scg8wfh
	c5PW1xks5LaD8jR96imB5EUJtr3K6DXv06A6aUIwNGxfgaqv62mUVt7+zewMZ+OCZe66rGjTyOK
	oxgIyEG5wIbxmpY0j+OkrFC2U2EKiD3SWv6pFkcN/jkWKMCcqIMmX7ikJHYLP9K9vn5Du77pE1Q
	w2gZtHFcv1TDPSZ4riKd1pAETlMX+GxUA19JGj9t82OrDQLPLYrqK12FtaQA/h8nxiZVAgvYZl3
	WHv55UAPs2aE3yWVrluRNoG//K3h/mnCLXbmeDaXu+c6IK/jav091eyNNuz630/03iQjhxWlkn2
	OpfxZvhYZPAhJRdXSmKiPRdcKedCGB+Meq9TgUdO+UHMtcPWVYLKIlppX9rb/5WVRkuzxts57bN
	Ws3PyINQOS20ifeUbFU0t8xoU9NLdqCFUe319/KMUEq2e2QeK4OrL6LLj+UB5dov0HOndmR7MH1
	xk8XH4t1PWM2qAhdBDGTAiHrpsruXm7mZBb2FD0KQBMYo6ySJtL8YVMfnQyIBwvm8oTCBSlGbs0
	913UXhOADQ/VQVzkiNIwbz63C0bGOJojnwzyZlumSnrIeZzCm7L7rDYqs/kAt0BlDImYbnXBiOb
	AD5r0EnIj6aTbMkBexQ3vjHsZHDlqqR+nO0va5nKQHwyIr0OUOufxSnGu+Q9uWWLwiQq79Oh5Gt
	EM=
X-Received: by 2002:a05:6000:2c0c:b0:4f1:4fa6:62b2 with SMTP id ffacd0b85a97d-4f14fa66482mr18380627f8f.20.1798402576823;
        Sun, 27 Dec 2026 12:16:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm30863319f8f.28.2026.12.27.12.16.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:16:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: dpaa: Do not release a channel that was never allocated
Date: Sun, 27 Dec 2026 21:16:14 +0100
Message-ID: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The driver releases its pool channel when the module is removed. It gets
the channel in the probe function, so on a machine without DPAA there is
none. qman_release_pool() then uses a portal that was never set up, and
the kernel crashes on a NULL pointer in qman_query_fq_np().

Release the channel only if there is one. Tested in QEMU (arm64 virt).

Fixes: 9ad1a3749333 ("dpaa_eth: add support for DPAA Ethernet")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
index 7846a6485..3e2e2ae20 100644
--- a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
+++ b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
@@ -801,7 +801,8 @@ static int dpaa_get_channel(void)
 
 static void dpaa_release_channel(void)
 {
-	qman_release_pool(rx_pool_channel);
+	if (rx_pool_channel)
+		qman_release_pool(rx_pool_channel);
 }
 
 static void dpaa_eth_add_channel(u16 channel, struct device *dev)
-- 
2.54.0 (Apple Git-157)

