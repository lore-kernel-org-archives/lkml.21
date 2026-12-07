Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626888;
	b=r/nikTxcfS24tK4BnVLrzoSjq+AFS9Kb8mv7mejwiJcUGDepFVvv6UeZWshRp5xBoHlW
	 WyhdkHo+2/aAVyfLuH7yxGmcwaPG93OFgKu7DZMHQmOTKntWs9R+Hk8EgJw9iTTqywheM
	 /sfWtxhDK1HH/4wwL45+Df0h0NPL+7hqrzzmUzFLpybzJmcMTyA/ocmHN31aIN5aeErzo
	 MOm8yDDGZYoaCQrGd1Uoepy06nwF6LkZRtRkliu9SqeMHXxvcyxGUa/D59G2bpgA6U3Up
	 wt4KEXKXFzRH90crJPVjY6fUdVx/hgf2ae09zODJ6s/BL0wE/QDJA9zfR0AecJmNt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
	b=xTSW/Vavl1sgqehaivQtiAt5tIuudlq5Frw+7iCjslcaF7ajyqLccz579QSQYERpvVuu
	 OddVkY/JHtaIhobkTp6XLyll5lPoMgCtr904lq451N2m1Dli4Jmz5CK3duW6X8qBMMbWf
	 O8zZl/5ixG5qaa5dafia/elU9pjyAsJInTnIpVB0nXdSctgZkGhxnSMT9IdwuJDzDew8J
	 yenQSytY9LZdYdgCjRvBpdGWZIGH2D96HTQRRVPlPCt3L7QylvO5H0O4I4tss2hXkWDYx
	 yPxfJGGg79b332/9x0t0WZolZ+5k+eS6ib2PO2iDC9ZD+dyW1XlTlwACeAxBxVs5z/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vpjv/+bM";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F99606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vpjv/+bM
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dff56e9033so649443b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626887; x=1797231687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
        b=Vpjv/+bMqC+ZVe4CPB5s120HIoqVZUr3LM8FyoPaARydSxX4YHBQzUT3mBJwypvhGD
         t5GSoYu9YzTTjZXr66V9zivB4ZO+bzc1yQ09FgOAXvmzfg7GHxkkVIJ9SZIavl4qesMr
         XkZPMxmOsyuyZPRfBi+YhDNjP2PUqTH3ZQ+lZfR3FKQ9ITOiqjgJtqwXFspw9wpPeWf8
         0NMjh0ZqqpbmULmwDx8FKp4Tw6iP5DK7zzG49NxvWh6HeuhBpkEI+v0vgr5wd83WxAbL
         dmYlC0Hjw6IJPfCSag52eH45gf9xeRLADYCzAOrl3bptK/YdtYB+LjBzCFpjrs3Bm+Be
         2DWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626887; x=1797231687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
        b=vyF07XMvDL72gLtI2jEC7kq7F4sf/AHpGrM0LiC7wgftHO7e5NBbmHpVaGqARnwSx/
         x1LgR8Us93yupRUvJnE2iJ/2pKB7AiawY+ZRlT7MUBUUaJrfELVgpA0/ou0tNYKAWLVO
         dVF+VV9d5Ck9jX1hm2Vz3gNZKeW/rYvIOUBWPDSJ9zpZ2hXh5wRuGaV0n1wCdBg9Gf+N
         sByzVOusEXRRezqk7nbO5mUXuOhBff5N8jx6DTKF8Yy4JCeCXG6nAj2tTzpmO5PIhyzQ
         fEHTsn1L7c42J1F17eb3nm/bsTo0cyLH7lXL47UgK4muAbQEk4f2R3zDs/60pJydYbgm
         olbA==
X-Forwarded-Encrypted: i=1; AL+hErGodFfEYHTk57oYTuKZCzE8ICrIHFU1IIYlv+q0yS4p5bBGcDjegVfAUMphv6zjb0iWvTiiobIUY1XjvFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3ZIpUqjBOgAoyxig31EzBXBbGNzQ38IqjFxTq3mwCa7hIb8Rt
	ij37iGbA2KP48U/kqCrR7plePpGa1OFt2NkH7cIxo3yasWdtT+888AZUElZHsPjUYjO57w==
X-Gm-Gg: AZFdTZemc27Q1XXzpL0EixpIy+HFNNOJPqjm5e5y4h9e9HY0/qo329lT5SlrLhFgP+l
	RIw9OJzoyenEGLUbaBhCqbrhdhCZawh4Rgz7i1/PLH+US2YwR1f+Dl5NEfy643/QT+JmiS1mlMS
	moAplYoOIA4EcuqNGaG2sssIoLSKzuzxRszeReblqLn4929xmBIFAXalMIO02E8Ytvh6VwsSsRk
	KOT4cITLnS63UjcmUNP5tOSf91JY6x4YUX3dk2zuw020XBBA2OLyj9wa4skRfTvcf8yiTkkJfyj
	ToKSvcAHoTbbXhrpVQWX63XZ2s+yZQJ3XeN/DTamCv3jO7bKG9kf5mh+mfkXuowd0X78ttLvn0c
	U4MtITGz9C6PCrp/XOkXxiPbNOJ16sP2GQDJA2Cf7ZDPrOggdXslYX8g6gQXuJku3c6XsscctQP
	Vr54s7XNJJY7bAq2+c1jB9pjjt1Hgi7990AUi25/eQ655R+/lry9YW+Zzx5jh7Ve0RdUMVSTUmq
	627Qo20/wa3J/fo9qgOHIKRW++2kcJzR+ozdyOZAkmNOpYLfhqLGuLRntwIAVoaXLSKBsKxkTM5
	qMPe8uxa6ojfl0EwefRdxXUALYbqqMOk6CoKukURk4FJVm2w7yMYXscVO2wkTvP8hm4goBsYgz7
	PhGyAkzbDq75/3tuI1HWrMMwYdfn33qNbDYzSySlDVZlOgng=
X-Received: by 2002:aa7:921f:0:b0:8e0:2018:145e with SMTP id d2e1a72fcca58-8e020181ee6mr3722931b3a.43.1796626887081;
        Sun, 06 Dec 2026 23:01:27 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:26 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Mon,  7 Dec 2026 15:01:10 +0800
Message-Id: <20261207070110.2593457-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207070110.2593457-1-shunsheng1218@gmail.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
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

In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
fec_ptp_enable_pps() checks fep->perout_enable.  Requesting PPS while
PEROUT is active returns -EBUSY, but still corrupts the active PEROUT
period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock after the perout_enable check.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on net (x86_64 and arm64).  No physical i.MX FEC
hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
fec_ptp.c and /dev/ptp0 ioctls (with PEROUT reload_period=100000000,
unpatched overwrites it to 1000000000 on -EBUSY; patched preserves it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 22a24c67c5607..0186c63199c75 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -140,6 +140,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -546,7 +548,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			return -EOPNOTSUPP;
 		}
 
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
 		ret = fec_ptp_enable_pps(fep, on);
 		mutex_unlock(&fep->ptp_clk_mutex);
 
-- 
2.34.1

