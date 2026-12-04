Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423227;
	b=34eVbf3VtEY16Sn+Crc23BzyMBDlb6xrV+2UOTZRfCsSeptPRCxMMMq/F1L+7lQRFCxD
	 8QKQhEZrsnGhnhNjl1t0iPQVvKl9OZSqndgw+/ucEWI4ihH3pyFCWCh1WrOju38PNec3r
	 ayDd9nNhB/x0I0XWveaZ4TSuq14n77TnJKT2UEU6GO0UenTPTdmpUh45dNSM9iKSbrBxi
	 g7/uXAEA02wqovpier3TOovSSQIAjo2blGozJ3JBklpUdix2nCW93Eja4N3m93a8nvkQI
	 OOOrUYm3q2tcFfUpHsV4qJ7HQRMc4qgHoTZCOVPm0GuoPDpM1unB37LpC5XaB2g62GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
	b=xHs2SQfemv/egI8EFNyMsIuukgRxs8nfZI6Au3ZiJGHdFHxBICGUdc/86bEe9D1az3UP
	 pADtiVnZYjtFeOSmE+v8TpAcL6Ucn0RlgjyOm4tSF3nIKRS20HFP7RfL9I4RmhMdwd0ql
	 Hj1NoNetaUAHpA78n8Dobjey1u5VHXd7hJrbv9IRELhka0CZImZvRHrM3cEqCDAISbs/q
	 BkLEcsH5szOUCrNja/zI9VFDFUT+Vh5eLurVvL+pxW9YVncT3RrayTug6/9wn8srL+zgv
	 Vq4B4GXv9Ts04aOCYF5JhmOSkwyE9WUU1BLD85zn9TsAvwByeVt3I1H9h/a9KiH3BSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlN3aq4;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E23D606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E23D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlN3aq4
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-475920b9ca2so543499fac.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423225; x=1797028025; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
        b=rIlN3aq4ivK4HCfgr1fvn4abI97mD6kgOq48tncUBbqB70S51n6S0mkskmXT/Xo7pF
         M+Z+skRftkG3xkrztrSbcg3PCRBk0p6dRQlvbhk7deAsVNj4AqfA27EtqcmwdjiHVsKW
         cn0J1qb2/076Ds8xUMwpFqcew+Tfq1x4Nhis3hXq9chMwT4hLqGEcZWicQ9o6UpcBBN+
         eMgyOYOBVEWXjUlnHpmstCycvAHgzVKyUmn7ahhHiAsfvtYsbcgVlr0hjlTlK3HZVZZQ
         eVI8kY533ImVv6IcGWQ0IatOJO1zQQqJ5WFA8h2N6O5nxhprR0sjirJAPh3FuX6/q7UQ
         DLYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423225; x=1797028025;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
        b=iGmq9cHCyr0VZmjd7hunzkRlUJVAzIpHz3GowNKdUnYYaEH/7cYYPRQgTi+A2xLdCT
         mdBw7CVBtF32Noa2It/YgvDa5HLx2JRr6k+f/TO+WqiqFgDRQxYFSIL2ObTyNAbRXzQu
         UfSfaILPCHdOdnLw2XtqVTTnZD/JCneCoU9gxeGGeYLSZYBuso922xAIe5jJDY5ikdSD
         Rm0iBBm/j7nWZ3pxG7MDIB4MvV6CeAkwy57Xn/NACVmC86ZsB2vOVWoxYXhH66KWB3QX
         xd3UnyZ/GwIEBOAaB3vg6yNSZYPKksflySUiH4nXSZuhxLQnHSrEw3Qynx3n2EMEEjLk
         32rQ==
X-Forwarded-Encrypted: i=1; AL+hErF2xNhOAjt3w4HOfqPk6r/nUVISelskGorAU4F1g88qUV2swXpki6OJiyOefe02bEnx6/XUZ6rtUyO437g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTo3ayEwsxI3KazVLKfLfAgCz0XM+ZOK4mk7Iuz+XsQd5375h0
	lZ/jOpVQxA7rdHEttvzGZFZrclGlipQxQra6kDrlBa6LHKu46FoIk8lO
