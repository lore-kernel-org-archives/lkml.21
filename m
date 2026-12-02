Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238953;
	b=tt2H5Bm0SAjgxjiAuaa6DEjdvdHq6oybpi/7H5Miu3UvDc4GH+aMX6eJGCqyZbwsWy13
	 vzxvXa43qrpgElIoNGnF5unXpPVTwFYBCDpR8z6VEuGY5/J6xQrO4aalPJUoGNBQLKLia
	 nhzrO2DvW4R5xAxJ6acrLfWJUVu5sXuyeDBKKne14NezI/XlJTPJf0GkSfcIC9tpXWX5/
	 h+BLk7ZzVfdPxo9GeaSEinWbBPDpE1QQGvdJI4Oie3gTyejJWdvDZdFTkqblsjM/y/+aH
	 00rRcZ5sOx2vWwN9A4xpi1WmefKDgT7LFSfDg3brJJJSmC+urU9eCHBWJHC6OZiTVVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vWt8Wq6sCZfdZTOG60bl/SNzd6jsaR4C44erL2SJxiQ=;
	b=zYjt+2tccZNVcRy0riBgNhaq0UrvKktyZB5OZq5vdeYm2YYm7twFj64/L0+gaZgu8cEg
	 UXZUOS/31Ek2PK1W6irVILrBU1WUeDItgPIYkXw9GGQ6RVUdKvD+tdZqd7DtgJbHz0Edb
	 uI66He31aYmvAaCTXanduS5xhZy/h79MbAhyIJD/gTStD15/kewzyOw0vPw8MR+wkOCkv
	 M2VmzCsy29FMnAiRhhs5KMlF5Ac2eKu018fNnAm++JAiv5Xh4Dl3EFc7InB5s/Ts95J2k
	 bZHOH4htqeQ5B0TxoqHCRZo8OFfsQltL19znQuYiVedeKCFm54bzYwrlhXltIeTnNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvbjjpQM;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F9A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvbjjpQM
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so5648007a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238952; x=1796843752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWt8Wq6sCZfdZTOG60bl/SNzd6jsaR4C44erL2SJxiQ=;
        b=lvbjjpQM3LT1tjaeJqtDT4LI0hk49xdEpXbIyl0RauG4ffCIERGFtFwwES98Avog9Y
         VPcTD70ibRPMQbjIwjkRHflIzRRD8oV3Pdg4qf777/F/JKp/Q+u5ki6nOVZVxxmNsqlC
         6i1gSFFGr75CrA+kTlO2leyzeVzFvdkK7usrTKFo+yqdM7zq/XOcIl3g2QJFmnl8B0x6
         Mk3CPLW6V8gjUSuSV1atSGwuFhiU7UMifDg+yfu4Jw25i1TD0BBqcSYZHZ++p7vE5YnK
         jZP/zGcOB6VpYEhPhSeudkPJdsLbcAdOEOvKXpYG+fKjAyRbPbsPcajfT/TIhASa+Pnc
         QwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238952; x=1796843752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWt8Wq6sCZfdZTOG60bl/SNzd6jsaR4C44erL2SJxiQ=;
        b=DewZLXzXZsWZ2YLFzwPZbIDUbcq7IIZqg7YHkT1HSw3AizRJo6E+4lZkdjvc9kF8Gt
         JZ6rXUUJP3sPnKJbc6GhP4AUuW4xRYt+MTSEfI0RlgCuKHMiJLQfn3XfhfXZafTWDOpu
         ksxIzPzrCRoC8kZQymMbD+grzEyFMpiDBIZVohwV1S3V9GIPlUao3Iv8kY8dSwtf/Cqp
         QTjt8ii/6/3hZnQDrRp2m1LpXVV+WM4nJW5AaH6Meh2ICu3kgohZCk9w8GFLQKnHVioY
         S6W9nPWuGrwmMS7y1IUcGMEdJ1yzsA9d7X6KVN3cn/g667WNkO2J3TD74YOmWrN9EIK/
         2Kdw==
X-Forwarded-Encrypted: i=1; AL+hErF6U0c45UlFIXmzHeZN7rDAnjiP0QIzlCu5RU4WNzjAVJzuK49WjW/8yihfeV2yQ8YATxVQHeJDjE3rw9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f8S1Aqoge2lRV3gmsKKCwat01w3WsST8xab+HFJHnlD7RzBQG
	zYoiPauWR/m7QqPfDL60YO9k/R7W9VvW/ZBpoJe83OhM/DwmWWgpX58=
