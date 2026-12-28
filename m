Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463737;
	b=Vn7PvWr//Ya0F+TOA+9yT45/tTi9hYoZyIsyln4aOc8HhhMW7glkpJleSt4ivotA3lpZ
	 SZMIn4ogmk4iHN1n+FW02V/5g+H1yHaL64v4OU8v6S+Yzb4VkZkkmGRAE3irDlCiRUxZe
	 yNbWaQ/umEFpVELn2JMcWAD5BcDs4EsT7+7nP6/HaKahtBYyEZEkCEwUDWkz5IzqCuFA8
	 bakJaGALLpqrVbOGL74xohz5Mfi7ks++1aIdwaNxTBeaWIruJg48S8AgN5p6itn8IyB/N
	 lBIyoEPAkxbsNQORc+ect1HfUCbLhAzFy4Z14w+S9pXH0Ij5pXPivlwmTp4M7F7qkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
	b=FdizQ9415+b/8ZYXRc6ib9M8xqvq/v83zI6ZaxqFDoyGrJu3wsxGOfnu6tNjHmEbqnCh
	 0TdJ/Rl7WW9PBBcgolcI2q2txr+YnCdmOZsKy1NprKtpDAG8xMPPzgZxnSs46Q/ce2otF
	 JddRhe5NQ9Y2YK1ldA+rBe67pWvnscrDbnJnb2E63ClCBQYxjWr/M56LFm55g+IdFiS9Z
	 ZgQAP1soXc3fFJKicJZU4ar5eGZr5FTvLi2+WUCtYbeDWKEauzH/0HQwO6AhivA6thmyn
	 DbOwLJ3rlJwCAp4jFdKL2JZHH53npqmEd6hzb8awSWs0eo29dDydG0a72ZyzabaWJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=h9JCAy6L;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312D8606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312D8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=h9JCAy6L
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566eb60272so822946966b.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463735; x=1799068535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=h9JCAy6LoPCz7yoGWwKM4tzHAYoh6i20KvkLsQSRXsioXJskPDP1whqgAJwMBwZPkE
         77OLRhx5VGAIWk0jHC+9OdIIwIVCr54OqK7yWNAJ3wbbMyJ/imDWo6KGhwoj4VpMv2Pn
         YiyGEukurhNqEWb1UqIc/mdmnvzUnXwLroTgkNQOhLVLbEjzIZ8C07XKtA7otEH2RPxq
         YMCP2GUkKeWiBxvXJ42600Gj7LZRFR/UhJEOX/DzRkSqtHgdrsGds2N0+GEGbpG+WAqs
         zzF64uEkICaohDwruK+3pZwGRSqPfWAMtERt6pzP3BMpa2lMahe7SLBYfF+0kerJL48x
         HIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463735; x=1799068535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=spPf2c/3D6aTDA6BsTsCEOm/ABdE5k155XJEMfwWxTlZbW4kW9vMlihI849lBuEDIr
         FFUBxVuIxmquc3KvdiiKnid3KpgmylWzpWP6JwZFq35S334I9QWZ8VKfiZRNtUst4GeQ
         CjEQUwK5skLuz+WHOH0USc0a7mKj77SHuYCneVEhf3zW0X5PnIjsOdtKnUvvGYXWXnG2
         oDRNfYMMuOYDJA+Cm+7jdJh0om+nErpNMBP2xcrTcUvGj2eonHbhjTyqYHN0RbdmFIif
         vGKkmgqcPqDd4TCuQ7QIiPwnmx/pLPaltIvZ9P4UwtxNcTrCKXnQUaCXc6bXlPhCYJ3G
         X3tw==
X-Forwarded-Encrypted: i=1; AL+hErEa2Oda7rKe54gcDnsmcYCw8JJqz8jtDyYV0Jp6lWIn1DNmVwLbXbMq4KKXczHU/twENtn0tVnhave4Wrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWKjtrur6KY44/XZgBTQlMu9RBepQoVA/WzfaYmoedt/8STPZu
	z2qvtUvrgaFoak6eLe90eqlfCkvbjmv6dbFyBS6v5sOVuJ92yhDBdZDrx1/OVkxF5Q==
X-Gm-Gg: AZFdTZe5v3ULyMQA4T9WAKRW5YIp/UTZ5OoURDskNf5puuTJDRd8TageGnghxNoIBA5
	VFLdNYToMCcETZ+XwNgSIegNvfhaKG02GW78ad3OuDTKhMo8RFeUpEtr2rOS9fwQNqgpzRYeGBv
	ie1zZeELGIj3we6OdetvgY+SUQZ4gJEDaPNDt5ddBrGj3I8u2AbNt1Rc7zCIWhcYQbe5iHWs25+
	nxpyu8Ajg+I94xWtH7U+7KkqyBPQESJkOrHIhOnZzbVRjt59Ta9Mlu/mTzNPku75In+Nr++PZ06
	HL5Kh3dzz5TjFYbJXaO6053EJihKBnesgunFwu7K6PnDWTUicGBD/c00ftsK0uGpcyH+pjejl3C
	Jgoyt+3kqP8oySGXMdMGsJK0c4YoQuicLafAj8z+RcFsdnYOwVHAQfDnTZlzID+AYHrSUBwiXDf
	X/ItWR9oxXQ4gYjbMX0w1Jhi7/ah2n1dKOOolYAyMnLl1U5mdq00IP9V5442vMR53lZ8ztjGfVx
	B5uiEDHLtfTvzT3+xvf+GYK7VyEVQCBb441TOrQBSF8n2GYQZ0HqfakeHTeLWz6aGiaxzfx58EB
	mBzIkgGhj1joHLzU2vjiDrMAoRCsISRhlQGSi51O+vCknAT5zgciQ7mMXCj18LCEbBmaz5D7Xyp
	KUtBaTn/oACbYqd4oqk940iCoXt2KK7j342v+lpdEDf2xPqniYMybQTg65ugBSVZf3VCfeonkUB
	FoqUWEWl1k5YfVJUNw/sB94IWsczELC32mbxOM3tHDiM7aVYaMxqsaSQzXMpEeTKsUQmyEwOCr4
	jQEAqdpye4nW7NwtK6f0C77e9ekiyKqHnCy+8rUWHO8u05dk7vB9tWEsJ2Sd+AxMF1CMGxHDmYl
	F+vJQ0cs3sIwbz7XZScw4XfEZBxqTGN0hwg+/gN0sUJ/1gBMFMYBev6j8PcC5Yg=
X-Received: by 2002:a17:906:478f:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c59ea7d3b6dmr1204456866b.16.1798463735088;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 01/12] wifi: ath11k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:21 +0100
Message-ID: <6ba26c4785c0a93a7dd321dfe5059a49fd689e2e.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e2948463cd595 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -727,8 +727,6 @@ static void ath11k_pdev_caps_update(struct ath11k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -6715,6 +6713,8 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 	ath11k_reg_update_chan_list(ar, false);
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0

