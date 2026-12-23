Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042270;
	b=RoBVZ4Vs61yNHztbWztXktpNgStELmG7ESYyY0vgWy6PNiUllUZQnh3zC/acJXV4TL1S
	 0LW5SVEwvc1WZqGiO5a8H09VQ4zdqd9Dm2J2jTxjB2PiNnup7YIgkQqir8osbPb9fHqdw
	 ynG0ZTEu+/UMdr6Ycd2Ixj2tdhM8mAu8qbeMOpoRQHsHADgAdEwrBTLvINUXmuSsVHeue
	 VRBjksJR+P/qLHEs/0mO1QHxTDxjYSQpR7jy8SecC69mntGeU/j5NVnM4y31FbWnNXCgF
	 PWBQ2Cq6FOy+KkGeU600nFEnnIgShTzLFAYrs+j0sEqIf+loQU0TdNwpwh7zM0N0OBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042270;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=N99u/DKUeb4p2vMxKda09ibhu/cLb/ALBpVljbB87xg=;
	b=akhxW5WLlqwZZSaFobwFvsDzC8eZh9yVwCIqofj+r4SmwEBVVvZOPXs7+qKVCQ0ASYh0
	 dx6dNu7OPNn5rVh7VrnFvJamZtA8Ur/8KNzC0VAzv37fe7WPsCYYh3euSZ38dHVYj3Z8Q
	 R3xInEVgh8zJgrYC/sjJKhFIrOigV2Ws4rp7B1RQGxjH67RU5Iuk6pFfw1mkb3mpPRiXm
	 wUi0VqlCbzuB2uczwplSPCxqyG8qynx+Fg9i32yWoBcSOyuWoucdOsv++eNBYyUypx2qe
	 WbfZ1hokB0yrIsqsey5A4G3WqmH5B6UbX8+VmZ7UxSSwXV1Kr06Xf8MVd1lFUx6Q8Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv1R8FyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EB4606A31A;
	Wed, 23 Dec 2026 16:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv1R8FyF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798042270;
	b=wZy47dui6MpRVysX2HvyUVhLKrb5uvYLlsRCEcsIfhC/zjPSrO6diGB8fFYm7EMUC176
	 Q+ESanZFk101CCr2v2BM3I9+KHSBdASLAUn7mGR8HmNM9ln6LL82SE6bHroiTpQjuHcjE
	 rog+5J+T/0lem0EASgVpnvl1w16h0nlubWlomzO8LomAs60tTnkkS9UpV5xesNhd7ddU/
	 AtxsQrliSieHJbb9Sl/5cxATCjnLp9WLOr1pWyePvzuTvlfjRRQIey9o5bSGnAlWpailS
	 8On8dhwk7XJBTUo4cC7oEReFTAKIeev5Ze0cWl5AkaC2dFrOdsKUTW2L3LJkSIxInag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042270;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=N99u/DKUeb4p2vMxKda09ibhu/cLb/ALBpVljbB87xg=;
	b=0AyfL+4Ca3YuEv+Ggu8lqwGO2YtARcYOr02NE4/T94YFHQb3tUENKuMoQbvsdAZevDgg
	 n6yAyxj4uq/WVokDZJJi/Cr52l5g5rmpOUm6TDLXZ7Vu1197xu4lgJybT1Yoqk6pbOMvJ
	 PpJBPAKaEdujXqvy1vUU+Ju/gRxD3o4vwyAXlObG0RuQgb52+0xtyLestEQrmOuJJH1fq
	 1VWWxqFR/3kJwv8Va582au1hCVAvwPJ3E0bA5ul+SH2XHXdW1maaOr6sZFyfN0s037GUg
	 hBuTdm+fAta05lSCbBIf6Y1vIISVmx+ocSWbdUKB6OYZSBynnzOLmP5taIUHTlukvZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0BF91F000DA;
	Wed, 23 Dec 2026 16:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042270;
	bh=N99u/DKUeb4p2vMxKda09ibhu/cLb/ALBpVljbB87xg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Sv1R8FyFcQSu/ECPUdQQp0XGrN3f2pGGYzmir84UWVJ34Rbq0HaaaOBzoXvAxGHSv
	 gqR2GfpZGdwyQSLe7/kkesnHQcNAo3IgoSLqzFAPHuCwM3jtv6S+6cIg1+FX5Rd+En
	 w7Jz2jlqkQj1/33Te1ZAXpX2PEoHhEkYql1gNHG9ARi5oXWatTXhq+KverPgduS1Hp
	 /RMU4F14pQE1ARN55GVvx3XgaZpou+t4qUqwbiUm8vLgpD6HxRgDgiHbSrSwDJz8jo
	 aBzay1kBZ4poaxVZ2Y8WiGRdyPqvKj1gWDuVJYGk/Gd2KpgZexCRkqMYhYhjYcqK/P
	 RRcvE4/g1+WJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17DFD57054;
	Wed, 23 Dec 2026 16:11:09 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH ath-next 0/2] wifi: ath12k: fix the TX retry and TX failed
 counters of a station
