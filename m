Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252870;
	b=4J6Q0TUfs39txtRR263tcAsqMKztA8VLd7OlN6TCE0XfOxv4lrskWjc73MVtTZZRs2C2
	 rKjJ57vcIBCWbIb+nrfQ2+Id2b5I4eEyZOLdhONzI0cu0+G1kH0Ea0J9ha8PPq3YAIGk8
	 l8bLi9HoKWtcD5BncBUkvWyJrCN62ZflwMhtAizoH92SrdJ8ytLs0c6S4M2zhbBwaPqrg
	 anqH/LKiGgXEKFxehF8F+QZ0DcZ70a7CHuvUhztsw0Bg7MC0IVNIiR5H5qN90Yw5bPhp8
	 RKFjzp6ixk8oN1kndhRqKTijEPv9xRQsfuzKwNg2SszqdhnrMcCOSnllsAFPlP69Suw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
	b=OYkApp5aXkhjEm1guEK6RfYSdqDQg2xkfgqaNNEuFlUXMrjltckV+I86qArMQU+hhJLe
	 np0Ehh2m1vqa6FTp+cekktRZgqSCBPHOdVjbpZBnYL1SeCAKsJa4ooxslp7+4OWgKKoEO
	 BJlhTVfUp4/qagwX/S6SrmIrH530pOOTylLmUNfC7MoH37xLm285eVzH6WiOzKt+YETDc
	 3kVVHOY7cnd+T55SI5QoZUr0/N2RAOQq2TNuVzwK7S/XR5skgSZUelPmXbcBH3NdWETlt
	 ZkLVqeAiOQkfksP+Wd7gjAZiIs/ts/Nepve6woSaUAbDVAKvo7uOSBfft+oU8AIW2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT0KOek6;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B39606A689
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B39606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT0KOek6
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1510989b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252870; x=1797857670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=uT0KOek6befcwJYM5OqGLhlNXtHLCxQYefBcRJek3/k/VOCXnZEocTSO+eDZPWOPl+
         nceUiRHIDmNU1ksw9EQ1bVcHHfWmqt3d0jR5eYeH3b/a9bCkhI5LvwtzxutB5cShvVke
         KCdz+bcxc/m4tMns7Xih2aA11lTFpEhUslhT1RdHkjyv3vH8xanMwRE9njYECXKRdYLF
         ZNkMqlP6pERD/SB8RKqDm4tSs77qdK2FCraVaFZN6X9wh3GaPxGiPqVVomqScJLci+iG
         PQ/87335jw4cdT1NydaEi5sbjaWkle0Bu4IzgwiXD2Al4IrVniYQkbdPa4+6C3/8JlkQ
         8CSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252870; x=1797857670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=TfI0JpNviuGtg0snYkQxF9AuBI9bRF/e5T6/NezWdnZIM4+hUOQQNlDhqqn462p22A
         KNmSsJ8BZJOayWlqcDWz9mKD5AspE2+f4yKjOucDHRac7otZ+BYay3v2SPffYSBgb8Lq
         9JctcihydRsnrWc0wt4cbFnDwTy7ZEykP6EPuiIU/mpGI9tc5AI6MEiSxbFB8Vkv28k0
         MkW0hNyyAO2bDrmPdxBlaZDZfUo2Zzz2+ovjnfbztDPEL2hcuyUppWTYpv8EYo1ETdB2
         gROf077v7tuwbQ2Wa/Y6EJRRm5spc+1n03xp//BvP7jvj2CFFrjTWYGLwp3iZwF6OiA/
         48ig==
X-Forwarded-Encrypted: i=1; AL+hErGTereh2Eqes9ErhU/yC+IXAvcM7m3gbU/iyg72GekDopwAwGd59/+FCuudXnSo9UbH7G0vW9rmauw7VEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmddSkAimPl7ya+nMAKV1+yHn/MtAsnCpFPKAFWku74SbiHnly
	I2nd7SxEaI9+gbIQ7c7pu1eGaqYSvmA84Q0qoPA+nMIplGAT0ffm/G/Q
