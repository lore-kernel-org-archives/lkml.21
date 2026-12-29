Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558943;
	b=WID303wPCw9/zsykx5eFv67DS1lz3X32aplkBU5RKQ51afytHV7fve/QLNEsZLU3AYrH
	 V7l4xDSnGxKRCjDWvJFgfTrL0ay3nALhZDkFZd96AenVK9FGtQlFz5mwifKGDWX193iYN
	 mIVvoskbLtNf/rg+uJb+SBI0W5xY5qJtdwKdoZs30Pn/9iPXLuNNTMVMVyrmDX4sFzE/c
	 AkFWJFWLHX2jDWmZJFI9/HcmWGo784TWUO7DdxYdQw6cD7Pr1+ApgP6HNNb3QN0Olm8oV
	 BGKNeDRlpCKlnmIz8t3CcTxZ89ABIQRXCFsenRVMc5AVX0rXa+1PWRKfsPjEuCOKtuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CV4V7U/nXctiR+2p4m0XNdxeb3sNLL1f0iWW8iQNGhw=;
	b=ihM6qOIj64rDsU8zNEGTpZUIwFVQ2gFFKKnX4ijysgsJR2HAdTuqYtDvhpvE2znm46HW
	 b8BA0ElGSG2DteFBHrvbzYEC9yxhEwUSA7WWOt3XR0DQ7C0gfiM1q5dMdMB6/8zU3ykFm
	 xqxa63gC/o0pm6kXjhuKYuVu8cJR916dam+bzHDzCF3SlX1XRVtIfleBznFa1FwPZ42Jy
	 zToK8dtkevnb3X15aHzM0YmSb02UZUL2RWrYRqYFc3hh1GyId3rRgOIE3IEx37QYaQfN5
	 IoGbHFsPagdKjcr1l0RbnLuHlDk6GFk0afqREgo7ARWZ+PIjo4t+XG7miFBWtQ6ExKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mef5OyIQ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D328606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D328606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mef5OyIQ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3901124a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558943; x=1799163743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CV4V7U/nXctiR+2p4m0XNdxeb3sNLL1f0iWW8iQNGhw=;
        b=mef5OyIQZg//Og7kBTZD37vvba+NVIfv6HeaCKffDzsSthN5u71Xlfs6f2Y/4PVKdt
         3PXcF59jlkD+0iEwkUu6vQDxdiqxbfni+SB+bxSiR4Ojdk0murlK90qHxtJr9hLVhPQE
         QtjjMu4y41XWpUF1CyOlvAFlqB/Ttns/bEMIOmACScBzEsbT05g9nWpM9xU/uBOtyY4u
         V/UjwS9Ylg7GoWBytGMaBI0o9c00PXMQ7ktSfJxOovkrWYXNQmAn2vyrW1FKfpv9DJ62
         CbwXIfdglRVz5O3u6Uu+hu9sbmS0MuHmO8x8mX0USZdpfZ0dsKLfQOLIWL5gCbmYwb9L
         orvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558943; x=1799163743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CV4V7U/nXctiR+2p4m0XNdxeb3sNLL1f0iWW8iQNGhw=;
        b=Z5J7W6dtYHdLF/tqrtoWT5uE04MUpu7EKHdWD7odIvezg97jhVWc7HxJyUGFtIQeMN
         SK8DzAcng/Ysq0J0P8iJ8wNVdR3mOBeyIivO/32u2a9L2M5EwXbVBbSp2Pfo24Dmh4rf
         3+hnxbZMKbjRG3vGEiwXMzOqXcuAw3bxMDkAplmna2Pna+Rp44uR1FylCcK2GEHO2YGL
         iRLtQ995NHyGYRMhec7ccqCXaG65/Ov3W+SMY/wErc9ztAWn6u8pO8ZU0AJyEs6mLm2b
         d7DZ+kvVwFGwwKP4HBBsst/eZhD2l9Qw6wLoN9/fACYgYXm9nW7DfsBnOPxyBmc33Y+v
         prtQ==
