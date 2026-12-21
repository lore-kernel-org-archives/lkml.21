Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897379;
	b=aC02dkQ5lC5aX3a+A5YpALzE+wsmtDOw83YfN6amQvBcCse3aMblUesBPqObyjCpb/RP
	 snrAKXaCr396tK0Tjy8QhGRTNaYkdrwbzAo1pl9fnDC4X7CxsVRrrZM7roWMHl/phypBH
	 IgMN7aXtIZo9bwTuwTeHDjHWUqcP1p6og/ANbE57dPQgfdKJFHZEnpwE+WwD4WbJ/u7sv
	 5hRkBtDCL/eoyEM5IJck0Q7O/jz8aJN0ydfrxhgz/nZkjzdozxYqdlq2EGxLhTH/+p16n
	 CPKxKTH4Niv7dth2zmflyxIkZppHd6aSE3xn/oRwe1SihxWcJEb18pI2E/cugJyVHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cen7euwG7DNQYtzRCQNBtweUDBIn/yEeca4pkqSxsuY=;
	b=FXWMoqSu6CQ+h+4bR9+1s5v7Eh4el1yxW5MVnoT7IRJ6TLktVYItZP8fjAh0KU5vhnJK
	 ScECTnv2hCDQ4ecMS8nPQ20dnOoETFukrXQKAUJB2z2LKTdg8psp3C2te5sDu2AXqQlI6
	 46GlAMjn6v1Mbw7eJIf/8mGkIEmB2UvrBzIE9EE72KrFcx5gtOXdDBIsNzP6zPNI2iZxe
	 UqH1kbRs6FjLLxsJXukzrFD7EtCs3kmg0QSMM/ciWL+jA5IfXNsxTFYX+J7uxhUG645rF
	 euwAymcZImX9xwYXlOJQNNIGldB2vlFAnqIwbvwnAN5vPQx/RTCK4xTPyBDPvyfO6fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvRJAPDT;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4679D606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4679D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvRJAPDT
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85a5455bd3cso137600a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897378; x=1798502178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cen7euwG7DNQYtzRCQNBtweUDBIn/yEeca4pkqSxsuY=;
        b=pvRJAPDT6o5fNiFnRH491fMK5XdEwtvMws+IJeKga/gAq9puKwO1BitpUdjHzEFRJR
         qNSbs8Fql9MTqBsctpbG6ZxN/XsDQY3c1YYMzsHlJuXpIjogc8vZP7/WZUufK2bbv2ds
         iegasxAo3/oNb+09oRnhdS7R+OiHq9AXKBshoQwa0hQ9a4P/n0kv1lrNnU3TWNPjw2e4
         txza/1cIwEXRH996Sfq5lS1RhID90JdeU1spSzQOm7K9dQIA836caU9B9EATz6CROevd
         2bQOnirh1nvYXFRqTGA7Vyk2f/qCIW119aIo28VMPNmokn1HTLtLF2/fgaqERbsa05vs
         imow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897378; x=1798502178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cen7euwG7DNQYtzRCQNBtweUDBIn/yEeca4pkqSxsuY=;
        b=GUmaLIgyUsvCdGZotIxiYC5nhTUn1YAxwD7Yi2kQmogGkeTLllPHr+CN1eb077W0ul
         OkEC82FFJihEldBLjknDoJpIPnIXBAZdJjsxzKjSb1320taVzDaFvTUrBP8Wm6ZeUrCb
         MuOv6KLOf1/wHPEOJr6dsW3glyjCrEjOSyOYZmekIGPTWg75NyQjxPPC6WIWVOaiY2LJ
         8FwydQkMsO7ShJ2GI6e7I1n2wHX+CI/n26EfHFUZIjTbzh7sfqzqnI2gaNMNVAt9OJjh
         oPFkHxK/WsfbqQ5qhwCg66F/Pb6B6/cCRQ/fQQGzTdjytaeLV3AtxmRtk2yQifWccN5m
         kbGQ==
X-Forwarded-Encrypted: i=1; AL+hErEGtXDN9ZT2e8UQu6TwkBvoZliGDxIhAH312xVM4V2JAwY6w0TfY/TpWjaN+lsHNNqwYKQMruLz/K4pDYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTB2FQaek/14EA2ExjWt9ikczvMELOQggh54fpnTTTDvTHs/ef
	7E2RNv1uRIBYTp+4kg3sANORAh9Sr+L/fveeWTXE2hG86ZF56TBYn8cj
