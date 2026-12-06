Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566464;
	b=DkytQgrLoDrI571B3kuTVYdvMtGpTAZOHlxFBRRQvAGO7xSGO4An/2GKschcMo+Lzy89
	 g71MMb+Q2mFz4ucmOGzOcag2ngq2n6XbdOncIrQTtdzehSzr2I6yuZAicbBiLyBrEpa/q
	 SzMN+Tzc8T9frlGSYPt3WhQ/43jwUGblgfdug3Mr+PGCXSl3vbinAPaMZl1YfoR7Gt7cy
	 5gRUAjtK0f8/q91Il/fst+I0hMLgqLX/SvUk23A0810Ds4AjSm+P+LJHM4QZBW3dHQ/5r
	 g2s5pMqo53eCju0yVKFgg+lRVQL12JD4MpEfLsTatJDj9Z+Ege8/F3h691SxxqQgnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8OW5zmNR4tGiEMxITHZLs+L6huTIwaX6ZjWkPF1a2fM=;
	b=LpUOOef6Bf1N+OwHhwHU6UvmgcJVgFR46TOYz4e0tBQQwGFAB3ZmZ0KoDgeT/nPaQqYp
	 yY0SI5khrr1KBchxfteFZKHKXXa2Hqal29XIRldnd/JfEz8fDQ9k9jLqWV3h1OGMxv1p6
	 bqN5hURAF6LWamFMqkaVMOgOWpcwkggxKR44VbrNul3MRFxe81QdL9HA66hF6Pg31ih5c
	 Fe4VDpJ24WKcFBpXtcKga2t0U+Rax/bkljIQf4nSqOptfFPqrtTnWzFVJqOZqU6JXj9zU
	 ffGUFBv37MQVOHq/Dnvg5lfrE7Kd2/IsUymyryDUrnbO6904ByDPWMWYnzZnTiCuIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkskzSe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27FA606A31F;
	Sun,  6 Dec 2026 14:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkskzSe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82F71F0092B;
	Sun,  6 Dec 2026 14:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566464;
	bh=8OW5zmNR4tGiEMxITHZLs+L6huTIwaX6ZjWkPF1a2fM=;
	h=From:To:Cc:Subject:Date;
	b=AkskzSe3pxvHjcU4ICL5DoZIoZ6TpQxU/2Up4QSore3Hts4FEOUKa3GAh5ZghOyvl
	 iY7biMff2v8BsjZFk4PjjMuefAX2cK88khLrGS5YKCYCTH9rO2NELpOHvpIznOFKPl
	 OTm6/rhKV1NBpHv99uBueRxWLy+mZsQ8g9mwDoXUf7Tk2CnrlBgS1UJ11vLwR1MTDJ
	 WORnAm9qEBWdxx6gbw7UKeHvup5c+B5a5yJhlrAUeNVGTp2lwdknOx/H1vLZHktn9H
	 7g60kL40uxQeSddiMp1Wxyv2Qv6C9xyPYCdBsSbhS9Ne0mzJ7FcMTS1gCnrbNK36Rz
	 yQHRDkUIqekLA==
From: Sasha Levin <sashal@kernel.org>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Johannes Berg <johannes.berg@intel.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH iwlwifi-next] wifi: iwlwifi: mld: annotate iwl_mld_rx_with_sta() as called under RCU
Date: Sun,  6 Dec 2026 09:14:22 -0500
Message-ID: <20261206141422.4042246-1-sashal@kernel.org>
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

Commit 96aa5f62691f ("wifi: iwlwifi: mld: enable context analysis")
turned on context analysis for the mld driver. With CONFIG_WERROR, clang
23 now fails to build it:

  drivers/net/wireless/intel/iwlwifi/mld/rx.c:2368:9: error: calling function 'ieee80211_find_sta_by_ifaddr' requires holding __ctx_lock_RCU 'RCU' [-Werror,-Wthread-safety-analysis]

iwl_mld_rx_with_sta() has one caller, iwl_mld_rx_mpdu(), which calls it
after rcu_read_lock() and uses the returned link_sta before
rcu_read_unlock(). Annotate the function with __must_hold_shared(RCU),
the way mac80211 annotates its RX handlers.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261206004254.7NpcIF6K-lkp@intel.com/
Fixes: 96aa5f62691f ("wifi: iwlwifi: mld: enable context analysis")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 0401b19f8b091..1993b5a2b4aeb 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2343,6 +2343,7 @@ iwl_mld_rx_with_sta(struct iwl_mld *mld, struct ieee80211_hdr *hdr,
 		    struct sk_buff *skb,
 		    const struct iwl_rx_mpdu_desc *mpdu_desc,
 		    const struct iwl_rx_packet *pkt, int queue, bool *drop)
+	__must_hold_shared(RCU)
 {
 	struct ieee80211_sta *sta = NULL;
 	struct ieee80211_link_sta *link_sta = NULL;

base-commit: 2e38426836d729a3999223fe4c9a9fb0d2f6153b
-- 
2.53.0

