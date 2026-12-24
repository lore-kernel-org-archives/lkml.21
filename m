Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139656;
	b=WfDZOkuEXX4bNpZkd3ZIjBEjGBDlzfj/KnXLPDqr63pHF2aouAI0maDnJv4CZYyYdpgk
	 5gHsmV0RewnQJyfC85lp8JdxKqou5v/3pDZsy7o8BxCwlMjEXRzoovYskSJsvX8zWYAiM
	 TMnGcvr+ZKdPmu7E6hJo62AKixGxdPHS5YsZMMZ6rEKTb1E7ohe0j5oLBG/bKeOzDSXY3
	 QzMaa/7ZOD26nN4tCp5nkTi/HrvaAeXgZhDvihReZl0wFHaIB95Gq8/phBem1ee1IDOCd
	 XTzO1Eu9Gf/c1xo6TWwLbj8k8kjG5eVkNLFUOJM7Excn3YGYMYgw5WrWoZz2l3LwRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
	b=ZwlgGR+WsMP1rBE4SheESZ9DjNT3aAcidhAywz1zVaDKeIEfCZjTXY2Plwa4eP4U7Jy9
	 zsOm8+eu7r23jPZkghFE1Xc5MJ5A/YUHBFjkMaV7S6MlqBSbyjY7rL1HoiMayD7Ki3n4+
	 eu+SgMHd5JFco9l8pTg0Iy0tPHUePdM5kjwFUhnFbCHuj/LEtQOjO69pLfLOZyO2XH64r
	 hSh+XWow1dqjXf7B5ymwov84ageE+5FnJf/qZDqRkY/zslrDQQUsM0fEpG9PCVqdhX04N
	 UFcPl6/cER+x0MigryOSg1DdnhaGgYMkPWiHt7WNXYdqO8dCFT0unft66P9llYAHJPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igjLArpE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBF8606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igjLArpE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso22576765e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139654; x=1798744454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=igjLArpE/UkM32KbhNdzXawelFdAD8kvvfUJxmVBHCms/97DO8Pr2ha4r9R3ti0xYc
         Rpq9YowcNnxJOrgfFpVF7sHXHANmvpoiAuxv4IRGTuFFzvsoSW5W42xykZXu4Vg7jRMv
         JpiqrRPmj3Xu+s/jLQabUVkVuZZWqIGBqqzB2EKLnBUkyMPyFQl7kW9Yea3iSAV4oWh2
         w7FGsiNRrogF3P+JiyoTYEX89z57jamG9PUfsLTC4cOZTY1a4+Oi75fI68DqFBSCmqYu
         qSt9C0jWKxsN8H0BbQSp1H7KgAD04N+Rv7NMRDeTeof+QNAm1o9D9fkKKrhGojrOY+ww
         rd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139654; x=1798744454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=0BJX+j3bSnNARbnHXNZfva9xKrCuL2wrAcBZBHWnilBajKU9/396oZ2+FJaIKAumZN
         /4QE1nXyRCpa+AruW9YVxuKOrtcZT1mO8nuj6pW4fN2wa+Mv3Fe186f8DGNFNnbN+b7T
         KKDSMIMyqGMX6fluv9x1+hKDKoCVrCf68SeLTxWANtZrSEbpM2CAzVyPG+6CqUEF1SVZ
         rOp1lsSB+eR3gZckJ++WXf4pH/QdTKMKxBh4fI2jGKT6midc5ljYMCi4aoV/ZzRHx+YG
         8I7RZLyt8E+a7sACweA17U9wN9+DMCiHWhjhRrV5MvHipMdsB1zLuLvux1xMbmGczXn1
         Xnxw==
X-Forwarded-Encrypted: i=1; AL+hErHJ7iDiC99NvnPGUzd8PmxDiF3s9ZjmPOguNPHjBDjjYwcyRIZIautY89mUQwSoHHL/BbKi/1ZZLzFdbk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+v7A6hSBwW1wScF0s3xgcH7tY3gI3oL+eTKPvlf3hyV486Ee1
	6/42JttdzZM72mo8Ulsqnjll+rqefCYSTiU+6gTBXP+CIFIm7+FhGLM=