X-Gm-Gg: AZFdTZc0YnL9W3OBAqEFq42n5wfrLwFqlbU7AD2ejYRN3kSR/LmM3mHKVPkM9OGhayv
	wISwb5q+ukwDVe/W354zzDW8UqeLXKKeJwcoHfJxyZHzCDoEbUzgGevNwxAyZOcXIQmq78R9AEM
	F4jaBUL+DSzWIzhn6AG9voadSgc3Qx58eURV6nYpLssGPMw6tyw8lBwN/kMnw4k4S8DJn63bv7T
	1Ny6uwFWtnJetRg79jyBYVA2ox/3Dxn0+aXsOVE5GAKLbT2yVuKHsU9VHkQyV6Ab6WLYqjnBtlu
	NCCIHDSNCxXOwgTIFQJiqanUFnxCfj+xtq+Z4NRBZ6VeytPeCxi+isLFNnkx821H3DSxnUYOLUc
	N3P5F3f5DnZbRsyxGE7JSP9zDbKZIVNcSV2nsCGB1RkPerCROXrKlEkwyxZNYbMMkmWegrAkxKM
	S4L4pu9MyrgstaCX1ubl6wfUc5Vh6ZMCmjmteBe1Azhfqq3gV45HtW5d5KYpgNLap3VdZqurICZ
	+coG3LRAzuUAAqqZYARRf1HcP0NGI2ShmaxMw4LObhUbChDgATfyQru5p1PAuXqGELY+elvp61l
	9NHEcq1ddpS7n0tMFilwtloZ+tzwH60OCEjFauvmy+bPekGXaYWcG4qUckZ3GMxdKgQKsF86tx3
	FWvCkO+CPOg6CikIZX23M1gGAgG66HJMu4x6octY=
X-Received: by 2002:a05:6820:607:b0:6f7:c0ec:1a66 with SMTP id 006d021491bc7-73ac45c5cf5mr291322eaf.29.1797897378162;
        Mon, 21 Dec 2026 15:56:18 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm6565976eaf.2.2026.12.21.15.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:17 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tpm: tpm_i2c_infineon: Fix locality leak on registration failure
Date: Mon, 21 Dec 2026 23:56:09 +0000
Message-ID: <20261221235609.1020626-1-bailuyao1997@gmail.com>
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

tpm_tis_i2c_init() claims locality 0 with request_locality() and gives
it up again on the out_release path when a later step fails. The result
of tpm_chip_register() is returned directly, though. If the
registration fails, for example because the TPM does not accept the
first command, the probe fails with locality 0 still active in the TPM.
It stays active until some later probe of the device: the driver has
no relinquish_locality callback that the TPM core could call, and
remove() does not run after a failed probe.

Go to out_release when tpm_chip_register() fails.

This was found with an experimental script that looks for probe
functions that return the result of their last registration call
directly although an earlier failure path in the same function releases
a resource. We wrote it for a research project that turns review
feedback on earlier kernel patches into search rules. The hit was then
checked by an AI code review agent, and I confirmed it by reading the
code.

I have no Infineon I2C TPM. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an I2C
adapter without hardware. The device on it answers TPM_ACCESS and
TPM_DID_VID like an SLB 9645 but never reports commandReady in TPM_STS,
so the unmodified driver claims the locality, recognises the chip, and
tpm_chip_register() fails ("A TPM error (-62) occurred attempting to
determine the timeouts"). Without this patch the driver does not write
activeLocality to TPM_ACCESS, and locality 0 is still active after the
failed probe. With this patch it is given up before the probe returns.
Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/char/tpm/tpm_i2c_infineon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/char/tpm/tpm_i2c_infineon.c b/drivers/char/tpm/tpm_i2c_infineon.c
index fffa235068df..55b9e52059d5 100644
--- a/drivers/char/tpm/tpm_i2c_infineon.c
+++ b/drivers/char/tpm/tpm_i2c_infineon.c
@@ -655,7 +655,11 @@ static int tpm_tis_i2c_init(struct device *dev)
 
 	tpm_dev.chip = chip;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto out_release;
+
+	return 0;
 out_release:
 	release_locality(chip, tpm_dev.locality, 1);
 	tpm_dev.client = NULL;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

