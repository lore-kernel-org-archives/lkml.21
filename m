Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006654;
	b=oL2THCkcPU6g7E4zAR+rZ9BW6RTqvdb0eAVxj9iFYDq0DvpiQMuyN8qnjFH1z4mgtu44
	 JAg/ZNV4Cx4AS9t2LuGLYKbAotV8twaWuayjRJSOujDyuUXSwkWoaEupD2SXbLyo+ugQg
	 TsVqMpkDAWnbRAexbhHrU0TOODJR1jVxvo60sw7A4qJRFAi/5Ail2IyIAc4HCJz7TzAe9
	 1G7xSzLKPKn7ikiCKVe/5Y8fwxM2PWBUGhblLv9l7lEQX2bq/sj+0xBPFYDUiyTvJQ97m
	 XxNF7eGIt8O/kX4E/DJX8JyiiPEdtp4tN9isXRKEilcovR9O1LZ4+BWdRZ4/NUQMD6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
	b=QBtLQbgoZJkc1O6Fzea+mMUWOgumRPlJEjhge1Cd2bDSxtQqdfOo2+JK7jyetuT11klL
	 qz3R0qOlQgtmX/5C4bsU3S0eKy3lk9OdmtsUrq9317/WJqBchns4jq3aPd3VBMrrY+Ig5
	 RWGM+/uKRO4mOB8cWFwGbgfT1AQ7cvnUwEh45kJgw+7Y8q36j4sOhZQXwU45wmAFF1KzD
	 yCWQDz15YQX4exrnu5zuD7bDKY5E/UIw3M/tMUQrhMPQZvwrZJ9HYHWGfpPML3ruJDIr1
	 w0RF0CzwXVmi3zeg5TZ5UJ2qRuU2XKnzIlegnnfct1N7t8f5jUTu67MhbmkOCpoxYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j6R/N8JR";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BE8606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6R/N8JR
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-517cc40aeabso657054fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006652; x=1798611452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=j6R/N8JR9iX4S2Izq+0xZq+gto+nef7URVjuDBrrqMFndrQJlY497MsN7hF8GNBlkP
         ExnYeiZYn72OiL8UG21aZ+tlXMqAV4zeObpwheNq/3BSC5XPc48xJL1BMTIXnV6NmCeT
         Ibw0Svcr/4Ftl4Z1MHzRmm3MaUYccm+Xkowl9LaUWo91zotp1IWmrV/C+AzIkkLWbD3Q
         yo1PesIxDVUfcQs1Dkqf+FN258tgD941gGrtyocx8T6YhcrS0bGkKDKrEvffc91UrYsP
         /YyrdqBWEhVirW/1UAtf6OUcgrFNrSL6qZPKo95HHbb1wNSzqWjaN19xKJD4eWx6++6Q
         4UBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006652; x=1798611452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=yNLEBm9J/Pvx11OnVP0xUauxzjGW9RLXdQnuiawceiu+Hk8dKMh/k8E7yeZsJh5Hpp
         Zfmar9olsojfdvONU+K92Z7y4uZcggHjDqkyuD17sJrlrqfj7+2EPY6x1CexGdZHALdR
         hVPbUK1KQt9OHVCu+81F8DG7xOHNlHpfR1o0Hi/dZyI5Xz2si40gKvWVgamBXe8jQ/Jv
         BblbRZQa5WU3dTCrktcFQY9KOvtIeWL5C2wcqVh1kn6pejfvlPDCmjennTJhTee71zeW
         Plem/RO9iL/196KRDKEmaslC+kRHQXDXtpRIeE9EBT2kZury3QKp8Ktpt4JeZfdpbJj9
         acuQ==
X-Forwarded-Encrypted: i=1; AL+hErH4LYA8yRVshap8ACiDQaVddL+vl2Z8QWiAoN8DhN7nD/7814wNbFQXu9D8dOEMX8QcjgrRykxrwzN/cKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeMENzU8YlfVnP4mem3/6jxXrkIo8khqlwNr7ob6PYQXjuWdq0
	s/2ga2TsqyLDOagu2lamnQ8T8MWqnd1LrdPkOUZrpQ7PLmRnZEFT+9AASdxzsw==
X-Gm-Gg: AZFdTZflf7dlHMw5cKSf7PyTJ28meWNrFS5UBfzdLB2i1kReYNR7wxNv/HJvEs2Dxzl
	kkjr7/v+YqKxkcdRHSW6KFl0LSjvBpKM2tLaCev1WCxd21LlySJskIzKjKTqBLDMOaKtsz59hwC
	WzDB0dy5yLF103s6KUzL3G77AToBJqv7YQw3q+uyC6/ibeF46bM1Tq4cf/fLwwPpyiGG8f0uGrR
	y1C0MR9K5pzpa9VTPUb/ozW8CwOX+Pl9tyMu3gPVe1efirhFm1NMb9uW70FHFiQCn/AQyuH2wMF
	yL39qXMzcZjXIkm+l+K0A85ZA2MidUDrFymGehHX+ZxkE7F8YYu6dwxYGimz25kRlfJ5v/z7/79
	f/I/Jyr3ASAsMnBLQxU+lDpqZQHIUqLVUPtQl9FFctcMZGleg2/CVij2YcZWd+pQfNqam6chGHw
	NEiWVoE4Fz2T0U/xGFZXo9GtlALQ/5t2/GqAQpeEALrnRvBmTHFH03PCVD1PPLGHV4cWihF3ZCw
	h+xqpsSAGYOxfXDBcpJL77cJrRn8I0GGUN9HO77qRN/yeZnkBpbfFtc+4Lqr/ntNGE6kguSKdad
	Y1c76Tq8+6wIEjfwmYV8tT+UUHaJM/AcxUrrEhQjBPQRP/VizlmCiLdBInSk3pHXIxstVK7opRY
	/QneMV5E0ijTcLvqc5zLtpK2Ziy384P79Mjo+gFKjWC/73di7QdR5tCFs1SPNXbfawNs6lYUl08
	PC/K1O1ZYLd1Jy
X-Received: by 2002:a05:6870:3191:b0:513:801:5c5c with SMTP id 586e51a60fabf-51a781e2bbdmr3929208fac.31.1798006652483;
        Tue, 22 Dec 2026 22:17:32 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] pmdomain: imx: Unregister the power domain devices on errors
Date: Wed, 23 Dec 2026 06:15:33 +0000
Message-ID: <20261223061723.2810326-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The GPC and GPCv2 drivers register one platform device for each power
domain, but never unregister them. When a later step of the probe fails,
the devices that were already added keep using the regmap that is gone.

An LLM helped write and run the reproduction tests.

Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
test-only device tree nodes whose registers are plain RAM. A test-only
kprobe makes adding the second domain device fail. Before, on i.MX6Q the
next probe fails with "cannot create duplicate filename" (-17), and on
i.MX7D the first domain hits:

  BUG: KASAN: slab-use-after-free in regmap_update_bits_base

With the patches the next probe works in both cases. Nothing was tested
on real hardware.

Yuho Choi (2):
  pmdomain: imx: gpc: Unregister the domain devices on errors
  pmdomain: imx: gpcv2: Unregister the domain devices on errors

 drivers/pmdomain/imx/gpc.c   | 11 +++++++++++
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 2 files changed, 21 insertions(+)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

