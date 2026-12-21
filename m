Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892244;
	b=FFOHn7In729igwm+QGHzNI6H/vIIi/44fVTB26ZGes25O4DaRIo7VN4hQCPYIAeAA/Te
	 1OE8jP6z0ZZrxT7hqdCip+HJa+E6/o3ZMyb8mLJBifLNYei0P2+w/B+8FAISK+VBqdEUn
	 9AFge0YtfCAEeZlXLqDnZp790mOP9CJL1xTs9z0kqgXLVsJ+/afJ/Hg271EIs7Vb+ec0M
	 RIDPmNyAO8Inv4qlZklt7FoFdXBDMMyyJzrJ3JGT2dz40eDZBl3raMqHht3IOyzo7fBBi
	 pvkuy/Lyo3r6hyTov9Hri6mSlmTb4tuyy+tOjC/fhTDtG3h7q9WBvt7vim4B4HlB39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892244;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jh6NB4bVoXccNDzU82sPmgpRHRQxDr8/lgkjW9LB8wk=;
	b=wr1P1zCEjYIXqLeViAHLOtnu3W5xT5RhFJAKcCjfZFLrEO5/7G5NnRuffS6b7PWcnd5Z
	 kfbtBsiVAzvyAODxVD9NxBOSJdZxYdnnol/fi/+6IPnqtRDB5BpQvdb3JdWe/MvN+Nc0R
	 ELM2m3pOqacJVUVW/YGas2hCAfCtQaheG7GBUDcEru4jxny4aUZUGTTy2qG1741rkhVhm
	 yIWxsmYGOu3h+NB/SWReDvfLaWFZEiHwLZoRsNvhy5fyErYpP43gKiOaRVLIhoqTc3I/s
	 PdgX4pOr3Oq5I8TSpW1ubgwKfol9KtJk29TBLQcb1uKTecODDuBe6YmcZSjEn7sLaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B3lDcVCF;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED4B8606A31A;
	Mon, 21 Dec 2026 22:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B3lDcVCF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=jh6NB4bVoXccNDzU82sPmgpRHRQxDr8/lgkjW9LB8wk=;
	b=B3lDcVCFD4CythapayIUDxkbhqTLpZ/36fEWMc4QUQwwHcGOFDkKrsdUUg8Ibc
	mEzo9mDLGW1taO3nKaQnzPmBZzgcBE5s5TeW8t/quI5d2pvuDZeqKyL3zrSHGMcU
	w6qXHZDW2uULSdVI47LJP1iIVa51p76CITCf9AFjTr9CM=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBXjxqOqClrf9iLAA--.48849S2;
	Tue, 22 Dec 2026 06:30:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAXAuqKqClrHzczAQ--.49135S2;
	Tue, 22 Dec 2026 06:30:36 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] mlxsw: core_linecards: avoid deadlock cancelling status timeout work
Date: Tue, 22 Dec 2026 06:30:35 +0800
Message-ID: <179789223514.243262.1642745619989457677@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgBXjxqOqClrf9iLAA--.48849S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGF48Cr4UJrykZrWxGw4fAFb_yoWrKr1kpa
	4UXr13t3y5Xr4jvFW8Z39rury5Was2gas8X3yktF98AFWUGrn8AF45Jry5tF4UXrs5Ar1I
	q3W8ZFnxAFWktFUanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_JF0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnuOJ7UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGspRmUHMAAAsR

mlxsw_linecard_status_event_to_schedule() and
mlxsw_linecard_status_event_done() call cancel_delayed_work_sync() on
linecard->status_event_to_dw while holding linecard->lock (called from
mlxsw_linecard_provision(), mlxsw_linecard_unprovision(), and
mlxsw_linecard_status_process()). Meanwhile,
mlxsw_linecard_status_event_to_work() acquires linecard->lock, causing a
deadlock if the timeout worker runs concurrently.

Track timeout arming with linecard->status_event_to_pending under
linecard->lock and use asynchronous cancel_delayed_work() in
mlxsw_linecard_status_event_to_schedule(),
mlxsw_linecard_status_event_done(), and mlxsw_linecard_provision_fail().
In mlxsw_linecard_status_event_to_work(), exit early under
linecard->lock if the timeout was cancelled or superseded by a newer
pending schedule. mlxsw_linecard_fini() continues to call
cancel_delayed_work_sync() without linecard->lock held before teardown.

Fixes: b217127e5e4e ("mlxsw: core_linecards: Add line card objects and implement provisioning")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/ethernet/mellanox/mlxsw/core.h        |  3 ++-
 .../net/ethernet/mellanox/mlxsw/core_linecards.c  | 15 ++++++++++++---
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/core.h b/drivers/net/ethernet/mellanox/mlxsw/core.h
index 1a871397a6df..56eb2ccb72fb 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/core.h
@@ -622,7 +622,8 @@ struct mlxsw_linecard {
 	struct delayed_work status_event_to_dw;
 	u8 provisioned:1,
 	   ready:1,
-	   active:1;
+	   active:1,
+	   status_event_to_pending:1;
 	u16 hw_revision;
 	u16 ini_version;
 	struct mlxsw_linecard_bdev *bdev;
diff --git a/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c b/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
index f801f04cafb7..939374d3e14b 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
@@ -42,8 +42,9 @@ static void
 mlxsw_linecard_status_event_to_schedule(struct mlxsw_linecard *linecard,
 					enum mlxsw_linecard_status_event_type status_event_type)
 {
-	cancel_delayed_work_sync(&linecard->status_event_to_dw);
+	cancel_delayed_work(&linecard->status_event_to_dw);
 	linecard->status_event_type_to = status_event_type;
+	linecard->status_event_to_pending = true;
 	mlxsw_core_schedule_dw(&linecard->status_event_to_dw,
 			       msecs_to_jiffies(MLXSW_LINECARD_STATUS_EVENT_TO));
 }
@@ -52,8 +53,10 @@ static void
 mlxsw_linecard_status_event_done(struct mlxsw_linecard *linecard,
 				 enum mlxsw_linecard_status_event_type status_event_type)
 {
-	if (linecard->status_event_type_to == status_event_type)
-		cancel_delayed_work_sync(&linecard->status_event_to_dw);
+	if (linecard->status_event_type_to == status_event_type) {
+		linecard->status_event_to_pending = false;
+		cancel_delayed_work(&linecard->status_event_to_dw);
+	}
 }
 
 static const char *
@@ -435,6 +438,8 @@ static int mlxsw_linecard_device_info_update(struct mlxsw_linecard *linecard)
 
 static void mlxsw_linecard_provision_fail(struct mlxsw_linecard *linecard)
 {
+	linecard->status_event_to_pending = false;
+	cancel_delayed_work(&linecard->status_event_to_dw);
 	linecard->provisioned = false;
 	linecard->ready = false;
 	linecard->active = false;
@@ -814,10 +819,14 @@ static void mlxsw_linecard_status_event_to_work(struct work_struct *work)
 			     status_event_to_dw.work);
 
 	mutex_lock(&linecard->lock);
+	if (!linecard->status_event_to_pending ||
+	    delayed_work_pending(&linecard->status_event_to_dw))
+		goto unlock;
 	dev_err(linecard->linecards->bus_info->dev, "linecard %u: Timeout reached waiting on %s status event",
 		linecard->slot_index,
 		mlxsw_linecard_status_event_type_name[linecard->status_event_type_to]);
 	mlxsw_linecard_provision_fail(linecard);
+unlock:
 	mutex_unlock(&linecard->lock);
 }
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

