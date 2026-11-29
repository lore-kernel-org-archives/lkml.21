Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957934;
	b=tH0F2qE3yTpMv0TIBNZfaBohNDyJVpmvENrJVnQYTi9tnzxG9t72OGFTAVcEsOmghbLk
	 P16LcXxKbFuQFPnsHE6+aAWivKcOsy651wUN6gbR7pnN7ElANDiv5b6Q0Rrd8MfcFrgkl
	 Q3zfPMHxRspNdN8C/RQ6BAC52OGZpt34MFo7PwRwesn5+Crgrk+QLzXS5HI0F/pZkrYm+
	 aaxPhwY6P3WjeGU21qpu12H9DrEhRfv0y7rGQ7kX59+RJo7wFvVALkOj8sfuOpnsoZUQN
	 l2G2LQxg4rUeMHYIs+1UnN3bEW6rOViciZPX1pumlrEHAqktZqt7pOhp8C2w5GaXhFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
	b=sGgWIzy6vdfqznMmTxGSnKYNFPtCnDMqoeU/XW01xTBFjYt+nSR/pifHPaqYXSV3AhT5
	 FdEjihH67kzzWJxg3Bo/O/6jmWJq8z8dTst5JWovMmgFl457yNmYc6rrwQ/PfZoCQvvR2
	 RNsApHu8iov1Ii7Op7qSSc/xS3b7SIm6Nad5oPcDVLzCNnAt2T/beF26kQmQalT4oqNND
	 3Gu/NtiUdGP2Qx/ff8wvRQMzRmhlO3xf3fzIIvwej9AxItqAwtI9glDdUwddBVZaVBdsG
	 AG4EoKY3I//4SdajRdZTAwvkU3ys9lHlfWDTdkXNx+sGCnE1YxSdECq2+/OUiVqBqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOGkNMMp;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3EA606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOGkNMMp
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so16034399eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957933; x=1796562733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
        b=YOGkNMMpbdTmVLVlO/hVQojVj7ZFHZPbZLOGuUuvYhW96NBpb/dlN6RCygR8/fH6a7
         jIpKNEj5YUlfoG8Fs40uHJCRvI20aCLJfRDboAkhwBPnJtASx/EH8qDcak4AdJRd7lJQ
         8UvD0RNxJR/fgJkT//R3GdZXo3aYCInBanCPWbWHrc90KEw78adGkEid9y2hYbFiibhV
         5Rx6p8AgI9AzZEeKlc7UoCdcqQwx4kYnmXmzuq+uFLIWJeuK2bmF63q51JYN9O6LPMvB
         0tsbflDlJCdAClLZOaMPtKpR0T/wdohdw5XQANn7VL7iSPueQIiMAswSAjOHoBJQ2c91
         74Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957933; x=1796562733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
        b=dsjT0hFuFqoKmSVY9CTNkssb8Bd+6kB+0ioqejMT9jjU/Ee6W06E86DfsLvc9Gk/4e
         TqUH1+mIFC3RJDuHhCdoDaSj8EccbXqOw5+OljcBDDzcR+64syyA2g3k3ANEjU6fefPA
         +9lOyf/r/fe9eCOX4RpTpjNhQC4AP0BkVnfLmuFNuSyxHVYWn5fB5tzZCqDq0gMVjHkw
         lDxq+ZHAB3U/S/ODCd/geDBvm/8erVVx3UdU/wtDKIkAIe4QIs+8vY7+4avzbz2uxOSG
         04CKJHdBKOmn9Bp1y3ScqugztGvr+XwswczK5zZBl3oJYCpsgGNm1q3bfuqTsjI7Pvct
         GQfA==
X-Forwarded-Encrypted: i=1; AL+hErFEQPQrlZ/jkk7NFUY7zQvPHdy2BHjeNVGGpa5+Mv6dcVyiO0fwb1rjyuCM4NpX+tyGrLWcfiJudqkNZno=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rTbIcvlFTHqI0RiH3kJEtf3kQa+5zoIpGOGLyw2ry/mU5AoB/
	WmbtG1zhpokUvuzXvP5ntalX0r2o4mkG7hptNcwJZURDODXRkmaB/H20
