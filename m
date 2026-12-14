Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282641;
	b=l4b8IUwZa0JwL3nbSftEd9lOBgrIeU0BQDjiiOEkqFyzwnx0G+ucqo9fFIb6fWDYxiGs
	 cjSvupQAlngjCWILmZRPlRaOBFXgJp/xl/WzEJxMyYi/UScbA++bn48PdDW3pnhVEi552
	 978jZUt1S3dv7eqOYBDJv8Bls5V4cpYwqx3B3vuCYMpc60yPJfYFOxt5bxp/XRLiGYH3X
	 fcNdnOAgcukF8UDl9UwI6VrkgMgJKBXJxFZqyn6a1TR5ADLzZ1j/X3pOHYkmgis0gyZlV
	 8TMo97RIKKdKVh8Xm8xSoftkC8ysaMYWs0yew/1K9Trl9YWocwdWSfAtuvtBZVNuPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
	b=udR+cL+MBYLC7pl2iZxQCDMif907f71uIuMi3snlXlr4js/F6rKVabuTbl8s5YTcIK4R
	 forLeL3iUAU6oO/keq/hDUXB/0cClzONCvOb/3gkbWThyWARjWlDe/EfYQ+E2zUGt3xP+
	 RR5iyZZUntYpEmFTknsAi6fN4lW4z4HBkJEyroSAhp/7vjadJLm3Xe1SUFQ5gAP7Zsgzm
	 IKavqE4abfGyu6IT3Pb0wa8w5b219/gUbR8u291fBsQPOv3SaqGWuJN/w1KBEAeydK1tW
	 QHx6WB24zcEuPMWxGZw8QaYVXExYM78k8/uqqAvhxjY64GQ61sMSGIAHF4iCmiLXgxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmz+1AI0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F05D606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F05D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmz+1AI0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so774715e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282639; x=1797887439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
        b=vmz+1AI0zgmHAKa5f9tdB2ccp/28/4Nk8v3bofmlazABXLvrVOVW4G2iyxRxfB/Qin
         rrXgX6omV4UuAsQ6oSrxUIDUSanC2w8n0/AtORKzNNMidQ2J181Jx2ZTUKMtbLgYO0jD
         069oC5gaVALaLfh3M/yf0LadDOCM2dFH01cyuw1zPDds+DGRFo3WTN8dBetmUkfFU4v8
         5H7es0mNZe8W03J/jm9RjJaTSeOwD/mbiBnLNoqP+iYdw/fwEfPyIvl8TnyP2K6eP39w
         wL214e32hfJaW3dyOnHScpEscmtirgj9sPRjo/Bov3zKusop82nkfHji6cDxvKz0JDUX
         XYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282639; x=1797887439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
        b=X8CQBTT9EG2tdzuXUNqMTcPGyo8TX4KFeTxh9FIkwXctyMumbKFWMTmbWAbHBUIREK
         K2xRgSUohCaHJ4690Bec5FoL+AIhPW4CBhiVH9wZsu7dnH0mhk4obLzJh5DPyu8T3GOE
         jIlM6hJhbSrLNp1puDC5slaKxAgxXKej3mtoUBnJXTn8FT/sEEi4yMeviqYK8mqUGib1
         ULBSUPkhs5/pX7dz7bQ8SFPKRf3owL1U0NmsFUbUDEq/y/tKRbIzstm424fFcC4dervS
         Wqjb2sRlFk+cvYPiHg4yDbFqkTwQudU8AChxCKNzUm68AEHcHIhCKg1HHXjUACu8qyQO
         K1oQ==
X-Forwarded-Encrypted: i=1; AL+hErHgONk59REk29rm1TMdf5+3MbnuWgpYEktgfoW3NpDNxKEE+5empB2XNwZh7iQbir+fUd7+FTln8GR7QDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VXoKsbAefpZo4VPgX2Vl+ZelyB587rBSz05nJvBjl+VCl3jc0
	CicdYl6ArQhelobahO75Iyq2toRtJVoEZVSAjO7FMZCIovXS7nok6Jm+