X-Gm-Gg: AZFdTZdFlbnSzhfZVa2mXDuxnmX2apSTzvD0SlxO6PBnS80EydJDEFZ0kiooZiOtRws
	gXJqjaTCf1WCauTlpCY+S0EA3kWvnMp9RKih54fGLtEoaair0841Lk3ix0wRAIui1heVP7tTKDQ
	pFaglL7plBiWnff6nCtYVqYDfS8sbLEtcgBr29eLCDXdCqpNeIKcrcWGedLK6nI48z4TUYNO6KE
	gwjGFnMxtRw472zvu96y8/XVqIxc3j6bTbehe1r/kYuR2wBmCGuueklpSMPQ8Zf6tGtss3BFSTX
	JePS7oDg2CcihhWJbhnTHqlejr6B10cS9Wu7XlYSWgc39FmQKYRkoC4hILn5LqvLGVNVlglbFG8
	+GvppAsrH4ZVKAPHnRSlLVVuFNyQ4q5Gl+Du6vt2dZ/e+Kf3+wfL3GxSt7riOSdNKPeWK8PJDMr
	NZCqegFrQcspeR3fg4sdC2c5oBHJpfTK97VCNbFEI3BIUCxWJpIVMvh0U0+QmTmJpJ1adr6wwSg
	a2kugqkMuBwvwzV4ouJKCNAivkgEvljn1GDglX4JnrJpRwEsb76WkCFuMvngmL5vFi/aTlr8R9O
	ukijNjdbwQbB/qxCexw+CLeAT7MZopVQNQrtQG4Bza6cXih0iIVw+zExDJHGEUK/RQrEFa0LwEV
	toqnSSbcyYbtXJA==
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr35968913a91.14.1796238951848;
        Wed, 02 Dec 2026 11:15:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm433477a91.15.2026.12.02.11.15.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:15:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: qcom: llcc-qcom: Unregister the EDAC device on unbind
Date: Thu,  3 Dec 2026 03:15:46 +0800
Message-ID: <20261202233909.fe2f84b3eae2.llcc-edac@gmail.com>
X-Mailer: git-send-email 2.50.1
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

qcom_llcc_probe() registers the qcom_llcc_edac platform device but
keeps the returned pointer only in a local variable. Nothing unregisters
the child when the LLCC driver is unbound.

The child's platform data contains pointers to the LLCC device's
managed regmaps. Those are freed on unbind while the EDAC device
remains bound, so its polling work or interrupt handler can access
freed memory. The remaining child also prevents its replacement from
being registered on a subsequent bind.

Add a devres action immediately after registering the EDAC device.
This unregisters the child before the older regmap resources are
released, and also handles failure to allocate the action.

Fixes: c081f3060fab ("soc: qcom: Add support to register LLCC EDAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on Qualcomm for-next as merged in next-20261201.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched objects built without warnings.
Both CONFIG_QCOM_LLCC=y and =m were checked.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/soc/qcom/llcc-qcom.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
index 166ad2e996f745c97655d4e92e4e034f8771f202..37baaeec55246b187ef498ff0fbbe4bc90434334 100644
--- a/drivers/soc/qcom/llcc-qcom.c
+++ b/drivers/soc/qcom/llcc-qcom.c
@@ -5749,6 +5749,11 @@ static struct regmap *qcom_llcc_init_mmio(struct platform_device *pdev, u8 index
 	return devm_regmap_init_mmio(&pdev->dev, base, &llcc_regmap_config);
 }
 
+static void qcom_llcc_unregister_edac(void *data)
+{
+	platform_device_unregister(data);
+}
+
 static int qcom_llcc_probe(struct platform_device *pdev)
 {
 	u32 num_banks;
@@ -5889,8 +5894,14 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 		llcc_edac = platform_device_register_data(&pdev->dev,
 						"qcom_llcc_edac", -1, drv_data,
 						sizeof(*drv_data));
-		if (IS_ERR(llcc_edac))
+		if (IS_ERR(llcc_edac)) {
 			dev_err(dev, "Failed to register LLCC EDAC driver\n");
+		} else {
+			ret = devm_add_action_or_reset(dev, qcom_llcc_unregister_edac,
+						       llcc_edac);
+			if (ret)
+				goto err;
+		}
 	}
 
 	platform_set_drvdata(pdev, drv_data);

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
