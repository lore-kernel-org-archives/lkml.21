Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379066;
	b=TJMCy7jOCgJw+doJNOPO+Z0xl8TdvbQwNANzdQQ3GaZvRcVgQHwLFOXPwhOLvjNAHEwC
	 yJU9rMzR2THJCKyCSA/fab511txEDtxRROD0cVC9Q8MGFfzCy1OAFCzQR+PG/sVMmTj7K
	 Qc20LejE+YWUmn8iAwZVmCX75Z3KYYyQyK8HQ5mX+xL3slfJs4A4b1HWhQ2zg0waXx4wA
	 MtPQi+XV7/8sswrGz4d57aoJoXnqHgikyOrJQ3/xBL4bS5H+iK4FM00zJ7Hw8q3dIaaOV
	 2PHL9fkz+boGCksKvpXfchv8VTR6Yycg+BBUZEaJqmRCttRAjTPoJjMNWU1QLmcxq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
	b=UiYL85OYGstqp+jNnB6vQGR49hx/SmMq0GUDttDUdfpxlEb5fKHXBVsSwqcv+bC/DFff
	 T4M25jJeDhJVEdlODtX2XhxdRRzXcYG95xH9x7zkylX4XwshluNlzwk3X7CEy6PFaiU9e
	 fEX+1m7oIhLkGXGJ0C3sJcZS9UalxhWniJdlXeaw8nEzPgJ8+VvWKFr+RWVX86IEZpWTv
	 wbP9qqrRB7I146dBHg0CgbvLF7mC+wnJPLfBDwZmlt8F28Obz/guKe5hxZ7Irf3gT+ujY
	 KcIqVGS+04AMq0ACrIHoF1jIUlm0Q6nOKBOygOQsMQnF6K4cm0rVEve8Kt5MZEeG+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xmb/L/gC";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A155606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A155606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmb/L/gC
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so2174090b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379066; x=1798983866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
        b=xmb/L/gCsFPz6YJZERz098DccRjfukYFNqNmm0isEekPpecXlK+rnR3HA1ULMNwGgP
         C5N0/QiNq1E4DCu/GwEoFnYfZBHou9h1kEgKLRDGtlT0W6KfZGAahxY0X0eEkPD2rXyi
         TBKm+kL8eH1LmfsylPziHoNv0RDZMXc3H5dGVGGwsbufmVYTLALvrrbB5T0bt8R1H5Uc
         K7PCOZ62Tl05QBFiLMqoRYE/DXhVadrU69FWR6JjoQIOUB+3P0B+Uo3aIG34lWklaW0g
         j7XJeFPP7vUSQuX7F71rLmc519inF5nHOdk6z3nRvBMHQJVQrib973EK1OXwEQ/4yWIO
         bdkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379066; x=1798983866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
        b=nbuB2RfQBt6zJwChcEwaXEawUrTxG4h57RIItgboDXPG8U2+nzHMH6dVbDalmEToX5
         qXFo1anQjBLoKJO+OF7PEa0KWYmt9t0fS47DoXAtvDXRpW3TnVbTtNwm2Z0KYDioeUWh
         ndCjwmtA4TbY2iS+HD21R1xTCXc4mc2whq0eWhZ6Sw3l+mXG/Yaw7Ctinn6PVc7LnrVk
         CjroOYmKleytlf0SPaZgsh3VeFf4+QsleC3+MS1Ik849WR/jbpYjs4r6+E3wdTmi93PN
         mRR1EPVyGUhZM/UH3cZrwteUYwotckLdIx7o4WkJZ4S4d5c3qaaneApUKBF2NQ0NfGz0
         6bYQ==
