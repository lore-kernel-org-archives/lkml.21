Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482607;
	b=tKB3FUrT1MC1tBku7rC9Ix/WLfhcQIpyZ6aItecgPUjhg8Lcms5eqIYfTsXXmDAf0rYs
	 F3VF1G1s5tBR/HvHJRmO1Mn6qGW1gY2W3V44Zti3AZCAFk/ooPUV9ePTtwd1nJpB/7zec
	 lYp9VwgGBNqgJ1XszrXq93NJerG9YkjQTohwXevRxyamwuekhIrdlAc21o6eBqeRN/Ukj
	 NFe9kVD4mJSFeLuIcxGbV2BDkuDtenjInyDucaDFfdOPWT8iKT3x0fzWfo/6J6Us1rh3/
	 Yz7/Gxtu1MA44evLVjS0VWePpkLRnpfnTyV6qmglXPDQq0sz/SmVjWadFUL4A+Xzc1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mJ1X0IOA/XdKLNjUY53Goo68ZwYan5BWlvwgIAMwhwk=;
	b=M+z54i7XDhwTg52m3BhnLiAbIy9298QL7I73te1QttO6vNHvcUXxpdXDDznRGDzJ6PC8
	 3Q/xLnMlBWduJU2OVc7Nqk35JTdNeWQhXVsiJBZEXvbBwTnxGgK2EsTsZC9MDbfZzyx1h
	 U+jPLkCdX4eWN4adI3r9dwz/tK40OQbSAG489M7BxbdqI7TmwWT1L0uQwdOT0qOtU0IvO
	 R2XVA4/RRShPP5jBqxjmwW19Gpcs2hcWdeSTKfZsuCj+37SeU88BPBqonQwxE7vpIDBvE
	 Hwwd2/fUamSpH9ZySCCdlovc8wJ8DgLE0c0qXQuqPYblnh83X3+DkOBKy95rD9YEwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOeCpQOP;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD48606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD48606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOeCpQOP
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3551873f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482606; x=1799087406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJ1X0IOA/XdKLNjUY53Goo68ZwYan5BWlvwgIAMwhwk=;
        b=WOeCpQOPC6XR9V4grAsVAE6L7AfwTwXQ8dPSMQXvsVNF6DzUka+6+YXoMgHWJlTOp6
         RaUr4Nky4Dh1M/ZHBsHhZHWDi/vz10x1qUPWKaX8cSeGKn4WUiWaNfQv/9KndZpAvfCr
         ECVHNoLff7FmbxH6xNjlsc1dSl6BXLPVZXCzYm1peOpBP7s6eP93PAeZQZWlofew8A+m
         PC5I6RPE3xyTtVABHkGEf4Z4Nh22iQA5t4WYFhlUl3OJrMvy185EnUALFg8RQaR1KifU
         MYbn5K7Kf4DCz2FfxTQNvySFZ9JBTgT+zUrCxStRIZskVsD3sQ4DRtk0h3XnZROsipDu
         eWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482606; x=1799087406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJ1X0IOA/XdKLNjUY53Goo68ZwYan5BWlvwgIAMwhwk=;
        b=rOjqGz9R1tBHOPFSUVUtm+ePnmFHvTaKEsMEvM9mUbmnwpmyXUPBmoKW1R88VhlTip
         muivrYG2LAutDResJnpAKmDAxhSORIMBOA0KLvm7UenbNLrfWXzvCgwMseZN7wdaaG5u
         PMQ5wVWfG7lx96pRu+0cYKc5p2RuzVL0iQ7aFkYAFlB+fpGqyaoURZX5YTlOecY6QwvA
         7wt+ORbm2+gJ4G1sFoGjE4gnrW+OB1TXzI8j4WrzA2BT2sdKI16FYYmx3714S9vOYPE7
         ShiKRKHiMzbGhqf02gMDQBE4qO2MDr85xk5FpmZXdIrjZDO2YQ7llPNYF50a0zPwIIYH
         9Zvw==
X-Forwarded-Encrypted: i=1; AL+hErFK3koBS1NuvcrOBQF21cg/59TM8XRcEXJJBdovspIzdIjnkFXjrHWoW/DK0x0elLVXmPf9ViwOivBD5QI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMtSd+oS5FdCymqeLibW+FatSlXQsjb2m2LyUsyYWf+xz/We6i
	asfF9HLIKs54Qo/GJZhKUsGucK2L7IirtM8DN8YjD/p2G7z4VAk7pSNS
