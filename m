Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972440;
	b=oj32Nmdo5E8GUS9D+NgnXgvyYDAlmi+/CkYfAiPEf/0j80rfGb4A7je2V53DAdsopwht
	 o1auNamHNL0rpjg0YqgOOiNGvWMaroM/bme93RVUJ7YQZscjRZ43nEfBsXhjKARkGDEH0
	 uCPnWXMGA3qPfs9Z5EkFC5qAwhvtVaYcg08iOKqgJUoBvCRJGL07MxGbUDI1qFUkCTao1
	 d2tgpB4eYQVJ+VR5HNV8aEas8apn5UjR3jSLtkXc9Ryynv8cELUNdth3kZglXULfmy6Z9
	 cOBfnmvhrdwuBlu7/5wXi7yTM7eUy10v+eQM1d0PM/SNoAaXjRpW4i3EJlmy7Z844Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C2jNpdxtwHtlPtiGPVaZooJ8YiMjFJQammJtl91P+uI=;
	b=NUyS4MUA5Z69HU4E/Om4mRnDeposEimbQxqXZmKI8FaSHWXD1Y7hv1KWwmINI4YARNt1
	 doE3n1iyOJ0BWtAjcTPOgDVsSDIoOl3v+MLYoubSJUX8YNjERO1LYXXtzkmUAMU7up6h3
	 UesXDJxThPzmhxWOHvNIhfZZkqvg4iZPKX5OrogzfG8ikl4mNk4RS/G8nVpgS/msZWgfD
	 h9lG3vpedL34+cWsvX2aUGqiUW1ksPhW8ei5+mo+fmyED0yIg+OW8fUud33OG7nFVHMwA
	 CPOD/yotfQbt/H28nPVQ49f+zMwkaV+pzzV8JiVkfyodhIaRV48U2yOIgdUgIHuPS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B6H/Peag";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E7C606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6H/Peag
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386cf1041cdso8050368eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972439; x=1796577239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2jNpdxtwHtlPtiGPVaZooJ8YiMjFJQammJtl91P+uI=;
        b=B6H/PeagU1Dvq0O06JpRRdHBiWgECj9z3upUzcxA1H6rax8nB6JY2vZs2pjrLOdcMa
         56WEhHNvJnyD3DlFkSvSDdzA9j0am1mvX08WWTXsSMkBC13kgJce3/poTxHEE/yDTYxd
         L+TNBOlq3POygMRARt2Lrd/IExbVcfH593+qYQ0K2czSyuSlxXINAF0XmVByEZQ3RFOf
         2Z1BIKItVd4U2h/lSmfUSNTjqcIpxga49oAwlGVyb/MhZPKKsgq/7Y2EjCBene9bCyLt
         irUdeNPUF44fR1K7fWf7BNCUVFW3FkMk9ZOled5mFrIRMsbnTvE3brgOuAdr7R9SZTP3
         0z/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972439; x=1796577239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2jNpdxtwHtlPtiGPVaZooJ8YiMjFJQammJtl91P+uI=;
        b=Hz8HNGAYsLdfMAewMk2+W6EWXYcJ1zTtlwraw/OLQ8WbcFHGfWxBH7yeLJkhM84iRf
         llvaCEhngS6B+xjP3346mkaJS7ewfCfLSfqHkjkOof5syeLCOlh94SSeR5IENjU07nOA
         EGDtiK179LEkdRA6wlNMz6atL6PEPyGBgle4i6Imkp/GlmqQgU+QDcqj/GAyaWgaqIdf
         BYnKTXu8Gr8KKS2oicA8+LXSFsfOaI25JuM7qwkMNKvsxwe1xOlWf3uNo0KLakywnsE9
         +kudW2qo4k5dOJ0HcdaUv1I38Jvv0cJGac+4/ekz/Q61v0msqm6ZXxxl+P1DuibdIXxP
         nrMA==
X-Forwarded-Encrypted: i=1; AL+hErEgCeCgieZ7d9o7W+J9PXrv8A+r9kRqhHNnpwd+jdIoMTsWXuTiL2U3Vkg21vrZTMD2ZYNxDwcZp6GWZKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UjE0hp+2bdt8Fc9esLhLWWyH5Ibcf3t45BH7saMunW9+aHcbq
	Vdcl+V/DnoSPK1dlR5vdxunSJfvwsguoPrCHfqFQtEDTdf53ua4o+WDf
X-Gm-Gg: AZFdTZeBL/zldXn8bHxQODCX8tPpzaTN/DnuGd7BtkfuNMZPi6LNZP3CDhl5uzY6As8
	9v8HKqjWGgacqbchJDGjpRfH9NvaIUHefrSEW0vc/zLeKU+kokg+U2H3vDteFuwaVDt32rlQUsj
	ThhIjFjDzXrTZqWeojBp0EKGnD3efRDkEB6eOOpgYhsDqgZLt08gTIudgSPyYZP/ftKbMf9fhus
	GXJU86qCve/lBpVfjw4C+Vw3Ci6QO18eBX9KS4s8j/VliM20yjfEn+3cWgfcZGNO+ZskHZKFSMf
	DtklyAs8IGuuzSM3ZlT1EFQkBIuDSubaTQyKZHVpIlTB3F5MvUfqK6W3WActnKkP1xwMKABzDb+
	swO+dPpnR+HoxBpMqa9gO4si12wvIfeiYXiZMj3SpTWFta4CWxjQrnYPPreR5daCA56SIZwiCnY
	+foFjsql/U5qtyWOXIjFq/9ywh+OzQZWm2Ud6LurHVWP4sbuwjDYAxC/r3rRHBk69omt4ZF1ZcM
	PBTaXqfK/1EjIBwZud/qCmUyZGW4YDgQEHr6JlVynSvmAMZXfAGWrS5ROMEmYRd3HZ9jzEmHSCE
	ADCWJpDmWXDHBR9e6OYoNcZ/j44BnSpZgjdfGjBylLESp3PvIbifajsgLR5F84x48VJp
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr34978135eec.34.1795972438820;
        Sun, 29 Nov 2026 09:13:58 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm103414908eec.24.2026.11.29.09.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:13:58 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: ndfc: clean up the NAND chip if registration fails
Date: Mon, 30 Nov 2026 00:13:53 +0700
Message-Id: <20261129171353.476707-1-congnt264@gmail.com>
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

If mtd_device_register() fails in ndfc_chip_init(), the probe fails and
ndfc_remove() never runs, so nothing calls nand_cleanup() for the chip
that nand_scan() set up.

Call nand_cleanup() when mtd_device_register() fails.

Fixes: a808ad3b0d28 ("[MTD] [NAND] ndfc driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/nand/raw/ndfc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/ndfc.c b/drivers/mtd/nand/raw/ndfc.c
index d7b119028a71..9f9d124eb0e5 100644
--- a/drivers/mtd/nand/raw/ndfc.c
+++ b/drivers/mtd/nand/raw/ndfc.c
@@ -174,6 +174,8 @@ static int ndfc_chip_init(struct ndfc_controller *ndfc,
 		goto err;
 
 	ret = mtd_device_register(mtd, NULL, 0);
+	if (ret)
+		nand_cleanup(chip);
 
 err:
 	of_node_put(flash_np);
-- 
2.25.1