X-Forwarded-Encrypted: i=1; AL+hErHK3UBSomlLsd/i5uKX4HICKWA4NCS7AYjZI9nHPWBLYJYOSu1gcLGXqxJMzwmT5+BWsyvGdBJr8gLFhLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjjj3zDNQWdIlqLGBxUEv7FbvQtJJBuQ3FkM5h0Etl4ICxesEo
	f/lM8YciDdgHaeNRTReNvpkQI7SVjV37kC5BNIqFgY3vcOfrP4LHqe4X
X-Gm-Gg: AZFdTZctLjPfKaJSpyf5XOkeRuJvd9oFv4se4dUYSyznq/J6ME2TGSBKKehbCoqQqJa
	pxaLtBnj/z+8qihTUd/a9KScn+giPYFySRNCovrKEdSdaSwNw/ANG+uk408CERMIcTpMU0qM5i4
	Dd7G/2CHGALmPrzDG7Bi6tRd6PzbJ03VY3RnEOwRps02ZrfjbACODs5OBrpZHnMFvgwdvlxclg9
	L8qBgZCgDJFr3tI6GrhWpfj/q9p2nv6s831lMJ0UjfhlUYKChN5LDvmP/FKSVfcRkwQgsc2G242
	W8YEGdBIc1ieMBOuxkGs2gWgHhZB8jZREdNT4S5OZ/yhzBc7YL9aphm5OELzyuk90ir+ZiHvncy
	mQpqjYGVsanC763MrTeBMQPi+N9q5ACHhahnsWNkyVT9UiqwdZz3LZsCuq1ILOST8szHVQuzSMd
	TbBu9iBP5kGNjf5MPf2g6/OQsAg/hrjMOY1ew8+yVlukvCEvIEH22G2VW1qE8Z/qonojtyZ2ET3
	9iLxGVXTz9v52Y8T8phqI1SEFMKleJsIypeVt0nSypTjAXvrBR7pbizmSFmO6eVKAzub2JFmzdx
	V4xMhteDf1z08Ehb+i6WbDM8SQ0htQU4jb4gMz+6q08vKg==
X-Received: by 2002:a17:90b:268a:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3bbbb0e8a06mr12826593a91.8.1798379065616;
        Sun, 27 Dec 2026 05:44:25 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:25 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on HCI teardown
Date: Sun, 27 Dec 2026 20:44:16 +0700
Message-Id: <20261227134418.612271-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nci_hci_data_received_cb() queues incoming HCP fragments on rx_hcp_frags,
queues non-response HCP messages on msg_rx_queue, and schedules
hdev->msg_rx_work on system_wq.

Neither nci_unregister_device() nor nci_hci_deallocate() cancels
msg_rx_work or purges msg_rx_queue and rx_hcp_frags. If msg_rx_work is
still pending or running after destroy_workqueue(ndev->rx_wq) returns, it
can access ndev->tx_wq, devm-managed conn_info, ndev->hci_dev, and ndev
after they are torn down or freed, causing a use-after-free, and any
remaining queued skbs are leaked.

Cancel msg_rx_work and purge msg_rx_queue and rx_hcp_frags after
destroy_workqueue(ndev->rx_wq) in nci_unregister_device() and before
kfree(ndev->hci_dev) in nci_hci_deallocate().

Fixes: 11f54f228643 ("NFC: nci: Add HCI over NCI protocol support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/core.c | 5 +++++
 net/nfc/nci/hci.c  | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a96470ac..baebfb5b5c55 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -1331,6 +1331,11 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
+	if (ndev->hci_dev) {
+		cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
 	destroy_workqueue(ndev->tx_wq);
 
 	list_for_each_entry_safe(conn_info, n, &ndev->conn_info_list, list) {
diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd3bd..98fcb4b91910 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -801,5 +801,11 @@ struct nci_hci_dev *nci_hci_allocate(struct nci_dev *ndev)
 
 void nci_hci_deallocate(struct nci_dev *ndev)
 {
+	if (!ndev->hci_dev)
+		return;
+
+	cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+	skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+	skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
 	kfree(ndev->hci_dev);
 }
-- 
2.25.1