X-Gm-Gg: AZFdTZdv7UewbhICikl6G9TSIscM955/sf1SW1Kg/ei9fENoMeVDtMo75zKi1JCP6IU
	h/4lLDJ1V8/icNcD66QVt0ArXrLb+ouQlbf9vPNwU28Gmpgd6Axw7Mr0iEMRlSQkD5d2IpC248q
	FqyYsiBtjrRWP4bRRwKBsYlp6Ruxn73oygPkBKe2EKC6yjr3lqImfK9gVZTLgJ68Qw9pTOfSBUJ
	dDgOoua5xKN2P2twgP60CdB5aMkN0fZ42Skfy/Q63/Eh26+R1TdF37k5//A23ImNPXLDBIYjyS/
	RXp1mg7a3Es8xCFqcKM32DflhCEfCrsAFk9bxaddiguuUrb6fLiuMd1r547bjzINYKOZG6x0UyM
	ZdaL1/BQZvdg7P3GnYNd5iYtjMO0R8LdBqgG8fdQQTSeC5jest+2VxIdm9D5oHAK+IGY/vMsmuY
	9jG/X9he18LDbI7vYy7b8qsl5u/cM+WJkEV/lV5yaiVUmm8bF0q+kYkiHXW8g7zOd26y78Nrplm
	FgT8aXvQ8MBHlo0CwgGJ6JjlXZUVEYrLw5/N9u7dGrh8V3fquhvd3lcX+yzKdCkugxth1ppbLP9
	mr1GK2SE+X2n0MpbU9OVUS+u8bE4DygSv7Tf76SDbQjgLBT8RNBMiXJcFXGK3ofIRny8fNgbjoU
	yF9cXCfUtwRzb+J8708qMMCV4QFc3fs+PAq1mtMBcX/Bj+LlwdNO0ZDqa7CFmCrZKgQnBitRIJj
	qjLFZMdYfI2RQP+MkDotbsogoX9CpCkM3s
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr181250155e9.6.1798139654029;
        Thu, 24 Dec 2026 11:14:14 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm237877955e9.0.2026.12.24.11.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:13 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Andre Eikmeyer <dev@deq.rocks>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Select the PCIe core before the mask read at resume
Date: Thu, 24 Dec 2026 20:14:11 +0100
Message-ID: <20261224191411.2522142-1-dnlbtz@gmail.com>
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

brcmf_pcie_pm_leave_D3() reads the interrupt mask of the PCIe core to
decide whether the firmware still runs, and takes the hot resume path
if the mask is not 0. The read goes through the BAR0 window, which the
function does not set; the hot resume path selects the PCIe core only
after the read. After a hibernation on a MacBookPro14,3 (BCM43602) the
window points at 0x18001000, the D11 core, when .restore runs; a read
through it returns all ones, and the driver sends the D0 inform
mailbox message to a chip that has lost its firmware. The restore did
not complete. In the one run that left a log, the NMI watchdog
reported a hard lockup of a CPU waiting for the PCI config lock; the
machine booted afresh and the image was lost.

Select the PCIe core before the read. The mask then reads 0, and the
existing remove and probe loads the firmware again. Treating all ones
as not running is not enough: with .restore always taking the remove
and probe path, without the selection, the image was lost in 3 of 3
hibernations as well. For PCIe cores of revision 64 and later the
read uses a fixed offset in BAR0 and does not depend on the window.

Tested on a MacBookPro14,3 with brcmfmac from master (a79543c10b20)
built against 7.4.0: the image restored in 2 of 2 hibernations, and
Wi-Fi reconnected 4 and 5 s later; without the change the image was
lost (1 of 1). The same line on 7.3.9 and 7.4.0: 2 of 2 and 3 of 3
restored, against 2 of 2 lost without it on that machine and 3 of 3
on a second MacBookPro14,3 (7.4.0). 10 of 10 S3 and 10 of 10 s2idle
cycles on 7.4.0, with a PCI quirk that cuts the chip's power in D3
(sent to linux-pci), reloaded the firmware as before. A hot resume,
with the firmware still running over the sleep, was not tested.

Fixes: 4eb3af7c1df3 ("brcmfmac: Add wowl support for PCIE devices.")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
Andre Eikmeyer's series "wifi: brcmfmac: pcie: S3 suspend and resume
on the T2 Mac chips" (2026-11-07) changes the same function. Its patch
3 takes the remove and probe path when pm_resume_via_firmware(), which
acpi_hibernation_leave() also sets before .restore, so a restore would
go there with the window unset: the case above that lost the image.
With both applied, the selection has to come before that check.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..85e1466 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3098,7 +3098,11 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
-	/* Check if device is still up and running, if so we are ready */
+	/* Check if device is still up and running, if so we are ready.
+	 * The BAR0 window is not known here: after a hibernation it can
+	 * point at another core, where the mask reads all ones.
+	 */
+	brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
 	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
-- 
2.43.0

