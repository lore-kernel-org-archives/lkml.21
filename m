Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425333;
	b=VI1BZ9r0aPmmqIdWdMmoySZGUh2NRPE42Cw54+LZLcltYDaKoDZN15JZJOZqmMFiW5Vf
	 r+seVLFIq20M1qwU+0EYybtOPSEvWbxy/PkBl+ec55Z+BYGKlcNpT3iT1O45wRgBoKECd
	 5f3udRyclxJb3+6hfMlkaFpWjRn4AwfT0VH0yb2EI6NT0c8LIt2E5BE08Z4Lm6cNBpOie
	 0CjJLvCVwYWNHRPPzMuM5+UhNmD5uy34rqPksqltyYo4cRxE0wjm5Os64JZd4L2RGix9o
	 R18x6pfgHAgYJa6sqrUWmfms17Nx/bcp2VPTVI4V3n9iGnhCL72UlBR8WBTSJxwCs1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
	b=s7QhZnJgmFpKyrf+qBmrb8HaP0Hv5G3VR1f0ESfJO7VEI3zW+wljscwCsiTdhphUFD3t
	 odWPCVd5nLfYss/2gHKScuYeFjnVxGmsfldp6QfLiBLdH84e47R5SKX+XWbSUGRu2yqGE
	 BkY6xyALmi+mZBlBBDDFDNe+xiBT+Ao4jVg2g5Azmhd8PYRN6tNYImgcS3+ST8EExTW2Q
	 9hqEhKJI1AmQ/Zh+9cM1rGF08wanxeoPXwWqqeyOpmp2FuohanC1PvEQv4AsIf1T9Pkwy
	 mLDQAhqRBKCKoRIAzsAZU0BNnpk5TUYIkyzERKwAOMMGWKSrLiw+tWWV41Qz/wPnvKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbjzObDD;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650D9606A6B0
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650D9606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbjzObDD
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6ddef424972so1156187eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425328; x=1797030128; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
        b=gbjzObDDGMKx7FGGcC58iHR9783Bctz9jQg5ClaJiZKTr8iNfcJHbBPVAkB2qLdJdM
         +X7xZmTXSo0XVBJyvI8eieQFRjQLlFmRZKtCJmJ5wgAngZFFvQ/ugmjXGhZBIY01vF90
         XUhUCZ4iN667H7wFdfE+YbEhe3EUJl5mC6El2LnwXwoaX1wstGtk7KY3eYkM9FmUF2qV
         7D9cM+L9EOH/B22mfjKOipE3YaQqHOFWdEJZlLh526rdDsuY98FG8ZenzAZOf9cGdxBl
         ZZpZNko0qwq3IFePKCVtmifEphsueH/YU+cbn9pTF3BcICxBBc1IC1hgjSSVJujGD433
         xnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425328; x=1797030128;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
        b=f2b1kWC5fljrTstCbZBSWdDQhdOA+h9IbfPWRpMwTIctuvlwg/ACbnJmZO8vP0huyP
         VvlOS/qH+3fqoSOxggM+IFVQ6msgam321QiufRca/FpKk6Ty61FB07W+ZfBQqviLm5T8
         CLGRd8azmUQkMCxK/XrWzUx6WMWEXwytxIKANKM9Bnly9xuTz2ku7gSRV+PqxxEqoZ3o
         cPRle82BDfv3ckiskEh1H43MfTytZ3SaB4g6/Trf3KMeI035Lv9bANQNwRwQNFnCbaUB
         q/9IbyXVH0rqIu5xZsYuG29DfJ2wcOzSWILRLTraXs9p4+R+mOIRX6wAbIWKzGGHGkOf
         jMmg==
X-Forwarded-Encrypted: i=1; AL+hErG1O3nDd33ImLpv10W7kgHyJf0nsDNPytByRSpurkniBRbinp8y2BLrp3Npw8DTiOsFspAPHxfoH9A+w9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RUx7ilqeayHZSkjRIlMLVKHOZEL0Wne2lVBFd3PDDahYZK3h8
	+R+lnSHRb5gyF6Gk1c9QH+G1DQ5IPCE3WgRUO+zOgzJ78IkIripxKTzG
X-Gm-Gg: AZFdTZe800wxp4wJUlOqXZ7ZDjk/nVqwkkMj81/8p9xfLdZrhF3bXrohS3gmFzqhQ0c
	5BnNHBz8YcGx7IVogMOMUew+0m4u9/82XvT9Nbn6txSKElbdozBzX2YZ+v7Vv9xXsmIOYdBTO8a
	6BHpTEkQ21dHdFbpp71ZnD/NpecVrjxrlHzK58OdnnyZ+4Q6X/q10mpw8ptlZPjw1aDNLJ9Kd3d
	6o6xW1DOZ3437la3Q4TAFlkAzS7Ea4ujMO4rcxpLsxQ+0gVN2Dh8KjgdJ351OhRKvXdAESTRxjx
	SpjgzWrzNmstvtJvkhodbs9+ZHZ/pVc79Nq0UvARfp/V4wWF38fGZvH2mnEZmczjGgzE3kJ4YZw
	MVZyyfYkNOSHSEtg/WNECmqeE1ZVpurYcSHfIL042BHhfX0j31V/Sx6OGYX8ymcqNyzttdEDM9p
	0hdUoGSR4sj8VGg2b0OoGszdPRICAvDFxMULHQ3ySHeOYJ5nHtfM38Fgm2fzD6Xrz/9SbAnsuzN
	jOzBMaV0L8//oKqefUx/tP89SX3tAw8tMEMPkPKt5/i1w+CeQVAc5i/dradr9yBbHfaKS+Gcidm
	6t9ZxdGfHK6W2IFGe/bMVPkG99caXHK3kRpMt9R9L31is30eV6zj8fj0ifmk8IgexQ2KBCAyMqg
	GbVM2LG2hgR10oGdW+6w/EVfVlxLYFdSPilJmMSPDa/wWRU+ByaAtilgn3sln55RbVFPxAJwLLw
	b6rJZyfvXZ1umhWeiCEGuUkiCTfJFZxsomexJqpowi6RuAQMO1dByE/Ji4vlJfg0RrQgxJYTa7R
	AI=
X-Received: by 2002:a05:6820:1518:b0:71b:911f:adf3 with SMTP id 006d021491bc7-71bf21bc4d4mr3268075eaf.72.1796425328477;
        Fri, 04 Dec 2026 15:02:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:01:59 -0700
Subject: [PATCH v3 2/4] mtdchar: bound OOB reads to the data in
 intermediate chunks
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-2-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD limits the data and OOB lengths independently for each call to
mtd_read_oob(). A backend such as SPI-NAND continues reading until both
streams are exhausted, so an intermediate call can read OOB from pages
beyond the end of its data chunk.

The next call advances by the data bytes transferred, not by the pages
visited for OOB. If OOB remains, it starts again at pages already read
and returns their OOB a second time.

Limit OOB in intermediate reads to the pages covered by their data,
as MEMWRITE already does. Leave the final call unchanged so SPI-NAND
can still return additional OOB pages when no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 87ff071afc97..25c59cc7f097 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -769,6 +769,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

