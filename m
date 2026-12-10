Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883000;
	b=AuffoAj7zNgTJQDRwP9fXsomMkPANA/YNIWoDrgopzWlqOWQhMcPI/lK4sdCcVeolWZ5
	 fwL2cpQLspeKLO+DLcrb/WDnjAqXyJDk4olyJobVSDw/Q0GwKaqhITpMcP67ziQCAjiSa
	 BARDlv8Z0MyKy7+DzJzycnrK8l6T4F9ST1VojvsIMedfFbMTO9uGJ8bAZQxUXAXTrJsSJ
	 VUY6IwEVhtgqWqvFhWIT3dQkK1BQ0mpAHOsXSs3ZcZE68OdwEwXZcygul7Yf+Pz/IZMWG
	 SQmmf08A1d14CI/72TZa7nH0kpLyhM/M5z7dh7plpmQdIK2sHZSQTf3WdUbuqPccmyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
	b=1EOpHUJJbYZQSq+vJjXHN0NcQW63r7cMepw9tDBOFoDBE/ZuOR4QcIBKF83xjsMHccLL
	 rf+fYCp8IB4Q3fNTOVbw6gCO/5kQ2zEsbwTDh9P1oNwtK3LcvCWUwKEqr8/GT8lLbz1eK
	 4lTxlQV//1kJ0EA1vtWg/X/aNXM6iV1khS27IVqgRmgbZLBNLo+ABUeF2ZsWyw+h+LkEk
	 9PRaBYiQzejw5MKjQAXksAOz20mrKE/Gb/MZedVSnxeBpApev8CGMn32yIxV5iptKhaPu
	 PWvJdODjV+90KIOhb/uTVCPSy7F2KXKYNTdVLW5ktL35qibagLIyjzIr9b8N2WaLUJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieTRIZlf;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAB3606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAB3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieTRIZlf
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d1aec63541so97989b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882998; x=1797487798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
        b=ieTRIZlfaNjkSjIeIwI0YeJh+2hvwCt4dh0r03oA9+Dma8SlTiRW3SVBNaOKvUtGFe
         fKTpNZ3in7x/lD6YaFPPJo/wh1hqYa7z//xDxAlmr6bbnPZ2OjB4NMtUMUFEKR9A8opz
         trE+JHUq/Itmcpp4hFZf5nk1T3bmAZQHKgNWGq7cIpRIKxOh+iKcb34DrA2aeuQTWice
         08Pu+E7NCm6SO6H5g4KhcoF7q9ep840G4DnlJUbd6IAacjLaGYSlIaxObPEuF/+nguG6
         3CpU2MGJGUI3sP9zgaV2AuqeFlNdv7zQ5BGF55edXtoCDZjiSseLZZIszD+d2uxGIAvW
         CwfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882998; x=1797487798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
        b=vSIzSC9NyJQ87voLUe+x9ScR60FhrfCJ4yl+J7dm0M8hMMYodPZiuleyG5IMcmBNab
         IxVvW1xPRq+sUQZPqYHhJh/+RcVkSPrqvUakpENsruLJ4pinF39xUvHLYEnTY/3nqNcW
         WJHZc6Koteu9oGJK7VwnDvcnSJrihRqjIkbFZPh7Y8AKOaIwV4NeBtz6bzMicBhZyJal
         t5O1oUv7JhFMXWCZl3fSgMdKnMIRUibd2U7/+pUY6+XlwNg/+0tNP+MDSVFCBx7e14tJ
         ke7qOawYteHZbPSZvu4M0J3py/OAjwKxSTj7WndLHaqhK6ATq2mx9o7Pkk5rdnbcmpqi
         zb1Q==
X-Forwarded-Encrypted: i=1; AL+hErGIlGWDj3fxdJwGRbob5EyXuMhHfD0dJAmUd+fZpzp0Hf02jMaxMT6FqaMPF1UqaabFcl59N+1HFsfCKVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQvO3E5gtxhLBeBsAoa8hRXzzRp5+xtvnICJO/UhDD3zOrS2Ft
	BaG8xBJ5TDiyuaRrxysD84dEEHrfadC5Rp3C6iwc2aGvGmdGkGNhLmcB
X-Gm-Gg: AZFdTZfVwdD7XHgZoGds4b/VhPaTO3+wDTafVFAuzZE4LUaAZudQSyv2whAkLOd6TwL
	VnqBSwacReolXLF+4Ze09NYAe281erubp9UgKs/kHglAMwARhCR3x0gjzDsBQW4VUlHW4SvX/JS
	lDOAWv9DoXKucLN+0Hr5mlc3xalhemiqKAr3gVtXPmCad9jfrR1mPScmFi2ZPteMTa6zM1kCT7I
	LorL4h9dZshL3rRuCfS6aM05KwNa87UbAWVXYn/SpMvaE8vZGWc4mK0NuKkzqJvlpGZJEkO5JO6
	jLm48My050ArM5C5flaJpEue6s3iRi+o05Ig45GiCsbIm/dhFEUn2eiUCx7tDIUShhndvHs2DQb
	cWJ966gTuxDTyqnOL8t9185Zx5LJm1wyAPHn9+bA2p/tfHR50lhC6grohstTLf9ZbagsuJVZJsq
	sVVHLyAy4MdB42PjKAKa07b7tPZ/llX0mFUR5VKgOBRQZEySccmJqaUuh3u8/VVzadg1Xq1fiZt
	WwLF7SkBZRiKQIFSsH9AubA6XT0dZgl5YRPKgbnlNV9eV4wBFch7y6HzcW/LM7RMqUzviRHXkTx
	vCbH4L2RqRRHklalaXyuOldk1XSOyZtO6DlYoKsUKXeJWOZFKj6dG9G/bXqMmBS8RE2uKlrcisy
	OzoqDUD4/8R9vjkjCj+rPQdp+q3jUSNC4r3vPChR1aAQswtc=
X-Received: by 2002:a05:6a00:4c14:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8e4ff9d0196mr5323990b3a.44.1796882998076;
        Wed, 09 Dec 2026 22:09:58 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:57 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Thu, 10 Dec 2026 14:09:36 +0800
Message-Id: <20261210060936.3482778-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210060936.3482778-1-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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
Changes in v3:
- Unchanged from v2.

Compile-tested with W=1 on x86_64 and arm64 (0 warnings).  Verified in
x86_64 QEMU (S3: base corrupts reload_period 100000000 -> 1000000000;
patched returns -EBUSY and preserves 100000000).  Assisted by AI
(Claude/Gemini); reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 9170df7b4cb83..262b2333443ef 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -152,6 +152,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -553,11 +555,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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

