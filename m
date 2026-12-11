Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963894;
	b=xM8lDxXDwILyWe340EAxHbFCV0xjceP+i97aYS5vDziOjYbIx6oXlyW42VfbVWZr3u77
	 UyvlBu15ixstg8Fid6+2YHxg2B9Tho625ZC91a9JgsHlpdDYUYFhG9GkSaR9rjbeNlAex
	 9Pv0rF7jsUE/144qJ93Z7grnAUbymZSIn5H18WU/pU4HzndZYsM9S3oUyOkzAtMpU2W94
	 uJnk/HNONbJLP3u00hdxczCzyiwu9DgvwK2b85NirNsFJtRoCOe1B4X64PU6B6NoUJH/i
	 mBJOgd6iVJu9AaZavliHq+TWi3qshXDwqK8YNO3WraM3ozHdLXgoHSEUF4bG1aPg+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
	b=fcAFnzLla9dY1MpiUE5uMoJgLR12/2N08FWe2yra3AhRGWGMfGrs99xiD1Kkyb8FMK+r
	 WvAWChteRotx4lTHdoDtFMWcUaJvdq8U8XJsYuwk4AsHwreQVkyizUW0/aTx3Hv0KS+7L
	 slsuSC5HmHQ140Hzu+6QYYu2BBx+L8QXjqf/uu3Wr9ieQRhJMnKntl4jOLLikXz9NoQjx
	 IWFABINGQF5OSSQdwJO1L2YE2lIJ7QwX4Y+eX4ICvRfCsKDR5UBojxPBDbcyW8QQPBznD
	 7CWbTnK/XdHWFlQh7ibMxxMhW6gir2ZdCTycxw3HivgiYw4evrpDJgmz2vETzHRCqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dmvTqETl;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148D1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dmvTqETl
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e04eda5aso1802407b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796963893; x=1797568693; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
        b=dmvTqETlNyy58sJxeJ5t3+jX5L2EzBe3z02rwXf8C5dYWa2bM7ZrG/e18P8cZmxcuj
         Lh/Cu4Ow1fC8jmLdoboQhtErCRjVA5Fe25pVJm4YKZMsc+wJAzkvRsh8PMWQ4TZ0VDnm
         PFZrdFBachkLEsbg46zzH91GYhmdZVrMNHiK4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963893; x=1797568693;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
        b=jc9lYFV76WfievU3RkjgkUJr2oIYLS9+RfS5JbiH7I1CeEp5ZZ6xmKD7HK0YFzWPNb
         tQWNK68OTwKSuGyTVR5cn/8yCKoVkfTPpWOXY2XmFHlccbHxHFmVw3108TOaEBEZiUOh
         vYOAaFVVkdmOwFVnqaeYRkCVttX0ZfF6PYEAuiY8HEZiAeIn5KkISHHmBBvV0HKfB0zw
         KNcrdfN4jthANjPHeH8Jle7d3c6ikhpuirH/DRD2Tsw0zgLpWXv0Kh9NNC7OJoyUbd7L
         eF2WkRPlOivQh7VHTeqbvJLC23HqovJfyyA0abRPP2xjnAvdwRjjhBsxfw4+HVZ8OZo4
         GsnQ==
X-Forwarded-Encrypted: i=1; AL+hErGezqo2xYWuIQydGu7dLkzt1pZ2BOTldgBrVh3Ea/fl4H5kCLB9N5Vpk8ryUjiGfj6DaFKay//BEXFkMQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OBQm1P32+UwoWP3CK3Kd2TGXfMyVTleiQt03e1sSSEqftNgwL
	y2y9W4pkkDX/kDpR27djva4UNMKR31vQJ7HY/x+vvym22oCU/ah6a2cutrJ6pClHACY=
X-Gm-Gg: AZFdTZcAwxDspYX4XzWCA1qoQ3vUd+tc7DYevBMs6PHZJr7tLQvTs/2VWmMpJP5NbgX
	vY7Bymsyz7BUVnQHT4IF+jouK8kgm3yvwaloOm+VGAOxe0lmDIn4ASvgDKPmLyEua/k9wtyQgoL
	KQOCPH+eK0MWoIVkYWeKDbh2AP2ECK61XIDBz74BqqlqXyXEUD5sStPvu0QoqKM7T6wbBDR3jI3
	FYTaLks80hSsbarPeYsxkY6F3cv5C+roTIuKknUBlnHgC37juVUdb8LTlY8oRj9FiyFZBQF4H6/
	SlYgLDAQ/q5niDluG6+1XiWowPGnLWjCD4f8CQX1UDPrE1mz4MVFwaP0atbHuMVzmO0OUnrk18m
	0x0NxHCbPOFq57Edqsyc7eRmNw3Ya1Fnt4z2Jmlbm/uZDBBzx1q5b2d8+Py7OqAmcdbKXNI2xPE
	UzmmKdl25ZKs9P/VOKJa/R25l1eKbRUR7QqBzoBGQKz9X6rXAwReX4m+cpGpr9GXK6WMaTMRihR
	tX1svKFNt/tM7oEPJCOF5/ulml298j8ggnCKtrxufUu9N5r36Az8QSvyZiZFMXzJX3jaI9W8K4Y
	qJr/tP6TRpoJJEI8hhNb0CMTHX6WlhagxXmOTUQoOOllVcCJ+BQYQSzETif3hvXLxG2YeAGJ1tf
	hJcKO29zaz8G9zQREFGSZ7AqU+f9w1/LgddtoC3DPHAfRDbDB501I6Rt8BoIGVcvTwTvyuN1mAW
	Xz0xqMI0IkH501Zv61dOVmgqljvhSly0QyclAVZ0n7KxaN1JV3x+uGfcQ6kwMHWs/dqvilMBT9f
	T6Txz+6eDDedSHJFts=
X-Received: by 2002:a05:690c:102:b0:8b5:6339:20d9 with SMTP id 00721157ae682-8b75eaefd94mr7356297b3.40.1796963893017;
        Thu, 10 Dec 2026 20:38:13 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm5720777b3.30.2026.12.10.20.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:38:12 -0800 (PST)
Date: Thu, 10 Dec 2026 23:38:10 -0500
Message-ID: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memory: don't let apply_to_page_range() get any more users
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
    Jani Nikula <jani.nikula@linux.intel.com>,
    Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
    Rodrigo Vivi <rodrigo.vivi@intel.com>,
    Tvrtko Ursulin <tursulin@ursulin.net>,
    intel-gfx@lists.freedesktop.org,
    Juergen Gross <jgross@suse.com>,
    Stefano Stabellini <sstabellini@kernel.org>,
    xen-devel@lists.xenproject.org,
    Peter Zijlstra <peterz@infradead.org>,
    Christoph Hellwig <hch@lst.de>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

apply_to_page_range() lets a driver write user PTEs directly without any
of the checks which vmf_insert_pfn() and friends do. Drivers should
absolutely not be (ab)using it.

Unexporting it needs longer term discussion about what to do with i915,
gntdev, and privcmd, but for now let's make sure the tumour cannot grow
any further in the interim.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memory.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..9abcc4e3a06a 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
 {
 	return __apply_to_page_range(mm, addr, size, fn, data, true);
 }
-EXPORT_SYMBOL_GPL(apply_to_page_range);
+EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
 
 /*
  * Scan a region of virtual memory, calling a provided function on

base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
-- 
2.56.1