X-Gm-Gg: AZFdTZfUmbentXt2YY8+Kq+FP+G21lnCyJcBRDStaNlX6mWbfsjVt1UI7cP1vMui06s
	2ndBIw+FSIdRIGmqUqu0bh1KwF5u71kZlJ/QoA+slk+Y8sKA7pajrMHSAz9rszXfys2Awbxm0rc
	E19tEbe5WMq7vzkQ8Qi/iGtqAXMYgaA/8pAGoHpF40NR0zqbFc2kWB4LYmU0cpvuUgJdwdHOzCG
	m1n/dPMqHP2trEGJKG/xvBozy3VF40ie7Lmuah9lt463s4S6Fi+AMz1xjEfwGYiHZB4cAkOD05I
	Xty0T1+A2mqCPgMODifdxopfnNexn7Jsjk8CEV3abvFfS+lrPbkrAaHyMY7CiTRJ6ZlGzyl+w36
	Lz0wc6JAJrZtjicJixWfn7EVjYQshJwR5IfaQ72yyQEHvW8JhKV6BPoObGUcgbOM9SfSD8FjNNw
	jPLG1Y3xrycD20WiH8WSuMGA/joJUL9+7gtCTSnoMUkX0DFg5sFFehBlp/zVxlARJQsfIF3ywgW
	iLyJxkWYQfDj0/vlGTG1uOfHlot5j5OwXh5UBuM3nunaa5C8LNjTmiADEbIsj91r6c4P2cMCGpD
	pTc/6KT8NVrBFZQi3+EjLrNvDCPpWvqGsHwQTDsUOZ08eM8c
X-Received: by 2002:a05:6a00:2e25:b0:8e2:3d05:bc21 with SMTP id d2e1a72fcca58-8e984bdcfb1mr4962198b3a.10.1797252869921;
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:12 +0900
Subject: [PATCH 3/3] phy: samsung-ufs: Simplify calibration state
 transitions
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-samsung-ufs-phy-v1-3-2a61ef0a9cf8@gmail.com>
References: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
In-Reply-To: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The PHY validates the calibration state on entry and the enum lists
the stages in the order in which they run. Advance to the next enum
value and wrap to CFG_PRE_INIT after the last stage.

Keep the early return on initial calibration failure. A stage without
configuration still advances, as does the final stage on a CDR lock
failure. In the latter case, return the error after wrapping the state.

Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 33 +++++----------------------------
 1 file changed, 5 insertions(+), 28 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index d67a114f36b9..e50d685bdf68 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -89,7 +89,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 
 	cfg = cfgs[ufs_phy->ufs_phy_state];
 	if (!cfg)
-		goto out;
+		goto next_state;
 
 	for_each_phy_cfg(cfg) {
 		for_each_phy_lane(ufs_phy, i) {
@@ -109,37 +109,14 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cdr) {
 			err = ufs_phy->drvdata->wait_for_cdr(phy, i);
 			if (err)
-				goto out;
+				goto next_state;
 		}
 	}
 
-	/**
-	 * In Samsung ufshci, PHY need to be calibrated at different
-	 * stages / state mainly before Linkstartup, after Linkstartup,
-	 * before power mode change and after power mode change.
-	 * Below state machine to make sure to calibrate PHY in each
-	 * state. Here after configuring PHY in a given state, will
-	 * change the state to next state so that next state phy
-	 * calibration value can be programed
-	 */
-out:
-	switch (ufs_phy->ufs_phy_state) {
-	case CFG_PRE_INIT:
-		ufs_phy->ufs_phy_state = CFG_POST_INIT;
-		break;
-	case CFG_POST_INIT:
-		ufs_phy->ufs_phy_state = CFG_PRE_PWR_HS;
-		break;
-	case CFG_PRE_PWR_HS:
-		ufs_phy->ufs_phy_state = CFG_POST_PWR_HS;
-		break;
-	case CFG_POST_PWR_HS:
-		/* Change back to INIT state */
+next_state:
+	ufs_phy->ufs_phy_state++;
+	if (ufs_phy->ufs_phy_state == CFG_TAG_MAX)
 		ufs_phy->ufs_phy_state = CFG_PRE_INIT;
-		break;
-	default:
-		dev_err(ufs_phy->dev, "wrong state for phy calibration\n");
-	}
 
 	return err;
 }

-- 
2.43.0

