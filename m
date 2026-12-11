Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984456;
	b=ib/GWi4qXPqmWR2eRfQgqnZUfdnhCXBs5fX7nwU8NChMvXN7p1n01JcUzKO9SS0lzF0A
	 LAaf1U12mqWJZqmWYasVoOGH4XHnawofGXIZfs9G5bCwCrruYuY6ABzhleSnKirAUxBEL
	 ldFtUF3eBSd873iqv5DJLBktibetRiBKImtRGkGEYDRApjjeFcTAVohVfJAnN4RWVxIiR
	 D80ESMQ8WIiRkaKb7KzheTejSGElDTPrS0V7WR0y+0j4M8psDGRIBZmFxyqHMnPvSDnz5
	 A5/CpHHAABKENx8bYOFotXQfXL3Kcx4VmbXQFBzsSYuxGI1BsBsAw9ADEAqJerEQ8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
	b=u0tYlYJ7VWqjsTPj7UMgOGBxnCokmY3a4bOTfjw3W1qkuVylXd2Th4DnZB1o8ArJ2NeB
	 hQZgEKdb5QZ5J0GRdmq1gBOLQ5gLuXR4296XvgNcDMMw6Ur1eXDdxPJBcyKD28WGrXNQn
	 pDLeWwTvpP7TZvjA+qrAk6JdM3HR4bXFeO0lMxn9fsMEWBc7OLmbPW5ZGQlPHgkQciA/Z
	 cYp+Y7yICfbzR9kj0Grfz0m0dgW0ysoNKuA4RCTRGTJWOaTs0eTjW9hjn5eSrXuBXvVLJ
	 cMapaPuEzmj1ze3UrmQlgxpryb7njk0yCiWf00BpaOPDRSC3J4NDz9e933qHQDVW00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTKzsTIb;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081F6606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 081F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTKzsTIb
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14634f546so215387a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984455; x=1797589255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
        b=xTKzsTIb48b+Nja1KKlg3KUxiTjdDVOuJMoyvluausOsQOiG28cZYct/TNJcOnIsx5
         VvdyxIuzLkzTxhNgdAq4SXPf4HszMo3M0oOurXof89T4oncNsDbgvXLIy/iFyWpd2lDj
         jpIYr2szwAdc2lkCZKSm7U0zMaIPfPyeFxQbRhlhu8ZKL3R/sp0Y1VDPkDLQmWaVGwJk
         k6BvJVnVCDsYkMFQLS4EapMnWGpg00W2Na5QhAw/EwzSp/rKALt2CI3Y1s3w1XVcpRQT
         JXqALIKrfktiM0UrVIuRXb0VS77PA+c9ZfJt5YgdU1IkqOFiEwe+JZQG9lOYs1NmPa2n
         krWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984455; x=1797589255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
        b=eT7mAQhuHRHrj7jhFM67ts+Y9A4NGdfjLqj9wSclW6ebOiNTT4U89w1rquZgzAZbZb
         cAwQWa0+lnSgYqd0iHG4k9d+ieV0s5N/uiv0nBV17AkiDVxvFJvNth4eJy/1ijLFdkDX
         IYakr5Ql6GdiQwv/piGf4zTF6p5vQEhNAHEM3M7dU+qytkAEblhfVpw6kPbcTGwesihY
         cYOscgHCLrOIej+dAxzaHgDNP3m/5es7NLt4taKxZLlfc+oPK+lnpze70g0RQi8unA/+
         CvnZtt3PRnhGAQi9rq+fU4NWGPtfELqeAzu+gnisry30wBZXjrTrg9jRmOr2HQiJtVUg
         9RQA==
X-Forwarded-Encrypted: i=1; AL+hErFswtxUv0+b6gaX7BHW9oOinfyrGQ2Pi7RmGE5NwVkpbjfE0HDV4c7lJTKUUlQ3C/JA65/CAwksCgk8yAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/45Cwy7X5cFt2MKcmbJo+7RV/KhxS04YXmeOqOw9wXucD9LFL3
	W6Nkuta5CaHNSgD8K+Gnv8wFZJt2JUVLVqzVK6CMrndTjopTzclma8iY
