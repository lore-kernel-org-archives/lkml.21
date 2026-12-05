Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452589;
	b=HPzuYxsdGVR83ksqMXHtDRKdbTK4dlnxnUszpib0bwFpzQTlfZ3gZ5LK0dk1hk7aWUwh
	 wBNSi7HJ+RQhPNHZUpLuSy9B83yijsGg8KcUHoHauyAgxnpaNWPl4IdA5i1kMp7P9mmPr
	 9opC1NLDLpiiFD3kzV2PH0JTnsXWA0RZws/r/v273mf+ORvDOs8qhHaeUJiketTjT7p3X
	 agUgc4Q2PsYLsJYs3ulS6pIfzGY0Qm7iPnADH+GYnsTJ0LafcU7IY9DBNHKHIBN8PIczF
	 ljwQhSD1Dn+4Hi0JcIsTJx51g9upKS1WSEYTVPxKIO/p1doRCi3AXpB3KTKJqlaUE/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
	b=dlEgpLZfEfhJnwLPBhatovPmUjN+xSXDeG8nLY2joBkFG3pDv0Fnamah5FdtHtkEsAGV
	 4qRWCAAOrQIUEAMaLGBRy1k463ae85THFr7QUqO6U+/woEiK7Oy+0mUXJPQcMfepapltP
	 gHccTwShvne2NnVxlqKJzxQ1xKIRgg74YcCyicT0b1P8VxtlTaMKLI6VsS7j2qA3H1gri
	 vXBEUwYWDO2NztGgwVAtEXbsM1Apih59+r9/0yUuxVCR1c5dGETf42Wm+32M5h+z2CFcv
	 Zb/E3iHyHydxqqWNNos6xSU/a9FaT12vP4qgYKoIKVIbZcb9XjiMJvUs/W/JUuu1ZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scMJHSOd;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A49C606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A49C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scMJHSOd
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3289203c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452588; x=1797057388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
        b=scMJHSOd2+DovVNRsRNtUjG/QtDcHxc4UBIJ7N/7JhMcLjT/WTdXZavcGNJQs1769m
         zCV4UfbAuUIhKt0vPac0nkLsNs8VKB1s5qGrpQwmQ5X6vG1P3sZsrFEcRjV3xTahSeOm
         WASdFxQ66eR9SwfMjxnKbp6RGwzcNaqP4U8XgZddgTQWw25xvaiYvpAoO58En9c2IByd
         1ayfEKoaVYv1p9qpO41E1q9Bhm9QsQsYnLQzd4hVcYPt+Vck5dBiQJ7lP/5A7rmaBmlx
         xLPvo6XGd0sgsV5wnCxGWhbtwt1UNFSc3tdlLhK11QS4yV4IXuU32T42LCEDYwhYCjRS
         oy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452588; x=1797057388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
        b=ul1N2/i3xZrivkPMAI9QH5zTHMKaqX2duJhHIz7DuuQs4ADcXI7l03Pm1V2wjBAfic
         /RQl+9jJgLNZ6G5TNDIaZ45m5BjS1D5QADszqfPfQiNRGEhcwjWKK4+Q77+z3ZreF+E/
         jcHdvQySmWmyJDwhHRmso6SJgMAEPurP1uPOy02HuAXJO2bu8SV0KSgHXaYf8q5M5lLS
         ct20WAMCkOB826ALIpk+AqL8/pttum54tBx04Zz6kBW4wfGQo1HWPvLEyAT5VWO2S3uO
         F2DY/A4Lcu0HLJjDcwXLyJz+k6n3Cw+13GqhGdaOzJ8neBpDsv+KMVfiqK4bmTmZP2yd
         A8tg==
X-Forwarded-Encrypted: i=1; AL+hErEhboMfOf2yzcEHslszoVBog+wNF/YnHjJE2cVH38UO00GyzL1Mb8xTzEh5a7tEjHAav1fMJInTon43cog=@vger.kernel.org
X-Gm-Message-State: APuU4Z8i7i59yVY3IzR0EDbWfcn55dbn4kcu+2l43dfDQ148/qznsj+A
	lPKL4xZ/QZ6rm8++v2qmNhjCSrX42wYOyFQdHgcH+lt94oAJiBz9MD29MtB3wewj
