Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106541;
	b=sGqpahaQx0sl49AlnWC0LaqpYrB96gXGdyeCspphXxiFJeGFn767enD6x224n3H59LLi
	 hZAZ51Om38E5na2PShFpE4YuohmnCIaX15Wug1wGOnfkhQPNYP5cgyXLVhGC2au9QRV9J
	 pzl4n5+w0w56FWyJ2S9HwrvQ1nKjXcbLhfM8zfw2WeopjcFpwIW6qJ9ZMNKKulxTKt7qP
	 g1SYQ2x7iunPhPJE6P632W+fF3Wf/iiShnZakVfbOFL07QrHYH326RRnPUp12a/uSb+Wu
	 ISxtKNx0XKvrv2zROOxRlWLsxQSQs0p7oa+yV9RBucjT73/p66KQCqxobbNit6FZgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
	b=0xbIQ2pd7JubXWxWBotxuHZ6gMRDalhXhLcWqYsMzfe7+EzF66IEntzGPu4rPzEWcpeS
	 EB6jDaBpk7CC6vKBh12kcH2gF/tm8+4D5aBSG1Vm7wscgg8Ad024gfv9ub1ZSFx0NaDVD
	 /2BSkuNmZcKOhZlX+Vx8WXJjUoYimYOMmm4zkk0BaUiRE7axWagNlROEJXVdt7QKoSd7Q
	 iSnRQwQvQPxhVAfciSR9ME4S6IgTj3n7glKLmo7EF0+hMY4HN3C5Lk/l1T8ZAs01FkLB8
	 II+xZ6BidpYA10oVK/WSA5XnRxTV+5XqWno6LwSjsCptI1w1To78QK6VPnX7OC2QNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACvP7hBX;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B89606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACvP7hBX
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eaf398dd6so1916411cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797106540; x=1797711340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
        b=ACvP7hBXsaXlUFBJtXRQP2dJJ5LFTQmEmyOiZ4yLDezBaXNzcxAWqUIMK45Q+RQ/Mj
         pnZzqFM7LyVwxa/b+Hu5J0WxaHuXxph8n52QFiu9/CXNP7Y8STdfPnU8cTDFotegj3VS
         wZQZZLR4/xqw1+1R5CU+eUKHKA0+wkef94cHgOBGayN48F4IAToY93NMgKahWzSysJE2
         fby1/Pht6kgxENEJeUa9G87myxAX91uVM25YCa9kEnylEJc6ncKZyMpb9fMKEEzZjXOO
         J9ks6VF8PDP+BL5fWdfsrliaxyGjX2CNn5XvbfsT17wdTfbL92vPwm5KQidWiYpiYsef
         oHfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106540; x=1797711340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
        b=KH2/B5SaJsI3F7J3EzzhobJDvAFPnZ1ftp6ULbuIuk0KkRqa4o0xKe5axEBvWzGgjK
         Qzye9houeVoxoRa+2jBWasn/oK7o8n1CCrXUCrv7uNZBGLd+UI54bKMXoqOJMJVRSn0r
         HPX/KqLLWaYaBgArQlwoZysX1X7blMCVi1NfhI+w2VXitmBMROgCYc0fo5lThkGO/h8a
         cShhR+JBf/f/Vyh4UA1KaZ24cNMcTwKeFe519JmTV2iI3NYSxU7wE8GNAwSdE8vpk3EM
         Ur1XxLSfLA257vx0IHb4lAX+9f/RTvW2FaVydVzkA3/dOcEtzLfvNqS1GHcJ9vYba7z7
         CWYw==
X-Forwarded-Encrypted: i=1; AL+hErFBi/Dzel8ZGdk/LQCxBtGBcu30HEqACc46BVNx04b71nY6/IZ91h+yHZChaPOKOVeGCeG6lcztSmTNdOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6siPvduDevQmbBZPmpcPbJn1MBTEqknUWwEzoC53Fe2mJuYXw
	bWxDaUvRtDagg7nI7OGqPcMMy5q8BM543Qzm/pq06bDWa3Gl8vEujWvy
X-Gm-Gg: AZFdTZf1IE/+bJ+KeWLseAqQyo7nYrEN6SjD0wbnmQ5mCXaJCC2HlPOkzZhXvsVes6H
	tlLkE64SiWf1i0EQFM10fDbeiS39Kty01zILwkr6F8D90lY+XKYwMjRidW0aYcX1xpJuQQdLbeT
	gvMkgE2OV7GfOMCxYh7hfYISjSxZ+p4yCHTm3Y0WGHUW30PfABIh8Q94XS2jKVZUnS0N53iB1LU
	dzS+HcNzXb+OohOcfvdW43zzOA9i6r2w9N0n8x9SHHrh21Ze0EE1sVPWJHP5ypxuKDE/RN56e1o
	PV7Qh/MVncGQtX6LprYwrXAPC6YP1imqnXSlUGuhILHOXNHIDQoCsP0w/RrvOtlMdGmw8stIOmM
	tMp915Kt2zR9mBlPAWqW0H7LoxGfqZQrMOR+qKrUMUhESpCvrD+t9JOGC5L0n++eZxZMLM4/Drv
	OjSCyvuzVduRu5zUGe8LQ4vdaqrXiOWUtOviXxsMFIJQl6EGYGu9TfSQrxQMHYQSfShRc0MG8CC
	Js5r3Kcs9sMvq7zygvyNwePPBYjP+XBKiUNye8iQGq2j3JpWmAyUG263hGsUYTg7oe2CyLDmVjt
	HtxvBWt4UFHNqc1WC6Rm1Y4fCllrBV5RHkQvCIaXe4YmtUlLoGk1/g/O0jJ64/9m3MZxkLpfCeW
	KuQbv
X-Received: by 2002:ac8:5d88:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55eab5806ecmr32367531cf.15.1797106540329;
        Sat, 12 Dec 2026 12:15:40 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405713685sm811256d6.4.2026.12.12.12.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:15:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/memory_hotplug: add kernel-doc summary for try_offline_node()
Date: Sat, 12 Dec 2026 23:15:36 +0300
Message-ID: <20261212201536.20-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

kernel-doc -Wall reports a missing initial short description for
try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 mm/memory_hotplug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..37ea6f8dbb33 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
 }
 
 /**
- * try_offline_node
+ * try_offline_node - offline a memoryless node with no present CPUs
  * @nid: the node ID
  *
  * Offline a node if all memory sections and cpus of the node are removed.
-- 
2.43.0

