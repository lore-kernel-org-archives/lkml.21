Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644170;
	b=RzTG44TEyQb8/dHOrdniTqIX+TdqiuNumpm/9/87nhMis6YX27NGvZT2nhxMOIuZ+Vke
	 uhTn0dT2wOdqBw6qhXBkhgIXLUO1BjDIBuDxQSQUj9UJhJt9pHcxLP+ZIRJ3wxXHT3fOE
	 PLv49ZutGsuJKDgk4zMRIcu42jPhj46N+HPswWRSwlyQYZ/5cdduYQuhPh0wjFaA9lXOr
	 0axi+GNy7yDp0gLWVSRMtXDih/Z2PAQCwTs4AU/Jsoz9ZE9aYO97hn8bMfnWtgEsQMyIc
	 YpKpZUzlOZvTE3XT3WV+u0sQw1U05pDci+pFvy4jSYbFamH+84oZt95H1aWWOAwdfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
	b=CvrZWZUvHA6NdixIIwc+c013d6XvWXhvyIkxOVN5THqNCX/hME+OMgbRFQYvk1UuPgDH
	 yalz4e6w2p2L1EvT/QYWBOtejOfTkqUF6Dil6FguSvVSlHU4TVLGMbqZ8sKxdAJpnVDli
	 MNBZzuNrGc3UjgfbOKLagFxmNHCEgjWvTWn8T6uYNS76Tk5XNUZH8HVpnd3SDIdKGi9UT
	 GeHH9y8TzMAsyAuSAFQtsOMCSkEmPYT5/sO5wFQHcxrJf5LF0JmbCY0LTLP2picpqCbBB
	 RPf6y4ne0XjWemUmVFDmIRUBUWKhpS+H8pL8cQPIE7yQk5r84e5HTQYwgJL1dXmgTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7UzisXf;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C1C606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C1C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7UzisXf
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1792444a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644169; x=1797248969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
        b=N7UzisXfHrjUyIClleCoJSAHYBj2qaP3En2l689UIjSpwxrnV0FiFXSJNdaw0sDAeq
         JpG9IThebPtmAnvu2f1PqIOFcTpfwPk0QHxrRar11lMFhWOS7moyiiw4dZEONlubqQue
         IfmtgpOiqyKU7VFeZN/XcF5BdGrc3q7a68g1D/90gSr6ld9kV2OrE8dW7MSnETIZ9f5T
         ArEtpsZd1J0wi9eObohSUBnTNXX5RPiNuuNblFFKlLMYpkOxP1q99mXCS/jVWM7yRYMq
         +AZrP++zwawF6ryMkF4vrihEXlXJpU7ka2ScmOlw6GG7W0T8jU6D/0wTn9DhMERdL6aW
         HP0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644169; x=1797248969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
        b=EcdXZpJ4kxkbVqCX5+Pxz8zXqmW0QJs2c4ySSVIZDGGfB0eWOCThb6+Zk5EVVIngi/
         MC5CoLF2Ab+1l26z8+oP1arTgPePkovBfRODH8CIwrhbTC8iYkOVKbMu9Pwu2HEuDdad
         BKZfbY8+rELJ3Od6uBkNoDXAXda6yK8xMtQtvk3bgur0KGk7LwaXo6yuvw/yARvvnjxa
         7wZnAGA96Yga3tj/o6J9lHhn8sRiCd7HqyV6YThv7j5ZbO5na+R5MdBr4TTcw02Y3NLi
         GW1EtE7gVyV89bTIU63ksHmgU7JGbOlR6oFQ58W30FwyPVBMeAJs5imu5bqE0YSdqEKi
         l8+Q==
X-Forwarded-Encrypted: i=1; AL+hErHtWGKnl5gHKsBq6wXMww/xBhbTAEv6Haj79iKhyaHN5Fztbp9GBV77ohWTVVnQlKI06aNimVKhd3RFBeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtdEhYfvwEQmd4A/8hrXBeSKQ5R594fEth4uqG1/prOmn77nre
	gGXqT3tVAMTPBmEsfSzNr/BwtRs91J9na2Pe+tOF2o/p23uQSK/cmUlP
X-Gm-Gg: AZFdTZd0hZxDLUPoMmmIgeUeobFxHxOPv93eyiS221yRzqcfXpBlmP16NXL2gJVjnNm
	h8Gqtbs+8DGALyXW66O5cK9Cof9RJsO0vJtUKCZN84NtX3d1pLXuKEKsr1DCv6MGXyw+RWC7/nr
	TCw7zsiZ0xRtky5DZQq6UrHLjL/OhIF9CqZpW7oLm3u9739MJkUKGKp7oM1NoOkEsWvfMcFZ41z
	yWSavX9pGfco9ofIqWAzwB6esF4h1eOsmUchYIN7YXqtogL2iBW5laz4rH6N23qyRMrc3VXDk0x
	7WpX4wQHeF1/FQitje/iUZ6YJaLbxgX96wlDmIRVcqtAxk1td8mMWEIUiRhIR8c567FCHPqW14T
	ThA62GUcVTAQtDwt2VumF975LiBXTCRVUqGC4F0KbDnovW7qUWBsYWTR6QOxOsOCcL2fVPS+Bc2
	REiiyErZm7hgYvIT5Ab5OG4RPjYeB/1YF0MeKHYCad9GHAeb/Hp43WMqeqVZssLBysMfzK6CvML
	l2L4aE0/kS8WoGRsHE9Lmu8dmolpYGxQ1AFI5ocksPuGP3mAcrptrRc93ckJHqS+S9d2np6820W
	qgnf2Y54nkLQGb1Fga0AvgC17FbqFltOYZ16YK1K8FpHwmsBgXiBI31HfOk1V2cscgG+J6eCaLA
	wQfjv6ySROVsrBhHyexShACnr8hIJKzSB/kE33KhawbS1RCo=
X-Received: by 2002:a17:90b:5848:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b5e060748bmr8029087a91.33.1796644169005;
        Mon, 07 Dec 2026 03:49:29 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:28 -0800 (PST)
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
Subject: [PATCH net v2 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Mon,  7 Dec 2026 19:49:06 +0800
Message-Id: <20261207114906.2893788-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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
fec_ptp_enable_pps() checks fep->ptp_clk_on and fep->perout_enable.
Requesting PPS while PEROUT is active returns -EBUSY, but still corrupts
the active PEROUT period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock inside the enable branch after those checks.

Found by source-code inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c and /dev/ptp0
ioctls (with PEROUT reload_period=100000000, unpatched overwrites it to
1000000000 on -EBUSY; patched preserves it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 5b5a22804b2e2..f855e957ba81e 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -145,6 +145,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -562,11 +564,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
-
-		ret = fec_ptp_enable_pps(fep, on);
-
-		return ret;
+		return fec_ptp_enable_pps(fep, on);
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
 		u32 reload_period;
 
-- 
2.34.1