X-Forwarded-Encrypted: i=1; AL+hErGHUvMGDUxlX3hNkX7sqF5bAWT/9E5+zck3O579pKqF4CTe7i5XH1rJL77ocAWXIvh0r0XkeWs2HLy9goQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv+Pq6FIA3+QS96hMRh/FUBAnXoDHV0wZE+OQDoZWxhDEaDRUv
	YAw/SYX+Zq2aiVLhxSnQ8gWHnBJn3tyE8cE3htHSiid2xF5UArr1n5kuGps6aA==
X-Gm-Gg: AZFdTZf0fE3kXZ/87SlljXx95fBicvENjSouigsn+gILoPzdOSyv7INkjHPGlt0nPXe
	Eo3KiMZ+j2+gxuX/ewkBqKRIdLqFRHrUwkQW5sci8vKCQeEc6g5MIvWtdxkbh5LpiGCqAZ6XgeW
	Z/orE0pnc+QZ2zHZ4wePpkDVIb6CjNRa47UHLB9NcnFS3jBdR99SIy/+OzJ5gmFGnfgAFvkpTX8
	m0FMDMEj+pOGfk+paWO5EnNuBKlH6HziuEMaS4rbo+2jJh1oeTcXlLU70UVfE+lRCKbki4KPqLu
	ZcKWoSGjLC8pi/EY/4izUqwvK0H2D9JVdwNlwgbqVUa/jNrSv/GMT9cTYe1Sf8UzKH97Edk3xMQ
	9w6ROjnNLjesu1VWP7HvK13oevpyzm4EwXy3FssH2Ze9zfuecvv4QOEcJxSYTjKBFQPQ6I5eaiY
	rwMzOKbEPFHhBXv2ZFnJOSlS+6QNIcQzpVIr81JkE7bnEIUNQ/9+jzQolh/TVCdr72A8fLMKMJD
	e+79tgigrFs8QnxCu3aM4PR24oTtMKZk4ytQVJX5fyyIDiO4YM//+by+ZBTXMZhsQm9dZBMbIKr
	xA/7ilEwpnlyTW+MapPUM6SOyCx4OciKeiZr1EWuFEkOWU4pUFJrNnfgKM6GP0ojOAo=
X-Received: by 2002:a17:90b:4f44:b0:3b9:5a39:fd2b with SMTP id 98e67ed59e1d1-3bbbaeb7d3bmr19993080a91.9.1798558942616;
        Tue, 29 Dec 2026 07:42:22 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm32390110a91.6.2026.12.29.07.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:42:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] intel_th: Fix shared IRQ and workqueue teardown UAFs
Date: Tue, 29 Dec 2026 22:42:13 +0700
Message-Id: <20261229154215.1603201-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Two teardown/error-path use-after-free fixes for Intel Trace Hub:

- Patch 1 frees shared IRQs before removing subdevices in intel_th_free()
  and unwinds already-requested IRQs on failure in intel_th_alloc().
- Patch 2 disables msc->work in intel_th_msc_remove() so it cannot run
  after buffer teardown and devm release.

Both patches were found by code inspection and compile-tested with W=1.

Changes in v3:
- Add this cover letter (Andy Shevchenko).
- Patch 1: use while (r--) and resource_type(), and comment why
  devm_free_irq() is called explicitly (Andy Shevchenko).
- Patch 2: use disable_work_sync() instead of cancel_work_sync()
  (Andy Shevchenko).

Changes in v2:
- Patch 1: drop unused err_chrdev label (kernel test robot).

Cong Nguyen (2):
  intel_th: Free IRQs before removing subdevices and on alloc error
  intel_th: msu: Disable msc->work on remove

 drivers/hwtracing/intel_th/core.c | 17 ++++++++++++-----
 drivers/hwtracing/intel_th/msu.c  |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

-- 
2.25.1

