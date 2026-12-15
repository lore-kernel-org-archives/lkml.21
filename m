Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334697;
	b=smeHUKl4eT3bxjvJ4HS6qVF+nkE/T1L3CbaHnCZN049R635HJHKqf7FWEDdes0G/ZkL9
	 467swFe5MbObtRWQUbSEYG3qm1N4BxLb4Q9sZj2pmQv0W9hy7O0rSUrdju9pQOB59wT8j
	 b9peKyTHFTfkZnCQCE7fYp50psh5sORQ/ch8v9IuLIUbpTV5GOtqywNDDE06u51ItLSpx
	 AstL/A64tCXP4E04mfiqA26dmK6FuVfFj1K7j+BlhwD6SyRRiqpzRahwlWru/SJk2SP2a
	 hz+vWPKWuQ5WOaiazIGyK04wNvsRQGeXquT4IJ54FnljPPEhL6ow3fZnEGoxJ8MMdFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334697;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=egOZoz4iknj2A4WYq0OK8Ks7uzlHgU9ln6y1FT2i8po=;
	b=zXSSqKV6Hdmpr0+9i9FkYPMOmTIGaeiaW1Z4CmIcwNfKKrVgB06f9pV2I7hldIdQ6xGe
	 sSMSltejeIfF4k94ZhTba053cFrXRhk4frvHvubh+SJ8LfGysppobK/tqgwSBuZfrkb1V
	 ORE5K4LrNVhD+A92iSPrvIDL3vu3Bc64BOImQkWe21DrwnkYAaielVLYsbEyFFiNC6qvZ
	 ZWMBKu8h9kcBzLYGWVn/AFu6HxIEXM1FG5cHEkOAnjdXggB24xbDq9eLnQ4jqSPEeYICx
	 BDL1ferjm1kV7rT1SLxASNwiS0nQiZS8aYPnVZLvCsCEa1MRz+KdwjHr+RoP7Bk5/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAF8606A31D;
	Tue, 15 Dec 2026 11:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdPG8-000000006A7-05HS;
	Tue, 15 Dec 2026 11:38:04 +0000
Date: Tue, 15 Dec 2026 11:38:01 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Chad Monroe <chad@monroe.io>, John Crispin <john@phrozen.org>
Subject: [PATCH] net: pse-pd: do not re-enable the PI being disabled
Message-ID: <ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Under software power control, _pse_pi_disable() retries power delivery
in the PI's power domain right after the driver has turned the PI off.
Its callers only clear admin_state_enabled or isr_pd_detected once
_pse_pi_disable() returns, so the retry still sees the PI as admin
enabled with a PD detected but powered off, and enables it again. An
admin disable then leaves the PI delivering power, and a disconnection
powers the PI again with nothing attached.

Pass the PI being disabled to pse_pw_d_retry_power_delivery() and skip
it there. A PI disabled to free budget stays admin enabled and is still
retried when power delivery is retried later.

A later retry is stopped by a different check from the newly added one:
the PI's admin_state_enabled flag, which is cleared under the same lock
before any later retry can run. Hence the skip argument only has to
cover the time inside _pse_pi_disable() before that flag is cleared.

Fixes: ffef61d6d273 ("net: pse-pd: Add support for budget evaluation strategies")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 drivers/net/pse-pd/pse_core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index a3d4a3d7e5257..78ba12415f559 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -343,6 +343,7 @@ static int _pse_pi_delivery_power_sw_pw_ctrl(struct pse_controller_dev *pcdev,
  *				   PSE power domain
  * @pcdev: a pointer to the PSE controller device
  * @pw_d: a pointer to the PSE power domain
+ * @skip: a PI that is being disabled and must not be enabled, or NULL
  *
  * Scans all ports in the specified power domain and attempts to enable power
  * delivery to any ports that have admin enable state set but don't yet have
@@ -351,7 +352,8 @@ static int _pse_pi_delivery_power_sw_pw_ctrl(struct pse_controller_dev *pcdev,
  * receive power, especially in over-budget conditions.
  */
 static void pse_pw_d_retry_power_delivery(struct pse_controller_dev *pcdev,
-					  struct pse_power_domain *pw_d)
+					  struct pse_power_domain *pw_d,
+					  const struct pse_pi *skip)
 {
 	int i, ret = 0;
 
@@ -359,7 +361,7 @@ static void pse_pw_d_retry_power_delivery(struct pse_controller_dev *pcdev,
 		int prio_max = pcdev->nr_lines;
 		struct netlink_ext_ack extack;
 
-		if (pcdev->pi[i].pw_d != pw_d)
+		if (pcdev->pi[i].pw_d != pw_d || &pcdev->pi[i] == skip)
 			continue;
 
 		if (!pse_pi_is_admin_enable_pending(pcdev, i))
@@ -470,7 +472,8 @@ static int _pse_pi_disable(struct pse_controller_dev *pcdev, int id)
 	pse_pi_deallocate_pw_budget(&pcdev->pi[id]);
 
 	if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[id].pw_d))
-		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[id].pw_d);
+		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[id].pw_d,
+					      &pcdev->pi[id]);
 
 	return 0;
 }
@@ -1935,7 +1938,8 @@ int pse_ethtool_set_prio(struct pse_control *psec,
 		}
 
 		pcdev->pi[psec->id].prio = prio;
-		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[psec->id].pw_d);
+		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[psec->id].pw_d,
+					      NULL);
 		break;
 
 	case PSE_BUDGET_EVAL_STRAT_DYNAMIC:

base-commit: 397464709a204da9b8dc3b01d6ea42539d951cd2
-- 
2.56.1
