Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171926;
	b=pZr8Mtnv7P00/hS4s1VG0VMW/uiwI2ZgJOrsXyGzTmyqzJef/KM+edJFPjoFH+QItFmt
	 t9xwZPVscD2b3jbx7JPX3txfbkrQ1BVkMdK937dVjr2r3PTQBlJsIPatKIn40lsYvbT5j
	 i0DOvNdH78EZ5YZgFa8CJnf7b97XjsHbowQMFlMkMwlHZvL6gR9cBg0OzS7PjAyV6Njie
	 Doi/Zxv4+N8rtQ7vpybbx6QxRA2yLPk3U3tHEi+gQFHaMCz52fQP8y5xj8xaR930PCTLw
	 pfI8EqyHmke1ZXwCdc+Uxbct019sUD8v+mZCY5IKltEcQibuiiv+TbpYRPL7vU87v9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
	b=sdcc1yWeCNMsm5YGDMlvEFkRljn2ADDAm58vLlBT3o+UBx7OPII4lrHo3anGpUVkf4OK
	 xJghqpELrONBqU+CiE+zrBMiMA7DJyvDd5ULf/J1mibSAxrCxgxTIIIwzgkXMCoIWw9lX
	 fbtEyrLTCNatkT+IGgrf+fJpafeIyEBsXXODVb+vozZQoKfyMKgEcfzvb4M7W4inmwC4J
	 gL5Km9IHwCwegKoKPHIgud3ZF67pM+Bo7AIXs+lpRTKy/fDOqqD5r9Im4X38T5DxfCPn6
	 RSxY6/QyHbHa2SzQ6U21SlbZozhh+IEEQ2uVxWwVqOC7a2GCJoNDGZLF3FrhwhPzk6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNFqUKjn;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F2F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNFqUKjn
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so17688672c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171925; x=1796776725; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=aNFqUKjnyzGZctmatH4yPHHoPnDB4QiCZyI9V4ml/w7nwh9ig7rv1VAj5ag2nj0HT/
         /EeGQhcCfMp+cfBiF78T5xlX3JiRumFi95E68oq/Qy+hGyprzesz1LyK+6hUVumNglrD
         9RhvMWGhqFxMOksO0FjqDTD6IeI+HRXzTnfX/CHVnwtUXweRrhIEVcksS3kcWdsvNbu1
         7xZxYebOatkAm2GAueBtht/eBOxKvXs8nPotEc5fcXFDmDk43HNX1kc30HGiI4pdtPeW
         L+SManZKgrVd7NV1J0EN15xceN+5mXl/kuaDjQSHcjaxP2qFx/Vdw2VwIK/6uBmnr6pC
         Am6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171925; x=1796776725;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=2GBNqqy5Cl5MAz3S9sc0IMGmSWtIiQuYRQZ7e062+EN2YQnLJJtdC4A3XFsF3iE7lI
         3lZYgXAsk1jkuq3Bp9SVfAWThDBIqizxuZcyS7H4hwGG0zjhJXIs9NqRfJ8DFCljlmLX
         5ioGePgjiImKLLK/+fauFvPc7HK1r4IMrqSo8NuZQJ0qTfN+LsWPXtO1AR9o84EvmIq/
         bN5mJYwSGgWiV36eXdV0LPNk+J3lF9p2+zuF3zUaVakazPaFD0Y3gGfgqo//7afhXoOH
         1vsYj9mdK862klN/nmhWPyd00VJgc8H/42oxrxKY9cmCveyMMqfrUNnmvJjwkP2huNCF
         Q3Jw==
X-Forwarded-Encrypted: i=1; AL+hErEUr6Ct2wyTIDnW82sbgj6ZrKzQM+EBYh7TD/eiS8b7IRWREJ4rlZiaJ+C2PKrPaDfDqBrmce/r47Xg99A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ShvSjkAdGv+IIkL6t5ab0V9TXpAG+kWFugfzhLltPn1N5bACV
	S5IBoXjXnzOa7PUWBQj8ilWip+xSfl4vj95MDojBE8Lvirj4hX8v0FA71ZTX4z73lJBmCtYocv+
	B1g==
X-Received: from dycmv8.prod.google.com ([2002:a05:693c:2808:b0:386:c2e4:36b6])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf1e:b0:36c:b138:651e
 with SMTP id 5a478bee46e88-3857093fd1cmr43853301eec.22.1796171924642; Tue, 01
 Dec 2026 16:38:44 -0800 (PST)
Date: Wed,  2 Dec 2026 00:38:10 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003810.3419327-1-elkin@google.com>
Subject: [PATCH v2] scsi: fcoe: Fix use-after-free after pskb_may_pull() in fcoe_rcv()
From: Elkin Cruz <elkin@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In fcoe_rcv(), eh = eth_hdr(skb) is cached before pskb_may_pull(). If
pskb_may_pull() reallocates skb->head, eh is left pointing to freed
memory when validating eh->h_dest against the FC frame header.

Re-evaluate eh = eth_hdr(skb) after pskb_may_pull() succeeds.

Fixes: 0ee31cb5df4b ("[SCSI] fcoe: Fix broken NPIV with correction to MAC validation")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move eh = eth_hdr(skb) right before the h_dest check and add a comment
  that skb->head may have been reallocated (thanks Hannes for the review).

v1: https://lore.kernel.org/r/20261125221921.1425747-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/scsi/fcoe/fcoe.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/fcoe/fcoe.c b/drivers/scsi/fcoe/fcoe.c
index a2cf65fac297..2ad52241f103 100644
--- a/drivers/scsi/fcoe/fcoe.c
+++ b/drivers/scsi/fcoe/fcoe.c
@@ -1368,6 +1368,8 @@ static int fcoe_rcv(struct sk_buff *skb, struct net_device *netdev,
 	skb_set_transport_header(skb, sizeof(struct fcoe_hdr));
 	fh = (struct fc_frame_header *) skb_transport_header(skb);
 
+	/* Re-fetch eh as pskb_may_pull() may have reallocated skb->head. */
+	eh = eth_hdr(skb);
 	if (ntoh24(&eh->h_dest[3]) != ntoh24(fh->fh_d_id)) {
 		FCOE_NETDEV_DBG(netdev, "FC frame d_id mismatch with MAC:%pM\n",
 				eh->h_dest);
-- 
2.56.1.911.g883d8bcb20-goog

