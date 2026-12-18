Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620564;
	b=vNrtt8anJ6P4gtdeczuyENmZadyHrP41BF8b/iJb+g5+AvAyi5Gmn+MUWdhMgj0anXQD
	 2wIiEjMQg5OmP8mjqew2N0DyQocp77gmAldA8Z73BNP/UCGnQPy6KXBby0Fkf2LWX5n9E
	 2r0IxfI++WN1fg5s3SXwdT8NJoKurML6VqWW3yiAjdkzuIa/fBHfMdg17z4RVcosQi5lb
	 t4idzz9rCjoiNjct+LlwtZQQE65eDtWsABqnvN9kSx7pwUGbY2L7tbR5oe008ZJit4BKj
	 BLqc98mmexKSkR5rGMZH6SSkCZIQZpvbK6xts/vkjYd6j54yPLlbaLwm8i5G1CuAXwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620564;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OWJlM1G7BkkhiBeVE3rCP8CgZ04e8RfA8cU9qjmV3d0=;
	b=CsnkVjMSVTPHg3A1+OzcmB0tix0z0/xWeT3lgS1LHVHge+cjD5qhsXcL3L5KLq+Qzikp
	 qjIV2B57CMW/hOMWJLBx09AIfQYtTupCoaIWaECudTYT5Hh5GuztpRGj7DeJGg6c/h/Tw
	 Fp5TmN60XT6BqlgDMGtYT99O5vTOfTxkfZpF3B4Z3aGAKdlYtdobfwpDm3N6pRucXIp/s
	 oWpTCMBDIU/wuqximZ7HzncrPcfU0kcTF7F+n0lPF46yjnYfpDu4983VCN/vt+gPteHa9
	 yPYP6aILWcGLSIgo01YSVYwCvvFzYeAGY1XDktfD3TafwtBEb5jayKCWqr0njxv6C/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2wXqLcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3093606A336;
	Fri, 18 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2wXqLcF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797620563;
	b=1ML2tHBpT5ka+xr3ozfiRA7oJiLJJBwto1v1R1fB5Rt5dSazqxy/vHx325NCqbJRYB9+
	 jVOBPjBDAFQA6OK6ntb9+zq/xYpwhPd30kEEJU1uaKnBKj5VqVbCj3E4pQkcgFr0qwv3n
	 i9KVowxj8FfMMIHGiYE7kJ/AQ6sC/rp8fflQ2K2IM9zlO4Sd+5bUk1psneHLLesDPYJtC
	 M1TdKhw2Tst5VhzwcdAsdgy9UM1rz/eBxsyluAIfEUpcTr/rjn1LrmKhTEqnbsNl/DeS4
	 ayHiLQeRdl9G4KwEEKQv1ZTGUIoV0PifQ8+keLtjjAOwQpyWHlC/KnvJcfURgvse+jg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797620563;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OWJlM1G7BkkhiBeVE3rCP8CgZ04e8RfA8cU9qjmV3d0=;
	b=JTJNxdALYoQjrFfoEqzr/3ovEpURkdBt2P2ToaLgvEDIOUaXYERVeuUkJ3JR7Go2/SI4
	 D8O+qawHEuY5/osYVly/mE9YQ8ckssFY6iLKxxJGD9ALMTrQXLnAIHDv5gzwceyum+fM0
	 pvPNwrqJWFjMxm9982sGX3JQzsUlIF1qDGK9C5NOeqMj1AZeHp3OAoczWB1mqv9TW3lml
	 pEkj5ZBywcPSn012Y9gAbtncy6CFVbFdgjXTeO2KIzqsjH411StwEYm0H2UJwiR7mLk3P
	 tlP3gIBjAULyM8Ju6exYd336y4MBMpEgJbznV6HpAbryGxJTw0iJ5PopTZvX2tshEcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 446741F000DC;
	Fri, 18 Dec 2026 19:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620563;
	bh=OWJlM1G7BkkhiBeVE3rCP8CgZ04e8RfA8cU9qjmV3d0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I2wXqLcFofLhblbECYcN6a7u1fEuGOruCQCk2WyUFTgRVohOFsdS94f1Q5O7f4vOx
	 p74DKLZJ414p02vL4dtnV3qc1qp/ornHINzQu1RL2Qt1NJxYjKk0je2ZT8veZWEuZl
	 ZxQJHH9PV0nukF3/HT/XmisQScVoSsnoAOIIO+vHSkBcp3GV6Zx8yxU+WDWUrNrCOb
	 hFXNUA0R8oCqEDcjwxWID2iEMg+oaATJM5H4TpF4IwK2av7I3A7pMaixzbR+Ipnuq6
	 Hf+TrfzbTriMRyxDKPQhu5sI5hPwAlxUXxKRg/HbNnDl1Z1cKCAzRdy416d39aqnxk
	 79sROYP/iLgNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1C2F5548B;
	Fri, 18 Dec 2026 19:02:42 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 14:02:43 -0500
