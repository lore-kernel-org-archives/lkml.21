Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142005;
	b=Unsw4kFUAVgqtaFqMvEQiet8bKeeO89pxCFLqFj/IbnW0wjc6MOLnvlcC8G3rq2rcvJg
	 5ejRW8rxpvI3ZnJRY9tV9aI+NikQ+KcLuZXCZpc/rbvDMZXTj4CB7XKViY/SS3AM98Wtg
	 9eTvzTPqLHoNG9ssNQqg1TWHHlWYLOjEo2Xvu4RkQDcZ5aAZQVERa97NPV7VQQ+ThRmjc
	 NA5G/ezQMsDbBEu2TXaQtgATOTHSAj7zNeOAW9Rp5GKEBYFLGvxFthHEwiABOZaMOlOq3
	 uOZWXXYoNQV01JUhy10bmSh5kE6N69vbJC4+P++0xMTTHlkwqwgwevn6ew/13LEdtDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
	b=NLKFEd70j2teU6WgrMTtipahCdKwzVsEQMsfY1phEfvTZxBRsQ9ObeRTOJcYK3xFD4+S
	 q68ORz08QqrH2h5tUjkaBDZRXi2hNxA/V2mo9WjGGpX9X4Es0MQCXDvTHeRZdTschkhF3
	 EgPy+nPMvCl//JRzo2fl+2Sy/GK6eVVf4sMzrefJHTFZqjjj4WnN5Mh09xLRhcwoK777h
	 V2fmLup/NbFbvmUCa8jzOshFHl8UPlwT2q5AmjbBD4tbVl9+3eUtLUInia22eWqM96l8T
	 iNuaPvsQ6FOQbqS3hhJ+Hk9PCORrykDWraEHH1VEIYCvfyN+sQBmwdMlsTIx5xik0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp+8QR0q;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09BD606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp+8QR0q
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso28781345e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142003; x=1798746803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
        b=fp+8QR0q7w3YHLCV2/lKHJwGDwSTjKQmbb1aj2ejYLBfIS4yygyDWIe4+axCYZMX/q
         sYiPi/moC/VirAJCwkhmAZQNEEBg0jITRg7JXrluP7b5H064B5qK/BEdRpH+lSOb/A3f
         phjpWa6J/tvae1SeUHY6rzaPfq9LbjKRBuCss1VztFfsS+UKGJDfXPkXsNkzlCQRGROH
         6N4HEinlIgIc9qgnqPx2TidZCnDXyCguA3PKSPpzgIcr46ZhutBD2DaNx8ih6lGCvV3K
         Cbtgh1ZY9lVOl+j7AeyQDjlvBm3hix+WH1cu+QOluXqJaq4yMd5n3cPlirx3XeTH5Z45
         ElYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142003; x=1798746803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
        b=M2zEW1nzaoNSLr29dglUKColnxaqpS0rcSva0AqbppgKJiJ01YKpd1oJ1v88omjV94
         kMSX/wcp8D/iqSy0597BghRWEdx9OEILXdIj/flwgkiwIvSgOJd+9i6IvDFMgOOs3j+W
         td/dlbEtYzQPGDI4jdhbKXvR3j4GaomzbC8iPembuvL2WmeDznpNrwVe2isGozyjCUIS
         Z1orGdECY6c4ez3cm9aZKLcfLxO6OuoJuLztoyP45T1tJdGbO9FQo5DsKwepMmqU9Lc2
         /EB2IGGHA1h9ve0St5c9ub633N5FkNsyrKLUwKLItNf2viv5u46GiF58oudqpblTKayJ
         BSWg==
X-Forwarded-Encrypted: i=1; AL+hErEyLRoyv5UbO7CZ+HjrpqH0eMGPpKZ3TlKbmdUXJr6M692mnCFkTrZxLH3fgrhr2Ap8Fc5UrH0bLI7V7F8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFamLZioZpFKkO+6+/jO6qGBUaW9K6Ino4gcgTL55CgzxJDV0RQ
	7jOGMr2OSlxjRBoIK8mhaAz/chqhHfL4eV9I8WWfj1JGq9wPK9zemUk=
