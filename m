Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971615;
	b=Oc424ptWboF5WHMyD1/7HTpXkmK1OwFG8Mw6xg6g7OyiL+8m3wKEorkEL1pngjY/kxmZ
	 KeUO1+Veh5WqH/HYwsFj0hQZAruTrsHcRd9dEh0UGyA0vWXYyPxD2aj7azC9dyRaQy1qB
	 jHTzO/CYxebmqo2VegVjYg7jn+85lviAK2lhPRH+u8BZu7bvHBss1cXF070WweT6y+baF
	 j3+L64BKWDvb5fzgUDv8Cc2EC4G2lI+CRZMWJjDw2SsoxtiM8zY453mREQOYl7RWHXOHH
	 1B6FiCrzdoAl6pxxdUt/Coti4jNcragKyN59K2+zyURSQ4U7v8SZLDDD3aJOEDg14Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
	b=EWT4QsVbo77j3mUv36cF+MG08Y/Hj+MEqMDDs8ReDnXG0nRNB8o8pgM1Jry+zpDorYG7
	 SLr3hxhcqLNgh2ce+wejSiVlp4MDyY+nYN/eQIcbFSioA7db80FuLSpfmGQ3gL5L6PUUB
	 FTU6VIUjNhHC738aeAT4JS6vn0sXnNZZHAk9kI85iAA//np+ArsjC0csR8OPwkNi5wIn0
	 J/XmLn1bNPF973m67aw8k/dFEargBWjobDVvOWkjihEW/2+gyrcCON/6zY5fQqLVuUJ0R
	 jxQk5cXNMkilODewQ6QcejgHkKw1mRekIoi4ClosV5mIEKhKhrKw8reh5pjt4jfyS/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ph1j8SLj;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858D1606A689
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858D1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ph1j8SLj
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ca0025c1so202143366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971614; x=1798576414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
        b=Ph1j8SLjEwPBquKe6Oi64BBJ+BtBPJme1PT40VwBsPXPZvUnepuawYqfFcLkNFjYZ5
         aAU2E3WI+oW6vo5Q08xv6yuHM4RIjc0yLJtAKxBKRUaWDAXFyT576DtHy+xJsxPVY/9J
         EZiH+lp9hkqAmzIiSuoqjFIQ0OZVg2El5XChZAmqIeEgz//Nw1Cb9zWKqnjeDHFxjFxo
         37RIuI8c1js2bqIkqYRRmBIlrpnL6e3rVN57iThTBGnxnzwF6tN5KvdBH5T4LTiz4BfS
         ZfF09imTTTYv0IEgThru7uYIJ9YLyoLQiybOKBsDzVfbmElUMNfL8QNoHc23kInkbSpQ
         50xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971614; x=1798576414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
        b=O1RBx8GdmSYuYVr77CzOC6/De+m26AkKxZotk6BEzcHSPtoZbEOO6dM/SsVXiZ7HZo
         0WqnbdJHynXJ5fYTttnxb+rnM5u3CX2d5cxY9lv92oC6rydDZrpU6KSJr8DDjUgIORPO
         DA0hMrNl3kunSJ/zeIVd3FTSHxoQu3fEs7LVqHLN3y1IcwnqcrytIbHeKEyQOjZ9JHor
         N0Pi12tc92XHpMX+Y6zyBGv+7SGHK9usqciTAKxUAHB/jVRt2oG3QBst9auteu9lFu5s
         bmvbojITf9hZE8wUUfiItbaHBrnI3HaYtPXmoOJ73C/l8eAKUL/MdxgL2fKQfxBuAP9i
         96Yg==
X-Forwarded-Encrypted: i=1; AL+hErEMAjE2ySMp4ZcFpcHH9RtE3WR8YonjFPIg4f+FCYNg5zZccVSiGJu9/3qAFV0b6dcndhfwJi/IBl4rCqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOtWc1ghl2PBNgyijXV41bhikvdaI124JVGgRjd16Xm0eYkb0f
	QSroohIjOa36dabW4gO+eStdJNNK5OauppoHIvKpUHjsoV6COkWHmRHMk53mYNWsyg==
