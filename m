Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304874;
	b=Jln7rrrg7LL38t/iHj+HRSvW0j161gvCmCfliN2wjh0pPayFMnElg/rG5EmrZroJLWPK
	 4hW2w3lVzQ6D7j2aHhyvNoQsb0aXhNdl4wodFJhvmrzl3SOa0xtUdcNBtRih0bQAzkxx+
	 pXI0xpxCnp4gVRTieUdYROaD4GIWKoTDqOxHr8ji6WCP+N7EkST4O3REnVtf1ZKqqsDWS
	 vaHorA1hE6ntZa4mELV35/lb2YjqVZMdbN5ZaU/jf0Y97EtEcYC5Q/MMs4U1Cxef2Njr/
	 oFM1Wo6gRbGd9hx5088C/IxMaMjUdM01ojlA4HLg5FcafH3MpwG7+ShxOXSGrqqH/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+la1X0JKdOPe8aNLZIiCmTIiceRdo7sb5DCNrV7JyI=;
	b=11mLHga3nQz5j0f9VeT+WsN4g4tXtrLbfEGKaSV6shCuF64ax3zLEzugxE6UW6aflwqr
	 O0qYFU0eEP13YgQqO1s3hrC5w4vOWQh7R5eodYh0qdujQvM4vshGydudLuvMXM16caJHw
	 ygTSk/o9hxA27rmr4U4EhjQMfvO5F2lQbX9pUHSULQzbX1mot7XJSv1B/MJfHaoser0tL
	 0RG81TSBIGKjAJcfHPcHgyXPf7OYHVKuVacDLq6h9XB+6V7zXUqOw0WVbcKEnUCTHSpcl
	 +SF00WVFTwmhmgU51/DXes0BL9LDWx6YphJ8K8fMgqvJdyS8aY12iMf6E+gpVMba8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSKx67LL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87D6606A33A;
	Thu,  3 Dec 2026 13:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSKx67LL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B181F000C1;
	Thu,  3 Dec 2026 13:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304874;
	bh=l+la1X0JKdOPe8aNLZIiCmTIiceRdo7sb5DCNrV7JyI=;
	h=From:To:Cc:Subject:Date;
	b=aSKx67LLqUHeapXIGcj7y77WuqwzzHVC3VrpXMb2+Njxl+MiHU5IBzHxSRb4KKnRs
	 nvSDt4kgwMTIp2aiiisP/50dNx2tV/d01A+XMic6/DQLR+NdoC9N6BoIDGn4L6SHz+
	 dncDXO0vVZ0EJT53aXYa6cjEnhAeACDC24s6Or1OrwHDE2x0rIxOmHfspwHjPzkyv1
	 r3YkyFu9XHYyoFw1LWJhKwsOOH34hQSgVUTNG8P1rfaa8uWiMMe/hNl777RXbxgkcq
	 +XKfqP/QAxuBSLhaEyfbrz/ROEyJtRYwcoP02RUvWE4ZOGbyHnQHNepvsQFQh9+GBg
	 vonNLDK5nlAaA==
From: Sasha Levin <sashal@kernel.org>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Johannes Berg <johannes.berg@intel.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH iwlwifi-next] wifi: iwlwifi: mld: remove unused variables in iwl_mld_remove_sta()
Date: Thu,  3 Dec 2026 08:34:32 -0500
Message-ID: <20261203133432.3922118-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Commit ebcebe390b9c ("wifi: iwlwifi: mld: request per-STA GTKs for the
AP") removed the only user of 'vif' in iwl_mld_remove_sta(), and 'vif'
was the only user of 'mld_sta'. With CONFIG_WERROR the build fails:

  drivers/net/wireless/intel/iwlwifi/mld/sta.c:918:24: error: unused
    variable 'vif' [-Werror,-Wunused-variable]

Remove both variables.

Fixes: ebcebe390b9c ("wifi: iwlwifi: mld: request per-STA GTKs for the AP")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on iwlwifi-next (0cc6bdc71e9d). Built mld/sta.o on x86_64
allmodconfig with clang 21: it fails before this patch and builds after.

 drivers/net/wireless/intel/iwlwifi/mld/sta.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 745f26dfcb545..167a96f80e98f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -914,8 +914,6 @@ void iwl_mld_wait_sta_txqs_empty(struct iwl_mld *mld, struct ieee80211_sta *sta)
 
 void iwl_mld_remove_sta(struct iwl_mld *mld, struct ieee80211_sta *sta)
 {
-	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(sta);
-	struct ieee80211_vif *vif = mld_sta->vif;
 	struct ieee80211_link_sta *link_sta;
 	u8 link_id;
 

base-commit: 0cc6bdc71e9d855b90a002280939dfc264a65543
-- 
2.53.0

