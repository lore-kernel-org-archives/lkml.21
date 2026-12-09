Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821159;
	b=BNe97jjVVrCtvk9w9d2AsSXKL+d+oi6nHNjUWga2Lv4LuT2hpo0hQqjIYllVRBrTyiaB
	 MP90VPcNgXSU3INKh5AbhxT9OfqS7FzpB5nQTj3/k5dOKD5BCRMy+/CTyCtFXnPee3sad
	 TEtJomT1ijIQBrcXqzwMUtXe6mudm3SQ95dhxm0Jb2yM0EG19k5IHZh1np2NQvASPh2f/
	 aL8tZtGkFZjwqlBabOoiOAT02BEXDxMX6TSh/CTh0mqg3GGJ2hi6DB/PwbKsfSCupO9g3
	 ijuGOtpsGbtg3Nb01LYeiPaMYpmxyIxD1zQ5KALTiyU3ACw2XEwpaGzfarVAsSXwKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
	b=RYROEXYl0MZiDXfPPdz2CtBVxXLKyjGo17Q85Dkd1+9rxWoflUzsmC39vid9zekF2TBV
	 YWh6fzPn1gpzMrYEjQtAHGeE/6EbuHtftJdXHu5gG3liHVkcWw8p0z11iaARNVBXkOmCy
	 AtGbz5J3DL6mSYssKqmIUJnQHYIir5xq9DW5NFCntnJuaTbL3Jej5HWunQTgOpDYp3mRx
	 IPX5kpgP6JIsSx7CCSBMS9wLKm2ac+tw7zG8+6uPUJtv2l/4eM5VzTymJZVELQFiX+16Q
	 Tx9k9oJbAcgPqHurAttoADEA5C87XhMAGsu5UHE0Zw0S70w2DZh+2SldaoBRL9xkRoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pLwKNZGi;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBA8606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pLwKNZGi
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso5819455e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821158; x=1797425958; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
        b=pLwKNZGiUS+vpjAnBJPtC1FuSr/sSuV7HIo83YOyhItW6HRzF8yY2G9+6aPZQ67ISQ
         DNie02UOk8ukp8WXdzqa0f0K9CYRhOtiQParwWFfR5g+t9tnzQNT6jziFBNJtMTzMx6l
         tqFR2e/z32T5l/VX+abcf7Yi2mzodQHHVZVchhjvvpnLVWILn3Fy7g+VSeoY9Av+Y20o
         ZHFrq7t6dcMfjLaqe+KGRVxJQaa7qe86uGlt48ESxFu4f9Q7Be/wI18CstXS1ZoiHVqn
         z75UkgthbXLw+UslC4CQaOjodxxDjhh54xMzD7aCEZ62yY9E7aErTs6z15nevh/WTEv8
         azvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821158; x=1797425958;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
        b=G3S3FJQ8zdOPlTzo2lkZNOFtdMU8H2wHwSrotFBkNiOhtSs6dvMde+T1Oz10CxN5yW
         I/YDPToomjiuKV5rjvyk/MHi5V0GvVC/bca0lJWDyaXbL792Y9I+iJnfBzpBHm1lQ2ii
         2FmLCdQ3sNFYB3z2HZhtjjIvCMKNOSeYvUC8feaPiySoYZn/dQRyfYzXlgRG60ni9hxp
         5/kJlMUVh+HDcqjw29MQag0BaJ7KCAbuDz2yQziixOaiP2LLac84l0AYgFGGD+D3ZimQ
         0dc+S2j5kcGLpFPKoeR5GRZAFmZwZsqs4Ytc6yLw299HWJblBk7Zl3OUn4XyEmYjE2vS
         u2Fg==
X-Gm-Message-State: APuU4Z8VshTx/fpJgrlfNyzjlOt7MgoJRmigooJUEXrQZmgiMI8GBXMK
	MyKNBmflDh78j5lJBKO+65Y3p+Cw+c7JbEADFopkaOVswL81JWrTOMsxPKtGsVByPHVCY6k05hm
	MLgStzXsrRA2NRg2r0io+ZKABHsQx1Da/1urRFhvpI+MVQPyT+VfHlzwyMxYeYX5m6vItowcqmY
	G2eIYDXYRs/MBhz0eeoqMbRt0ArZPXlPxXdHcyJiV9JckEEycNpLdPhYo=
X-Received: from wmql22.prod.google.com ([2002:a05:600c:4f16:b0:4b2:3c81:ca])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:871a:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bc0ed5b4edmr45424105e9.30.1796821157491;
 Wed, 09 Dec 2026 04:59:17 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:37 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209125839.203681-1-smostafa@google.com>
Subject: [PATCH RESEND v3 0/2] dmaengine: qcom: bam_dma: Fixes for unbind
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
to assign the QCE/BAM to VMs.

During unbind:
echo 1dc4000.dma-controller > /sys/bus/platform/drivers/bam-dma-engine/unbind
echo 1dfa000.crypto > /sys/bus/platform/drivers/qcrypto/unbind

I see a system reset quite often, looking more into this,
that seems to be related to runtime PM, with those fixes I don't
see that anymore.

[1] https://lore.kernel.org/all/20261024161902.2093581-1-smostafa@google.com/

Changes in v3:
v2: https://lore.kernel.org/all/20261023101536.3965344-1-smostafa@google.com/
- Rebase on 7.4-rc1
- Collect Bartosz Rb

Changes in v2:
v1: https://lore.kernel.org/all/20261020180804.140766-1-smostafa@google.com/
- Collect Frank Rb
- Drop call to pm_runtime_dont_use_autosuspend()

Mostafa Saleh (2):
  dmaengine: qcom: bam_dma: Take a PM ref at remove()
  dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()

 drivers/dma/qcom/bam_dma.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

