Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043464;
	b=lN/pyuBEEgbmtZTlpB26kxa9kwxY/GmWeIOxh1Zk31s3DGqoLXBtOTzSXJOygxVobsN7
	 7pwerDJPKe9P/hX0PFBkby7iPdcjRx6Ua3wq+zgPW/+pa/jbyJhBDLHNW5y5FTVmJPc3X
	 4yBXyPWswYQXbbFZPs+wHxGCEZFFNajIF0+PvT9zXNR86RsqNhIl4erj6OQom/L2OcbEQ
	 xKz0qe9iqmGB4oj1807AMpdokJxArMQPezh+p5vqNnQsLX1FR6GJeG1wl5JXbEKo1z+Kg
	 4L2uQbRe//Z6463WQNZdBhVrev7kJ78G+Pb+yJ6Dobr0wEgLRalnLnL1brRUce46wbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
	b=CQkanUDHSI9Mikc9AqA6xJxTzjdTZLIPX7U4gSLYSFGUsmNkuSaqhobhTD24GBXDYACq
	 UkPFiLDeO+ExopeGr+2Ozd1W7rfnN0GjLyPksn8i5CRsGmsBoA0hiEe96hWTKs1gxiQ4D
	 AE4o0O5J7e/y1RRPjmEus4Ob01y3QO5m8gAg3jC8kDGIqXZDLNkC3TFpTuZoMxvKf0qxz
	 iW8fZqFmCnKvGVoyBz32MfpcmzhiYQzJYjG3TeBe0MRBX6JIbtgPMgUIeIxV9Ebtt/AZ1
	 kiG9D/72Ps0LTqAsl7KGsG1v6+/4ZZ1+iofTZgb9HWyXZYcSvGAcsUWV6lR5/n93yDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtQP8aYn;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1AA606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1AA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtQP8aYn
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-722d0f567c5so1146799eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043463; x=1798648263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=dtQP8aYnRfvM2jbdOXASm2RUUL8oOb+JdSi5Kablnod4LC1XhuS+N//Crsb+eJ6K1p
         Dh8qiWG6enmAMMUkz8WA6SFlHy5kchNe25fSZixPRG9Y7TLaL0sTvs3KA6kn4sKnL9F4
         +PxCCP/55yXsSl609zRX2beQxzuI4KJX9SZsFz4cHe/05wOu/7O6DwbdkkWVQ0T33iBc
         0kXnzG1/gsx01VC9HIZCuDEZr7qCUxzDlEEHRzydTaWWGo44vxOgrqxZqUlDPxyMjB2C
         VwJ9WP2iaM1uHyOdSU3fe+HsfS7hbH0LICQSZ/ZoBGNgjVY8CkONzR1fN3Z+fNUcejgG
         Imag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043463; x=1798648263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=lM7F5bC8ixDHTkTNyXBBnXDvsJbPKPkPs69TmkePKex32Potxut/Mj6d8RyLw0gMVD
         hfafo9NfibArjuTxDUw0dN2kcmIXv0VR12nLeHgbnH2jyqCyw5fjB9cheTz/fQ+BfkwM
         +UIceb6Lle0xH/opT404H9wu+Clmugz+6UZ3wkglxPbrsiGIjMHkWCd9sOjp6mUQeuWd
         zIS4jPgnwslNCaf1VcvBHn7LYFM3NxPtef3rSoMd3gSSKtRheFgDrFyCFlcZGFdaUZ+y
         iN1VoylFipHIhr5SAMdQS8WYWi4oqCjo1bh+5PCVbMvBbD+0JBhHlE+6KcNJoVFRedeO
         KZcg==
X-Forwarded-Encrypted: i=1; AL+hErHtuynhvBcSwlPlQHUztRrnIHv5g9vrUei6YDmy1gOHddJj0Cp3OT4ICVpquMTlJ1Bj8whC3+jGapBT9KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE98M69c6dw9kjfTCvs1ggvL5z46hPJ3C7Jr9RPf7/gJKVuVFIq
	IK4XJu60BZzNFG+np2uX/2Y6xW4KF3T1zYvwdYQaZf4YCp16UDg8gA+Z
X-Gm-Gg: AZFdTZc4Uz2fUCAVNn0a9Yys8eMosRdGr1Bk2zuksyEcy/poi9Sz9RLzSzmZEx754Y8
	8k6ujg144DKNA6s/eCd7rRDIvCHrOwS/dIb7e3mvN3Dk+MVRSRgie883wBwUY+4keGOeIS39TDq
	UKMsRTwY6VpcETyNMHDB1eMxOQBnWv9GZ+BaXlWYLxP8r7yVqzVSPDLmHT6z0Z5CaqTsKnIpuPl
	sSM2A8a+JpvQFAW2cfgV+DK63rcsZ7CjPFHyjU2wVc91hevJUF+t2AI+SqJKjeOQ1xg++s65zRU
	diSpIfmQ2xMny+ZVVWlApfLPI5DCi2Rb2/lWWq1npR522OSrVMN0ahCU5ZlWjN+86AshtpTYQlg
	kkQVS8TRPBY5q4PBjz1DACZhFuynVQcs2k0Jk8sW5SMtLO4qeBNm82tD0EyMAyYNW6ZexCNQ0+d
	w7Zw9RynE1Iyol2FWAqvtE5lDjtWayhjlEofCB9MPkXL6fFR4s9GVUJWm0jSNxLc9ctESZEP0DU
	PT3iPBZwbPnrsqCZ1CwN/cF/r83kmWU7+uGNlbaWhtsNmV18tc+MPdbLEO55MibhN9sh6IPqoyH
	Np0RnEANbIlWGNIFUoccDV0g/i6zMiN2HbwtF4+dxjmrixdyyinviJQNP+D+iBgz/76z6jZZbgm
	QlyqVkUJfbo3l1hMeKeQRrHaGKFlLZHOb08FQVak=
X-Received: by 2002:a4a:e90e:0:b0:71b:436b:6f91 with SMTP id 006d021491bc7-73ac4d773b3mr4770461eaf.40.1798043463483;
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm10529218eaf.2.2026.12.23.08.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtksdio: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:30:59 +0000
Message-ID: <20261223163059.3461166-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the device
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module in place of the SDIO transport that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all gave up the function-off command without this patch, and all
waited for its answer with it.

Fixes: 9aebfd4a2200 ("Bluetooth: mediatek: add support for MediaTek MT7663S and MT7668S SDIO devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtksdio.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index f63a05f6c6c6..e4d73dba7c08 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -202,12 +202,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKSDIO_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKSDIO_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