Date: Wed, 23 Dec 2026 10:11:08 -0600
Message-Id: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJzyK2sC/yWNQQ7CMAwEv1L5jCXiVhz4CuKQJg41oBQ5Lgqq+
 vcGOI5WO7NCYRUucO5WUH5LkTk3cIcOwuTzjVFiY6AjnRxRj+OA3iZHD7SKyqYfTF6eHDHMSzb
 WgoOPKVCMnIKHJnopJ6m/yAXaGTNXg+t/Kct452DfBmzbDgHqiuqQAAAA
X-Change-ID: 20261223-b4-ath12k-tx-retry-failed-counters-4adfc2ddefca
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Sarika Sharma <sarika.sharma@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798042268; l=1889;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=AQnhDo+XNSo6au6ooS/S90MIYyo6ZUVeWBArVfssFzw=;
 b=QKeyPnbYHbGx5h2v+2dEFBu/HIAVKrDqbe2rYQ/wuJR+QVITa6O1f/kZv+RTdKajm86IznF8p
 Cm6wUE3NUWiDGzM9/kGL6dYXat0vgAhXSD6OUbrUrVR6dlSN1SVrc+k
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com

ath12k reports the MPDUs it has to send again as "tx failed", and next
to nothing as "tx retries". It also leaves out the MPDUs of PPDUs that
the station did not answer, and the frames that were given up. Tools
that read these counters see failures on a good link and nothing on a
bad one.

Patch 1 makes "tx retries" the number of MPDUs that were not
acknowledged. It then matches the firmware's own count. Patch 2 makes
"tx failed" the number of frames that were given up.

In the 6 GHz downloads with the old code, 42 to 59 percent of the
unacknowledged MPDUs were in PPDUs with a response timeout, nearly all
of them without an ACK or BA status. No PPDU was counted twice in these
tests: the sum over all reports is within 2 of the firmware's count.

Tested on an access point with an IPQ9574 and three QCN9274 radios
running OpenWrt with Linux 6.18 and ath12k from backports 7.2, which has
1635ecc61a24. The tested module also counted the TX completion codes. On
ath-next this is compile-tested only (x86_64, W=1, after each patch).

Not tested: MLO stations, and MU transmissions with a delayed BA. The
first report of such a PPDU, without its result, is skipped as before.

---
Christopher Griffin (2):
      wifi: ath12k: report unacknowledged MPDUs as TX retries
      wifi: ath12k: count frames that were given up as TX failed

 drivers/net/wireless/ath/ath12k/dp_htt.c      | 39 ++++++++++++++++++---------
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  4 +--
 drivers/net/wireless/ath/ath12k/mac.c         |  8 +++---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 17 ++++++++++++
 4 files changed, 50 insertions(+), 18 deletions(-)
---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261223-b4-ath12k-tx-retry-failed-counters-4adfc2ddefca

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


