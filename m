Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019756;
	b=q2o2pK98oPUiJcxlGGcJ6Mp9+qJ5JJz7ISzLB0IM59ea133HoXFg3b8xJAPdG0kbz6EV
	 VZDFa1XvgIVNfOf1cfM5RLLGWvQoVr/j4xVSmQ6KFnPZTQDBnS2bskWGVh8TXKUar37zT
	 LOjSPJaIkV3hbPLsJdFC3P3S9LCROynC49rMsFHmbDzpol8P0TziQ1ZAV+aXjSK8Aex85
	 AHOt3X5s5YKgcJAa+SsYW0Z6XpLHkV8ub+S4xERlu9JvjCDkAzyTFZetXgZ4myHmod+9n
	 swr2rL81Xu+OojrexeGQR1dQ2RvbAmxAvRnvU32e91NbLsX5aipiElNuVID8marBNuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019756;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SyQUZFcmp6ItJgJGcZA216fwhhUjYewAR55wOk6tiik=;
	b=rtwpAOSPioG0AuLs+KGSMU/ahLwEmRxrA5gNDwgWNd6hg2Fnl9oOhemhnFW7tFUUKDy4
	 InJO4tQCf+t3pXWTsKKQH0sOZUFlVaudBlSIcyokHYuClFpN0jWLDVNDSAgkqY2Whw0Yj
	 Capt0wW7LQ+HSfdbxDFS37cnY2yYXFjqBM1m8XHhqWmp3IXLx12b9ekHGFgEir9TTI0P3
	 Uiua2lX+X4M6seHjFC2NEAlhq/4BnQvh9p0AaBaPfNOS2FUWoEctDH/GC2Dpl71F4krBd
	 OClFv8VcX7GPq5kxoM/CLKCYeNX5BucRNb8XAqd3oHOfe2sdP9j8p3Unjqm83Lp4jlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="INq6DCd/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A494606A325;
	Mon, 30 Nov 2026 06:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INq6DCd/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796019755;
	b=pdCFsV7VbKiT6arSyDqkwOkwXAShw5oGx0VSk/v0mlcBH9jHxRPrZlBb9riD17SAU/Ib
	 BKAbE1UxZ7Y4/y+eHHdfXxRJqd9PVXbE0nffatCG1Q7m3hEIbp8/NoCXviD2AjihfsuFC
	 rqrbNHYr8KHy5LuhthDcl3SgrY6rbgX//KMNamH+FGKP4a/rugCX7W2pHCWSi/r2+Qr2m
	 jW2a94lWCxmsP6q/9Rw7UZWaNfR9D3eHuHf0W/rpzpkmM9i5phmy/xqzv2+nH+ufEv9mG
	 X1p6mj7unMZLbMVY93Z7gN4qF42W+dwHth/0fnPKEtajINJH+acjrxxdrlOxmiIxgWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SyQUZFcmp6ItJgJGcZA216fwhhUjYewAR55wOk6tiik=;
	b=juPQufaHqinBqWYx4+wg98BwhLwQOrPJoBa1KufzVDj+nWf03eWtWNkaQILscP3tSDNb
	 4D5BxbAeKaeH0GectKvmjHFyX0GDJhlUbwib9YeQoW2bLKWb2Fk9Cga/LqIsH/vcp2TIh
	 +QrEd7EvfJHvm+fgkK14hh2/W2d46LDqldQdH1SmiuQLtPfY45pRMG364tuH96Hfo+vCF
	 xwLwln9gZy3u9wOy6TzmSZMjwzB4qOvueYqlI42xbtAMDZ2oVJfzpIrNOHS1KYttUjN0e
	 UVb8Yvdr2n3OH2vO8J+3FC23thWoQ1Xw/t7ANV1Vg14LIH3Gu45vwhnynFTn5QKsDuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29C8A1F0089B;
	Mon, 30 Nov 2026 06:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019755;
	bh=SyQUZFcmp6ItJgJGcZA216fwhhUjYewAR55wOk6tiik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=INq6DCd/KCTbsoP5sJqnaC5u2UCitVslKcUkZBKLUOUeNY78Cmk8MCNeI1W7WFmnp
	 3k8cOI70d5Na864DqVd+m6V9R+GiutzpTAbtsSV4+hdfBD6ICcv5BXeehrYd4Ot3qJ
	 e3WyJ7xkc5LiXBPA6aODrK6To6BeCGuALNb8i7cy0vBZyoOrswCc2bPPwi1F+d0GNs
	 wSpfOgbXn8lX3Ch/V1i1rW1TVArvHdRISF3Db7KYWaCQd5CSeB+lcYuF+OUznvnW1N
	 d6Blke78uDmHwQA/OxxnRr/mup/Vt0k7cL+JwuqFAvQFgnBN+EVmAWA+b9y/qXQZBN
	 RjNURoR22IPIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE7F44E6E6;
	Mon, 30 Nov 2026 06:22:24 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 30 Nov 2026 07:22:26 +0100
