Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300015;
	b=bARnZS1RKbIqtjJJ6U8XMsIMgkURGfRqwMtCruSjUn64AqRsVjMGbioO3wtsqhrYXmJ8
	 zBV8ov7o1C0s0I4Zj5X7PteRHnPoRuhpgLPOU3STMo/F+snGf+z+3kczYkKU/QFPjzAKm
	 iR/Z5nGCde34Oa07eYzf5nfcWGczE8+FTWeXb/QAgBGym2q28ymEYH0KoX6H9n4S5iURk
	 AsvxQsm3xENLassodGHLcxbNe1mU9QS/FbVaElmSNEdzs15TgLF6gjt0v+x1nmXKSrXVB
	 7PJwsjPeC5fO4Aaq6vxNSkFRhRHlIz9FhKoGg8K6IOFyERhNO2TN19RqRzrUoD4XGFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
	b=rDfZUubnVmoBX6UtmYjd0Uc5msgTfv3w0g5HffZXuX90VDsWSjJvPi2ytQN0zd6m3bQH
	 sFxDr40DPgjpjQIpGMFtyFFvZOg7iP5nVS9YyxB8GVBWiEjj0wFaYmm/93bLx0yhKah/w
	 xv1vKWAj/OJAcaUQDReI+sBbaf5L+l41bIfSJmlqovZ1ITz1jt2JUPncTdvmH8clCdDmh
	 2BwUXKW7jgo7HD2yWYWVWRUMMA+Sl4v80BnjO4/f6yTfphRg4Y+ZRLzn7JB2IXVsgXr9U
	 7KRdKjSJuIAF5hb87omdQvaDwnfF4Im8TM8PtC24o30QxI2bIWnL/+/DVM71mKP7ElQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuU8CRB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C240606B1C9
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C240606B1C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuU8CRB7
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67c0bd676eeso9964442d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:13:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300014; cv=none;
        d=google.com; s=arc-20260327;
        b=bSmqsHib7/2JFXsE5Hc+cBLm6VxlcFvuYr3wWEswtb1pCq8SgD7Z5yebr5Kw8R6o+g
         Ke1VlnZF/3hUABK+EFFHXeBVGRywg8lidh7BUSHQC41j4NSypTVvZtrkg6HkUYgE/O+L
         C3pwtsS4Qz5vQS2wZgtSAFj/AA6wJpNbLDuuRFkCIC9IQuLOS5RuYyiiPO0UDI9kh/CM
         Ddk2ts925XWHp8ujgI3zndXYU8on4kNp6DNWWcynVeVEOHt759h2mO9MARwkm+Y1izEe
         awRBoW4HUS0aUNLqCl/QmgfSHmfUEfosh5wnWaP/XJQLp99TvLE3ajcXEGfP+nkd63le
         nIHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
        fh=JnNY6rBn8IS493xvBps2dEZKX2m2XBkKCOL7Rh95kwo=;
        b=JKZfTDYx+JT3A5AncosWGFMlv5N5H+BEj3cV5Z2HQX5Lc/5Zs6ZJtjP6wFnS0oPjn5
         WeoBIAubHUALSH14cYF6cZyEkONnlaVZJ/9NGY0VjmY8Xd4p+zZpZu/FRz2ppLroqDWV
         f3UZuWXcyDY9AjKF0OwUA8cvaa9jGwK56Au9oxyvVyU9kyqniL60hn911RhSitUjfQga
         WuiP+ryyRquDIg9oVs8izY3eczNJbNcLKhH1bnr2acmmYrcBkvD6XgWFHnLB/5cscZCA
         GM0j1I+vLVyMSE98JxJXZ65caWP5EjEsNlRKWatRRZLixRt+GMtzYuuyRVBqm2jzQ2Vl
         Tk+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300014; x=1796904814; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
        b=kuU8CRB7bVzsoeUGGfYQ9PAphhJtRqNp968Atl8icvnzu69ePXVskD98TAJRJO6QXy
         3eH8V3Xug7b48NxzgIqC1UWHP/0QvFr8Uxk6PiH8VS5eIGzeE50k3mTEN++0E+O1QjHd
         VPenz20KTFhD/iG+oTdO65orkZM+aBEkEdl4ayzmWWrOFoyAzbloxHoFZC4i5bqs85nR
         GPwaZcGgYrmgbOIlJS9dU70HdChwgIvizvNV27a9oy9VcbanX80U+Ikqn6lq2yESFHdj
         CDpGVGGdyOc3GeCGWYtg0DF6kfJECsSCi0CxoqdsbFF/JrebSGGj1mEMd9uJiLLOuZPv
         Zgxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300014; x=1796904814;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
        b=Y64tItYyP/r+EqKg8rG5BXW8X5NX0/ltuKkXno4QMUOt3KncIHx1bKksQCdV8dMIz5
         yUEXAYHY2eKAoDMNZs6YwMsp/AsR0FjW6J8E8vVqeb+eLo+8Wt4/dIkplyiRA6Wp21Tu
         sT/prmh1WLTL3k4dzpGnfZpt+FJ1DDr/3FsWqpEihUgYkxVlXcO3L7JsL6GQFTzvRn0F
         2A0U1RUNOKhejVN5fvMXvhMqPXBBy2R1HO76lF2NyF6D+YIdxFPkMX+GOLUMqxe39jIm
         0dD+LfEc7GVQi3YJIjQ6IJy+Mp2+9hDmJoqIQHzlejvmpBzgwPPitpXXH/SNbXKckRvh
         7qXA==