X-Gm-Gg: AZFdTZcIvBauRKFAAQ0CriR6VRWfAoMThkvjeJkD7O4NfaBMvGcQiC79PiymTo5hjSO
	P69M6hhZSnnzJRS6qzDDskvCK7h30T24K0L/t//t2nloIOtllDIJYKcd4fB/Ln/h0Ohui9uOcrq
	KdV0UucCHgKGkPbzypNAUY2EOny2uK0NvM2zzpRz8dIWPDIzi9uim6POsRLn7gyqmaNciQ1zfPN
	tTTTW17ODjFj2OfuW3HYGvLe530NYbkhg2gsSKlVllVy/twiEbzyKpQ7/fyqgEK0pGTBfIG15b6
	zOTx5lDi2/Nbe0gGzBgmfb0p6vz76T6wBgHaWgskkqkcEqQ1VDh/DSBt+Y4r+j7Xy1B8ZS1Osux
	30/dTsPJOaMOvoiAUnKovQaLD7GLdqSiEp1wlWwyGLUhG75b8Hhsd/ni5Rk3e/kvXObdsE0CzsV
	rypQV43NkiOLuYzQYTfttjzDwflloh1PEaBW8r3h8llw1XCr0Acd2DKA8FEWXFCfQNiScfIOpow
	SIx/CNBv0w3fMz4/X5wv2/R7gJgbcYuo68VxsqHL4YZzMhbgdI9LOLCiDPUQ9uQYfkl2R+2sICY
	blXfwAnd7nt1YGdzD45SX3SUUYVjhhr2YDf4zbGEMhJPF0xlmfwlNw==
X-Received: by 2002:a05:693c:83cf:10b0:386:b526:24d1 with SMTP id 5a478bee46e88-386b52638e1mr21516915eec.9.1795957932888;
        Sun, 29 Nov 2026 05:12:12 -0800 (PST)
Received: from localhost.localdomain ([106.213.83.188])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm155799412eec.3.2026.11.29.05.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:12:12 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: gregkh@linuxfoundation.org,
	andy@kernel.org
Cc: error27@gmail.com,
	dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com,
	himanshu.bakshi478@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5] staging: fbtft: remove unused fbtft_init_dbg()
Date: Sun, 29 Nov 2026 18:41:49 +0530
Message-ID: <20261129131149.37642-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

The fbtft_init_dbg() macro is not being used, so delete it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Dan Carpenter <error27@gmail.com>
Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Changes in v5:
- Rebase on staging-next as requested by Greg KH. 
- Add Reviewed-by tag from Hungyu Lin.

Changes in v4:
- Add Reviewed-by from Andy Shevchenko.

Changes in v3:
- Fix tag formatting as requested by Andy Shevchenko.
- Add revision history and testing details following review feedback.

Testing:
- Built the fbtft driver successfully.
- Verified that fbtft_init_dbg() has no call sites in the kernel tree.
---
 drivers/staging/fbtft/fbtft.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..16459e4e0ba0 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -420,13 +420,6 @@ module_spi_driver(fbtft_driver_spi_driver);
 #define DEBUG_REQUEST_GPIOS_MATCH   BIT(30)
 #define DEBUG_VERIFY_GPIOS          BIT(31)
 
-#define fbtft_init_dbg(dev, format, arg...)                  \
-do {                                                         \
-	if (unlikely((dev)->platform_data &&                 \
-	    (((struct fbtft_platform_data *)(dev)->platform_data)->display.debug & DEBUG_DRIVER_INIT_FUNCTIONS))) \
-		dev_info(dev, format, ##arg);                \
-} while (0)
-
 #define fbtft_par_dbg(level, par, format, arg...)            \
 do {                                                         \
 	if (unlikely((par)->debug & (level)))                    \
-- 
2.56.0

