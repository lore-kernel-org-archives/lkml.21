Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078011;
	b=igHsJXjsoZHSJi+OPkH+JjnltpDZeLVvoO1Zx0thRBoVi21iM8Nze4kZY0/gpd/ZkszK
	 7m9O0DrvKOUieiSxnUCJULMa7Oj/xI03x+cHhiUTo0OV2pKtdeFfmP27gUe8LhSNDrJ8h
	 eUvEJA1cpo6jt45tdruUTIqyGB4U06c0Kun9MzF211rwI+Ng+ljvxUbGsS0/Ct7L8pvkY
	 eRfiFnH0G28rMfaUVp95xz+b2sFQzrF5D4l7PFxD20ZUD5rGYI1Y1Ax3ZtA1muIlRmzTP
	 Nv7GvfcuVqdOorI4aLA1r7VvAVS9HtbV34tlOiiBRRaG503Wh91qPPqe11IhKJ4dB0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078011;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
	b=NApTwXhRanH/Vel+XM8tu6aGEGkKTNTvDRmaVmBok8bxP6eE12aLiDPFHqm36mSek8xC
	 JCv1I3ya1w4IZGXjBg2Cf7aj2vN+rRoZ3j6QAw1V1R8fRsp/eHKR3PydtjUR1XGao3G4m
	 yTY3vymO8yy3bqk+B7xhq1qcI4cnZr11kOYctHmjWTLqXxdQjl+TyUm5ifBXe8wyjQiam
	 bM7RhK7Y1EKvvXsdoN2WBQlnN2Eq3Ic9WCpLyZRZnFj/bqfbBWtDhbTMsqgmlc3fBAZ+i
	 0lSi6pt95SzI6hmXXauan80TZU15l4cYk91H5QTwRbayMz7U08NAHUz+SuZtDD31gHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CafrLuum;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36C8606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36C8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CafrLuum
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38699cf08dfso15128584eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078010; x=1796682810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
        b=KyhpKg9MTdt/uQNmvshZfm4lxBxLJpbt8SbNZWiuRXP0ZD82ZZ9Lpgu94i+k4FqB68
         UTQXWwwfYSNgt1T8Ligi8yoPRgimaVbKhcs0CLryZvixP7x1Wegh8IqMQy4Y0gttkEF3
         q5fJDs1AK5BdQ2aICD+bHu1qTi8IuTtJTUKnfQz1Ne5o0cxCu1gYgr2Wmo+uIMhkv05D
         yjJYES2+Bm5wzULU36N8VW9LPkI+bCl7HW14HXOJcFG/Rsm4TfTeNrZuObYI7nsedoEM
         mbq+zN4oLBPsw4NmvP5th4pG1VSYSEwHkQRhL/ps4yTpPiXWMrcEu3sUbOC3Ebg4Y8Q4
         B3iw==
X-Gm-Message-State: APuU4Z8y6/suUgFhhzki7aO/Qr+115Axw3zBAIRO/7BAQGOccOCX+ePH
	wdsnF+tAbYCsPrl87F/5MrSKzxyV5Aybj2MZr5SPswhMU7SZ23zJQ4M9gs/6ksN/xBX7G82Ls2/
	86uOgI+YNPndwJt0vLrGLTE/9MLhTN75a1spnU6wBc4wP7XSSqkCpmFRReBkpGIVHdlDJNmLY6X
	2M62VkFsMygAuNNArdfv3aRJJr1yWVNizQfYblg8QEYAua/qQukbRz8qcNEfmWVcaOIRb8nHRox
	uC81d6dKUfry14/vt1q/ssN
X-Gm-Gg: AZFdTZeXDGN82eUwu1tZVamXEa3+icxbHdl/KeqToWS/2tqxKuyiXjQ0UNutXTX3pOu
	94vtMEBD7lrIYjteU4iTVEbpBudOg2rfWqv4bqbNOI2NTW5tB3Rv95XPqD1Osllgy4+qF49MJcp
	cVRUCTRChzqexWbV1bsvHoFhlU4/5p/3S0cBAsDkv1CPCCvf5X9kQLs+kSrtTcASJ5VqmFfBW9a
	Iyj4ZxV9WyXLD5xO5IDga4mv1QA9nIHa5eN7qtnsSdqWh7tBjy+2/hN+KGIJgGKWgnVUKZd1WUD
	pLkhImAWJSidOF6Hj4qShMh44UYlpIRitnyjhvXB1LmUIidJRgaa+QENPqfDmnIoFilMposfSJL
	Pq597v3nBD7vhZ0pdpdvMaN/yDCWRbt8MgGzwuDqtObX/uyCPnms2bk6SyK+inmyxLylExN9mWx
	bUcZJU4Id1dAfs1X8bMZ6u7zstPga+nDJkcI4ILlZfZ20=
X-Received: by 2002:a05:7300:7c08:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3856ff5b880mr53544082eec.27.1796078009593;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566cd605dsm5518127eec.12.2026.11.30.14.33.28
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so14192386eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078008; x=1796682808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
        b=CafrLuumcyWBzNGxR9rB1SK7zJsMJjaoHb9U997Xy4sZOnb/LY4opdInoP2Kksexc6
         +n25fhzXtsYwza5colBCVkYhDTGqdvGdrF53fIeQpEuWToDuEWlLBcSXY0lZ8ITGM0Y9
         fGF5FFws4KVdDDb1NZ4za3uIH+QdAW7MlLKcE=
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr31943314eec.5.1796078007466;
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr31943269eec.5.1796078006479;
        Mon, 30 Nov 2026 14:33:26 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:25 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 0/2] hwmon: TI INA236 support
Date: Mon, 30 Nov 2026 14:33:08 -0800
Message-Id: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for the TI INA236 power monitor which is
virtually identical to the existing TI INA232.

Yuval Raviv (2):
  dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
  hwmon: ina2xx: add support for TI INA236 power monitor

 .../devicetree/bindings/hwmon/ti,ina2xx.yaml  |  3 +++
 drivers/hwmon/ina2xx.c                        | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)

-- 
2.34.1

