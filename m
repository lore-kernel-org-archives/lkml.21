Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906428;
	b=EpCQV2DRDJyTUIAu6Cw411R3ZrVL5TjKySOFmeAh1j+52Q0q0ot3lNkAcQYjj85sj0kJ
	 u4sQoMDHw0Tc0OXsqPpbxan+0nuRUd1BF9oiRX1FpXjJ+XToStG9CsvPNLA3h0I4jJ1JO
	 SrIrrS5dmLvYuU3IyTHIXMNmgAjJSGqmLipkqyJ8PrbqaFs1f+Odg8laCwEywVfINbTts
	 i7i9phZgX5Q4coeDwhzt9Hh+/z8ZoVkNh3cqkMCXxd3hyKBuyZwf5dP+tziaVLWUF6PiH
	 hhTBAEIW5IF73qRmg+TQ9VI7m2vU7pUgGuy0utDh9HTibkIyXmgkHrocvYwy/72Wvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906428;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Mime-Version:From:
	 X-Lms-Return-Path:X-Mailer:Date:Content-Transfer-Encoding:
	 Content-Type:Subject:Message-Id:X-Original-From;
	bh=ni8iXe6lFpMu2QsGKmIOQPz5V/H8kDna0U+JEpCdhqo=;
	b=vTIfdAp2x14bEOuJeWRwe2rARQRvdfz2qdkEBSR6xIRnRjYHdW4GVs2wtnpdpboqlDQc
	 GNAe8YZ3jo57ovxM55JqCkouQd1qEfK4dIhPRrxHTw3Twww/Mm6f9ocHoeBGlIBz1/sh9
	 xnXZYjrjwWPpCPVmLNGjqSEONr0eFNjNTXh6UIOPCO9UxcdtBjD8+yx3H/NZ+4jvMnsna
	 PSJuo+sljMeBmZFmmCHttVcakCKRdgmgrPqxgJb10kwefQSrQSzlHt0WB7CGbqY9XTY7q
	 i5L7JXu3V6SPIi/ExsNNCRADOgpDmAKeCE2OxNYXjnkzPNt2rlTD2AouusIr2WxzKwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="NGJ/E8Q3";
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E52606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E52606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NGJ/E8Q3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796906422; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ni8iXe6lFpMu2QsGKmIOQPz5V/H8kDna0U+JEpCdhqo=;
 b=NGJ/E8Q358M8OMhm3/NAFURSohwsEwDI5IPh5uvFgADXlroc93F080eI1qFu250DG1Kqot
 a8xjD/dAva1obUK5V06szQ2cZpI2W0BMe4/SLGTbrDovdcj6cfqePvsIt21WIuvyVpa/dd
 F53DEcCq5vT4a9VeEmLFoOYSH6ZIt+osn0cxwg7P0Tx4uXzzXrFcnaxroRn+pjeBSRGHgl
 wLOis9/vXWWYQB5Y1jxZJtQ1pZTaAjDWMh1Wncf0w5Kt1Yue0PPGpFRK7yJF0QdlREb79+
 W/Clgn3YyOGPFlrxlXWdAfimtv6l42u4PF8aBIjcRwR1YfmbjRNWVPOt/9/DvA==
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1a9db4+e2bdbb+vger.kernel.org+zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Date: Thu, 10 Dec 2026 20:39:39 +0800
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v2 0/2] cgroup/cpuset: Limit v2 sibling checks to nonempty exclusive masks
Message-Id: <cover.1796886868.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>

Changes in v2:
  - Rebase onto cgroup/for-7.5.
  - Split the v1 and v2 checks in patch 1, then extend the v2 fast path
    to any empty exclusive CPU mask in patch 2 (Ridong).

v1: https://lore.kernel.org/lkml/cover.1796202058.git.zhouchuyi@bytedance.com/

This series follows up on "cgroup/cpuset: Skip sibling checks for v2
members without exclusive CPUs" [1]. On cgroup v2, validate_change()
skips the sibling walk only for members whose cpuset.cpus.exclusive
stays empty.

Ridong pointed out that the walk can be skipped whenever the proposed
exclusive CPU mask is empty [2]. An empty mask cannot overlap a
sibling's exclusive CPUs or contain a sibling's nonempty allowed CPU
mask. Only the top cpuset is memory-exclusive on v2, and it has no
siblings.

Patch 1 separates the v1 CPU and memory checks from the v2 CPU checks
so the hierarchy is selected once before the sibling walk.

Patch 2 skips the sibling walk for partition roots with an empty
explicit exclusive CPU mask and for cpusets that clear their mask.

[1] https://lore.kernel.org/lkml/7b9ec8acd1d5fbc2e977ac08450aaf5de5952ce0.1796039668.git.zhouchuyi@bytedance.com/
[2] https://lore.kernel.org/r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev

Thanks,
Chuyi

Chuyi Zhou (2):
  cgroup/cpuset: Separate v1 and v2 sibling exclusivity checks
  cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask

 kernel/cgroup/cpuset-internal.h |  6 +--
 kernel/cgroup/cpuset-v1.c       | 36 +++++++++----
 kernel/cgroup/cpuset.c          | 90 +++++++++++++--------------------
 3 files changed, 62 insertions(+), 70 deletions(-)


base-commit: 13fbbf5706029fbf10c00ca9b85774e88ba8e22c
-- 
2.20.1
