Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316818;
	b=z0K10lOM+HmYn/UH8BRb+zTokHbMs4qMTT6zA+0XgkjmcPbdddQfk875mTEXu0S8o8ER
	 1DUqnPgEwnHbGIzLvhQbS7LYQA+6mrvaq3orx8wWd4/ZyCeKJ5cVySBfOBNcPbIyXXx2a
	 oT4o0BnuXnbaEA8pah7eIFg1aFvY20D3kzwJAx9kNLwOD5NXb13SQ56U8JDgfguSpj7cR
	 9ODFLmOhfdXQQOL2AC8XAOpDO69BDVJWSWfsmbsznMAi6NOCr980QFHXRcQ3IOiCvFYf/
	 n+f+gJJqaHmFMCVTlO67r03qdLPBnFd/uctORrMUmN9S02wnXP09SqXU9PS8FNBEPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316818;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=RuLM34orFIsKEnLnGz9SHDDFZRSFVj2qdXcbGDvxYhI=;
	b=yUiTFvBiWpws2Xs5U/hWx9IcXzFj18fs8q85kKW7xXCpvdY8vstcrwnzH9r5/mvyw+Yo
	 5W5hm/a44p7l2NDzPK5NTrYoA8zmmapBJKa/CwsNsylHQ9S8Xz6p54VtzYyuK7+TiVlLi
	 MWCKmVGpaBMjEHyrl9Lpx9JUfV5I3fB9toPWVceQVVULwYnQDyYSofprXDrwpOteExfXH
	 kgpycCaJwHIvArJVT567yuICgEyqmh1LmM/H4pGKsfQI0ZhTTmxpY+wKQe+P1o3eD0NYw
	 PVDn/1NzJilGd8fnFAAYIgvikH1SZVbzfgrR1g+v/LHxBvNXkV5hiOEnFI6ghDhiKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E8kPyGMe;
	arc=none smtp.remote-ip=91.218.175.48
Received: from mta0.migadu.com (out-48.mta0.migadu.com [91.218.175.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814D1606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814D1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E8kPyGMe
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dB3PR529Yjahd17dIsw+4H8VrDrLVpzVDw8hyc3GMnM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797316815; v=1; x=1797921615;
 b=E8kPyGMeKg0kFgK4q69UM15kj6fm7Xk5vaZ4hBcY0PuPhbB0t06AXOMRCIf6dPuDCbuYq1zV
 5huahUUkrZRJo297idb/BXpiHzaPwlPAp+9r5rFtud8Q7Ew0L1PR4s8wkqKjnWJE4Sc4ModiASk
 UQWk4EVaU4Ok7c4ju/9Yj2Z0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 855bfc225324727a;
	Tue, 15 Dec 2026 06:40:14 +0000
X-Mizu-Trace-ID: 855bfc225324727a
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v2 0/2] scsi: avoid an RCU barrier on every SCSI host
 release
Date: Tue, 15 Dec 2026 01:40:02 -0500
Message-Id: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMLgIGsC/42NQQ6CMBAAv0L27BraIrGe/IfhUOgimxAwu9hgC
 H+38gKPM4eZDZSESeFWbCCUWHmeMthTAd0Qpichx8xgS1sbayrsKSyonTIOsy4oNFJQwjZI7gh
 GU9fek2mjKyFHXkI9r8fg0WQeWJdZPscvmZ/9O50Mllg5H9ylc1fv+/vI03s9R0rQ7Pv+Bexa6
 ovMAAAA
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Releasing a SCSI host waits for an RCU barrier, even though only hosts
that ran error handling have a callback to wait for. This makes every
host removal slower, for example an iSCSI logout or a virtio-scsi
unplug.

Patch 1 makes scsi_debug free its error injection entries with
kfree_rcu(), so that its module exit no longer relies on the host
release barrier. Patch 2 calls rcu_barrier() only for hosts that queued
an error handling callback.

Removing one scsi_debug host gets 31% faster and removing sixteen
hosts in one write 33% faster.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Free the scsi_debug error injection entries with kfree_rcu() instead
  of adding rcu_barrier() to scsi_debug_exit() (Sashiko review)

v1: https://lore.kernel.org/r/20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev

---
Qiliang Yuan (2):
      scsi: scsi_debug: free error injection entries with kfree_rcu()
      scsi: core: skip rcu_barrier() for hosts that never ran error handling

 drivers/scsi/hosts.c      |  3 ++-
 drivers/scsi/scsi_debug.c | 14 +++-----------
 drivers/scsi/scsi_error.c |  1 +
 include/scsi/scsi_host.h  |  3 +++
 4 files changed, 9 insertions(+), 12 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-scsi-host-release-barrier-d16699e1bd30

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

