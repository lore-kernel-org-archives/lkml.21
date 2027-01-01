Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786034;
	b=1/6B51rAtsWbLc0MBFb2eQotQBVLT4yB9U7zMZ4xi+Dj0ZWnE0+bGwDELTHYDdIe3rNJ
	 mLTLcgOevKIyMyfP8j9ycRDSUSzQltx74c0G+FPeKe7rGh53wYl3zyA/flLAG7NlRaJkx
	 p1s8M1yUwWT76cLwdaWzEVzN5aeSMNHVTs9EODmzEsxIJQIxRKpINxzrAqIzzL0C6rIM5
	 VauS0gNC3jl2eecLbLb2b/nXWmbrJIrgY/FpCC66O4AJBzpe/Q1hMKoBsHU8zyeh7PZL4
	 mVwS3tFr7WlZo4McJW/NxbuCxwhHSUSqHwPxTHsO26BuAbWlJ8iueoV9q3h/QGnzcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786034;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2uNcR7HTTx/v1ngvv2KaCxXOhBN0DtENZQfiB6d5ams=;
	b=jRP0SpOYqZ8zHdC83yUIhC11Lls3WNkoeXX8RukrDZQV7Q/iO/IxpT9MclJXJKqiTL/b
	 xWMSTK9VsOrHydHnNTV8+OP3o0p+I9kVgwGAtQAbXRCq+fUXxBkgjI8dxnkMH9tnzrNPL
	 F/bSGB751hpQT9aQu8zvyu4eE6nSFln5ajXfLe3Vkb9dafmv0JaapCGi1n8EBLs72McVo
	 JjPfj3Iw/Pl4rXjNnWN2B0514nBd90pTXExgG/Mk31i1nehnLnueezCp8zBAwohjh7zKO
	 GkbJG7cHKAc1KbqPzjTPfdBZ2zdvN0nr2j+4f8JzSwpRUd3uLbtaG1pGQxjZ5IznqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ICea3e9M;
	arc=none smtp.remote-ip=95.215.58.242
Received: from out-242.mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22F5606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ICea3e9M
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TimAc1ZTeGwKQUvjIDjqhx4dkkCNoudxy4xhXARR/IM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798786028; v=1; x=1799390828;
 b=ICea3e9MiytFsG5EBSTHZB0YWoehp5LdbwaruX6FC4ldcM2ywNX8pfoWMeg7NpOtaIMlFzpP
 zBwLiLWpdlRATFNBfynvq+4ZP8op1iEieLoTCS7ylXqJjTGQU/p90CP7tYLr0StvDSp5tE3nybS
 ED0FU8umKQ3xeh4vRtAdojTo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 618b88e552b3e860;
	Fri, 01 Jan 2027 06:47:08 +0000
X-Mizu-Trace-ID: 618b88e552b3e860
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: prasanth.ksr@dell.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: mario.limonciello@amd.com,
	divya.bharathi@dell.com,
	Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>
Subject: [PATCH 0/2] platform/x86: dell-wmi-sysman: fix unload deadlock and heap overflow
Date: Fri,  1 Jan 2027 11:46:56 +0500
Message-ID: <20270101064658.62772-1-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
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

Two wmi_priv.mutex fixes. Patch 1 goes first since patch 2 adds another
store that takes the mutex.

Tested in QEMU with KASAN and lockdep, not on real hardware.

Muhammad Bilal (2):
  platform/x86: dell-wmi-sysman: fix deadlock on module unload
  platform/x86: dell-wmi-sysman: fix heap overflow in
    populate_security_buffer()

 .../platform/x86/dell/dell-wmi-sysman/passobj-attributes.c    | 4 ++++
 drivers/platform/x86/dell/dell-wmi-sysman/sysman.c            | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.98.0

