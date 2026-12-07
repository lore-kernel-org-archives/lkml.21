Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626879;
	b=xjEXsSd6azEtmuOJE69e1AgaCboV5etOTXY9j+uqYPXzRORZzgkUKrvGtucTrF2pKblP
	 Tdhk9JyhpD1buP6hFMKOWjBVxu3JYCbMlJrIss+bM39AaaX/rRmaqBHfrxjxrHsuWmr8P
	 5nKrwxZQUCOBuHINo30WAiMJhNpJ0DhHgl3SDrZ72ajdxlap68qKu4jdtLJpxmT2NoNq5
	 HZrVGqv5HYmkGSvEs8xGaVmQ7M8NUX4+1rMGK7BCFUHFbITLJGGUZyKAS78gssVtOAvbd
	 x4lFozbZIUlVM5cFsWBZoJ1yyXpYp7PM0LCyMoAgEIrqMOGZPG14wRp1cLZ5/5BTvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
	b=PQ6Pzg165Je9dxt4TgE6A7VMlg37Wy2ousq2b0JZXbP9AjTQ4u0ADvnOYGZlm54ppx2i
	 TnCsBMVMmsnM4jTQcWRzRgZFExJk/cN9qjclbq7BsByCejoIRSG2J5VlOsrV0sps32FwG
	 DgIAuDxUdXBYbUugaMpu0kmiR63Kf5FwPCDNjUa3YPD37N4JVhBkIPgc+tXcdFaI5Wb7T
	 a0133u11Gi87E6u2jb6q79sFC55s02Se2i+GNiygnZlPKbCwXxMX7RhjQN24lK+xC2eg0
	 5kGGD8Ysc5fAE7vfC4ipnOCQ7rU4rPL0BYMNjkBvjaK1NA2Aq/t3jZgti6wOxdTp9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3qLx3pc;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E04606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E04606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3qLx3pc
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so788239b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626878; x=1797231678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
        b=A3qLx3pcfngHpVUZNkz3qMa+C29DhXE37FBkpqWdF7sk6dLfO/d0coP4kmvlLj7D5e
         RzZRJYHXrOTpNCDDb3soi8ja4Nd31HOTOxJ6qXjQmluK2ATj7K4S+q7R0HpRTKcyGz1r
         AFzNaxe7gEdig/iClXlXWotEtxAzPLinKOiBh07HK25UV4WZce02jygvzXB4eId4VaWS
         NCSjYlIg/9AjAPhZcNIap5wPh1seG+JhPWcBfoDBK83CHKuZsuYltIAL7tVrvYUJWTYc
         yjEosWMatiAL7Jclik0FORWQpHcZo3nZrDJN7eluHJUb5tS/faKTUDplJeKWxqZKY9a6
         anlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626878; x=1797231678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
        b=udfgL5QWGXapZ3fSe3ZLSuBQKHluyeU6Uf2pH7Y1tcXbAAE5p4q0kOLt73cZrELYAY
         sn9xVsp5HOAfnfXu6TfMhYgPVfNI6v+YO7ACJ+uDuyhiQ8hDbBZStjfwz2nrBuW/R/l6
         lgBv+15OOWf9NRROt2rAUgv4e6QsNkPvC3Xqyq3ObWZIXYgM4ot+bM4y22mfdl33lqEu
         gLk/aUMVGUQEgeMITGcfr60nZod2KHlqPkJ+wZ2n5luiWnJth2WTAwLH5h9CXQPZQBwP
         8aLAexyWT3ZINnesWlWD/0hLxs6ciOzEeseOe6myHxMuUIWtwOha1dQoV1HwE+F+JNAX
         Ae1Q==
X-Forwarded-Encrypted: i=1; AL+hErEhq3UN7L1+3BzTOphEhuCFJCfOUkKe76orGVOqhGANyvIMCHONvSOAvulE5aXCht+JKlG77sPTcYKJZHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MbFMkYegPKH0NCcZltUZ2cw+i7J3CFbBzcBtLe5usa6Tk55mz
	xOc7eHWLYbBLTWDQ9a4PrOZKgbcixQ1wZiYyWt77D92GfsGtvqCddAdY
X-Gm-Gg: AZFdTZdy637gO4yvewy3MZzOSqtV7ZA2m3pmZq2kSqHAeEj9BOmVcWYb0Ct6mIeuewT
	7Mgch0/0f8/txRD/hH5bdJ1bEYh9MjKSIDI1uFcYoYvhRiXcD8HgFaxIMqGAz6Nct3vmaMg8wxU
	WKj85Xa2N5USDPyZ7NGIFkZzvCvN/cuo6GTwcMnoFt4yGFU+mVNDB1YpwtyGs+p3mZ3fxtLm6sn
	J/lth3lpzIKQy9ZiARjmH6PHvPqKtw58gC7aP5OmpoUm31hPa1cQ1su+k+kOn2OuzmyZQgxwMnS
	kGy6XJhbpVKaam8Jf4+KGMAzu8wujiSFMNng4rHu/lvBsWUu048AwZVu2nwRDXAB1iCG7qsRL+B
	iVOBHuPTLoW+pjqE0J1gLM3dvB1LWbRsSkExmL/Oaq03f72mSiBo/YXd2ELV1fH1BqFzdrgUtTs
	AcaflUsofH3R5Ztn9b6aNdZBWN1TIwt5/dqfl2p/0BYcR/qU8HVz9VudSrq6IVGOhGsLvOp4+K4
	mL40ZRufQ7+tnYwktPiqiR622RCMGIsuf6q6XLwCOsG29UKZ0eqJ9eQUtDCw/Tz2O7Q4Ch9fpQA
	y3q9C8zAzgX76qehGpKor+Q4rkCI+NsIrpZrw/QkoO4txYWH3RsRSZmtbpIzZj2jFQ/o9YdUVi1
	v/XrBnpVwnsigbrOimfvrFrFKgqNS3HWiOu2FJFc4MOuw/YI=
X-Received: by 2002:a05:6a00:ad88:b0:8e2:80ca:5329 with SMTP id d2e1a72fcca58-8e280ca5562mr868582b3a.52.1796626877903;
        Sun, 06 Dec 2026 23:01:17 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:17 -0800 (PST)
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
Subject: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and preserve PEROUT reload_period
Date: Mon,  7 Dec 2026 15:01:08 +0800
Message-Id: <20261207070110.2593457-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two small fixes for the FEC PTP clock callbacks:

1. Take fep->ptp_clk_mutex and check fep->ptp_clk_on in fec_ptp_adjfine()
   and the PTP_CLK_REQ_PPS branch of fec_ptp_enable() so ENET/PTP
   registers are not touched while the interface is down.
2. Move fep->reload_period = PPS_OUPUT_RELOAD_PERIOD into
   fec_ptp_enable_pps() after the perout_enable check under
   fep->tmreg_lock, so a rejected PPS request (-EBUSY) does not
   overwrite an active PEROUT period.

No physical i.MX FEC hardware is available; both patches were built with
W=1 against net (x86_64 and arm64) and tested in x86_64 QEMU (KASAN +
lockdep) using fec_ptp.c with a mock MMIO buffer and /dev/ptp0 ioctls.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

Yaohan Li (2):
  net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec_ptp.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.34.1