X-Gm-Gg: AZFdTZeJJ0EV33H+kDbshH6YFKVC95EC309LDB01Ame7wGCkc3YCO804VkKz0MXjcDF
	RlMZm8Md2qWOw9B9uNoQHfjsCB/6E1jd8zBAW7qUn86apP7RaEW0oMDDJc8Qg1Jc8hrcXCYPNyR
	Mjb8BdMM6uG3lcrG4+NJeFLgSaV4Y8Vf1iGdZT3bYjkRAbiCIv96s3dhmRyMwyp+ASjhcpwyZB1
	hNhmdyDG2G0Y9Yx8TLmeUnzjnqNp8bD87iexA9tSOJbm8nVcXYdouKWcKETbh8zs+yRycMOudO5
	QgJJVJLTmXRU8GlaDFRcxFeVCjTDlOEZLG2wxe2atbiSLTVQJHEAHH+8qNIg2pZCzS3vWJZBQjV
	iay9RjMVUwcCtr09Ub6zRNzQXccQC8F66afvH7zLZdl6vfNqgCCrMk08xTMCtvI7kNz9gZQ2lpD
	VNl9XgWNFEbjzhG+Qt/FMxdvjxvXaZ9CzMo2UB5WCfiGX4teEhCvobRHk8owNaWha8CjmHnCTRq
	bRNmpRt/zfF/1yb7P2IawFFZuVJ2ldAZWs9/ie4QVjQRZRtOcpnR6VCFjD/pRQ54fx2zlf/Di6y
	RJs+vv28Xp0julH4c34szko1nPXfT5uFFN09M28AXov80UmmisiZEhpD9BaLJ+hxRtwQhNpoL9N
	yxfHYkPdRsMAMIEQ+78kSLkopAI+ITz0l
X-Received: by 2002:a5d:618c:0:b0:4ef:f93c:85dc with SMTP id ffacd0b85a97d-4f00def13fbmr29585654f8f.38.1798482605580;
        Mon, 28 Dec 2026 10:30:05 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm37971698f8f.18.2026.12.28.10.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:30:05 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH] Bluetooth: hci_core: Fix false LE tx timeout with shared buffers
Date: Mon, 28 Dec 2026 18:29:54 +0000
Message-ID: <20261228182954.1452647-1-killallthehumans@gmail.com>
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

If a controller has no dedicated LE buffers (le_pkts is 0), LE and ACL
links share acl_cnt, but __check_timeout() still looks at the last tx of
the one link type only. If ACL traffic keeps acl_cnt at 0, an LE link
which has had nothing to send for 45 seconds is reported as timed out
each time the tx work runs, although the controller is returning buffers
all the time:

  Bluetooth: hci0: link tx timeout
  Bluetooth: hci0: link tx timeout
  ...

This was seen up to 160 times per second on a CSR 4.0 dongle (0a12:0001)
with a game controller connected over LE while streaming A2DP. No link
is dropped, as hci_link_tx_to() finds no LE connection with outstanding
packets, but it floods the log. The reverse also happens: with LE
traffic using up the shared buffers, an idle ACL link is reported.

The timeout is about the controller not returning buffers, so the
timestamp has to follow the buffer pool and not the link type. Use
acl_last_tx for LE as well if the ACL buffers are shared.

Tested with an emulated controller on /dev/vhci. The false timeouts are
gone with either link type busy and the other one idle, and links are
still disconnected if the controller really stops returning buffers,
with both shared and dedicated LE buffers.

Fixes: 116523c8fac0 ("Bluetooth: hci_core: Fix not handling link timeouts propertly")
Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 net/bluetooth/hci_core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..13ec4ea2a0f2 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3842,8 +3842,14 @@ static void __check_timeout(struct hci_dev *hdev, unsigned int cnt, u8 type)
 	case LE_LINK:
 		/* tx timeout must be longer than maximum link supervision
 		 * timeout (40.9 seconds)
+		 *
+		 * Without dedicated LE buffers cnt is acl_cnt, which either
+		 * link type can use up, so go by the last use of that pool.
 		 */
-		timeout = hdev->le_last_tx + HCI_ACL_TX_TIMEOUT;
+		if (hdev->le_pkts)
+			timeout = hdev->le_last_tx + HCI_ACL_TX_TIMEOUT;
+		else
+			timeout = hdev->acl_last_tx + HCI_ACL_TX_TIMEOUT;
 		break;
 	case CIS_LINK:
 	case BIS_LINK:
@@ -4000,7 +4006,10 @@ static void hci_sched_le(struct hci_dev *hdev)
 			skb = skb_dequeue(&chan->data_q);
 
 			hci_send_conn_frame(hdev, chan->conn, skb);
-			hdev->le_last_tx = jiffies;
+			if (hdev->le_pkts)
+				hdev->le_last_tx = jiffies;
+			else
+				hdev->acl_last_tx = jiffies;
 
 			(*cnt)--;
 			chan->sent++;
-- 
2.53.0