Subject: [PATCH v3 3/3] wifi: wcn36xx: Stop waiting on a dead firmware
 during remove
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
Message-Id: <20261130-wcnss-series-v1-v3-3-d8fb64bd551c@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Luca Weiss <luca@lucaweiss.eu>, Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org, 
 linux-wireless@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796019743; l=2681;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=WUJsI+zqT5bCHDJhd/NBg3IuCHXzOiPUeK2WuAoCJ30=;
 b=slL6+V0hnSKzxrfSi77oANXwBlRy+pOkXq2DoLndFuinGYTvfZBnfFrOj8816PT2HBq/2eWFZ
 AdEBw5Vhcd2BmkhzoJ/3IYQD88vbmB6TN0nj3/wVjM95Y5If3XhWuLZ
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

After a WCNSS crash, remove sends ~16 HAL commands nobody can answer,
each waiting HAL_MSG_TIMEOUT: recovery took 160 s on msm8974. Once one
times out during remove, fail the rest at once; recovery now takes
~20 s. Testing removing alone would also skip the teardown on a normal
unbind with live firmware.

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c    | 1 +
 drivers/net/wireless/ath/wcn36xx/smd.c     | 8 ++++++++
 drivers/net/wireless/ath/wcn36xx/wcn36xx.h | 4 ++++
 3 files changed, 13 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd910d2..77a102910855 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -1651,6 +1651,7 @@ static void wcn36xx_remove(struct platform_device *pdev)
 
 	release_firmware(wcn->nv);
 
+	WRITE_ONCE(wcn->removing, true);
 	ieee80211_unregister_hw(hw);
 
 	qcom_smem_state_put(wcn->tx_enable_state);
diff --git a/drivers/net/wireless/ath/wcn36xx/smd.c b/drivers/net/wireless/ath/wcn36xx/smd.c
index c0b477345832..d07ea967ac48 100644
--- a/drivers/net/wireless/ath/wcn36xx/smd.c
+++ b/drivers/net/wireless/ath/wcn36xx/smd.c
@@ -427,6 +427,12 @@ static int wcn36xx_smd_send_and_wait(struct wcn36xx *wcn, size_t len)
 		(struct wcn36xx_hal_msg_header *)wcn->hal_buf;
 	u16 req_type = hdr->msg_type;
 
+	/* After a WCNSS crash every teardown command would wait the full
+	 * timeout; one is enough to know nobody will answer.
+	 */
+	if (wcn->fw_dead)
+		return -ETIME;
+
 	wcn36xx_dbg_dump(WCN36XX_DBG_SMD_DUMP, "HAL >>> ", wcn->hal_buf, len);
 
 	init_completion(&wcn->hal_rsp_compl);
@@ -440,6 +446,8 @@ static int wcn36xx_smd_send_and_wait(struct wcn36xx *wcn, size_t len)
 		msecs_to_jiffies(HAL_MSG_TIMEOUT)) <= 0) {
 		wcn36xx_err("Timeout! No SMD response to req %d in %dms\n",
 			    req_type, HAL_MSG_TIMEOUT);
+		if (READ_ONCE(wcn->removing))
+			wcn->fw_dead = true;
 		ret = -ETIME;
 		goto out;
 	}
diff --git a/drivers/net/wireless/ath/wcn36xx/wcn36xx.h b/drivers/net/wireless/ath/wcn36xx/wcn36xx.h
index 8c43f67bd780..9e5f3918ca2e 100644
--- a/drivers/net/wireless/ath/wcn36xx/wcn36xx.h
+++ b/drivers/net/wireless/ath/wcn36xx/wcn36xx.h
@@ -276,6 +276,10 @@ struct wcn36xx {
 	spinlock_t	dxe_lock;
 	bool                    queues_stopped;
 
+	/* Set in remove; a HAL timeout then means the firmware is gone. */
+	bool			removing;
+	bool			fw_dead;
+
 	/* Memory pools */
 	struct wcn36xx_dxe_mem_pool mgmt_mem_pool;
 	struct wcn36xx_dxe_mem_pool data_mem_pool;

-- 
2.43.0


