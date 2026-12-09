Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823312;
	b=BNW8GHmSW8Z60ckSehu0RQmq3JNwO9EQ9yhOziT5e7SWWhx1hBeC4ZDaJTBLPtWII4tF
	 kArKeXubSyesVPUyd4LGh0zbA8fajhu7vCZ7ul0jRD7Yzm3NNusVMcaYtgswLr0b10bPV
	 dTza66wrWV+Ia4HZBEJfOB2kLiWqzKAfg3rLwLFGElK7N/ThHzcOM0fMoE1z1jIeDnuyt
	 Jtf9yRlgiqV21PMk2u/TQcK9+YpeCssY6o035DUlEloYFkk2pMN4wDsXV3JhA6dWC82ec
	 Qalov8HK2LREi0geKNDbna+bmQvZyeRF8AmtSSKLkLbsGJjqTGw8gi5CZNHYuSUDNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823312;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=h4gQ9dSTdBZeFoKA6rNGs5cYXv3hqY484TS6kaw09fw=;
	b=P/P4v2r1ten1dFAd7sgo9tqQd9OYRkMQruohhWucGRI7IvnmNXjGasnQXmC9ck41W1tp
	 XFURj8LzapBMPX+GeHWczu3BMxX+YT21KG6GI3m8K2+p844CvjPHplM14fxckUK1UN0jy
	 tWS9v093SPubqoNiI8vRmUF6ohle9hPxp+cQz6m66Dr5hYPLybsy94lk+1RzXSFMJMqKe
	 7cB1/4cLR5jYNZD9uM6hy1yrkfEC6pyr16HuyqPD17+ZOpMp8bBh1hrRViloVbaitkQyF
	 3S75XiUExDU7iaajOU5yqCFBwysrRfX8J/WnaiLyw0AQUqBTU1LxmTDL8JKEsMTCVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=uIlh0rlX;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9B8606A68C;
	Wed,  9 Dec 2026 13:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9B8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=uIlh0rlX
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 714E41D87B5A;
	Wed, 09 Dec 2026 14:35:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796823309; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=h4gQ9dSTdBZeFoKA6rNGs5cYXv3hqY484TS6kaw09fw=;
	b=uIlh0rlX0hGQVmfk6v00ai3YazhrOzsIQ6EOvPRqZKEC16RGD7lQ+O+gzcHd5R33Zq1KBD
	gTCwWcc7ZCfhHicp5FyNn36i9qkikvIS9T7NGVCqhfu93NDYCwQJsWTpNW3FAwI0cW6SV0
	H3fcg+7XCDAquoNZAAtOUXalGABhQdUP8CQHGLiocnRUEwkKlZ25E/JCJfJneqJzw2B3JD
	edUPGa+0RIt43OveQ+F0Nbp6pXdIGOEib9rQwKMftHBBScBhNMWBnzyqbG4Lwp592ih7V4
	1NP1hAG7PPueyFyyxhLQcheoty6ZrdT7xAEFPv4Urvxn14QXct4VhGME9wLTzQ==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
Date: Wed,  9 Dec 2026 14:34:48 +0100
Message-ID: <20261209133448.1144601-4-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209133448.1144601-1-mick@yoxcu.de>
References: <20261209133448.1144601-1-mick@yoxcu.de>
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
X-Last-TLS-Session-Version: TLSv1.3

ath10k does not report a WoW wakeup to the PM core, so the wakeup
source of the device never counts it, and user space cannot tell a
network wakeup from other resumes. Plasma's powerdevil, for example,
checks the wakeup_count of each wakeup source after resume. It keeps
the display off after a network wakeup and turns it on otherwise.

Call pm_wakeup_event() when the firmware reports a wake reason other
than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
another reason. iwlwifi does the same since commit 06ae2ad413d2
("iwlwifi: mvm: report wakeup for wowlan").

Report it before completing wow.wakeup_completed. Once the resume path
continues, the system resume can finish and stop counting wakeup
events before the report.

On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
wakeups, and powerdevil keeps the display off for them.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
v3: unchanged
v2: report the wakeup before complete(), also on the parse error path

 drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index eca6bb189577..e12fdd5aabc8 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k *ar, struct sk_buff *skb)
 	struct wmi_wow_ev_arg ev = {};
 	int ret;
 
-	complete(&ar->wow.wakeup_completed);
-
 	ret = ath10k_wmi_pull_wow_event(ar, skb, &ev);
 	if (ret) {
 		ath10k_warn(ar, "failed to parse wow wakeup event: %d\n", ret);
-		return;
+		goto out;
 	}
 
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
 		   ev.wake_reason, wow_reason(ev.wake_reason));
+
+	/* UNSPECIFIED: the host resumed for another reason. Report before
+	 * the completion, so the system resume cannot finish first.
+	 */
+	if (ev.wake_reason != WOW_REASON_UNSPECIFIED)
+		pm_wakeup_event(ar->dev, 0);
+
+out:
+	complete(&ar->wow.wakeup_completed);
 }
 
 void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff *skb)
-- 
2.43.0

