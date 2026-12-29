Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506815;
	b=VCQm0RiKHLuXa5cAccfaanIsGhz9mmohXqPkDUTE9MNhr2SRBJS6D8c5/QAtlzMH9j17
	 yJlwhK2x7C7ZwEm1DAYQN85nWuxo0vaX6ytjjRp8YL6YY0J5nIh7SOs7WZmMwY/7Qs1ag
	 uxvK5fI74HM2OxhpI42IvSQmrZuUX45QiHa/WNszuuCG8bmK2VbeeCV/uL9Xdc1FCnTmo
	 4PZ2+I/v8A++hFOjB05QMnKITPEE6igOUyE48FVBG88kO/VDIiMx5tQTsa65tDNpec5d4
	 GOMI7ZmApZun5rI4hZ2uwZzyGM5AWXdvWIPD+zxR2dCW06gUWAx4VQOHYcm3clvuV4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506815;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m8ueDtLDDTUtXpNPUiXOrrHJiq/KL9z/G1tHhUEtbdA=;
	b=Uxs7T5iUnDjTPIo6XXHLgrMwjLAKZG3folbs44HGLMud2mVEHoOnzY7HwhdlKRt0fbtz
	 6vLLKTl/wH8dB4h9rkTfDPYyDbyM+mSeLr7UL0aKxR9P+bOM+v8D8KLheL0x2l95GB+sT
	 Y8kErryJFnBhWfFHvX62XaMCMT4YVWGpBZcY5jHiHiANtE40zagrCXqYprcXFSUUtYY9f
	 OgvSarPHnaoAFWHmYL0/ObF7eqCiXpwzMZoigqLk+/JhtwOUWF6cFGWb2UhGnrkxPMIx8
	 5FqeEpKtihyfOeVNl6FxydGVIS3JwJsyk8lXlQEaEY0ZIASxSe7sMOWWVUHP2mb2CfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b="Fa1/fXAz";
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C2A606A6A6;
	Tue, 29 Dec 2026 01:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C2A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Fa1/fXAz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=m8ueDtLDDTUtXpNPUiXOrrHJiq/KL9z/G1tHhUEtbdA=; b=Fa1/fXAzA2QF
	OCWmOWOxjCuXHmyZj17zFDk++3nELc+sQazTx4wIij5e/NYUDPqNkIax0KB0QflPYjOfE0OhYzGYl
	U+z4mxaXJV+NoLsYKaEoF+2IOf62Q3TxKodtIMuedrMRVJqBDdcGora+tX2pSd4J12XzqNbHCM9Lg
	cKBeFguH5iyGBTG1kn3Lqq4zft7TPVtjcEauFk3E7+AjwJJyhXyTpGTWIRirp24xD7vjhJ5L7e6QC
	qd4Rf7IcFgq4SX41oYH69eDTJSM+G03aE19H3DXVj3p9L0RP9hy5r6hmtP6nOVFSfuxBLjOm4MvHg
	Kc9nW2ACExyoIECOxS4wGA==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiLlp-00BcSS-0Q;
	Tue, 29 Dec 2026 02:13:07 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sridhar Samudrala <sridhar.samudrala@intel.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Faicker Mo <faicker.mo@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net v3 0/2] net: fix self-deadlocks syncing features to a locked lower device
Date: Tue, 29 Dec 2026 03:11:55 +0200
Message-ID: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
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

An upper device that lacks LRO disables it on its lower device under
the lower's instance lock. Two notifications can get there from a task
that holds that lock already: NETDEV_FEAT_CHANGE of the lower, and then
NETDEV_REGISTER of a net_failover primary. Originally triggered by
enabling mlx5 LRO on a host with VM macvtaps on top of it, an identical
syzbot report was found. Does not reproduce with the series applied.

Tested in QEMU with lockdep and KASAN, netdevsim as the lower device.
The net_failover runs had Runyu Xiao's net_failover fixes applied [1],
without which lockdep turns itself off as the failover device registers.

[1] https://lore.kernel.org/netdev/20261220102809.4083760-1-runyu.xiao@seu.edu.cn/

Changes in v3:
- Skip the lower's lock when the notifying context holds it, instead of
  a trylock with the job deferred to netdev_work, which runs without
  RTNL since commit 5a81c72ef9ad ("net: run netdev work under the
  ops-compat lock"). The feature is disabled synchronously again.
- New patch 2: the same deadlock from NETDEV_REGISTER of a net_failover
  primary, which v2's trylock also covered.
- Rebased on net.

Link to v2: https://lore.kernel.org/netdev/20261027140121.1192299-1-eva.kurchatova@virtuozzo.com/

Changes in v2:
- Send no NETDEV_FEAT_CHANGE when disabling the feature fails, the upper
  deferred the job again and the recursion overflowed the stack.
- Run the deferred job on a detached device too, instead of dropping it:
  before the patch the caller waited for the lock and then disabled the
  feature regardless of the presence.
- Correct the kernel-doc of netdev_features_change() that it may disable
  features, and explain its locking.

Link to v1: https://lore.kernel.org/netdev/20261023000951.237641-1-eva.kurchatova@virtuozzo.com/

Eva Kurchatova (2):
  net: fix self-deadlock when an upper disables a feature of its lower
  net: fix self-deadlock syncing features to a device being registered

 net/core/dev.c      | 55 ++++++++++++++++++++++++++++++++++++++++++---
 net/core/dev.h      | 10 +++++++++
 net/core/failover.c |  6 +++++
 3 files changed, 68 insertions(+), 3 deletions(-)

-- 
2.98.0

