Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392683;
	b=unvckhd8jJ30LwX/uduFyE71akr7SYBGvpzNa6rr4hOJoYWjsCA235Ff1mYTv7Kvz9q0
	 FF0QKuNvE6ceycYjWUi0j+Wo2PmKMOw9yr8mnpTsyx0j2PAyDjCmI1ycmElYB1y9QwOsf
	 eaM8/BlFhPxqq2p5tQZL8mxbBpYwJmNRMcxatTZ3wn/7BlO81DWJKRlMhLm6y/JfImrZg
	 xVgvURR0qhK4sHa4Nh6AtG5ZMo7OJAADtfeevf53iB/IhbxBB6OMU1G7jAeJZ0x/zwNML
	 JZY0ChLcoJnad833j3p8T/UgNl+EHtkoT29GTI7mp+Uxb/uBoz63aLZZOr9h9sRVE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O0B4FqWa6vE42BcoRuqUDZjCKP+W7CZbq96kBh64pRg=;
	b=Wx5knHxyeEi+KSLxna9+HVd4/LbPyE1QdeOn4yA50tV5zIGtnhuMe4KSumhELWo6QLra
	 X4tqlTan8wzP6Oqdgq3OJsOuZE/tQ5GWXAF5ys/7Heet8rrncuHgm4ki/37lgfriDGkE8
	 b3VwTVPn9UPgzKkbp9ZgH1pfYolJrvSkykZodj02QR2y22tXzUZDnEZlVM0tNZ5ZAJ13x
	 mUwzRVxPehhcOjrUufBjwXwg+FEOri25+9dM92tX1BPMiB2h2WlM0pZymLHcxyMoJ48Yh
	 ay97pxvUhZ+gs4IGoSC4SFf5ktV78Kq0g6PKOSPuMaId/yJ5LYHm6gBGpEr7owfoLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZlccMe0;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D8B606A683
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D8B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZlccMe0
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a07078200fso566068b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392681; x=1796997481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0B4FqWa6vE42BcoRuqUDZjCKP+W7CZbq96kBh64pRg=;
        b=fZlccMe0l2C51FrqtafuFV/k9ZzpkBQNkzHMQ1YTzI/0AyrXgpQsjbq5u9ldx3/xpl
         y4M7H9krZGl9Dwxdc+6EZHr4iajnTUzeplS4jVaXbehACxxpytpXFvvLSOa0/eFOEBL+
         27zXL22rQrvCG9URBWiafzQ7c05uB/aNvGqQBaLwqJDhb0+1+E7B8e2C0RXtPSUXfO65
         U0in+j2vuUW20Au9nIKHKkdc+p0je2h7xMQtfw8a0kyZNf7spkgiORcqBwlr5D186oCo
         r+kgnSE7VUJCNrbdJo5Y4c431b/i9h4Oo7Tj6uhz9wo+gCv8EgV4E5xF0xL2pY5sATgA
         VXTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392681; x=1796997481;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0B4FqWa6vE42BcoRuqUDZjCKP+W7CZbq96kBh64pRg=;
        b=jzSJNrNmG/ZVk/fwSaEqITtlEV2qStg3a8J7uTFi3nBJ4r+cBoE7rzTRE2oSKR4Wwg
         3LSPQ7X3MSDP/VMOHycuq7u38vvkcwr6z4+XTjvCODY07I9ayHPP+OQQQqjvJzKMU8MI
         EtswcXtcd3a2Kc9z51araXL9XFpyv2zw6SD1Tm1P6OWtqx9YjBkCel9cYOQAipiU7v/C
         hvSSlspu7rPQlRjAMOKbWeqxN4R40176e6InC1l6vS8IQCxm85lvqiyxlkRhEQI1JEhz
         zQty21NJvXW1ctzQhuHW4Wn7A4EOhRx7NSQ4vstoGCiZt85jjMH5s0Rzs8IV0ePAN4YT
         PuTw==
