Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776539;
	b=LqRZ8p691CbpeGSLc0scBdefatyqOqM/uxfn58NfYzBuqz1LTCl552aFLjAjf62Kk4LN
	 CtEn5u38g00oQDBKLnOeAXqaVbswpnq+4gadzWMgMjV9aDezVJpKwIx7bFYfTzzEOQq1G
	 DlhIbluEkXZIJ4AyQivGWwn4VFYCaatyRikdf8FFW2BeBdiTtZoFahIcLbX0R+X/e/zik
	 760iI3YjDJeXTQtnLmDemm903fi2BruntK3g0BXE5Eg2TRRJY69g3LTs2joQ9GbYnN7ee
	 El1LOI4j3/M5bQ8m8ZLkcYZtABit6wqKNn1pIswBvxeA/sVezgoVbyOEcvimzPpNZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qpQ6Es0GE+Xw4oOkWcxODZNZdk2+Ovu6SNKBWy5kdrI=;
	b=pvfT/N3FG3K61XQE6J8k5qitc/2gIPRE5nrT2OU84IyxYnfAd/vhxaf9aOsau0fkFqi0
	 gERR6zZpRrcxtPGAztj1MqMMKoXJcmmIoZAlFFYG26RA/qkYGofAqkdIaA0uQiHz3vO5T
	 3NjsiW8sqIGTZ25fqoAf9lkv8nJ4QqafloYJ5t+MOciwfaRpGT/Ob1FVe0xsQJgKSpcll
	 B/HZcd5usXa8xs10GbJ6+vm+utUWodcIomRmx2j05Ut96rwrjnHt0elxZak8N6ApOQUHL
	 rDNYCtEMHY773ktEvSfq+mTGPozPydyCwH8waEkvk0rzx8sl3nXAo8SX5q9dm25N6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LqDl2Fqu;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC644606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC644606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LqDl2Fqu
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d253bb28so33437016d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776537; x=1798381337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpQ6Es0GE+Xw4oOkWcxODZNZdk2+Ovu6SNKBWy5kdrI=;
        b=LqDl2FquTuINQcgqAEwN7wMrWZV5kyJF5r+uiQuJl5Z3LhYbsCgxScQCHUa5cB7ZAO
         fSHbHMZU1ifwckAJfL1lzsUxZ9cn8dF8x5iWE3h6TWJmMMydnf9Fk1prP+OZvf0WjF5d
         /wBobYONQI+237SA6T2avyyCYSQKKG4s5QVNftK0qOtNP1dvUGncAO71lGKPoA59KL4q
         b8HKkJc8fVNxYxfdJAbRD4XRDPukInkFe1m7IwlAvbC+gHqf2ZwYQqBdH0VN9ytEAKiY
         WYBRwz9+BQUDMfl27gSXuL7893V03FsiHQnYwscUQ8OoujhEFY8HVuOLBLjwpUW4yl81
         JnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776537; x=1798381337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpQ6Es0GE+Xw4oOkWcxODZNZdk2+Ovu6SNKBWy5kdrI=;
        b=Tn3ap3LbYUpZOnGT0AMs9oqlfmNOWtYm4wlcNnOacuuTJoobkkmcZwC5PZFRYuN2mU
         7R8wUBKTRa6exXXIYcYN7PuzMdsYQYx0owMO/HE6S5FEAXKiCuW1HAf2lbVvFaiL16sh
         ajEo9qEpWTjdlNDcuiCGp83lNVqfcGCa/gQT8zBX9Wgt7xGtsCMdnXPxjWa25gZLG1Xn
         O0fclNIfCEeQc/pVHp2RBgV0AQ0tWbkzVYEadfzACPXCFP9BnZ9YflJZbphOsZKxgZk5
         N0kkGzFeA34/e5nRrGyok1QZWrdFBKoLhHJptQQM5qNq8M+kixTgTYwwOtR5POkfSMIp
         NmYA==