X-Gm-Gg: AZFdTZfJCEsgz2/dJC7Wz6HM7CNMHs9rQDQ3LBOvAuCGBoKh58RZfWp3w2ByWcpbulm
	p2OohKLu2C4PDM7JcIQRJXi5L/nR53hbz0MnW8mbnQo+gABBC1yPR3XaBZ/DUy96ADvOpXeT8gL
	3Mc4QMDjw3fYB3ZuX/8ZreEifqFKqaxMl0MCe9n6/LtgwHukT4IpgK3WmHtziZaJ2WwCBOTPPzW
	oX8EGDD3jIMGwpIBNt4Ah+Pr2waz/fiMW9cOMA/Uc0y20c8Af9yNDzCaosSzhb9TTCLFPnWzlwy
	yEei/P+UD6dC8HIqiB5SJYY6sPFz3SrNiej7TkCvTaTAVPjSf1rzxzmqbyGHPy7zYtOQ7ORzzt9
	w7WwbG4cS5h8m0FTF4CXwUCerIImxWCygvs30uheGP7/Mww4aI+baDbw2lTdUbPOh9IK4qiIixs
	TuLpbbxZ+arFkPXU6c5aI85YpdQ0b/sZ3K+lTL7t1h1JWIePRwpNG4jbeGdVJcn7NAl4SNO5mfy
	m9Ote6XBV1VC7vGLsBvwT99SKJdOGGvCCLFIGxIH77vp9hT0XQrEr/59k5Rytw8bJAQs+PEExrF
	3hbdrL2H7o2GyffQMzOKYhqBt/A1ZUoLKKsjg4GngcMDKnt4QXZeuBn+2x73rcuQnkZ9yYXu1Fc
	ksyutB+05JxDpx705YjafX/KixfbOI0ga9tM/V++j8RWCBXmdYECwMawdqamP3XE60mOjFuL5hb
	KyWwDexeBejPalIt68Lpu+htlSXKZ2fg==
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr118308115e9.35.1798142003037;
        Thu, 24 Dec 2026 11:53:23 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm308010165e9.0.2026.12.24.11.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:53:22 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Michael Reeves <michael.reeves077@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Report the chip revision to the bus
Date: Thu, 24 Dec 2026 20:53:21 +0100
Message-ID: <20261224195321.2547887-1-dnlbtz@gmail.com>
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

Since commit 7726f533e634 ("wifi: brcmfmac: pcie: Report the detected
chip ID to the bus") the PCIe probe sets bus->chip but not
bus->chiprev. brcmf_c_preinit_dcmds() takes both from the firmware's
revinfo only while bus->chip is 0, so on PCIe bus->chiprev now stays
0, and the chip name in the firmware line and in the debugfs revinfo
shows revision 0. On a BCM43602 of revision 2:

  brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43602-pcie for chip BCM43602/2
  brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM43602/0 wl0: ...

Set bus->chiprev from the detected chip as well, as the SDIO bus
does. bus->chiprev is read only for that name; the firmware request
and the chip setup take the revision from the chip info.

Tested on a MacBookPro14,3 (BCM43602) with brcmfmac from master
(a79543c10b20) built against 7.4.0: the firmware line reads
BCM43602/2.

Fixes: 7726f533e634 ("wifi: brcmfmac: pcie: Report the detected chip ID to the bus")
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..5b5cd94 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2937,6 +2937,7 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	bus->ops = &brcmf_pcie_bus_ops;
 	bus->proto_type = BRCMF_PROTO_MSGBUF;
 	bus->chip = devinfo->ci->chip;
+	bus->chiprev = devinfo->ci->chiprev;
 	bus->wowl_supported = pci_pme_capable(pdev, PCI_D3hot);
 	bus->fwvid = drvdata[id->driver_data].vendor;
 	devinfo->fwseed = drvdata[id->driver_data].fw_seed;
-- 
2.43.0

