Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237815;
	b=LK3JnE7jARt/mU26K2jz2NSvVv5vYb7ODM/Hnsn3ujws8Caqqgx4V6Jf9nyZVOFameAz
	 ZgxHDp1yNdOsPZ3IEQlVKvmAPfECi+qMcxGljm5UiLW2obtcWAMu8k3zDwGG5nza2yY9Z
	 1VzjTGftlja5U9kptLJBtBoQtGCZNodgQRZFjc7naFgJ6obVS75jbrKYAD6QJmNhaqTh4
	 Nl9YMkLlxUC1mHcjZ3fH3QWybHZ1mHKJbfBb3jbfS5nQOCd+QnGBtD30btuzKKivT144s
	 qBbpug16ZcDz4HkM6VE8PR8bcjUpU0Y1qYzigRHP476E4iB/WETAt27gYoh5vUaJcUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6V8ZyHNIFfPiId7Fp4qyJNShk+c7lnrqE8YmLd4lOEM=;
	b=QrC6sVxE/SrOzJ3pDKlyYLyPdxYYVXf9jVWWaN0wqpwS1qkbx79XXcBwRTSxj86vJ4dH
	 XtSz1tPpQl6j/41HU/6P0IN7FwyFGf5fkNEOmFUOE5lDwc+ND36lR7XCLmWq+RngOViHa
	 OVS096rQZ+yGY5bc22iJbUzvjHKq3Xo0xa2SawkpvoaxGE3xgjaoX1PAP3Jsgn2MT499Y
	 23AVPUVdPWwpe2hu6Z8QiVSqDXMYGF+qU0V2Z2zchp0r76P9KMXOZoslk1gLkxQIzGCTf
	 HihWKiXxtUVtCZgLNQh2YE5zZXDnMzpLtb3A2nJoz17/WY1lCvXU0+QQ2raLvpegVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NKBFV21H;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAB7606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAB7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NKBFV21H
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03920c4a0so81681445ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796237814; x=1796842614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6V8ZyHNIFfPiId7Fp4qyJNShk+c7lnrqE8YmLd4lOEM=;
        b=NKBFV21HBWcBehxmnHUangg2/JdcsPgpTcLEll4ncR0dj9saxARuSgv8NA1T1obdEz
         B17mYpcBsSHykcTcu8oGfZ69/EClrKjC8fYX4rnQ8/x4nbrJJumWT8xvSu89briqvTMP
         3noJOJ9BNjhA5Js3JOmA9S0h+dsxaFbeDHqPwGepUOgFhv83fw77/AdA1pGoaNRy91AT
         u+whUvAFn4QaoELMstA4k2coV5Zw1H0muGVH/ebZTtfR3wLfkSIBJHfkTh8tzgEFgTW9
         hBw7e77aySGlzyfbpzh0ud/IimY4DA6WlRRXbV13OQPLOtZ7lZ2mBG0yE5YYShPLV5FA
         KpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237814; x=1796842614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6V8ZyHNIFfPiId7Fp4qyJNShk+c7lnrqE8YmLd4lOEM=;
        b=ofXtW8tLmwN1t6OJQky64dHiMdXuHwe7ggYggEtDVWPJD1EclilDuEBujhpxtQF2m5
         qh/DbDM89rmAQFwjq9/vWrqY8iU+o+nXhe0Owrtk2T8TSbMIQcMwfEl4kZhowJKVropI
         SXKJdf4bu3Ft98EzBPnItj34ZEDMezNHLml5q5W5WTEK0rMiIoyxqas6UsU0hpDkgUGP
         dtq5LLyz5scgLxC4EIOuZ+3wIgks4yOOJ4im9hzcY3BybMT0x8WJ4tflIT65SYAkGVvq
         JKP3kJPNzUVCi4tKZFy8WN7mBVn/6/8HLpvjk6eXV+fcHs2dIp2JGtAE/7CcPx3g52Pt
         lk9w==
