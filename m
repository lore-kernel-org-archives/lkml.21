Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541052;
	b=W4qP59+WWRWX6LDwbDqxnLEj6QkO0a9cK8F6V+Ov3Ku7pVQ4F3GHOglWhEcPNvC9gZHB
	 FjbHbOJHGkLEx+t97HikP7cGVg7C9pP+Dsw7AJr+WSAV0u7SEV4WHkjaQcB+u7kSvy2hC
	 t8qzDLcS0fdqK3/81t46bvLUlRF8yia9or8j8J1BJ+buhtHsqJG8j+HCISL4XeZBt9R+M
	 0gdqXFyV0SM8AATZXml7jtJqLmryT91TH6cGu0ZFy0waM1liuIhi5qyIc7vWd//8qeaHb
	 MaHVkq9TEftrxWlvDHZTSUDNqi37SWWXcWrRnXLihF3m3J6JINe7lDEPe2S1rLZ3OTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
	b=Vv34nGF9nn9tlm1jhAwN02WAfOLGEE6MsH/9lcntCZSxV6tIWnNNQ7larGjRqDvzAExX
	 0DmZAPPRlOVhiISawoGWPu92F1RB60j/pwBKqUWrmr3ONyMlJuGpD9qF1HYrVSIRWJO5T
	 4j5xrhoBBiDbGWRfEKVJ+hVtqGXY1vIC38zU4H7h/EaJIRBN+YJ+N4Q6cWavfO3o2E4sH
	 N49lHfVcPtIzobAS3xdYg09rKzFdktoQ4eSVIvTvMEhWGUBp7TpY4ejbEmFVjXQBUILbn
	 gx7q2C9ae8sxjBa4OuDLQnY/PmQJzzNldllduWOt6uT1ox2ivnnvWWHqcperG+b2r8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuNSkb1O;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08823606A6A1
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08823606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuNSkb1O
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70b875f6f13so1937421eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541051; x=1797145851; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
        b=VuNSkb1OEbOggeB+3gPMxtprBgTrrJq0Z+ePUr2mntV9SajpX1VaVSG3WeulYdPmbz
         5bOJSAI6Uo9LLwZwwvmPp7PU2qKYAatlIF9gQw1rfHg8x3Jj3GlvAfGoe5VyvauNhFJL
         lmCLpVMrPuSKEtt5e+8d8qtSZq3VCFc401yZwgVc9yTZaCjwsQ7h2ZTJJSmMJJu8Wbsa
         q6tb+oMiMF0B+mcPkQAgsFPQVbLBN0+UdlDtnhVOBoGklaCJUf5sMkQzL8sy1b5o6jJn
         g11dQI+1q5nbjxN5qyZ7rwWz6kCelWwWyCQa2ni6FjW2u0RabEV0hlArH6XaagYVQgED
         YZqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541051; x=1797145851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
        b=RhDI75IMNUpz+W8O5pup5v0j0dtZ/HL+LKgQ03rkOBzTk/0J47wEX3ZCfjiOTfC9bj
         5yxSsaaUOY3ZKg4MWAgSgP6YTW1Le3GipGgtWw8yulbWSZVUwvoPINE83Q3KhU9sKc/v
         zdD2aEuvZFbRv7QYspwLJ60MRp2CE7frgfLehWm0u4XAaoNjy9SeYnllhOiW4fiNhaQg
         7WdAvCgbwWprM3rnwiI23RW3+Z7LbKjgRRjNk/hgEwqkBuflcfeYF8GCEJDLCyNHnt9L
         Ant+BXEiP9fUj2WTaR+4EWVNemkbdhJhBitPaXkko5ZntCeFRsxOwVrMqGvmjmo2zjo0
         nGfg==
X-Forwarded-Encrypted: i=1; AL+hErEZyNqB7bjWyUJRchGsHUU9I8dK6an1Fsv7AyUqp9jR/hsYWCEtGbToHPVu5cxejbblHVUNVvMBMZNCItI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OXeq6fpIaO1C14XJ7g1qkDWJ51wB5hztNmUURTNCoW/oERKWe
	S/mWpSbFxwjlFIN06LyxeEcRVx/crU9zqmSBcy+9qvYQao0wqp9xDIiz
