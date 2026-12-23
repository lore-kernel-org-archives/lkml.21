Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043469;
	b=dXn0OJtju8xPxJ7SKwZT65D8QdpWLMfcJRVor7mptPVkyo44CXpeYP9ST5lTVr7s7aVU
	 NSNgTq/1mfQJhQ9IwaDKN1p7GHVGapYr77I3P+ZJfSYnvvBvSg4E9acAdkMvp21PMamu8
	 iW4XqC6GrksLwYNcSjnyXzGcDbMaTxde5HwMcS2rwbT7eWLV/UlSGrBwyj1XlFFEnivAj
	 xgm22QnwqkOxBLJsDsHHEGQu+gjeTbqAa9wGydXtg4nLHVjnVWPTdo2DDxdCQgnNMHNFr
	 CjPGAfpxXJr07d1CxixTcdSDeswlmNjqtoo03uGbHtVzDP0ejp68iygUHTbeQG+Yu6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
	b=lXENSra03SfvS6/a+zee5GJwpTTXss2K7GdMESIQ1YAFONh55LEhMXi2c/gJltXdCTf8
	 qeMtVRUkqC6+IxO9lp7zBGfiyy+eLBaR2vMsQtlynqucn9qjlCrlEIzfG0Hpv8Pe244XL
	 MosE/k0nIb92TjsCBitnuzJt6/Mp1Bhg1ue+3j6cTlkfz4txFZk/T8bLfGi+3JrwGUEAh
	 Ixe169A4TQuaBXaEb7O19F31kGtzyNaZeUPzD3O99M33RG/K92vllfoL7XS4PbXfDONen
	 eZdu9BLRyZs4m1QFaCTF3YkZE3pus5vkyHo01JDjDTFKChkUYW9mKmCwxsCKOOevsKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUgpiZvs;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E864606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E864606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUgpiZvs
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-732af8e9c59so1045770eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043467; x=1798648267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
        b=fUgpiZvs7y5+ugl9SmzpNgfM+oipqHdss6prEgd5t3Um8lwrtD4rRn+dzNY7LOKl1g
         xKNIvgjNZYZVsll0doH/gNPz3Sw4CEa6Po6Zja6+eI2YHJMvWTz9SVoLd6s0kD9r+hxB
         8yp2ArJG1SObY++nmLFoGx3wA/Y6BvZN9iUBQ9qSkSA5ZXn2j9DmzCv2LxggWIQTBF9k
         p65HCGA4dNGyGwQltBUaDw2etnb5mmgZgZ9KZV0QVMVNEMe9ojvRxiGdNKZ22M3Gg+n3
         YvfDHuY+yK0EuL77p0GYhJIBrLa00M3fPdVdg/72xGTk54AbhuCokjTmwLN98qsCk9Qq
         2K5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043467; x=1798648267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
        b=FhZVPp2zhaPPvcGYLveQ9HkNDoFpIKYcAFEks4jyetFfUP8FwJsEFNY+a1PE2sQAdF
         J1gqwck/aebfv8uzCkdKjdLBD5BwAV4aD5dGLAKmqnHZS6VyhWKmPzFlr3dWofCoHhH7
         x3JbcvbP8xNEQU/Fw3J/5GU7YdbiAn7TGtM9P/UuiH56FmA/JtWn/yYZUjtJB4SyXBvr
         aurc3OkCfKyIv6bnHmKrJBe69iSXK0t0sf+Dxtr7+sJJW+bvzGupDFQLcbLUKBD2DOKw
         IS1MnSRTMZQWewCNq+T7BR2O7pJ8ivQo22rSNHWrYuVybeEHPOjKVWRCxeF21aSGWyaa
         UO/w==
X-Forwarded-Encrypted: i=1; AL+hErG1Ien3nm6za2ZFsLvK6/2qrCDVFb+3T5KUQIxLMi4myDNMJ3f1B5KRxXTpQIXQPcgmtlhc5XGVVAmi+VY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFena1pP6j6UR2yxR5PEAJeaUx6g1P8Hecmq6NjQ5q0/B/j8/mq
	JswtAsD2plc7GdASuVVdJFriFnpmXZdQt2i2UD4rwOnq6y7zU19U/UHR
X-Gm-Gg: AZFdTZfateTz/dWog+4uTtmIaFNVatxXg+4VFLpAfAenyK35FWqtaWW8PAl37d9H7/P
	SI7c8KUlXRle0m2qvAwIfMBR9obBgHlycTsx7eF1qXGl7XlyIZEnsucUnEHAlb1BoEL8MYy0ncg
	xiZtA0Z7RHROKRy6IXBhqZcbbekLOtyvGWQwZxczhdsvIp2Y5csMQQ31nYhX/mrzBjlrkWyMKah
	XFywP0iSKrsExWEU4R/knG2NiLsDHWwqj03CFW75Bc+9xfnZC0iuFualY3yz7MG1zH2fTu598yi
	QqUadWaKd3ycsiJbwDWycuMMjh0mgpTDMvF1NDJcg9NwLMkU3I4hQi20gyaXLkrtW0q/156aK2s
	KG2LuM17w/gDHseWOWDC9eqZ+gSYdvW+VCvh23Cs+kh2X3Vd5B0+Ubr2AgE71VwNKYZyfUbuLbc
	ARLn93HBMaJHRcB7v9AaYrZTvzHb7KJ3mSVSQBl/XPXuBN5DSyE2pKV1yBR+/BV0IMGm+dkwgVr
	pLoPz3GiHc1Q8mdYyJeq7GcMYpocFzlu/mjQYXAd4B1U+t5oKbv0CIbLADv36jBRNbhlCqCMEn+
	yxQAXOdlI4Ycxl+FQpEqFYPfwkTsm/ZWlNrzfObC1T2FhY76mtDUmXgCVwHy+9/wYW6mTRRtcPw
	DLgjGPPwy2AStvWMSeAyG8yJzdobfIF+P5dzg1x758VCx9FpGJj7rfmPLIcS+
X-Received: by 2002:a05:6820:60c:b0:71c:560e:a6fa with SMTP id 006d021491bc7-73abcd62920mr4926649eaf.1.1798043467355;
        Wed, 23 Dec 2026 08:31:07 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm14546465a34.6.2026.12.23.08.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:06 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtkuart: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:31:03 +0000
Message-ID: <20261223163103.3461244-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the port
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with the driver bound to a software serial port that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all returned -EINTR without this patch, with the port closed
before the answer arrived. With it all 5 waited for the answer and
returned 0.

Fixes: 7237c4c9ec92 ("Bluetooth: mediatek: Add protocol support for MediaTek serial devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtkuart.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index 00c43cb6aedc..19e8cb426c26 100644
--- a/drivers/bluetooth/btmtkuart.c
+++ b/drivers/bluetooth/btmtkuart.c
@@ -136,12 +136,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKUART_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKUART_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

