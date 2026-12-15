Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303927;
	b=o2HxeWDG8pt2mCnjEOb+fiSP8JL0mnxbU23ZuyophuMMykWzXxOA9ZsADoRX9XS4QMqN
	 mZ0nhDsysZS2A8k7zghz9uhkCO4fsY0S89uc9jlI5h2Tt5lXaVs3xRVG051li0DKizyFP
	 4qV/HcvECUrR19bP3csVfrjIFJRC/CcJcH2+5zJ3KkMzJI5jQhq3z6b29h/K5plKFmGmK
	 ZYnzIMNO8Zuts22Yh5guqinxSvOl0SN3P5G2EMUhlXsMDZHL+Ou4R16ob5MvMcbpKE0pS
	 IZjP2RNBxjRr8MyprPDIgLXar2gF2h+41OCoD/g29J/wv5UxKpoAEOJKiGyIkAHxD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
	b=sdI2EYG8PtlQXIOiHiXK0m/EOfLy8MoAxbwZ3kPUdoML3EzoVifkhLkMhHQJSiEFFzEL
	 qQbKKaQMOlfpEMyk1/xziQ5ETZnS/e4KtK9H+jljrtfQo7KWeKbV+FZXIwcYw5ZdnS6cq
	 9Rkqqh8V8swhtMhc4A3J8F1m0Jr5rja2Ur1p3+zQOmDmwDnXo+1HPXrLGS0UznGCrUefF
	 GjDhyEDHV5GpiEE4B5Au+AmylmyzOY1S0qgpzhsztAxqzcbC2UaKt4rmY4CoNfu+urZqp
	 mHo0xtXuCCqZ9OeOFiQeioPWPozBDz0gBnnF+te2wWHZaZl7IDXCXM5QoLBSF0SlNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF1tVnGf;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09524606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09524606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF1tVnGf
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5365f9a04c5so2284711cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303926; x=1797908726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
        b=fF1tVnGffkgc0uvAwKnh6ZsQP+3gpSXYppZ6hzVctQtHknn6Bn/RK3lDsH4ONaPgQW
         F5790dDQ9TJzsvTGeHEPhL3XazQ4OY8qlzQwDyvAjcVvX8BOEiVj5mziD4s2pBcd5IKB
         K1xYsxbbjCKJ3x1C6abUdmHTmB144YbrYUXSZ/AHkDzUIu+uRt4wMb7TKPnLcx6PyHkz
         S0O4Ih72stK800uM4iYvlPylwNH6J23g9KZMCNoeaRgKLXbN+c0xiU8MVJLbU1ZTLMgf
         8nk/fwx5QBu3bL5p4oRHNHBAJGNkxKe5fU6Ht+biz5dr60qqNgp1zW6aJhg75geCTU0i
         kavA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303926; x=1797908726;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
        b=IjGyJf9lxhpQzoaNvUrfwutqRaCeSRzC2V6Na+mtNxer94ffNXgp93e6rNB83nslK/
         rLasWO0R3u514aBr5ggy1NUac6/iDRACpcb08YiZlYmoH85JPwKpqTuzFgyaSTlQ5kB9
         3wcGc0kXYVvgpMD/VSSJYWJzSa1BkjMQ7Jwwbaqzu0BoLe+UmRsqsmv7maS1dOU42LVY
         S6PLxXjLEln23aXkbC457kTWVkXe+4bbYavtaoqn7VVdyofx6EwioND0w/j+vBT4VnTM
         OiC5KqvkI1hb76AZaokUSd9IyFDCY6kezWSQAorGI7y6fyOhjb7+NMC7GNShhm81ObVJ
         Uq3A==
X-Forwarded-Encrypted: i=1; AL+hErHwuIb6cxp6VsWYsusOnnUVR7KymkIe7WMm9N/VYzW3pQJ0Cfft+VMqor/pdtE39QEqDLikRt6XwzkguOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vXdXR5YM3r8PjWem1KuhCyYNdFdVLJJfsGR07KX9SDvX04qG5
	RdYO36fuY2I5KrN6CZBvVPuuhUHv37WtIhpnGDTuqcJcxurlY1h1dm/h+c7GUGlZ5Z3SYQ==
X-Gm-Gg: AZFdTZcIJZuy1L/wOy7imk7R8yo4u8IksLuUv2pvScpVhdDIrU+n9BWiuJhpzdXaH1n
	Xo7/K6Z5pZ3CcF6aWHw+l4jCkeOKmiAMvUiFBXQruKKeSDwG3Mz3YJmzXQUdPjeNJhbbYmffPT4
	Io619WJfs/J01HsZwYsNttXUP7NSLoscg8p7mPA3W68JCk1jSnfv4/lCJdS/G3dtSDFcq6ZfFTg
	Toy/hy8BLOBnMiWzm9xqpu9eiEuzSXlawDgh9GkW1oUupRzl23yojoXO6xEaAWSQE4UbOOHeTmk
	q2NVwHKHe7oFWICfWkjCiL29hOPyL0erJTJ6jJRkUNwiGqnu4yiGp161Mf2EBTspYlOoCqmZCCO
	SRNPQbMbRt1mN9jb5a+aMFaXtTGEW2OKuelx8lOg9+snG6LEimf2uLWqhBGW4Ib7q9IOp0A3w6c
	XJjlFy2OTMbOkd3vvLpvky/hpqBW4EMhmp96CKTetUbrp+jEJEzA/HXbchCIDV22DNuydqV2QfH
	G5zXhfAA6Q3lbTYgtAHn5DLhtTrVWBTTw4hsiYxwv77XSaaO9UteIE7lxRRlaz+LMy28Q2xuV7Z
	6TgPtMhMICDSGc4sNeP4VK6yng57YWud6vHTyDdCdxhWu3i5M7mHhaPibXw6c10deEXnT0+Q975
	OEY5p1T9w8RoQNvEp928D+qqQIQ==
X-Received: by 2002:a05:622a:191e:b0:535:a5f8:a5c4 with SMTP id d75a77b69052e-55eab5e2adbmr158956861cf.68.1797303925701;
        Mon, 14 Dec 2026 19:05:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64acsm1422976d6.10.2026.12.14.19.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:05:25 -0800 (PST)
Date: Tue, 15 Dec 2026 06:05:23 +0300
Message-ID: <966c1926b1819425381fcc851459e828.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/memory_hotplug: add kernel-doc summary for
 try_offline_node()
In-Reply-To: <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
References: <20261212201536.20-1-ndokutovich@gmail.com>
 <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

kernel-doc -Wall reports a missing initial short description for
try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
v2: reword the short description as suggested by David Hildenbrand.

 mm/memory_hotplug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..b64b0f586343 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
 }
 
 /**
- * try_offline_node
+ * try_offline_node - offline a node with no present memory and CPUs
  * @nid: the node ID
  *
  * Offline a node if all memory sections and cpus of the node are removed.
-- 
2.43.0