X-Forwarded-Encrypted: i=1; AL+hErHCRbhZH+GTQxh81q2/ksEn8jYRDKCQKztQcX59DfxtHN6PtkI2Np1GuCP6XlszbVmS3vosarAvIoyPEEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SlfysYJyOoO4faJhM2wu3KQmkYq5LnxofuqBHKftdO/Y4mRJd
	vPCmPjW/1WpSrKEn9coMvTREiun/viEtkvAhRcICk9/ruqZpmb7VmDR3z3jjjUSQX4SLp7XbJUj
	+as+H4RNqYAYa7gTWXBDMmgZgCTjjQ1o=
X-Gm-Gg: AZFdTZfNgDKfAZRttEUwvcQzwtaoKsttoFQq+hrip9kVNzi/ZrOZM/l1cAe8pCj4Oi1
	+gD4GqrogEQZB+Rg0TANzqY5aIhB7Z3MtuHEGJ92bcYC0/qVLMAcZ5f2rmGqsO/KucWjnstF/ii
	oSx2dkwL0o7+SuCQaNA+HbNcqkUmLmbk5zYHdsuh/c5HK5SS7jFXiHxUBP4zo6i6xggkccb46/Y
	yIS7vD4hoqHpuzpETLAcjzECNIKMVpH/MwOCZapzpKni3/EvbGu0c51T5kL1rFoUuZcAF/F+5BP
	cdtRKq1y4T5H9KRO/2A7fwEFsHL0jhfaiWnzUO54rnju4kYad3exN+Tey3kMlAl1tOjp6rXDEo1
	cYxzuzd3GHDIWSJrxu3VV/852cFpR+H7kIsctUQ==
X-Received: by 2002:a05:690e:4012:b0:67d:c046:4f71 with SMTP id
 956f58d0204a3-67df43d2bb2mr22787651d50.23.1796300014255; Thu, 03 Dec 2026
 04:13:34 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:13:33 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:13:33 -0800
X-Gm-Features: Aa3M54oK4l7xtfD-DUxdnzXLJoHU0P_g_WWboE_fzLKxokc5BdkVCuYUt9QmQUs
Message-ID: <CA+gYdc0CeHXRtbEp-GtCWLpTQRLjb6WTXrBAKO9WNkB5JDe7CA@mail.gmail.com>
Subject: [PATCH v3 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The ACP block
shares that clock domain with the HDA controller on the same PCI
segment, and HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in the
work item below.

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index c987f6c..5566b86 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -175,6 +175,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);

+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
-- 
2.56.1
