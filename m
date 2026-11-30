Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046984;
	b=eygqQ06AS4NHsq9R/sN+F3hfuz4NKbxe7GwAW5WFVeBkBAOgbx0zIqKWQUnAw1pTkTtC
	 gGZnMaEw7Chc1GJAUKIrvQkSdsrDG4FoANgpEXSPNcDfDNdRDk+A2Z9zA/0icR6HE3Ryn
	 8+2IlNqt/ss3iEc4ykoSu2ty2WpHy53VTU31lPonqxT4FlcZ3ZGRlLh5s9eUwIuPzmaFV
	 OHZdUbw6jdj+uaDFTe+beAeAC2dEOBnwyQSwwbr3vPjBz5eY1XFHbmON0XPqZz6L12775
	 LMeJnwq8BD7/uOAAy9w34YUfnmKPOQ2ph3oTcF0Fs6/44bC8KPRWKE2y+SaKcu8xFwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046984;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A1vc6FAYCoKZkkpkif4kr1oCsTM/0PKu14olpZhQClg=;
	b=AQd1nP0q2u6+uSfYDTj+Xb2+EIFBjnnT7Io6a6ygir6i6U3qe+vQA6lcblxD4fiJpC3t
	 1k5tgH/WGjUdNVVZZ33N660ldRv+I400Y9cW44y2Wl0eKuvfhG3yTiAmPE8uf73nkvhxZ
	 R4lbmt8pj9UJxIF8EYPGBIKXF0pkQ2nIzvJxbiB9AF6Wz1XutxRBbAXdHLynNhP1/EcRD
	 UuXvRLK+VHgOrnFA0eCWIjsu4vLreHl8XRvPO3qRWYrtOYkKxW/k8Ke+ymh691m3fCHic
	 mJbwlsnDj/PiyH++z0Sz7ugdiYbkAkLiQMyoqNaOYHipeQ2/+RtfC8eXI32tphmugPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwuclOu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8797E606A329;
	Mon, 30 Nov 2026 13:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwuclOu5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796046984;
	b=cWqE8ltI+HaUCtmzwID8tYPJE5AMQU1NZiI0NG7dTTzjkWbxK0mz8U3AQysctoezzmiR
	 vcUsfZY1GWeggi2gUe8X+UdCAud5mk/85bPjMm/hx9BoX/OHbu+dSnW3Zmopzz9FOExIr
	 9beH8ypJcvx+3EXSBxVGfRpYLpzrtM6ZSff9Ilapv1J7qLDLhZ0yfWjm0rA4tl/tFklaO
	 9Rz9+aBA0m3Im+PDegOSFeNMgY5PdEoCN4DtfGHkbM2YZvBVP6Q7VluT5t23UO0jWGPYq
	 pDWqp05vE04UmgkGDdEK9gtBFIVWWv/0vaM1/9LfX/luAWJst8RigXbdGgeFLq3S6CQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796046984;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A1vc6FAYCoKZkkpkif4kr1oCsTM/0PKu14olpZhQClg=;
	b=jbHj7VcsUpyEuQ8qT0OgyYlUUcEvVkfsmUAlVlJlzaW5vm1pEVQEHMTmYBcKPekIJNDq
	 GuaHolXmYPJYd5QmoLBRbqZYBOcND6GBulge1r9n2gYLbTdqaEBn8lX4xatIt6TfMVVp/
	 ebj+gKrnc8Ba03RMHNw29c8YH9gyffKg4NR+ew+qRExsDKuQNMsLxGPvPd51jKA+GAtB1
	 T9eOV7QV0wDcUNpJkPKS5vrVtGFzfiWbYh4pGMD8/CpjMt3pWJm9xJCS6sEeu7MBf/siS
	 hJE8bGGGkNCGd2VUaSNSNboqQJclKSsLCy5tjAwqFxAVNU+e1VuU0sJytcDsAmmF2GA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 075391F00897;
	Mon, 30 Nov 2026 13:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046984;
	bh=A1vc6FAYCoKZkkpkif4kr1oCsTM/0PKu14olpZhQClg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UwuclOu58+acOLuAEKdyERMNRr+JcZbuBBHY6NXkJTz7yf08f51IlP8PQSg1kTQYi
	 WdwcSv5NztKec2xlpvcdp/yoC3cdH16lmf2RFhI0xds4AH2gWvF0+1huj9j0u7ffxJ
	 /uG6rKTF8WhF0EoubWeo95vuP8tASAmdVuhdCUTYTiw8i6W+CWAOSnP4Mbbs/3inzB
	 7A678Tybn/yc7hYq3ZJfUnbzyCQt/4AEEOIlZVGAz+IUawke75pYfQDIBgvNkfjxXg
	 hAQ9MXwesHtlsGTiKYqBzQd4KXS9LOhJEO3Ok5HELE/rPYlZfykO5glXjkw/flYglm
	 O50ylhDMotwZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 837244E8B8;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 30 Nov 2026 14:56:11 +0100
Subject: [PATCH v4 3/3] wifi: wcn36xx: Stop waiting on a dead firmware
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
Message-Id: <20261130-wcnss-series-v1-v4-3-83143e2bcd88@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
In-Reply-To: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046969; l=2717;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=cKJeiKofOA+tgEaBYRRqawq1r39FRlXeXpELJBFnmFs=;
 b=zuocRvS171aln6OSEIE6KxVSnvl1jZAEehNGiab9G95wmpib38ggYuJDqd/k/W68N4K1YyCX0
 Tq36SAzK+2HByMq/XrI/+I2KLey/i/DTooemfEgJleGd0fdwJZEd/Uc
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

After a WCNSS crash, remove sends a dozen or more HAL commands nobody
can answer, each waiting HAL_MSG_TIMEOUT (10 s): over a minute before
the WCNSS stops on msm8974. Once one times out during remove, fail the
rest at once; recovery now takes ~20 s. Testing removing alone would
also skip the teardown on a normal unbind with live firmware.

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


