Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525116;
	b=F4A0eh3FsrBRWeG8DfwPZuTO/0upbaIVPzw4cY5N3HwXwJJZYqVIWADcATabT9JAD35d
	 2oEuRYE8W5iWigMOK5vEJWpqWsG6bSS9kEhQDKlY0Aw/EkS6jvLmTsAjW0N+crF8csMhy
	 beH5x6y5qW0ouz08LN2kUNIJXNCDlzf9SsKXmAs90cBXHHfR4tF1jxwwV+cxUMBILdJ8e
	 32tjTcmNnbPa2PJtCpPKTI/DexLrU2OS9i0jLRcxgWi3M2LWwfmwrZ3y2jQCkujlTUcWR
	 nHR6Xcd4O7FFJQ8WlE6Eh9XkhQ/ywTAlgTD1YW0QY2IrTXjCU1O3Ng/v5eFuLAgP5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6sfjiqzDryRHr8VOCpRkXfVpE2Ymbrd24rEV6DvbLuQ=;
	b=wzwnnxadh2uDIWMZckIvhxI+5nI2Qfe1tfSF8x+CVFkIBMU/mMmKDRApzfavII8EaGzi
	 T6uaAxNmOaHPvFxMz9IP6JMfnlSIKBD0Ti/QKtX7iAk1BXtFmZYcnX/L4Fzyen6uSMcam
	 kE0KmXSDbyHh0X+Ks1Q3cGY+HPRhuRcqV8D3I/yZQRiAvrwHjaeSPFTl42ea2rcXqbthA
	 dIVYlNbZ00RI8yhTMFwN1agkfeXwSIAu15wAs6s0IjYPVoeJvwLIOp43IaVwyVh4BXwGV
	 2qm/LMF+uiZ08fP/OsXo3jHQTmTa4egHQEg2G6ZL5OXv79teLIJo4QWUiDK5q4QXU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGmCnysf;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D33606A68A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D33606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGmCnysf
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso2711455eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525115; x=1797129915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sfjiqzDryRHr8VOCpRkXfVpE2Ymbrd24rEV6DvbLuQ=;
        b=qGmCnysf1OblWKH4+LmiraY8YiX4PkJaeMZrTe4HPIWlIvDGTp1DfIkAAoizNQAur1
         +Y/KSIx4U/87cb6DdRDU2qBAU62JvI8eaVMLwo2f4avVOKfmkpxIK29drCGp8Xki9q/u
         v+b0DP3sid/tEIvx1u4NVGrcWni/vq+tTgS1SSUo8xkprW6oVWNuD7wcJSqg7pUjggQu
         Yts6SS/F7SMUt8icYdzjnmJL+ewNMVnL1lzqVOD+N912TjlQY2dpIsLy3/ZJCX3V/t0d
         rP5uCgoFZC4j5ylYKK1zU3Cv42TXueV6p77xHERkS2v0UfE5OhkdYedF3HK7/5+KEqT+
         asSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525115; x=1797129915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6sfjiqzDryRHr8VOCpRkXfVpE2Ymbrd24rEV6DvbLuQ=;
        b=DpvBCDZRUsEpMvx6beGNbA8dhq5SI0vpH93xCTIA3+GAB+LvYZVtOSyRYjbgNjzIm1
         0csbru2tglqwV59XFbG3wqYoDSuIX7JAp4foY2I4Mnv31cSknzZfIfIDF6SsWnruMs5S
         U55AAvfs/fG8whDi3XAJQe+tYBttLLX9UXTmngy5UbMPFpyJQZ2nwGeHGfaPW7oMfTUJ
         0miDJ91Q8vzMWqudTwHnYQ/ivMufklcpvBlTeJdyLU5UUYyFP3f/eVi8jkIUhpsnAr55
         xZ+PVshJddU/2Mef0mePgM735GEaMOqq6HlRVhLblyr170WRrsM+nSNq41AZmtu9OQ3s
         mlwQ==
X-Forwarded-Encrypted: i=1; AL+hErF36Kj39D9zrCSql9cctTM4xP2auU/ptyqpW09zzU+eMvBKl/5xCphbn/f2KmL8eGv9yk05PTYSi5K4gfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGddcukDja6gFmaX3w1nEstLyjL6bZOxgodHATcf4Bh5M0PhD9g
	H+x+8fbKizp/q7vsokhhi8ROC/UXCGL10vCkqBOYS4VcODgJiGmoKHzMoaSmRA==
X-Gm-Gg: AZFdTZcT8DUWTzkazHgKaG8Y0beiE2SHESiImQFei9b8ibJcN4Cp75WhJ4CYZkIoNbC
	EncLNDbQ3oCzEaOfY9vZ/7vfg2LLNxI3mwd8ethjxJ8PGGnif/eCYHHMwPB6zaJALwXjGEFKsf9
	D5zyaloWDHhdWpCy7D4vAGJGCG2nGFldBTW1fu38uTBDjoJOm6JD1XBlGRi9iJzC+vVtatE/geN
	dA1hXdw0z+u15G/nEGbBLmkSp5cYm640GccGxrwueHQVbXYA1JazG6DS8AwrAPPbPe3Z20VnEpf
	YOD1xWbfXpmma7PkSOgDaKTc31lg3WUPMpdml/nRsTFF6/FBN5p8a7KvOXwawYcDq1OsKTYAWJq
	tu8ViKE0lFbrW7Fm+HSYGZVBkfuOeFIFGaw9JQe9+MWWudFm3T6OkUwjJOaQ5gGPgmRgFSnAVvL
	p4pJbLZg4GtQhYt1oG3nS76e5q5LxqxGpedZ+aGxjdqTLajx8o3/x8iVBk+5BF9KjTGzPqLu1ON
	A5yAn0uYv87xuw3T8xjZyEpJsmEhnfRiePgv5GX9cToWUZm2at2n/9ywKRo/wiokxsMid+AlLEF
	jdeyx6pdhi8ilrlZ03Wtv5ZFALowv0X7zrH1qbxT3eC/7Ga4f2o/05Ke+xDeo27e+gnel94per5
	PAAuhJmRcWtvMMhFHS/TmsR0QirOSzoJrA7Ms+/NjI1o0BeUr10iOx5DOdlwT3IXkti7PGgOfpr
	KwWQ==
X-Received: by 2002:a05:693c:42c1:b0:382:75b5:e77 with SMTP id 5a478bee46e88-38742dea429mr9439042eec.25.1796525115076;
        Sat, 05 Dec 2026 18:45:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 06/12] usb: apple-mfi-fastcharge: Use topology-based device name
Date: Sat,  5 Dec 2026 18:44:50 -0800
Message-ID: <e1baa635052488d31ddc3979c332f1e425b0882c.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

The device name used devnum which changes across re-enumeration,
making the power supply name unstable for userspace. Use
dev_name() instead, which gives a topology-based identifier
(busnum-devpath) that is stable across re-enumeration.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 24d6a11cb5e0..49644922c5b5 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -173,8 +173,8 @@ static int mfi_fc_probe(struct usb_device *udev)
 		return -ENOMEM;
 
 	battery_desc = &mfi->battery_desc;
-	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%d-%d",
-					    udev->bus->busnum, udev->devnum);
+	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
+						dev_name(&udev->dev));
 	if (!battery_desc->name)
 		return -ENOMEM;
 
-- 
2.56.1