Subject: [PATCH wireless 3/3] wifi: cfg80211: remove a sched scan request
 whose stop fails at close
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
Message-Id: <20261218-b4-disp-7d662483-v1-3-c7f5badeed9b@proton.me>
References: <20261218-b4-disp-7d662483-v1-0-c7f5badeed9b@proton.me>
In-Reply-To: <20261218-b4-disp-7d662483-v1-0-c7f5badeed9b@proton.me>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Luciano Coelho <coelho@ti.com>, Eliad Peller <eliad@wizery.com>, 
 "John W. Linville" <linville@tuxdriver.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797620561; l=2940;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=OKEpaUvfbf3+0Og/oJwJPIPBu6K8sKFcvODbQWYwi48=;
 b=1NOYwX6sSO67kwFdDwcRNGqheviuO1LsB/l1MSaaqbRs4zJfEUo0bAK6mO5yHCCbsy8GEw4bp
 NWSSVa3Tq3LAenHT+SDET81A6pRi9D+DA3uHX1MS0e1GgwSItmlNmLX
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

At NETDEV_DOWN, a scheduled scan request that still points to the
netdev gets a WARN_ON and a stop. If that stop fails, the request stays
on the list with req->dev pointing to the netdev, which is freed when
the interface is deleted. A later stop request or a results event then
reads freed memory.

If the stop fails, remove the request anyway. Look it up again by its
id first: the driver may have removed it during the failed stop. The
WARN_ON stays. With "wifi: mac80211: end a scheduled scan when its
interface is stopped", mac80211 ends the scan before NETDEV_DOWN. So a
driver reaches the removal only if it does not use mac80211 and its
stop op fails both at NETDEV_GOING_DOWN and at NETDEV_DOWN.

Fixes: 807f8a8c3004 ("cfg80211/nl80211: add support for scheduled scans")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
The same model and kernel as 1/3, with 2/3 and this patch but without
1/3. The run is the failed-stop case in 1/3: a station whose stop
fails. At NETDEV_DOWN the WARN_ON and
"Failed check-sdata-in-driver check" fire, and the request is removed:
a later stop gets -ENOENT, with no report. In a second run, a probe
response received after the delete still reads mac80211's pointer
("BUG: KASAN: use-after-free in ieee80211_scan_accept_presp").
So on mac80211 this patch needs 1/3: without 1/3, that read stays.

With the whole series, a mac80211 driver does not reach the removal.
The removal is for a driver whose stop fails at NETDEV_GOING_DOWN and
again at NETDEV_DOWN. By reading, I found no such driver in the tree.
The removal ran only in the run above (mac80211 without 1/3). The
lookup that finds the request already gone was not run. cfg80211's own
read of req->dev was not reached in these runs: mac80211's read comes
first.

The WARN_ON is not new, and this patch does not change when it fires.
The patch adds only the removal, after the WARN_ON.
---
 net/wireless/core.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 2cd15881dd7d..fc4fa08c4ea7 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -1863,8 +1863,19 @@ static int cfg80211_netdev_notifier_call(struct notifier_block *nb,
 
 		list_for_each_entry_safe(pos, tmp,
 					 &rdev->sched_scan_req_list, list) {
-			if (WARN_ON(pos->dev == wdev->netdev))
-				cfg80211_stop_sched_scan_req(rdev, pos, false);
+			u64 reqid = pos->reqid;
+
+			if (!WARN_ON(pos->dev == wdev->netdev))
+				continue;
+
+			/*
+			 * The request points to this netdev and cannot stay.
+			 * If the driver does not stop it, remove it anyway.
+			 * Look it up again by id: the driver may have removed
+			 * it during the failed stop.
+			 */
+			if (cfg80211_stop_sched_scan_req(rdev, pos, false))
+				__cfg80211_stop_sched_scan(rdev, reqid, true);
 		}
 
 		rdev->opencount--;

-- 
2.56.1


