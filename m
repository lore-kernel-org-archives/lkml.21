Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723799;
	b=DSZ6NHsBydVmMfEcq7CNsmyTevuEwG0rtklY8GuQWNSGByQ0U1A99GqLcj9+Dgahmnhp
	 P68PvkEduIlRq5RGSdu3BRkCTgQ13oXkXB6FA9jgzBgMf++AIeTUgxiQrdpxImM3n8Bwa
	 lFpBxFakS+kbSIKrLuT/XyIznw4BEIqnQ6FCv6hVnFpaOV0Mz6XiRVJwy13fPypwly3X2
	 DY3imTS1gADkfTbxPy5f4FRzSxlY29M+VrbQwouZkDfsyBrdnJP1LxjPEl3vGSmQ4NFdL
	 7Sn3wSyWVtJFrPV3Dzk6/+Ukye81Pu+d4spW9B5VgD6hhSHiJf+0pkNydmpZaHNiQIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WKGOtD99bJXtO3D/LeZI/xR8RrIP/jGZr+0coMDChc4=;
	b=aSpt/a0YPtwBLZWQ51wXjOF4JcmJA5hS7UvWhI1AXkA5suxAmDPePGuEgNMSQiMBKKJB
	 QNcNs7b45ioXvfWllMikpbAf1SWjnurYBvEJP2ClqELuegsAyZ2/6+twZwIAszTXUAi0V
	 1F/ceYUcNIxtV9JyRHvfKRiaYXiM4NLkoTSvjFSsA3OLwSSd7QxDNhTPtQ9O2KYc0nnl1
	 LfMZ8ZBkKjkq4NhT6Snw5co9foB64PVC8622fgIuCiCcSuDcmQHntv3hRCxaINAYbVuT6
	 fcyso8e5fZUIza6JVBcLpQLnQwtyYXiiDGvoUUFk9iwpDP4d6jppDTmyOZRpDDrXACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vN05J08g;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDB9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vN05J08g
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8bef8d4fb90so188670b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723798; x=1797328598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WKGOtD99bJXtO3D/LeZI/xR8RrIP/jGZr+0coMDChc4=;
        b=vN05J08gkCxyziD1wirpA4J5bp0BWnSc61EcSzTrMXMxiK8j1N134dzwKg09KKrPkK
         nDEpv+IfleHSsrx5NddCu0F1w2V/MCbXpP41is7+MtKppO5JFjPMKTxBuqK6aZf2TK6T
         KXeAbe5kINH2My4mjCDSD8jq6uA61QMXAq+vMrkBDRNQBcGYi4tFO3KpnQl9AgUgSVRp
         D4r5EYRdJ6P+TPziGObRlPvroHoxeHQna2S+lBFaiTQhk/hWxkqnSWMkjcG7z0TADIp3
         jfNN+4E491RX5YHoNkS8dnwkZP35MICqwXoa9oo6gWvGv4pd7e8xzvu20wfskPsNcCQ+
         XmAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723798; x=1797328598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WKGOtD99bJXtO3D/LeZI/xR8RrIP/jGZr+0coMDChc4=;
        b=PSBk+aII1YwIsO89ni3PZVubk2Ic8+nKh46XC/mrQr9ZCIIY82P5g/JgG87IzQi90S
         yZCO8/saMP/A04GVGyqpsVRMx0wEFpJybtz3DYkxZ7vc5TnvlrGk23jo2SVgMIP2yIs0
         o+a88ePoQ9Y3xlIoFu2JrplPOWqMRvpEAHCbngEjvWp6VX+w2YTWXrQt69E3G0iqATTO
         OgELl4B1mYNgOW0xhuIiqexKpXUBVSEX1I0HTnH4gTZANYfZYu7QD4nK2eYKVR0Az3nO
         dkJynem5gsvhV6CU3LqnQIHcYqFdsEWsY56pZJm/6pdUj0QXFoWfhpH+Mo9RAYlN/B1A
         7j8w==
X-Forwarded-Encrypted: i=1; AL+hErFZ1VPJEI2KJf+G2Wj5umvS/t63kGYkQUv3ijP5KmNI+/id+ORargXfK/PngCOWMCSKOr4aXAngXpBT2co=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/cWXtTNmzJH3K5lvHIB0D8ej1mSrbig414hYmHICrjerrDogr
	cSDHDRMdZ9pEzAl/SgHkpbVmT33XVpAJOFJWpGKeqgmZHKSwAt006liF
X-Gm-Gg: AZFdTZfXjs0ZbEARzq7/SPfn1ysyQwsPfrc0jITEFqnCrWoiOxKwr5svsl7ePpIGFHj
	V0X/Be0M17Sd9DMsV6QwDxRWU1J8pxmqm4A1pPRBb518r3EoT1wylYL4Cj91zfXEWv0NkIn3fPI
	EmRLDVN7oxbBj8d/pOLgsGaI6lizKiObodvmjCncCBXa+Vti4gpH8dnRCBkWeswhbgUl4vhoSQI
	mxaC7dIDiCpM9qzmI4iVu582uQ7GtZRUqfgKOfWyE6DG8lNVNWBxsZ7AFrAuaNW4reMa5ndZc+G
	B/UKAWFssV9dns+ob8TMIRGqWSOpAqCs74tx/gB5i8h2BBThLQLRFSXVkfiPYmjjUB6VLujFwEr
	UwUhNbU/GLo+Lu1JA8VbRTVYfbomBe+2sgHJngb2u7NlR/sgKAa/a4Is3seYMaCKZHbplsLAzWE
	2Oltp4x3Hzni5M6Dp4sZkTP0hkrj+5zIQHs/aHyNm0xU1mOuTNKZ8bjrNmlJKJtbsbVpkRMo4y3
	nJWDejw4GOB+gMdfWO8VYcOf78WdRsMXaX3fOAyOAmhtcE3PjGNo1FZsR+s/GHgIoO2nnKGKe6C
	+UhUkZgvAqf9QYRoDn6e5gCUr7RZ33TpGzCPyMfyNSbLcJw=
X-Received: by 2002:a17:902:e546:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f1e83eebbbmr171601085ad.2.1796723798529;
        Tue, 08 Dec 2026 01:56:38 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793fe6dsm66356265ad.44.2026.12.08.01.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:56:38 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	lima@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH v2 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Tue,  8 Dec 2026 17:56:31 +0800
Message-ID: <20261208095633.2973963-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208085104.2881023-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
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

Fix two bugs in lima_sched_build_error_task_list():
- Patch 1 saves pname and pid on lima_sched_task at submission time so
  error dumping no longer dereferences task->base.entity (cleared to
  NULL in drm_sched_entity_pop_job()).
- Patch 2 checks u32 size additions with check_add_overflow() and uses
  __GFP_NOWARN for kvmalloc().

Changes in v2:
- Split out the task->base.entity NULL dereference fix into patch 1/2
  and log task->pname / task->pid safely in patch 2/2.
- Pass __GFP_NOWARN to kvmalloc() in patch 2/2.
- Drop the inaccurate duplicate-BO claim from the patch 2/2 commit
  message.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 43 ++++++++++++++++++-------------
 drivers/gpu/drm/lima/lima_sched.h |  5 ++++
 3 files changed, 33 insertions(+), 18 deletions(-)

-- 
2.56.1

