Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652491;
	b=JDOmnHu586SxVhmXnMPGkbQKADc6FojRSRva/GnMPn9Uxyq90t+BCeQv7AQA0TNJhAJN
	 pS35NDUAYcuUdFs4K+FGeBvxk9ZgdSCSFgf2ztpmgEplqPRL37GfLn6kxgeecqoDEfCMm
	 lyPKLgZUptXqD+RlL2bvqyCB1cJrGvWhqYB47ZgL0j496uOGo9VLMMXhZiuaJBsjgmDXb
	 3AYR+gleLnc7G5F5i9ka183bFVpaEu+txUwL97su2qbHT0KmFFY0MhvXg3dTGj1IrluRx
	 h2TJVyqT3XUczZScRCkyG+u/ZGl/JhqO1eBdNGwvhE9fshv6gAbzUw/yZmDg/EIqYFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652491;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rjLTQxyQSkm4JEeDHJkbzQD870pfCix9RZXuVQpJLpw=;
	b=CNqTC0t/38NFSeiUHvrfAS2jwzHU4OFmoeh860yVaCmzPWCm+9wEV6HcHnoJOBLM6ufP
	 /7ZV6+DLpRlj898aV+saAi0uKI/9ju6bQs1ZjLbemtKmu+HolBzUt2DpsDdmqZdhMJGrT
	 746h3rxMowrY/rnu0R1JFvD4VqDc3NDfxeV3WoC9Mn8cAoya42ktjkbS60qdnWUwIj6xP
	 /FwV8oxGgn4jwDxfwuSK3419mPGadWnF+glvVK3ZhdGApsMQI+ZMC0E7LWvYXboMihzlN
	 ybsoiyJnxvp719M1OD29gC9btRAgY5tKE7M1U//Ssg04V0IyHG4fbZue+TWKUbKrW9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00939606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00939606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so38194485e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:08:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652489; x=1797257289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rjLTQxyQSkm4JEeDHJkbzQD870pfCix9RZXuVQpJLpw=;
        b=restiB67qsg4gVfZjRBGFTv0IzZDqY8Dj1ZBN/H1+kUT8uJSne9FUBhbmspufmkL0d
         qZa0GqhYb+BUJ+bFRJjJ0pkRO9SfTawkSlHtPdvmS03Yj2iSYXKqhC5oBgBUaaKVLDCY
         43b9zbmgmRVEzayW/4x6OcG0u2yIzbR73q/l3drM+tf1kYlRgz/kRDR9baZe1J3nvoP2
         o0yeByHsQtIA9qTRPoTuMCTrb82rzL2nk2wDeGdEnWs7UjtHFXQbL4RGkFXpfW/EO1lt
         3EwaJhFDaFYKMX2e5Z2PGj6mQdhQUbD/9eaCbe5Smq3bC+34iBiqtX5jZJ3j5b8Ky7SH
         KueQ==
X-Forwarded-Encrypted: i=1; AL+hErGSL5Ow5I3B8DjmRsJ4XGUS0F6JS6RlBMWe7j0VlCYXkaGse0SLJwn/jfawqT/ZOjZYwfnxunXtX4r/lME=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uL2EqizkrT8kAaZl/KDHZUYCr0kppr3j3fEEAF1rj7GCvXpD/
	qZIJks14sm0A1P8z5BjBGcN6MiDkcrS8z1JT1tdnHRIeEvwlS4lG7Fk2
X-Gm-Gg: AZFdTZd1PO5yYGVP/yRiq6KwBkNsfVvH+Q8eNqgr8aFZMraI0JmqOEdk24FNkiiMC2T
	pUjvQ5Sm+Zo4VL3jmu4o1C84hgPkG+zKQfKSfscifukZit7blO2YU6CIG6LOl+w6cC+RHyxTVO5
	SA00lOX7RbSdDkaaaT3JSVOoyrr7Rr8Yok8EWQhMsCbUsdzjrwU1bq2UtpzG4i0iukrkAIJnn1T
	eD31eUVQywk8uCgy+gTdR/rVGyV+lBB4lg4pcqUXaxiCmIyHcfV4Hp5OZ6aWSvkQY2QpAC/W7Gs
	FRXluDde/a03+GbiYOaDMrauIfCaV2S2D5uStVSL19XgJ5wSpd1ozUNus5dKSA1LLu61eQ6r1Ux
	FXrngetcX8Rl7c1uw3fScptcwO6ynmSYHczXra55ZXBwN6SsLjwmOQo7Oy5RY4FuI8JuIevDYwl
	ct+f8O3JrNhRzi9mSdDEqnEds5UGHw7UZayOIDsYbdO6dWEkIGaudU/VU8An/DDgM/8dtWuqs6s
	cjjQQeGU/wrC+B2tqXZL1g0bro5cIuWHJprfbXJUIyqsP5VEoy3jtviHMRgDLL32FsEU1lw1gK8
	o0+nNiK5rWwyhdIUUahb/nwYwpZiswsm01+dJbQ=
X-Received: by 2002:a05:600c:34c8:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bbeb895c31mr238994025e9.9.1796652489273;
        Mon, 07 Dec 2026 06:08:09 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1714d53sm144329265e9.1.2026.12.07.06.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:08:08 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>
Cc: <linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH] mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Mon,  7 Dec 2026 15:07:55 +0100
Message-ID: <20261207140755.25489-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axElxOlX-36DW-nn@tiehlicka>
References: <axElxOlX-36DW-nn@tiehlicka>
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

From: Michal Hocko <mhocko@suse.com>

memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
tree. PRs will then be routed through David's mm tree.

This is effective since 7.4 release cycle concludes.

Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9b112419e48b..87fd8c40cad4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
 R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 S:	Maintained
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
-- 
2.56.1