X-Gm-Gg: AZFdTZc7fTm4/4PDm98clIenbIbT6+pE8CPjzIL0g7XZOoxxeQ2lN6knni21hWqnqPj
	WhMIxd1lM4FSptmJsLrHyl0e4F7azCpIb4kbqcriEoHCzHUK+ABvtUUb9ZuxgBbhPza0FVPsrZk
	0Rav1nz6u/iwGNRuRSA0sVxhOBvCt0geype1oY6eRH9OcqoM53SsXcWR0ZmO72DN0iP27h6sylA
	U5TWndw4+wWpTSvQaP+cEcXOXJcySbO2xygj1aQUL5ybZKuV4iuDA5BSuOH2szDmrPJGwgJdBfv
	NqcDGT4xemtODhYeK2FKGEyxZgjX1P+zT1wjg01VVeRCDNfuDCRJm3vXz3AzQYUchUE41BKZloY
	1n622RsnC2FPe2umFNBjhwSKO0cezHAo/eppTLWlUkG2fvoNFSpIfG/+NAdbVyNDBBrrqjk3q4H
	C3vJ2VNNg3E7WU8sIn1tuZ8HEi/pvE17FVqPNK0GF+9LFBezalzf/2g7zSinOSMDYhTwdpKncbM
	B3TyN4eBxdeYQoSccneZAd1P3YKx6wfNTBn8XYhmkTcQvZlhdyBH1rWi7FRUd9fRTohceieX005
	GgQSVRt6WdNmkbjohMvFou8MK0NyOBMMVh4gzlavDYhm+Z7H
X-Received: by 2002:a05:6300:8b0f:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-41f32d8d9e2mr2059599637.43.1796984455263;
        Fri, 11 Dec 2026 02:20:55 -0800 (PST)
Received: from HF-D-003377M.QUECTEL.COM ([162.128.108.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195be39e9sm1242471a12.1.2026.12.11.02.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:20:54 -0800 (PST)
From: Zexiong Xie <754660251xzx@gmail.com>
To: linux-mmc@vger.kernel.org
Cc: Ulf Hansson <ulfh@kernel.org>,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zexiong Xie <754660251xzx@gmail.com>
Subject: [PATCH] mmc: mtk-sd: check SDCBUSY for R1b commands without CRC
Date: Fri, 11 Dec 2026 18:20:32 +0800
Message-Id: <20261211102032.139664-1-754660251xzx@gmail.com>
X-Mailer: git-send-email 2.34.1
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

msdc_cmd_is_ready() decides whether to wait for SDCBUSY by comparing
mmc_resp_type(cmd) with MMC_RSP_R1B.  Commands that expect an R1b
response while ignoring the CRC, such as the CMD12 and CMD48 issued by
mmc_cqe_recovery(), use MMC_RSP_R1B_NO_CRC instead.  That value does not
match the comparison, so the pre-command busy check is silently skipped
for them.

Test the MMC_RSP_BUSY flag instead, which covers both response types and
matches how other hosts identify commands with a busy period.

Signed-off-by: Zexiong Xie <754660251xzx@gmail.com>
---
 drivers/mmc/host/mtk-sd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index c9c6367..0999098 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -1443,8 +1443,8 @@ static inline bool msdc_cmd_is_ready(struct msdc_host *host,
 		return false;
 	}
 
-	if (mmc_resp_type(cmd) == MMC_RSP_R1B || cmd->data) {
-		/* R1B or with data, should check SDCBUSY */
+	if ((cmd->flags & MMC_RSP_BUSY) || cmd->data) {
+		/* R1b or with data, should check SDCBUSY */
 		ret = readl_poll_timeout_atomic(host->base + SDC_STS, val,
 						!(val & SDC_STS_SDCBUSY), 1, 20000);
 		if (ret) {
-- 
2.34.1

