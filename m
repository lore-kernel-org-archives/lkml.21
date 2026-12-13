Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199922;
	b=LKicLshQbcMy/XRgon8KSnvzhzZ+3w9uuJxThvPxsqFPm5JQSc3j8xlnxpEqmiyB9G/P
	 aMprdzLijHOx3/XWwrFfUeTD7VdP6qyVA6XrBQZXauNVOGUzASZ8xoYTLS4NvIdrKM6B/
	 sQEaul78pOCUeSuUpfFgBXtPlb8hvgBZyv8o8K4aKxVFzFLTneMQIIhjpOhDeOCEYZvrd
	 WwbwYsETbdFbbll9x/BYCdf/TyIzKiNjRV1DSfd4zmlUXNv24FWu9ij5ngw+i6Ra7vy4g
	 DrYhIpMOaM2wl0tUa07vBswzHi8pR7kc1wM9yFPo2OdmTcxZWEPP4PlrruW+6aUTD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Eor0QI687+dFwVUO8tIe5DOiUfTc4LXNpZM6A0TEDI=;
	b=b4Nvs1UgJ2b+sMImhIPZ7MJn9P3IEOEbkIOT+MFxcfRENjULVW2v8KSNOEi2LIjqjqRG
	 TFczATAMTz7MwkBNvI+1EZXo9DFPY7XGA7xHSypdHIEFheJNdELtR2HLvwixUHLJrs58u
	 dOWoHsTl47d06fOTkLYoSlrm3JWhYhpgWEi9LxqSY5Ga7FS5Q0mY9NLM2XXb8/bKB4q0q
	 pDaHgJAH/bwGmiAXnHpsEwwLWOpg1pCOm26eHfE80dl7aMapaqgMxM/6ka0oCdak/IRmR
	 JC1260VvZFympvaxdelOhYOfIRcmxJWuPfWmm2+T2+iaBWM5f4DKQMmlHkLM9TbStSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to+cUVCE;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194EB606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to+cUVCE
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso4027828eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199921; x=1797804721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Eor0QI687+dFwVUO8tIe5DOiUfTc4LXNpZM6A0TEDI=;
        b=to+cUVCEnWsItigxWylKIKCtzzkUEO1AVfMbIwZD2HJ/xs204RhAg1z8dFxnfB9C9O
         f0lwQFt7MUn8vSIiXOkNiNpX52cJls7YeUrKlvK/iOZ07RF7icD9pPqKC0ODwS2sa4EB
         mVidMvpu4RwOChpntnlSFdwr0O0qutM2r3DQ1MmfrqQvP0kXpFh8fCzZznSdFiMCNWOx
         Ko9pZ1BpOmIrwDaF67ARBKTXnTQsuYxHBj02sB5M6PJsoJ9MMNea5NvlesPI2aAFQ1Mh
         OIeJXPhzTW4eTAjsJK0cxAfehHq01QlYeOSoyakrHL9FvAS4C6w7tXtuMcflvMRfLXTV
         1e0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199921; x=1797804721;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Eor0QI687+dFwVUO8tIe5DOiUfTc4LXNpZM6A0TEDI=;
        b=eXVRFPW08LDB2nXdNTTBrIAKOrMf1R/h0rY98ZxUjWAsHk0+9RWI+R8GAUIhZ0a8uN
         S879PqccuSVp6llw2fB2AvwU5aJ8u3J5K6/7yTRkz5NMKm0EDroCGjvA0H1o98KfEBlk
         cFwt3BFf5ke4y5U0mtdXM+UBV2KNBstFm8Q0nEBwVRPgXPkpcnn1+KRwiMm5ZM274Hgd
         Aunl3JsPKN3UuYJ4vOcd1v7G+yt3DNyQV17kIfk2QHukwa1iXoJFjoGkfsYBdCec8hpw
         58t1KNLi6zTBnvVZSTyl2QlE5dPm3houADaNtzk9kXy6+hj9nT2vytmu5rAPxfj2D/mX
         buRg==
X-Forwarded-Encrypted: i=1; AL+hErE+MuOAAYzAwJeQyYRRASCxY3kxlz+G4rXrB82GCW6GI8XNjRe2PCE4ULjHmYuD63C/X+O+pLcp/I/CNmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYO/9dVfJwOyLp4+t6FvBWXfDgA0G4XQT9khbVDXymN0wb0eCn
	KXFY6DhAxWrgjQVo+irUxtxCWLAV4ls3mj07RqxQ/CoGpMf8BO0aOiJE
X-Gm-Gg: AZFdTZfpHVJc4Qm98jSrGnN+rHTFcE/+IbLVwqM9gu9bjRiCQreqySycK9DA873PUt1
	MavO/nlF/TcgABSlreAglgm3SOK9iI/TPfy+SuuRp8O1E7iP986jesuowLsC8Lr06l1icAIFqah
	gnHj132D5/dkSav6YDxGH4SQGOmN52PAUKdZDRul4EMgMhumDfO7BLw0jINfOSRbvzTfRd4XY7G
	M+fL0nEwOzmb5wpkUV7orTiwo45U4YRVosHcA6WIrQ+Nzr7g5fg8yrECOxD/Xg1AIu2J84NCQ78
	VLA5RsGufCF7vWEJLRAQGPxUm9dWo1Sc6CqOu/1pDwwRsSszQzcEIV4wAMbps3PiVTr2Kc0pLYM
	GuDPTPyRuneKkHAbS1hwGL8/wFnFFQfgieQl5+1MQz5oCsTgffE3NdA0YJD8rWRcHzERXFlM1og
	1dOz1oz0iP4EVqQrje4ahrxytK/n2vMGLyzZlw6EOtXJBtlN415fpUYeS4f0FeX6UFiKQ47z5go
	n2JeRySu9+4VCHMjYx4NI5wc2e8ycT6S2TCBNv3caq7aJtMcHQkDWACFZ463WkaHWu4+RZ8xMgK
	Gid1cgp/yrcjdGFhabXoseBp6dISNL1MQtv6ahXQryhQQXyfazVYa+MCmS0bxC5VTsofHpf5gqc
	/ynLM1SuS2CRLXF+ALfWwf9WZk9/8LA==
X-Received: by 2002:a05:7300:80c7:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-389fc90ac61mr5185937eec.7.1797199921077;
        Sun, 13 Dec 2026 14:12:01 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:00 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Sun, 13 Dec 2026 14:11:57 -0800
Message-ID: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ilpo and Mingyou,

Thanks for taking a look. I went with Sashiko's suggestion to use
.is_visible() for hwmon.

On HPT, I also dropped the profile read on suspend and added a
notification on resume.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Describe optional controls with
    feature flags
  platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
    resume
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 142 +++++++++++++++++++++---
 1 file changed, 128 insertions(+), 14 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