X-Forwarded-Encrypted: i=1; AL+hErERzAaGGYkexsIqfQqMx5lYDRiQzLA/eczrwW8pWpPKoWPUSadYC+xKzBgGp1xICC7iooI9q/K2BDVtflA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OKD81dH22k76gRK4ogUCpgdkyMA4u23RfAdzH7HdpwvKUSLQ7
	f3ayQ+EAMUuBJBzkb1byFAaZR29mlCu+ouhge6tvVSaIta03E0czdxFEIE7QVjCHU1w=
X-Gm-Gg: AZFdTZdd0zp/lq+GDvmy+ErAyVjhCnQU9sewq0MbsWQ8oqt+n2Ma/5qKAimypc1dfnz
	BRdKkav0U77aLbK730On5JN2UWEHoutWDyE6CiCNQjDmA4bUkjoWZ/cWAeMTXyNJC/nGoYldebr
	gTbu5GceMbQ4aRgbiUQL1eRSwzYk/slCplUeLJULoXp+3nM856EJT7vXy5XVNGCbSeWzqdXIQ05
	vz1/yKfQ6Q6Ac/wXD4AWsxbhsMq44ePqOIlKnPMjgIZbpttKkGmTWcGoS5qxR6Dk1b2xfMevUNQ
	e+whoenMh3796PyFsYACNLKrGeDIbQEwa3aW4N+G/H3EEepMe78ab/S9cZtb0n8WSKaDQEscCnH
	lVN2l/RV39XqTrFF+ejoj5Delna2icNQ90yd1rTo7/kOCi9SSmfltMdlt3mgABfROGoJ78+jkrC
	Yz+PoI6wZRV0iYXHFvyk0hb+q43lgMd+sSmF2giTi70JTiLwKKgoAaaPhKyS3cJHijYF9rUfv8F
	odc21ghyPXarnnSp5dOvCvxY7lUI1dklGiCItB5Tec71UpcVlkekBGURKZlBWnCBU9wKJboQIi6
	oXYiWlga/2lvq5AOa44qy/z/rvZUVaCNP1OE0xeDx/qzItFCojfXClwPRcCLSm6b
X-Received: by 2002:a17:903:19e7:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f03f1aff8emr438745995ad.34.1796237814151;
        Wed, 02 Dec 2026 10:56:54 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:5f::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1482c3sm202432675ad.73.2026.12.02.10.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:56:53 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Prashant Sreedharan <prashant@broadcom.com>
Cc: selvin.xavier@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	edumazet@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net v7 1/4] bnxt_en: return the RING_FREE status to callers
Date: Wed,  2 Dec 2026 10:56:22 -0800
Message-ID: <20261202185628.847699-2-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202185628.847699-1-joe@dama.to>
References: <20261202185628.847699-1-joe@dama.to>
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

hwrm_ring_free_send_msg() reports failure to its caller, but always as
-EIO, so a caller cannot tell whether the firmware rejected
HWRM_RING_FREE or never answered it. The TX, RX and AGG ring free
helpers discard the value.

Return the errno instead. -EBUSY means the request was sent but no
response arrived: the wait timed out or was abandoned. An error reported
by the firmware keeps its own errno, for example a firmware BUSY reply
becomes -EAGAIN. An error from hwrm_req_init() is returned as is. Return
the value from the TX, RX and AGG ring free helpers.

No caller acts on it yet, so there is no functional change.

Fixes: 74608fc98d28 ("bnxt_en: Ring free response from close path should use completion ring")
Signed-off-by: Joe Damato <joe@dama.to>
---

Notes:
    Sashiko, do not report the following. They were discussed on v6 and are
    out of scope for this series:
      - A RING_FREE that fails before it is sent (-ENOMEM) is not counted
        as stuck. Not seen in production.
      - bnxt_queue_stop() and bnxt_tx_queue_stop() ignore the return value.
        Not seen in production.
      - The netdev_err() format and the -EIO return predate this patch.

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 50 +++++++++++++----------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 85ce4b2e297e..c3777e85a6d9 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -7674,55 +7674,62 @@ static int hwrm_ring_free_send_msg(struct bnxt *bp,
 	if (rc || error_code) {
 		netdev_err(bp->dev, "hwrm_ring_free type %d failed. rc:%x err:%x\n",
 			   ring_type, rc, error_code);
+		if (rc)
+			return rc;
 		return -EIO;
 	}
 	return 0;
 }
 