X-Gm-Gg: AZFdTZcVQdm5SLqehVxN1y8JFH+vWkL09v2SJyxdRBR8mrV+ZpxxCZRVjcXlEO2ONBX
	8ndNgRkP1VaFB5s5RJw0qboBsW0IAIzq2mgslKOYnupjbhLDJYgaFwUyuDMrZ7lbVRRDnEdh5Up
	dcXBKGWtoKjnQDUdLuB64OLrVfWu2z/hkWt95lvdLCAHRu4xYfCzzNoNC4/yzs1dKSd+j23dNC3
	mPB1cY/F59WBNsPgbci+ZeQx7gqfCZsja4I5/vY9UAB6RhdatR6cdrRFnYpZPwf7Il8WV5l9y3K
	XzjcnMUeDuHPFWMZQRuWTXUweeWHcCMUiWf4kKsF8+n1EFnugvAo6nE8i3KN1dfgdwCJDr3TelT
	g8sX/xWwRyPqBGskC6UtfEyF/k1o8frERYWjdMk28O2JQzeAuWmvpoD8+2FUwRNNgf1NylE+iOC
	CRvPW3JmAC8bAgVs3FI01YO+L268bsjgb79dLtVdeg1EN1NcACQ2fdUDCqBpK1+w42pF/1NMh+A
	tks2IU0SfDyrZPCDxkyo6JHwo1vY+0xvkgy7CiBk3LzNQlimBuYPN3aUNtsSXxx7vARW/Ofnqe/
	+IkhtsmTkbpuVB+1ggCLylUpUuPUDfeQTGs7PRATln2kBS4QKlWuTzEQ2xhZlPalpEzAmE7+XsL
	UgZ1N5b1XUWAK78s8yA089mBQDrULPieLFSJxTey27xJyK9c7WSxRyWICUsGp2dnJDYU+rlCaCw
	4wteZ1FoQUGPTb2nWc58LQDrfNtW3bRHURC9xCD6d3OiP7sIkD3JaHERo=
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id 006d021491bc7-71bf203da86mr5905492eaf.24.1796541050740;
        Sat, 05 Dec 2026 23:10:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:38 -0700
Subject: [PATCH v2 5/5] mtd: docg3: report the maximum bitflip count across
 read pages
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-5-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A clean last page can hide earlier bitflips in a multi-page read.
doc_read_oob() tracks the maximum number of bitflips in any page, but
sets its return value to zero each time it starts checking another page.
An MTD caller can therefore miss the indication that the read crossed
the device's bitflip threshold.

Return the maximum after the last successful page. Also record it in
the request statistics so a later failing page does not erase it.

Fixes: edbc4540e02c ("mtd: driver _read() returns max_bitflips; mtd_read() returns -EUCLEAN")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index aa43f4b9862b..4b2d635616ec 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -861,13 +861,13 @@ static bool doc_oob_mode_valid(unsigned int mode)
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
- * @from: the offset from first block and first page, in bytes, aligned on page
- *        size
+ * @from: byte offset in the device
  * @ops: the mtd oob structure
  *
  * Reads flash memory OOB area of pages.
  *
- * Returns 0 if read successful, of -EIO, -EINVAL if an error occurred
+ * Return: The maximum number of bitflips in any page read, or a negative
+ * error code.
  */
 static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			struct mtd_oob_ops *ops)
@@ -960,7 +960,6 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			if (ret > 0) {
 				mtd->ecc_stats.corrected += ret;
 				max_bitflips = max(max_bitflips, ret);
-				ret = max_bitflips;
 			}
 		}
 
@@ -989,6 +988,8 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
+	if (ret >= 0)
+		ret = max_bitflips;
 
 out:
 	if (ops->stats) {
@@ -996,6 +997,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			mtd->ecc_stats.failed - old_stats.failed;
 		ops->stats->corrected_bitflips +=
 			mtd->ecc_stats.corrected - old_stats.corrected;
+		ops->stats->max_bitflips = max_bitflips;
 	}
 	mutex_unlock(&docg3->cascade->lock);
 	return ret;

-- 
2.53.0

