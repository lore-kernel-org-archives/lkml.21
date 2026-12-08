Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714860;
	b=TfRCPQXVOxdj6ROlMQAxhXnORgZDBVkwF0rYc6EcNzfjWpseDCx5rk5AhtwkRz4aE+Gx
	 UV2UCQNJKCT6fHGNneRrhaPM34GXQBgITrOH5SVVvDnbQZlmiQY+laU+dO5p4JfQLoG5N
	 4pE6UQTKjS8i9zFcNHYlAS7Xeb0KNeyMOk3sXpDx8xypcFBG83ijgb0qO+o6dHAk/rdZ9
	 U3dkuQy1c1c+aYVm+Xco56Tm/EqFSH42Xfrxrc/KXk2BlJ/LV9upHnDwuR2rrdvqosPLl
	 pIcIZta+ZH0vy8SSi8YkuIsBqEOu8O1tVuS8nAVqnOmtMAHk8ts5ulcy/uRy8wX6V6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714860;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LNlaGYcwsSyZLcEdcIVFwr/oQWKSuX3VUaKNDQM1Djc=;
	b=qycTkIYoIF1eACDXy69weGEN1EFJQca1YZZ7M9ze1RL7QFsGCw1gILIbejZ/cC9IrMeR
	 7/IUdmBj8ENkruVQbZPvHQp8vk3H61xmwaVB0nc0ji8GRgpSj6nwjVqOXmX3i+UjaPZnj
	 dE4M2XmUGxKmcj2X3vuVyILmvx3gZkgQAwmwuj6quAOWfEVoYnXDbGf7SsA9tMHLEcqa3
	 L4E2S4jCKWOqzdwCxNp6KaXCIryq8k5ZIirk4xzWGBhtu5nmnMZqHPhQgVs/dSu5Lp8k9
	 7WeNq09orbd+Suj1qffqoSFbphSVDkZX7pAofQbBeJWrtDS9P+kSrXrWwHAJRW99yVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgdFqQDC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E96606A31D;
	Tue,  8 Dec 2026 07:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgdFqQDC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796714859;
	b=Zi4jJ1axo1WWHUuGpkojR1C8KduG4kTVZqOCj8dQMkUpRELiv9QiDl+Usm368SwShW+l
	 rLW3ivsv/zkXG30bc5UgjFTtJDHiuSPn6WG3LgqBLYHc90XUpJELMV/jludqZjc4pICIz
	 fPYzxIrjrA19qHR7pxeTEiUqYSkBctViMmPjS6WTdET9Z+uVFvLnBKlNSQ7pZUPzun2ev
	 mEuwPUek9kortAMBz/279qv5AAjx2vAFjW1bKeu9rXHiZXkT+fMVR/s4ZL+5rex1JQ2aq
	 MJizrUIIau6p4i/fTuOjreo8stDTOus/D9UC6qYfkD6AsOGMhhoMiHfv+yTYNp8vttA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796714859;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LNlaGYcwsSyZLcEdcIVFwr/oQWKSuX3VUaKNDQM1Djc=;
	b=lACSL2TYAf+OM0yxXnls5fN+W7JG5b31qlKHltEEE+NVFBuNIirfDCK4uTw98rc1mr1N
	 ONg/Vq/CdhKIqfUKIU2yS9YBSrScR6CjAwK6pYWKUEnOPGlXTP/dCM2YxjE+ULxiBK1Ym
	 6rmihn30eBO2Q5P7v6Yf6qt2AFwiNdnOUChRBwY0xx9IUeUhHMxUemdrxBTybMzBHHVjM
	 Ec+9YbnEXOTfUa+v269oDacWAx1f1cV+E6UyvrrNDvUhOe7NzYNp4nlTiXe8+l6v4DI8T
	 C/bbk/L/ZuJbbtheN3Dj5MHPw2W0dz4rUVuDud4fvghgCia9kYSz0TLFL67yqCwI7XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3498B1F0092B;
	Tue,  8 Dec 2026 07:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714859;
	bh=LNlaGYcwsSyZLcEdcIVFwr/oQWKSuX3VUaKNDQM1Djc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EgdFqQDCqdzP9TQDN752+hegXvepdQMA4DnRt01hck8iRxIbjtYNhge+AxYXzGZN4
	 d887pDoEZ2ZgO60d86p8Idf5OLpGvEQXN/v7fKYqI0B+Bp2BBqfrNQ1++3UPmVvV+F
	 5/KvxS3xy045aMVJy0bxtRE0Gq3Fj7q6tqKgc0KAbBUC2bmFqpO9tXMPw/JSqLPwMg
	 nA7TPAvtfYBqZ2Mw2mFrT/O5zzMHeqDIK5mVsEj/Zpu0hCdtDGM4i1bkUhRjkTXODb
	 dLkc11rARmuEoYD9B3oJa5mxsMZU/bBRT9MYfQjNO9XC4QlWgVFxmrggC50RxE0TBC
	 yd/ggoYBkZFIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A74E4511CB;
	Tue,  8 Dec 2026 07:27:38 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 08:27:38 +0100
Subject: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from
 smsm_parse_mbox()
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
Message-Id: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCQAxG4VcpWRvopCriq4iLmek/GqEXEhWh9
 N076vJbnLOQwxRO52Yhw1tdp7Ei7BrK9zjewNpXk7RyDNKeOO3ZBx94timBexQYS8wHidLFEgL
 VcjYU/fyul+vf/koP5Od3Reu6AWY/rcd3AAAA
X-Change-ID: 20261208-b4-smsm-probe-defer-2ac52a23af11
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796714858; l=1415;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=Iws/F2DeOCBAdtq5CicD+6xRwQMjelAmzTBNCEoTZW8=;
 b=nIbkWfMeyDDKifG0FCLoQpBhjd7ZaZ8q759/7GHHDh1N4GQCUIbzDdEPOaPk/iWnllAVNeL8M
 GHWDyNWHlkgC7UkRuERaZMvt6r81vXSaKRgLcaVy7Z0KNLUQPklPGYv
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

When an smsm DT node specifies a sparse mboxes list containing a mix of
empty phandles and valid mailbox cells (for example,
mboxes = <0>, <&apcs1 13>, <0>, <&apcs1 19>), fw_devlink skips creating
a supplier link for the mailbox controller. qcom-smsm can therefore
probe before the mailbox controller is ready, causing smsm_parse_mbox()
to return -EPROBE_DEFER.

Because qcom_smsm_probe() only checks for !ret and unconditionally falls
back to smsm_parse_ipc(), which returns 0 when no qcom,ipc-%d property
exists, -EPROBE_DEFER is silently ignored and hosts[id].mbox_chan stays
NULL. Propagate -EPROBE_DEFER to the driver core so qcom-smsm reprobes
once the mailbox controller has bound.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/soc/qcom/smsm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/smsm.c b/drivers/soc/qcom/smsm.c
index 021e9d1f6..0f3003ca1 100644
--- a/drivers/soc/qcom/smsm.c
+++ b/drivers/soc/qcom/smsm.c
@@ -565,6 +565,8 @@ static int qcom_smsm_probe(struct platform_device *pdev)
 		ret = smsm_parse_mbox(smsm, id);
 		if (!ret)
 			continue;
+		if (ret == -EPROBE_DEFER)
+			goto out_put;
 
 		ret = smsm_parse_ipc(smsm, id);
 		if (ret < 0)

---
base-commit: 15c904f9ffe013d23bbd71d3d2113b4e8ef12687
change-id: 20261208-b4-smsm-probe-defer-2ac52a23af11

Best regards,
--  
Devon Openheim <devopenm@proton.me>