X-Forwarded-Encrypted: i=1; AL+hErGiHzBBTcEnwjr9JdNfuceKLgEIfYzoAkYBx1Ql/X+0arHZxfdPbDQOqx9FA2CD6R44dPoac/hB55gXLnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEti2WLafYKj528vv882LLIkMBxkfY4I4dV/4tfht+fTX3er9h1
	g+X25g0ioEPzN8xflVMdcn0lZKJAMmRVDwyZoz0EVPMGn8S+7XnclYBs8MEHtUkHE38=
X-Gm-Gg: AZFdTZfymcTQIpzyUFe84fUUcCBhjWiPPOmMICXZAhU3+DMuKDVEUQvvdWVY4Bo/9XT
	EXc18t/EeuJrVZkLytAwz26uEh40Hg4sTbWDbC8mrt6yyJT5XKyKZNp5j/g68tbun65HRuyUrT1
	g2f7dlPaaApEIpGBa9KHqqUqEbXAlfRvKE/Cu4PFLhDeHmaG39HNxSmX6yRaGU3uHaVOpXW5eun
	7qAq3ceMlLVriNZU36px+VKG0jVMo61x5sIcNzpYa1B1ppXTIk/IZkdcm5KCeRhAjxt6v30kLze
	w4D3EpA/zox/t6pnsrNx2g1d0aENOM/LXKULwfxcZ+/o3JTLgoUJFg2bsWzeE4vYEr0lcKqO/f+
	nxyOQ1aT5pRqauTUGeo6VwEymlqASU8d667pHdlqomsiaZzHqV3kLMJUA5/gp77IJHY9c4/hxBG
	v37P/DbmFWtu2jeRo1TmOb27BLVY+8dYmBFUzFTTQmChPPPYYt1lX9dGyuTApSAZG4uE6Y7ZkSO
	f3GW3jdIrwsYrC+kHVOAkpUwvLURo1ByJWqT/0t0wt54hByG7/2s+AlWeMZf0Sl5sh6Pe31UV8U
	IyR5mRDR7/p0XMazRAeOikGKItpi347LwOtPSknFwDzbXpNuhrL4Lk/exX+yXrrXn0iOXAdCSHl
	IJ79DVgbSRiF5pOWbojY4wA8nDgQbz/hWZlIPLzuz0TWB
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr17036976d6.48.1797776537496;
        Sun, 20 Dec 2026 06:22:17 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm28315366d6.9.2026.12.20.06.22.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-tcp: reject C2HData with an unexpected data offset
Date: Sun, 20 Dec 2026 09:22:14 -0500
Message-ID: <20261220142214.17754-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvme_tcp_handle_c2h_data() doesn't check data_offset, so data received
out of order can end up in the wrong part of the buffer without causing
the read to fail. Return -EPROTO if data_offset doesn't match
data_recvd. This triggers controller error recovery instead of returning
incorrect data to the caller.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 aa83af9da4f6 in arm64 QEMU with KASAN, with a proxy
swapping the halves of one 8 KiB C2HData: wrong data before; reconnect
and right data after.
A reproducer is available on request.

 drivers/nvme/host/tcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 66adac880817..9f9b1a89d5fa 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -760,6 +760,14 @@ static int nvme_tcp_handle_c2h_data(struct nvme_tcp_queue *queue,
 		return -EIO;
 	}
 
+	if (unlikely(le32_to_cpu(pdu->data_offset) != req->data_recvd)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"queue %d tag %#x unexpected data offset %u, expected %u\n",
+			nvme_tcp_queue_id(queue), rq->tag,
+			le32_to_cpu(pdu->data_offset), req->data_recvd);
+		return -EPROTO;
+	}
+
 	queue->data_remaining = le32_to_cpu(pdu->data_length);
 
 	if (pdu->hdr.flags & NVME_TCP_F_DATA_SUCCESS &&
-- 
2.53.0