X-Gm-Gg: AZFdTZcEw69l4gAW0SCMbQ+0pxR17pmSKKvMnaHoG6vhV/0K2EVAiDVg25BEBFw2Hq7
	3rJ2ttLIb+6Asz/VdeFwR9cHqpR0Cud6JiUiGbtqLkoBtfuKLr3/LfozPQMlpFChvY8GVF0Qopm
	CpJ2SmybGrW44OP3n1lhYp76RPL0YQ/Tz5Mp1l3nTSuxWtGqtsteekaE7hbCN/gZiEG/FO9BhAD
	wP3q/nm4/F7IRQoxyCpsQylyol0TBred3XwRa5rvDaMVff5tEQV8rFCCMDpF1wb/8Zdyay9Endd
	7KIfGcnHxwBJfDAIJRwD4HgscGAcBLAt+Yl1HlNULS5rOjmStTaNiWTLTvBNe06zgztiKVUZQjw
	IX++vI3YZ1d5y8MEBCgmwIDcDl/83P34inXJT8g1ESP7/40RQ0y3bClcVDwBheoy9yjJG2jzVIi
	uF8K9XQ1vA5vPgMq+YExNqfoejnBG9YNRRDlz3VsT95wzeATt1i0l1OyTwku/ciYJf+rkCJnNN3
	Me8GhvFUebR6Y5TxmcFnx6k8oTuny/ew4fa+dcmgTq2CU0PxcHSJ2h2BMWNNAIEmNY+nhpQnnXp
	agjV8TOfGElAsRPAWsPiHiWUgT21/fEyKxZsjEV0sDWgvPw64mtWSplbwwHu+j3L2XQee5FP8cj
	Lt05EHPlJa1OBvRGIG+O5temZSgEU0gQjRqpbWCrlu17WI1RDf5BOATMntsQ8xZRVT5QUl3v2a4
	kppfz7HPymCBeSi85LJ9hya2zQj2502mQTsbi5Fp32nbrQ2VIG8b0yL1Y=
X-Received: by 2002:a05:6808:1383:b0:571:3ee4:9a89 with SMTP id 5614622812f47-57f207adab8mr4107581b6e.26.1796423225280;
        Fri, 04 Dec 2026 14:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65fed6sm2407306b6e.4.2026.12.04.14.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:26:58 -0700
Subject: [PATCH v2] mtd: rawnand: r852: disable the engine when card
 registration fails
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
Message-Id: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOTQ6CMBCFr0K6dpQ2FIgr72FYtGWAMVJMWxBDu
 LstnsBkMsmbn++9jXl0hJ5ds405XMjTZKMQp4yZQdkegdqomchFyXleg5/1SAFcLQU47MkHp0J
 8gtm+ybawcJCmMtgVWqoqZxH0ctjRepjcm5+OlAeakMjpQiuPoJ2yZkijMbQXq2xsuIa0H6LN5
 D5HyoUnzl+BYnFAWWgUppTCiFs/KnqezTSyZt/3L+Lzb0sGAQAA
X-Change-ID: 20261108-submit-r852-registration-unwind-v1-5c7cef4b5a70
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 David Woodhouse <David.Woodhouse@intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

r852_register_nand_device() enables the NAND engine before scanning and
registering the card. If sm_register_device() or device_create_file()
fails, the error path leaves the engine enabled while card_registered
remains clear.

A subsequent removal work item sees no registered card and skips
unregistration. The device removal path also returns immediately from
r852_unregister_nand_device() in this state, so neither path disables
the engine.

Disable the engine in the common registration-failure path after any
required NAND cleanup.

Fixes: 67e054e91924 ("mtd: nand: Add driver for Ricoh xD/SmartMedia reader")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-204169@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase the registration error path on the accepted card-detection fix.
- Link to v1: https://patch.msgid.link/20261108-submit-r852-registration-unwind-v1-v1-1-e54be2c652c2@gmail.com
---
 drivers/mtd/nand/raw/r852.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/nand/raw/r852.c b/drivers/mtd/nand/raw/r852.c
index 4d95795e1c3a..84d9c60d7909 100644
--- a/drivers/mtd/nand/raw/r852.c
+++ b/drivers/mtd/nand/raw/r852.c
@@ -655,6 +655,7 @@ static int r852_register_nand_device(struct r852_device *dev)
 	WARN_ON(mtd_device_unregister(nand_to_mtd(dev->chip)));
 	nand_cleanup(dev->chip);
 error1:
+	r852_engine_disable(dev);
 	/* Force card redetect */
 	spin_lock_irqsave(&dev->irqlock, flags);
 	if (!dev->card_unstable)

---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261108-submit-r852-registration-unwind-v1-5c7cef4b5a70

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

