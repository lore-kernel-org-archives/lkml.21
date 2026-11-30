Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=E32Rvk5NRjWmFcDXvW7o2HkLIpabATZtMNgUJl2d2m/FKScQq+1jr68ysENYT9HIpbZk
	 ful8mNnlToBlQih1jyw0mYPHwwtnzFQTawHZQge6lzFulCVjnKBDTTPOQF7QvI/1DuRc3
	 UN7fAB13SVXjwoxaz2BVXfUiuCnfdoPFf1eWNnBMo2mJwnMJIWFULPePktE0u8/oERsv1
	 XQ1KCpPRwlOJRfD3sToSidt3xEX8+aJH+bgrMI4k2Z3/ZuBDf9VrXGHVbRO3fhmk3w7FF
	 tY1g3oHf2FXPX/FYZDK5ggLJ+HP2ugRsP9L0isVvKJQpNU1bSbNIh+WOGpqSo8EYtyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
	b=CrpXK0toimQngPmqoFHdoTFoW62zEmDdNBYx+Qkj0vA1QTQU7PDEw0MCtNQ6p9u8swoQ
	 1T1/6+B/37w95tTFk3Vdcsu9mLGq2dkqcupTW7o5f7VYTgnh4O9RQFTbyecBuBq8yf32j
	 Go6684A53FH3EK/BJ3OV9/H1EsoK9R8NXqsUw7uQrpUSfBO1IUo2Wn/Acx/HzGcvTzQ/1
	 7v7pPirBSK9ncifdE7hU/Dp/3Nv/1kwl7CwpYtzhQBolY2s5bfRZW7ddwP0O6F9/u8N+Z
	 kghc4BIipbuB7lDWfNTIm2Xhf+cfTMtozp2iTlJHQ8rgbEoCFllS6US9CMii2K1/XEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B404606A682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B404606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so137222345e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=LaIYadAEL2DK/bDd8Kf/HcCDBCjuR7OB3wt+tRVHbDl+mO/OPeSRWS5tFpoD3emvFi
         TytQGEUZDBv180grtYzyX5djf2QUqKv1cTmeCB51YrG46hRAQcJO0jQUe1971XGKkGbj
         gjBomzJAAFRRYTL0jG9o/Bx83idv0LakoyI72liWQr2T1XxkZzyplxsNVmWRv95gIm1y
         c0+hjKPcD2Gn8eydzOpcw61KTWChoLt3KKqbCIiULBmosu/auR5i10iNeQNPLMH2v1Ry
         V93NywIAVMFFEY3ZNU5VxFp1xLd+pcrnaNkgfgidXC19iyddcASoze4abQqQQ3oMUjW0
         T2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=dVlcPmpOhTUUFxlwU5tQ7me9wAbQ7mPv3hOkpgFG/6/7AjSMtsT2lfVw95QAHKQC32
         yDnM/quCQTkxKzJ4qssG3vYuhi/xtgIt67qkvlK+s6RVFtrtqYE8o49l2/6xc4lGwtgm
         Wl+SO9UVa+V+Boy7ddgmg2LUOdfABWxUcjUBXgncxytf087JVfQGx/3/g7Xoy638krTs
         VxWlvwP/rbUj1zTefkr/AEPYTjZVBNW9pGla5ExOdiL3MDfR0JqK1HC+54vWo0FHTn+6
         98vp4Rhb4zNBFQw2AOycUPmJnuSgtx+6yxEYYNtsaPgrai/RJKSPVBoU+rwWSNCcWaIt
         wPCw==
X-Forwarded-Encrypted: i=1; AL+hErHzWPWNlJvgIYCriInR6bqCORewvWYoGRzLlrk7WcY20vJGwVQP0795psizzPV3Y3rxJYMlwVOKXsrwCgw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uCPue+j6sXU88lhXOscfWWgdfXef1aSymfFp/2NHDyfeLdRKC
	itCp6hGA4fH8L36ZkSgHgGK0n6E2+49jmd6XpJxcuSMaWW4DhjN7U5gg
X-Gm-Gg: AZFdTZfL+HrLWG3kG5Q/w0ZRJQ9bqjJiBtMQJORhM6kMMaiWljHOs+3alBb868wNTgS
	kFEonYuxrfebVlX7mrnYm8YOPGtpMibQjtkySbLqI9fvjNSIOhYWfDnXBLVoArtCD8e7EUiQvgT
	GLPMI4EXcP/9cJ6yYVXFJS6PHhR3+u6DaaFogO9v3VjlrOjhti/3eVTTGLEFBL155tKp5TS4387
	g57knAR4c2DHBm2qJQcWjUfgd17mefQk1q9XFFSFkAC/q41FhtHbKu4SnwnbRa+C6PypEJOGxYF
	+XYATOzozdVyRpXa0rEXfNuuVlPSL+jWcM3xeFOonTVa/tWAeNS6Gfl7aJT7DlnsasG1fH0J4hh
	U2hQdwo/ZTF324mzEe6a3NYapGkncoRAlSUwRyucf/kkp3tUNVMtdw3E6oH2NZjumodBL+DwwFz
	MqTn0QiCWNMFSpcyCVLD0y4O2xPmd6YoY0Gbs/bN0XWoYYrx9XnXWNhcOlqwz+a72usyewbr6vl
	VSwjdWF06QwYW8l3wdXMQyvN8dmK82WE1L5CYAtzZQpwKjL4pGN4/Pcp5Me3pbuwxVihLbJStid
	ZICEp7r3so5q4Sk8ezguTmxLzupcvHtV+WTg9PonntRhaic0F5layR7jnGchPn8GzZG9Vd6+Nfh
	2B0D9q6fl9HeOlrnTRKOBFcROeg==
X-Received: by 2002:a05:600c:4e94:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbb79667d8mr227528085e9.6.1796058558574;
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] interconnect: qcom: implement support for MSM8998
Date: Mon, 30 Nov 2026 18:08:51 +0100
Message-ID: <20261130170855.3784416-2-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
References: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 8 patches applied on
v7.3 (b4 shazam of this thread), together with Konrad's "Assorted fixes for
icc-rpm" v1, which the driver needs: msm8998.c sets .qos.aux_qos_port and
does not build on v7.3 without patch 4 of that series.

Booted from RAM. The providers probed with no error in dmesg, no oops,
and interconnect_summary lists the NoC provider nodes with
c900000.display-subsystem and a8f8800.usb holding paths: neither MDSS nor
USB deferred on their interconnects.

That is all this shows. Only the display and USB consumers were exercised;
gpu, sdhc, ufs and venus have interconnects in the dts but were not
measured, and no bandwidth or performance was measured.
