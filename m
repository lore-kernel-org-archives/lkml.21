Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955711;
	b=PH6IX/sAghh4pYRFK0XiiPan0qyB86BfkanJVRgln5meczth2FubthVsbcNwuaBfszw1
	 h8+Csv4pvn728ssB3U9kPy7l6IoZjDtiOou7bo1CLngSDYO4lWw1OI+a7ReDqnxs3uwml
	 pkjKH1YCpom5U7ww09kS8v/FLSdeKo6ltwUrkQ2T8aXNufs696c1a49KVs/56SkPpawvT
	 54jYqBQM6hGjnEKflLjrfPSfp2zchoE6976IZzIjgXcvpcIRlGMkJ15cBtwF015fgv/b5
	 J8miN3S8G5VEkBve2ITfFrAoJXBdAYefYi8O9Cu+xt0cl60YhNeuz9cRXDhc9iRYudg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
	b=2lK48FTwLbexi69ATE6Jqcz5TGmTwqCyzN9Avouitc+qk+MEYYgRdy3gV5IE85xMFxiM
	 cU1caUEGeb2YqhBN19qAsbIYsxsF89DTHysNExLdEt3Ky3eBOpwKWxkzcJuAl0Yy/asth
	 OFiOyjPfuSfqU0e3NKOXPc2068E6DUNSzg6mANpaDEzfDMVUo0r4Y3aJdBS40STxxYIPn
	 5SX3PRtvCAsz1Tpbq7eT1mozO8KLetZ2nggspKglr9VVQSaDyXbkIGWNqyIpEc1JzJCjh
	 P/pc9rOS1ivB4cFCzbjFS1nrDvzLW0mN75CQgaJy1AeesBhpAzlY4Z7bvmjsTH1vc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDHPZKHt;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE2B60A3815
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE2B60A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDHPZKHt
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1070405a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955709; x=1798560509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
        b=dDHPZKHt8kF9L7HplHx3f8KuJj/AUTftzDoJFk4vnnkjUGnIKetC+qGrpHLpOlUgB+
         BOafmImK7NBVTZOgFKcAdCp4vVlLa+7Gq1PNHISXZBLzxYFjBwA7DAJe4e1LwU/QCbqV
         Q4UnfmeoytI/TbJU2S9Pq6e9lw9aRTNiPiI85HpiTRn6vTUSDMMS0f0ppm7m+Zy7wsqV
         0wyBU4I6cNe47bbDnX0GxMiUYnrAaNN5KuLZyZQ8ZGCeliKp4HFYIBSO4KzRYWylnNSd
         Kezk2bbSFj2ANWLXWmWk/CemzSgJ+ZZxquOlk48y8aA5QB7gtcQCOcDArA2BFuVxLkoh
         F84w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955709; x=1798560509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
        b=13fulOuyyBOLxqh5Jo6l3DSVsDi1mzCdmiJyuxofPRhKgTPFqXTbEtf3uhHUNAVMoE
         vDIZL8X60axtVP5qccwoRMMBAEeatYhd0QCpaD3eOyqMaiLIoThxkJAywV2EeruQLa7C
         1b3BVJ2vynhPjtfwKfvzE21J3D2ZiA1ROclg05oUuBY6AbXjgArEoZN/UTQC/RBuYd8q
         L8j+0COxycgKr/jBIUqpItHbi4s5UAJ48W7xeOqBZ7PTFwv9NIcNtjH1PCg0Ui22mi7k
         F71j9Q+a8eimVzKcAe/oaX4BXAgfOuSBoxXStQlZx7U4ZPSGzrj8JqFTmJ7nujo8BUzT
         yWdA==
X-Forwarded-Encrypted: i=1; AL+hErGox9wonJygEsKHjGQ6wZdHswOm2RXectdNG2LDhxxuucc4VwoHUyjgiUDnwH8yJe1FUhsLjFni3cXG63U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPcXLxAj5kywBiMtaM7sR8X3RXp+Ami+F3pp8FtgmbAp6mmvfm
	zkTN7H0k/Uz69xjSnbvwxjm/XnK6sfxcrESo1pk8pe3962BuqeyZjjgE
X-Gm-Gg: AZFdTZd8nfhA49Dr9TTlzGMp481fOalv+segMAKgJTmdXRCNnlFoEY4PajagkY2MBNM
	/Idmq99+5uD0TCdqyI41YO56OOE6yhJz6KceHxPO2yuKhcZXpM2FqHUCc34cXzKZStnSO2wMvLr
	gZ0pkuWGpoJwyRU0nGQKuKJntr1dzXMo6TcnArRw/E0KdFCZdlztfDYosfCC8HSUecFkoyKiY8v
	Uk3RRLdNRx8Ag93PVyhxGZzQVexE/64Myud4zWZ2fMy+tdUOxjSNu95ZrqQzIB6PR4lE4L5PS4/
	bPTNJ0DnkLQAOXvFH9yMGbKZ/zY/NYir5ef0cgoPBA8oZyOiyvBFTXMV5P0nycwF669rQ0gnxVB
	rQyheb0kLJcqdgwTV276xuxkiH0iek9+kQSmgZXp/rYb45eLGHLnO84J3aXLuQGniGknNGXNEoR
	LU+9P3gfqsQowUqAcCsfPAZDuH3U+DlZninPAmRNBBaspJPqqPrPmqE/sYx4AYiuKpYL3ckXjq4
	wKD7YZJ9LvoqZlQYGPK04tfbcztgzWiAYtl35k755l6p0Z66d0Qxa7NVCNIpBN5gpq6kovYOK30
	Jz0aBxK6fSwMKNwbDV3OvAdh0pFZTisNhmpj8xkOwDjXcEItj7A9OKQ/MAu0ayw6HCczSGQusd3
	Rnw==
X-Received: by 2002:a05:6402:11ce:b0:6d0:7a88:6a62 with SMTP id 4fb4d7f45d1cf-6d2fef25ec9mr1503779a12.9.1797955708648;
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 10/13] wifi: brcmfmac: msgbuf: do not free flowring memory with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:13 +0100
Message-ID: <20261222160816.946121-11-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

When a flowid is used again for a new flowring, PCIe-IPC firmware goes on
reading the ring at the address it had the first time. The driver has freed
that memory by then. This shows up when a station reconnects a few times:

  brcmf_msgbuf_get_pktid: Invalid packet id 1423 (not in use)

Keep the memory of a flowid until the driver is detached. Broadcom's driver
also allocates the memory of a flowring only once, so the address for a
flowid never changes there. With all 511 flowids in use, this is 8 MiB.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 0e1cdb039775..18af6518d730 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -646,7 +646,12 @@ brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
 	brcmf_dbg(MSGBUF, "Removing flowring %d\n", flowid);
 	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 
-	brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
+	/*
+	 * PCIe-IPC firmware goes on reading a flowring at the address it had
+	 * when its flowid was first used, so the flowid keeps the memory.
+	 */
+	if (!msgbuf->ipc)
+		brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
 
 	brcmf_flowring_delete(msgbuf->flow, flowid);
 }
-- 
2.56.1