X-Gm-Gg: AZFdTZcBEhgnOOtfTov5Cg16pzh44MIxgMsnUOy7U/gQbmXaZYN0MFrEv7OtN02nhn3
	JW2uynSe/laGBTuErXsWIi17qj2rQejxbbWpAC0EiFUHsFyIrhQLnGXH4Npkk+vssLCNCJ3D+WY
	uGyFTpxrn0ouC31BknfxsPjl2MCthZlpOwfo/O2e4jZoVFMi3NMEd/7aLGsUyn6cptl4Rb0B2RM
	6Cx3LEh87Y5IwOk7ayVmiENeKkdNkwkuTp7kJvTvwG1BsI2OPzTwW4yxzpCftlb0HZBZg2apPo9
	H9AaOfnlpdjXpxijL/6tJILDkL4qUvuU4ZY9c0lETiB1eSk89ax5yDh2geshtDDzNWbqqOhB/5C
	7bU90k2l4jGU8tn1N0Per+68s11pOSJfQ1nZCEDHmVZ/ooDj3C4ubYk9Qlx++h1xU3JKPUF0pnf
	iGwjzYyz6sTzQk3UIEbJ7ZshSUeuHfpy7M24/aiwSEcDiSqq4FG8AQmSh2Rc1zWP1XnWR7Uo4Y9
	dqFbUZdzdubAnuWMTDsPckXqacKTROxv8RKs/Q5yH/qIRTb/m7UtQ9xepCRXyj7HiOgtTyE4TiI
	lRamM852+cTdJwBZIyj97pVHwekeDwxl4S6cnMSCXNHQBcNQVBTeE2yvMA6BX+3UqNTqszBEvOF
	3frMk991ZSnxa3hQ3h+UqxE495ypJ2IT2uXEZ8huSyzMd0qtnapC2vn30
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc368dfe08mr144418575e9.32.1797282638873;
        Mon, 14 Dec 2026 13:10:38 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm25819595e9.11.2026.12.14.13.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:10:37 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ian.ray@gehealthcare.com,
	david@ixit.cz,
	willemb@google.com,
	oe-linux-nfc@lists.linux.dev,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v2] nfc: nci: stop queuing cmd_work when unregistering device
Date: Mon, 14 Dec 2026 23:09:55 +0200
Message-ID: <20261214210955.141285-1-naveh.me123@gmail.com>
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

syzbot hit a "pwq busy" warning in destroy_workqueue() when removing an
NCI device in nci_unregister_device().

After commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device"), there is a small window where new work can still get
added to cmd_wq during teardown. Even after nci_unregister_device() sets
NCI_UNREG and nci_close_device() flushes cmd_wq, another thread calling
nci_send_cmd() or an expiring nci_cmd_timer can still queue cmd_work
before destroy_workqueue(ndev->cmd_wq) runs. Also, nci_cmd_work() can
restart cmd_timer after the device is already closing.

To fix this, check that NCI_UNREG is not set and the device is active
(NCI_UP or NCI_INIT) in nci_send_cmd(), nci_cmd_timer(), and before
restarting cmd_timer in nci_cmd_work(). Finally, cancel cmd_timer and
cmd_work in nci_unregister_device() right before destroying cmd_wq.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Nave <naveh.me123@gmail.com>
---
v2: add missing CCs, specify net tree in subject, and wrap lines under 80 chars
v2: add missing CCs, specify net tree in subject, and wrap lines under 80 chars
 net/nfc/nci/core.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..b4661aea1 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -623,6 +623,11 @@ static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) &&
+	     !test_bit(NCI_INIT, &ndev->flags)))
+		return;
+
 	atomic_set(&ndev->cmd_cnt, 1);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
 }
@@ -1329,6 +1334,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1392,6 +1400,11 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	struct nci_ctrl_hdr *hdr;
 	struct sk_buff *skb;
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) &&
+	     !test_bit(NCI_INIT, &ndev->flags)))
+		return -ENODEV;
+
 	pr_debug("opcode 0x%x, plen %d\n", opcode, plen);
 
 	skb = nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERNEL);
@@ -1632,8 +1645,11 @@ static void nci_cmd_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		if (!test_bit(NCI_UNREG, &ndev->flags) &&
+		    (test_bit(NCI_UP, &ndev->flags) ||
+		     test_bit(NCI_INIT, &ndev->flags)))
+			mod_timer(&ndev->cmd_timer,
+				  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
 		kcov_remote_stop();
 	}
 }
-- 
2.53.0