X-Gm-Gg: AZFdTZdFJGuQWBDbnuorOBECy5YLFOVK8ltOzPXuKSbyCiUKa7t0cEB0UCntjva7RPn
	zuFWCDd9+rfa54ahWhKCamlBxJLbQWyE3jIgld7OHJpQA07Tq9fPfBsoIYe0jP6lLjhU0jE1gLm
	2rJBcxWyItCEg3P5Y0SXV5zmW2BMCQQ2MfKy/hBu63A+/nUSDmpZZ1i6XCiTrYfj25gPn0Ms6BO
	6n2IXxroFIRStTHASBWwxNmb4sX+On+cniZ78p4Hj/Im/w1L/eLd3RAu+fzHqgnnqbg5ZyyJl8v
	2W99jBQ8iFZxQuz7cU0GXaVFyLRr1NIVPXPIhXXgOH6URFv4C/aL0Aa24T1cYYR2xJWH8w+ltZs
	zv+Bi6QkKcmtazs70GDqMWqmuxJ62mbyt0rUfNqC9kueB0Ir0BWZRzjxh+LE1epKd8Lr5A9LKb3
	5sBRG6d6SzsJZ09qUu/HthLjD+fFgtwkBk9abk2MrrQobAK3sF0dBT/VgmqD83czR5jLtJRKOdy
	pZKVfx0oCCdn1GlJSqR19h4kOTO/GKwv+p1vt+6K/9tA8B+e2dZrK7jsbYsPI/sJv3AK8w3aG1S
	A4a0RNCG509hK8II8JHBXHHtH84gCS7vui1vl+r4AoRR1bpg9hclaUQEVbvqMQcKTcU=
X-Received: by 2002:a05:7022:b19c:10b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5d70e3880mr4166976c88.19.1796452587547;
        Fri, 04 Dec 2026 22:36:27 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:27 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: btusb: Fix double free of ISO skb when reset races disconnect
Date: Fri,  4 Dec 2026 22:36:09 -0800
Message-Id: <20261205063610.2523018-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063610.2523018-1-praneethb2002@gmail.com>
References: <20261205063610.2523018-1-praneethb2002@gmail.com>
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

btusb_mtk_release_iso_intf() can run twice on the same device. An HCI
command timeout schedules btusb_mtk_reset() as cmd_sync work and that
reset releases the MediaTek ISO interface through this helper. The USB
disconnect path calls the same helper via the disconnect callback, and
btusb_disconnect() runs that callback before hci_unregister_dev() drains
the cmd_sync work. When a command timeout and a USB disconnect overlap
both calls can see the same non-NULL btmtk_data->isopkt_skb and each pass
it to dev_kfree_skb_irq(). The second free of the skb is a double free.

Change the entry test of BTMTK_ISOPKT_OVER_INTR to
test_and_clear_bit(). The first caller performs the cleanup. A caller
that loses the race finds the flag already cleared and returns without
touching the skb or the interface. The trailing unconditional
clear_bit() of the flag is now redundant and is removed.

A losing caller on the disconnect side no longer frees the skb itself.
It still waits for the reset work inside hci_unregister_dev() before it
finishes.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 489304e67087 ("Bluetooth: btusb: mediatek: add intf release flow when usb disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    Leon Romanovsky's series (v5 02/33, 2026-12-03) fixes the locking on the
    claim side in btusb_mtk_claim_iso_intf(). This patch is about the
    release side.
    
    usb_driver_release_interface() expects the USB device lock, and the
    reset path does not hold it. This patch does not add it. Taking it in
    the reset work would deadlock with btusb_disconnect(), which waits for
    that work in hci_unregister_dev(). So that part is left as is.

 drivers/bluetooth/btusb_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c399ec3..1fca69477292 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3056,7 +3056,7 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 	if (!btmtk_data)
 		return;
 
-	if (test_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
+	if (test_and_clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
 		usb_kill_anchored_urbs(&btmtk_data->isopkt_anchor);
 		clear_bit(BTMTK_ISOPKT_RUNNING, &btmtk_data->flags);
 
@@ -3072,8 +3072,6 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 			btmtk_data->isopkt_intf = NULL;
 		}
 	}
-
-	clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags);
 }
 
 static int btusb_mtk_disconnect(struct hci_dev *hdev)
-- 
2.25.1

