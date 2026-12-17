Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489949;
	b=s6mE6l0F65tl/6FYe3Vhq3EdvJsEHXOduFJcQdgWjde2jW2CIpeOga8hemxl04vFSAlj
	 1e3MmHTVKkDMacbsxeWckehXwoH9NWZR68jxOuDlZIeYqRpCdph49rHh8sOAUZCNNSnlk
	 16UdZuq65QJzAEGQH6x4noiBGKB9yqc3M7ZEsj9qmNfxcz8upncjdI2MTKqDIP21ItwK+
	 CL+s3v63xB0/3qy7wX/gpCzTlKes0cFj3g33EBIexbs3HO8ZyclS5ZqR1yZGtuE6KSiNH
	 DIQ3Iq6PKwcSvdk+aOwRug79y/GBkjbtyWhsx8+jCgu+D/qmZ0b4s0DwbgFYtosgvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
	b=cL1nIUtFaNzhhfZERvpaB0G79f8gXN1cpSKpphr+WMZUbSSMsqYZINdITZG4s470JNLc
	 esCY4Pk6JnKD3qlNE68bdZZqdswz3W/HTwGiO1ZW/Q+GdPHyD52VVc3YzZo2r486L7s4F
	 YRW3pDxbWgz0XfDGxnmmxSlR2snaidmD3GVpvUjAP2sGnKoCnc6K7agjuygZAG7o1jYJM
	 ArXIy/FPPIodVoy3GJCV1NgnRP0ZP4TxZFyJx8R7fd3+KNjGOkH/z1PrqtpfEweHUwFwC
	 Bk5C7IMH60Pj2GJYfdywkcR6kay9P99XJ4XM8v682XnFg6ptWuqSjyscvedRPR0UlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4RVmCo0;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6252B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6252B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4RVmCo0
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94960131b30so47852185a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489948; x=1798094748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
        b=z4RVmCo0I4nhJk6ULMOIU0hgbNNZjsGiYnD8QU8/BENTGZCSt2VF3PcwhzuK/7D9DA
         R3JimaAmX+on8JsNK/OBkQgm5jH2sU2YWt7SljNcnkV+JIX37IvybiOR7COj6+ei880U
         mskfKKwdLBv6Z2YGJPLALkWtMZ8ZNlkO/wqRMbvT79KtCM+Cp9ltK51M0nvQ5/5YxvY1
         kMbluyAxUksqmGzwmOLutE/GENWCltjD2mc5PJ3strZECSee6PldArLgZTQ7TqSRl3M2
         Zg/+U26s0DpqBOeffMqCgrBM24xaMGmGDJlLDdc4ryxm0X10EKbwyKQD4z9i1EfUmMvX
         esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489948; x=1798094748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
        b=p6pv8bXx1jzK+IVE+PxMHFpbb78uVHMIlVlrv/PS2z2+LexMmTOSXTGxUhSvYmfQ0I
         6uoXhSISoIjb+IL4GB2uAWhvdUDJCtQI9WVKJFdx2yzuu0gN0SfgB5HUCimR9bpWodnr
         6WNdnA6mcLkOEomCFDhQu3LO+Lj6iaGSVQJNMlYH66NWR9GxOr4QZ9/Eoj23Ssp6XEUb
         Rr85UiktvKLQZF9Sd3hLid8Kj0tuEQltnvZQJRQCQc8nRNgQStlYerh8DKjiIkXLNsVn
         g+utJoczXMTrvOB3TCETifDLyRcGl90w4I1EtylyYJBDbmO02IHqPiKa9ipA9bummfQU
         7wdQ==
X-Forwarded-Encrypted: i=1; AL+hErEj71SaY4tZSmsVmZyEZ5LIPsRcZNMjj6aNHnk72lJ74d3wjeOeq3xjS72ivC6lspdRNJisCI/5h0KlpOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxehF4QKedsQkrR3TyOIFOh5uVDawkO1V/EtN8S1/rbsIrFORG
	HC1lp32MYzorskoz8PBOKq75ND+W7xc9SkiiGthRL44RVyreGKFd+n2s
X-Gm-Gg: AZFdTZftsrITiKYMV7/hiew1SSmvpDEtyORVUDCHKFt0OvObjKnXUHzNrcIZrgfXR5o
	kQoiYSgaFMsuU0tpMnIT9WDG6T5CvswBq84gNuzbFY2kdf9RMzLdqozbohRC/SKYv8QOOhFEj4o
	SQ4luEp6erceb1mx6iuRgFoPV0vlmoAn74w4IhClarWkYlhrnJYwJrSDTZQdbpVjSZ8vsh8I77W
	IVOR31eAOigZHtx5fAjMO9S8QAznDLMN7vPeNu7H8nC0kXn3oqofD7vtsCpznR4ku50QLu9MWzn
	l2gcKC9GVb66/bCzvKIOpNCdugcGaym2byKZJsOhQVXq5Sm4yjp+LjMOTbdrhCksZzqhPFrzor5
	TooR8mKW/+qaWcjWt1aGGZEb1PNG1gOr1ezdaLEGTJMc114+IjlSgPaBVD7IEUSsnIdWjQBngFV
	So879QWO8F7snz82YCeXq5dUMq3cNL1EI2V2OfS5U4tI1zEQ1+KnConWtrcJc+WohUzKbwmS/3l
	c5eqq2Rvq5GkTHERM0G3YVcc4ybioucZPOsJVzKNXBA+5n3kobLH/hX54yoyREaU3gS6+0yrBKH
	q9HjzNg2AgGX9IPPqP8xkcJZFVgYnq9HU5KnC15quoUb6agaupnEBiYNbq4xoUDhcbnF5CUDXZ0
	FKh3eiSs=
X-Received: by 2002:a05:620a:318b:b0:94a:cd97:52d9 with SMTP id af79cd13be357-94f10e62e33mr135138485a.27.1797489948332;
        Wed, 16 Dec 2026 22:45:48 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm349644585a.43.2026.12.16.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:48 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: qcom: fix DisplayPort audio startup on Q6AFE
Date: Thu, 17 Dec 2026 11:45:36 +0500
Message-ID: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6 (SM8250), starting DisplayPort playback fails with

    qcom-q6afe: AFE enable for port 0x6020 failed -110

The AFE needs the DP audio clock before it can start. The codec
enables that clock in prepare, after the CPU DAI has already tried
to start the port.

Moving the AFE start to trigger alone worked with a large buffer.
With a 960-frame period and a 3840-frame buffer, q6asm ran first
and the AFE start timed out. Patch 1 puts the backend first so
patch 2 can move the port start to trigger.

Tested on the tablet with a 7.3.8-based kernel. Patch 1 was carried
back to the older link parser there, with the same check. 150 playback
cycles passed, S16_LE and S32_LE, 100 of them with a 960-frame period,
a 3840-frame buffer and mmap. Ten probes with the display off passed
without starting the port. Toggling the DP route mid-stream left the
port working, 30 of 30 starts afterwards. Speaker playback through
the same DSP passed 20 of 20.

Turning the display off during playback is a separate problem.
The DSP can still reject the first start after the link comes back.
With PipeWire the stream recovered on its retry in 3 of 3 runs.

Discussion:
https://lore.kernel.org/r/20261005161824.36445-1-jean-francois.bobier@laposte.net
https://lore.kernel.org/r/42emyzl5p3kpvq7e3b7npaaghl62r4skrpdflszk7v3jagexal@6jdg6h27eofw