X-Gm-Message-State: APuU4Z9A/9zsRR2HRJrsOFk3GToJQRqsi6vgkfS6+sY3ghQJYgKyuTG8
	xBUCw7K3pAopyYcGTmqDZToeHMFnpSMPUKVYJsn5M8bRa66z/5Qk+6dx
X-Gm-Gg: AZFdTZeBSDtVIDN6cByxbSdiDs2KY02fDXtGstTQhlxM560IHRR5posSPopwV/SAzXd
	Ag2dPkLha/Np4k44G84ayOhAEOOm9RpFUyfmBWTNZIWHjnqSeQ0/hyOf6Cks/6EPqoaZrxWXO3l
	1LCrl/6olV1P+j9DMFMROUvWeLRmNHo422M4re0iiV2SUJlZ/99J3N0DLhproxolqoxUsiZmTO3
	puHvgIjUQPZERggNdUQm2kq48w/0qBrudbkGjnluT/BN4IDvNCqR56/xr1HJGKCFbbI3ADU1nJz
	jDQn+B10dL91Jxm6McbWvh///HJJSKFNxRkfXSVYwrLRsvHvsKUM+uT+j2oHt507JmorN/lTzwg
	j8JOddLJOixGqusNA74JEkW0A+ojwnBpzA0uomADS4DPrzPkP7K+Y8aUszUOC99X+ruGWEJUFf9
	wek9mE0HywSLihlLFkpkAnJ4Ui8uHdtetqE/dkr8ezfUEmK+DLpvCz9oLTm2sEbUxEiovxZE3RP
	cO/KEBxTw+JCw/Xrr2NX+lCodM21pPIZ1YxXcU+QM4DZ0b18XKWSTDrKMLBueRM1dyU9wZO6nns
	HSXZgO/v+0tu4g8XDteZJP8PVwtT73VcEnSow0ExER3E
X-Received: by 2002:a05:6a00:ab86:b0:8dc:85d4:56b with SMTP id d2e1a72fcca58-8de2deefbc5mr2230527b3a.38.1796392681240;
        Fri, 04 Dec 2026 05:58:01 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1388210asm1532296b3a.53.2026.12.04.05.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:58:00 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Unsung Lee <unsung0317@gmail.com>
Subject: [PATCH v2 0/2] cxl: Fail region creation for a root decoder without a CXL window
Date: Fri,  4 Dec 2026 22:57:52 +0900
Message-Id: <20261204135754.639574-1-unsung0317@gmail.com>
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

When add_cxl_resources() trims or removes a CXL window, the window's
root decoder stays registered without a resource, and creating a region
under it oopses. Patch 1 rejects region creation for such a decoder and
logs the decoder when it is left unpaired. Patch 2 corrects the
add_cxl_resources() kernel-doc.

On the kernel-doc question: the trimmed tail is not usable, and has not
been since pair_cxl_resource() was added in 0f157c7fa1a0, because a
root decoder is only paired with a window that covers its whole HPA
range. Making the tail usable would need a different pairing and HPA
allocation, which is beyond this fix, so patch 2 changes the comment to
match the code.

Changes since v1:
- Shortened the commit message; setup details moved below --- (Alison)
- dev_dbg() for a root decoder left without a window (Alison)
- New patch 2 for the kernel-doc (Alison)
- Rebased on cxl/next 5ee57f66c2

Test details are below the --- line in patch 1.

An AI coding assistant was used to analyze the bug, draft changelogs,
and automate the QEMU testing. I reviewed the text and the results.

v1: https://lore.kernel.org/linux-cxl/20261121105714.1542859-1-unsung0317@gmail.com/

Unsung Lee (2):
  cxl/region: Fail region creation for a root decoder without a CXL
    window
  cxl/acpi: Correct the add_cxl_resources() kernel-doc on a trimmed
    window

 drivers/cxl/acpi.c        | 18 ++++++++++++++----
 drivers/cxl/core/region.c |  2 +-
 2 files changed, 15 insertions(+), 5 deletions(-)


base-commit: 5ee57f66c2cc4565b35967ef64a02de2df1fe0ab
-- 
2.34.1

