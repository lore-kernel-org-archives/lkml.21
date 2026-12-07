Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605417;
	b=3QMS4zXwL+lgIkHq4cKhMQKEqWZq5RH3OS0m0MeBPccaq71B1Aj7KxZwJrf1+hdQ5tDW
	 Kz1ByDi+UMfkBjkin4+F+O6GKRuO8fuzyHvyjBG4zhbTGCzeTqFz3KogX++IOmOWaEqv9
	 iFhcgIyLEr25M/jdoUsucSeFtgmsZsgiemN/5h1G6QERcZqMGY8HMC8q7/gyxJHUzq1zj
	 dyKhkRyyrZwIkW4k/AAprbcqlmRsES5tzMf4fPjBehaylGv4ZdQH017g3T554JQkrcW6u
	 FIPGLW09dNy0dBljiWBYXmH3D3av0IJt+MgoyqoMZlBXeV0gdkFdPVL10Qh5dLtkgMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSva89HW0KKJkGcnuTk7XCiYQWNJiKPEdkzTNON4fz8=;
	b=AYbtTVHUpdChs0fcIevIuhfq7BtDuNCOL7DyvXdIi1mdaM961/CWekdD8Nr/f6A4tCrJ
	 vKwOHjRO38rNnJ/Q4tur0S8eB33uo1YppP9WFYSJ4KKD73EfmUj/dfkR/oWo+PczswjxM
	 5Ee/rzLC7PVEEk61LZHRziI1HPAnVvSwr/PeUeFMvakxyL9k/XXwfKw8xgflbl8WJPwju
	 uWmRRxtr04Rq8qQhW5rkyRWVmIOOQPkuQUcLtHsT/l6vyRefzzjs9x89d9F/kprk+pyjp
	 ZDIpB1Q0p6X44zf4uYimGGfCZOpApuP54BRiONY7BPCh+oYccBq7PhgSSIdJEPApAog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YePzEgjb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96D2606A321;
	Mon,  7 Dec 2026 01:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YePzEgjb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796605416;
	b=mkgEGIjySa4CCFhgV1uceJjo/LkbDXheYc/bosNHgNAYesfbRnolHc9IINULMm6OmIPL
	 j7X8dFBWX0HIJRKyVBvkd4Ct0BZ5ZVhvCHgq7ITpB4DmdvxSWq056PoOpDGZ0hYBOSEt5
	 P9PpxSAVTt/d6wqUShNXxnP8/Sm17xJlp+kEfanks2XplJ1lckNJgJ3j3NSd1JI/sl1uk
	 pp5vW4qA4rfXrBzGcU/gIxpIQzL87MWeOuIiz3ggQD9nzk3Ux8EpATUazwrHqH133ULew
	 VdcTx3m9r/JUuAmIau5x5CURC/KUjtH1zJV8pSqtCXMy9ITGNJlijofIbmpYFPs26bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796605416;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSva89HW0KKJkGcnuTk7XCiYQWNJiKPEdkzTNON4fz8=;
	b=FF66QEhZUkgwb3n+mHzJ3dv5bkQcEsbX0xre1LUgqvbzaLgUauUeTcrMFzN/axwrLFkW
	 OkuXkc/bmJazcgW4j+owQ4BeF4bGC90ydzQt30obR3KrKT9XTbY+OpU6jIvJSF4QHgxTp
	 gjpOh+552pM+P8Qpaf7TdplGSkqqIWYe+8DV7Y9hCnl3XymUpFHOJeX2VNBktl+10/Y9a
	 1ttIvpD0cKFin/VPQzJqpw6nBP4+Zq0EaPCq3UJRq7b9NvtPcUKYtpep01vfro0zWeyTl
	 75RDds15DfdzwGwNRXL4RLHFru2/0NZ7O+gSBmuTBo4djqy8HXW1OAoL8h7dC5rhNTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42E0C1F00936;
	Mon,  7 Dec 2026 01:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605416;
	bh=xSva89HW0KKJkGcnuTk7XCiYQWNJiKPEdkzTNON4fz8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YePzEgjbrPsnDbkvrxRSFBg6gfcdNPq/X0ZZGL4T3cQhsRJonxMWmlVGvK0OViWRT
	 9oV7PjA3OCCACM6iAFtfM4tC8NxmR5YMTyaCysiucCXeMG5gttHM7J81HSMY2y05mH
	 0vsMz5IBznSQhPKyT8jVgweUsgehM38wrQA6WMjjgtmObRWAW65fnBmtc0TIJ1ltco
	 59M7HA3b/NmoqAkWpc0Qt3DuGSTAyTYdub1VYY7uR3/MX5n15GUgD8mXvS21YTB8Ns
	 rm28aimdNODH0dipDD0n7QY0gjrnPvseh0A2XGwpkhyUD/YG04VA9ynllr+dsvFs4D
	 sMuP1CviDSRfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C454550A02;
	Mon,  7 Dec 2026 01:03:35 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 06 Dec 2026 19:03:36 -0600
Subject: [PATCH net] net: dsa: sja1105: Limit the bridge ageing time to the
 MAXAGE range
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
Message-Id: <20261206-kbug-l1930-v1-1-5b2ee501f02c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAOcFFmsC/yWMQQqDMBQFryJvbSCJEtJeRVwk+mt/lVQSlYJ49
 0ZdzsDMjkSRKeFZ7Ii0ceJvyKDKAt3bhYEE95mhpTZKSyNGvw5iUo9KitpWyjpbe+MccjBHevH
 vmjUItKC9ZVr9h7rl3OA4/um50tZzAAAA
X-Change-ID: 20261206-kbug-l1930-48318a84b6aa
To: Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796605415; l=1689;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=htEZXoZ05LzZSTCDRh89blPOXMzxN8Mtm0WmlDGIle4=;
 b=/590acBWBdmlNFlzNnxlJMRMr074mXs/aR1gdmRGqo8l7u+yYrWKRVLJKUK3Be8lJl1AlbLeN
 GK5JU5C806tA1HiXfyxhpvZZ+3lfHhzum+B1V6c49106coRoEEZ63KR
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

sja1105_set_ageing_time() stores the ageing time in units of 10 ms in
the 15-bit MAXAGE field, but the driver does not set an ageing time
limit, so the DSA core accepts any value. An ageing time above 327.67
s triggers a WARN in __pack() and is truncated to a much shorter one,
or to zero, while the request succeeds.

Set ageing_time_max so that the core rejects values that do not fit
with -ERANGE.

Found by a static analysis tool.

Fixes: 8456721dd4ec ("net: dsa: sja1105: Add support for configuring address ageing time")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/dsa/sja1105/sja1105_main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/dsa/sja1105/sja1105_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/dsa/sja1105/sja1105_main.c b/drivers/net/dsa/sja1105/sja1105_main.c
index 06be555b0835..a99a43fc57fb 100644
--- a/drivers/net/dsa/sja1105/sja1105_main.c
+++ b/drivers/net/dsa/sja1105/sja1105_main.c
@@ -3100,6 +3100,9 @@ static int sja1105_setup(struct dsa_switch *ds)
 	ds->mtu_enforcement_ingress = true;
 	ds->assisted_learning_on_cpu_port = true;
 
+	/* MAXAGE is a 15-bit field in units of 10 ms */
+	ds->ageing_time_max = 0x7fff * 10;
+
 	return 0;
 
 out_devlink_teardown:

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261206-kbug-l1930-48318a84b6aa

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