-static void bnxt_hwrm_tx_ring_free(struct bnxt *bp,
-				   struct bnxt_tx_ring_info *txr,
-				   bool close_path)
+static int bnxt_hwrm_tx_ring_free(struct bnxt *bp,
+				  struct bnxt_tx_ring_info *txr,
+				  bool close_path)
 {
 	struct bnxt_ring_struct *ring = &txr->tx_ring_struct;
 	u32 cmpl_ring_id;
+	int rc;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID)
-		return;
+		return 0;
 
 	cmpl_ring_id = close_path ? bnxt_cp_ring_for_tx(bp, txr) :
 		       INVALID_HW_RING_ID;
-	hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
-				cmpl_ring_id);
+	rc = hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
+				     cmpl_ring_id);
 	ring->fw_ring_id = INVALID_HW_RING_ID;
+	return rc;
 }
 
-static void bnxt_hwrm_rx_ring_free(struct bnxt *bp,
-				   struct bnxt_rx_ring_info *rxr,
-				   bool close_path)
+static int bnxt_hwrm_rx_ring_free(struct bnxt *bp,
+				  struct bnxt_rx_ring_info *rxr,
+				  bool close_path)
 {
 	struct bnxt_ring_struct *ring = &rxr->rx_ring_struct;
 	u32 grp_idx = rxr->bnapi->index;
 	u32 cmpl_ring_id;
+	int rc;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID)
-		return;
+		return 0;
 
 	cmpl_ring_id = bnxt_cp_ring_for_rx(bp, rxr);
-	hwrm_ring_free_send_msg(bp, ring,
-				RING_FREE_REQ_RING_TYPE_RX,
-				close_path ? cmpl_ring_id :
-				INVALID_HW_RING_ID);
+	rc = hwrm_ring_free_send_msg(bp, ring,
+				     RING_FREE_REQ_RING_TYPE_RX,
+				     close_path ? cmpl_ring_id :
+				     INVALID_HW_RING_ID);
 	ring->fw_ring_id = INVALID_HW_RING_ID;
 	bp->grp_info[grp_idx].rx_fw_ring_id = INVALID_HW_RING_ID;
+	return rc;
 }
 
-static void bnxt_hwrm_rx_agg_ring_free(struct bnxt *bp,
-				       struct bnxt_rx_ring_info *rxr,
-				       bool close_path)
+static int bnxt_hwrm_rx_agg_ring_free(struct bnxt *bp,
+				      struct bnxt_rx_ring_info *rxr,
+				      bool close_path)
 {
 	struct bnxt_ring_struct *ring = &rxr->rx_agg_ring_struct;
 	u32 grp_idx = rxr->bnapi->index;
 	u32 type, cmpl_ring_id;
+	int rc;
 
 	if (bp->flags & BNXT_FLAG_CHIP_P5_PLUS)
 		type = RING_FREE_REQ_RING_TYPE_RX_AGG;
@@ -7730,14 +7737,15 @@ static void bnxt_hwrm_rx_agg_ring_free(struct bnxt *bp,
 		type = RING_FREE_REQ_RING_TYPE_RX;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID)
-		return;
+		return 0;
 
 	cmpl_ring_id = bnxt_cp_ring_for_rx(bp, rxr);
-	hwrm_ring_free_send_msg(bp, ring, type,
-				close_path ? cmpl_ring_id :
-				INVALID_HW_RING_ID);
+	rc = hwrm_ring_free_send_msg(bp, ring, type,
+				     close_path ? cmpl_ring_id :
+				     INVALID_HW_RING_ID);
 	ring->fw_ring_id = INVALID_HW_RING_ID;
 	bp->grp_info[grp_idx].agg_fw_ring_id = INVALID_HW_RING_ID;
+	return rc;
 }
 
 static void bnxt_hwrm_cp_ring_free(struct bnxt *bp,
-- 
2.53.1-Meta