X-Gm-Gg: AZFdTZc6U27vEQuDkOVSr3654fTOrwiZMrkyqBfveYoVqvoGUs5T4yVE9JGUFKxHjPp
	KBdonVOlStfOgH6ShTVaxg/t4vUCtswx8qY8+ZZh4B9+ztpUtBCJujL+EsAQCo0qvHXVU0bHvRz
	OmLgBFfAeUbSlZFleGcKdh1MRxG34TK/daI0GxYRvqI7O/zVS9rZiJyjs9icEku8bkxk2q4lDed
	p5vePVVv8REJ+14SgirImwavSX/5eDyc6Wb29zEYzozXya8sK0Z9wRj8jFfI3bbWE8vzfvxhQX+
	NW1qmu5ZNykqDF8FQLmt5oQmpjroGk6dfBKaUjTYsYVnykH85IgWCKQqX6v7gRKfMrPTClA5NuX
	+vghmIxwxm9XaRsXcabsssLZb2OPKtB/T5xs+scnqcAphFYX6bKRmGzoCQ76KRbemGfH++nGGOP
	qP1AEfoBj14Qsb2UpkPE8NSJGc26sfGPMdJJ10q7kMcthf7hXQMQuwZoXkak5veLV9dbbMjqE+Q
	dtzndbqt/Pa7Uh+bDsJQObnHseBlEpNRnU30F5i4+BnEUhTCi3alFQJrjHDOrI67KW7nq3L+a0d
	L2WOR7yBgc50NnqSxcz4ga3I+IY3evgOUdvEYrUiEuIgxINmcxwg9Evv1/UnQNJl2avoNW3k2SD
	VHhtZppCpl+N9Y1JjmclK7LANMKI5LF1/qd0YysVw2NDCpfuX9ykhPJgna9+AOoiCaUWDrOU4sM
	QRvlGYkfK9bs4WI06WsQKdoxVGeZUJPaI1kPcyAofj+Y4SrOhtEoi3ADLdkvoiEuMYYQ5Fa/JF8
	EiruVYe8Gk8raoiXi649BV6s4gEulucMf2QiBsHrxWvVc14yT7CbwNG5VwnNz/Vcl7jvGBgADGv
	g7rfPkOP06A6ddwgVL/yaWAvdrtHsLllUOkWnsOzT/GEoiWpU0MR
X-Received: by 2002:a17:907:e8e:b0:c56:c702:9c1e with SMTP id a640c23a62f3a-c59ea5e313emr272725766b.4.1797971613828;
        Tue, 22 Dec 2026 12:33:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 2/3] wifi: ath11k: ignore regulatory info of phys outside the hw mode
Date: Tue, 22 Dec 2026 21:33:26 +0100
Message-ID: <20261222203328.2715260-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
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

From: Semih Baskan <strst.gs@gmail.com>

When it starts, the firmware sends a regulatory event for every phy it
reports, also for phys the selected hw mode does not use. On the Zyxel
NBG7815 (IPQ8074) the firmware advertises DBS with phy_id_map 0x3 and
DBS_SBS with phy_id_map 0x7, and its events always carry num_phy 3. With
DBS selected num_radios is 2, so the event for phy 2 takes the fallback
path in ath11k_reg_handle_chan_list() and hits its WARN_ON(1):

  WARNING: CPU: 0 PID: 0 at drivers/net/wireless/ath/ath11k/reg.c:828 ath11k_reg_handle_chan_list+0x230/0x2e0 [ath11k]
  ath11k c000000.wifi: failed to process regulatory info -22

There is no radio to apply the rules of an unused phy to, so drop the
event, as the single_pdev_only case already does. A phy ID at or above
the num_phy of the event still goes to the fallback.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Semih Baskan <strst.gs@gmail.com>
[julius: say that the events come when the firmware starts]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/reg.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd903..37be563d8de68 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -910,15 +910,27 @@ int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
 	if (pdev_idx >= ab->num_radios) {
 		/* Process the event for phy0 only if single_pdev_only
 		 * is true. If pdev_idx is valid but not 0, discard the
-		 * event. Otherwise, it goes to fallback. In either case
+		 * event. The firmware also sends the rules of phys that
+		 * the selected hw mode does not use, discard those too.
+		 * Otherwise, it goes to fallback. In either case
 		 * ath11k_reg_reset_info() needs to be called to avoid
 		 * memory leak issue.
 		 */
+		u8 num_phy = reg_info->num_phy;
+
 		ath11k_reg_reset_info(reg_info);
 
 		if (ab->hw_params.single_pdev_only &&
 		    pdev_idx < ab->hw_params.num_rxdma_per_pdev)
 			return 0;
+
+		if (pdev_idx < num_phy) {
+			ath11k_dbg(ab, ATH11K_DBG_REG,
+				   "ignoring regulatory info of unused phy %d\n",
+				   pdev_idx);
+			return 0;
+		}
+
 		goto fallback;
 	}
 
-- 
2.53.0

