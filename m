Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436442;
	b=jT6hzCEVqpBcq5n5HHEwbWDEF50+GOdtBa4+x8W7EOY0pEEIZPcBuSs+uI30MQq/AEXl
	 B/xhd4pJ0Vl5EkHCaPKavJT1Atfv686UpbKQwKWvgc7DXD09qobS2UupGrk1aVo5xUD9J
	 lMk49lHoOvwEC7FEwXBbKn79s1qyleYBK9NyaEauXWu0w8URNMIsBH43yDAoFMzGlWbf8
	 uy/s1sbG9RhpZlKv379FINrNZgM3MKoigxNNQ7c/JX+bv4XwkdU6FPdEQjZRvEFHx3Z+L
	 JEEXo9qMEaic5z+LsYX4+gWasnGOEtC4YhoDmnG/DgwydBBqjPnZ1557478oLh/P0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436442;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PjShPNPhEQqCYmo1D2QP6xvd85obts8LnFvMu7E32M0=;
	b=z8LBjgWnAib+TPwFleACQUm9iVsH3pzF9oNGqwQBjKXYfE6hZ9QSshuJVo+Mg4kr9Jjs
	 X76AE1kzPQDnz5A4AUp/phdo+/bAh3bpZWjkexW3xGSJAMfg56OUuraTJTUH0bPdrUZHd
	 6KfVcwnYzUWYfooeHOw2nqb4caxYH+CbXiIwnprxpOHIfDuzqOzQnkXVTvmire3k8wOG4
	 jIU/2h22kVNzFMZyQ8OYGGH7IPxOOQ6Fd545ojKcGc7dRCF//YnavUjLl9CMpwYwcqVto
	 HKHx2FQWp2ZSSA0MQ5Z8lFGFRCoI85UbjBP4VaPB8FUNqx9TGpd3ZA4cidwt8fsek2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="VsiidH/p";
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A463F606A31F;
	Mon, 28 Dec 2026 05:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A463F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VsiidH/p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=PjShPNPhEQqCYmo1D2QP6
	xvd85obts8LnFvMu7E32M0=; b=VsiidH/p3EjOSmrYID5aW+JaLQXF9yy0cV967
	+3SClY7MmgC7m4ujzUsAOxRDTqU+lyfDOqHP1ZncL2YLpFkvJkd+moMztgpowEAt
	45wG6fWwqik4iHGykshDUJpy9VfQpc2rjj86YnxC3lbsjr9hlBMIFp1FYd6NKFUg
	hydRKo=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgBnFh5P9jFr9PbGAA--.28633S2;
	Mon, 28 Dec 2026 13:40:31 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.61.8])
	by mtasvr (Coremail) with SMTP id _____wAXDl1N9jFrGcUnAQ--.44637S2;
	Mon, 28 Dec 2026 13:40:30 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] mlxsw: core_linecards: avoid deadlock cancelling
 status timeout work
Date: Mon, 28 Dec 2026 13:40:24 +0800
Message-ID: <179843642454.7781.11989316987822387281@whu.edu.cn>
In-Reply-To: <20261225113548.GA2952904@shredder>
References: <179789223514.243262.1642745619989457677@whu.edu.cn>
 <20261225113548.GA2952904@shredder>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgBnFh5P9jFr9PbGAA--.28633S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGF48Cr1kCr4ftFyUXw1DJrb_yoW5GFWfpF
	y3JrW7t3yrXr1jvFW8ZrWUuFy5W3yxWa43XrZ7tF9xAFWDtFnxAr45ta4YgF4UJrs5Arna
	q3WUZF9xAFWDA3JanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBFb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UnNVgUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcPCGsxL2YXFwAAsS

mlxsw_linecard_status_event_to_schedule() and
mlxsw_linecard_status_event_done() call cancel_delayed_work_sync() on
linecard->status_event_to_dw while holding linecard->lock (called from
mlxsw_linecard_provision(), mlxsw_linecard_unprovision(), and
mlxsw_linecard_status_process()).  Meanwhile,
mlxsw_linecard_status_event_to_work() acquires linecard->lock, causing a
deadlock if the timeout worker runs concurrently.

Use mutex_trylock(&linecard->lock) in
mlxsw_linecard_status_event_to_work() and reschedule the delayed work if
the lock is already held.  This allows an ongoing
cancel_delayed_work_sync() under linecard->lock to complete without
deadlocking, as cancel_delayed_work_sync() safely handles self-requeuing
work items.

Found by code inspection and compile-tested only (no mlxsw hardware
available).

Fixes: b217127e5e4e ("mlxsw: core_linecards: Add line card objects and implement provisioning")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi Ido,

Thank you for the review and the much simpler fix!  Updated to use
mutex_trylock() with rescheduling as suggested.

Changes in v2:
- Switch to mutex_trylock(&linecard->lock) + mlxsw_core_schedule_dw()
  in mlxsw_linecard_status_event_to_work() instead of adding a pending
  flag and using asynchronous cancel_delayed_work() (per Ido Schimmel).
- Add the 'net' target tree prefix and testing note.

 drivers/net/ethernet/mellanox/mlxsw/core_linecards.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c b/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
index f801f04ca..a6ef0aca6 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
@@ -813,7 +813,10 @@ static void mlxsw_linecard_status_event_to_work(struct work_struct *work)
 		container_of(work, struct mlxsw_linecard,
 			     status_event_to_dw.work);
 
-	mutex_lock(&linecard->lock);
+	if (!mutex_trylock(&linecard->lock)) {
+		mlxsw_core_schedule_dw(&linecard->status_event_to_dw, 1);
+		return;
+	}
 	dev_err(linecard->linecards->bus_info->dev, "linecard %u: Timeout reached waiting on %s status event",
 		linecard->slot_index,
 		mlxsw_linecard_status_event_type_name[linecard->status_event_type_to]);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

