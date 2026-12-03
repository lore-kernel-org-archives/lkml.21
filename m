Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285895;
	b=i5H0p5i04hiNJZ1yjDAncCTGDGv2YQme8w/A+Y1x+HA7rgPu2oYswGsfzFR9T9xgd0kE
	 LjZUCBB72oqYi0rwGl5yCVDAK3Uxsq+SYSOJF3WOMDSrBC03Ropi6bSxnk4mBHTI+Gv3u
	 Or8unHue4rjrjGBspWsc5b0kOnBjMC6reEm5FQ8q0tQR4lp4kQsZCKNSloEx9hrUycz+M
	 +6aolDgdk9ZS+WUGSDGSXOT6IAiPOVj6VmAl/mW3ckRlYG6H71wUZpLKAnHOKp0s5GSoQ
	 Dr9xPx3OHpQnbBs8JWHv7VhKlzcq3cOrYYtJwRON0yEjGl948o91ql1GYHYYo3xOw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=sSgRyA6BsraFky6s6aaq6MMHk7fgtUOlYiTIe9mmVpI=;
	b=BioslEY3jdg5EToSwacMLOmpG5q1j6N82xMemXM5B04SkqoHtm0A6TpQbgAnj5ztW1O/
	 FIU97BbzA5F6FhT8TBUQCE6qPmY0ysCnvBCqzqcmFRZufbZ5eANsryicr80EjZUCsUAyw
	 jD+WVsOrtSKH8YY7sljq17SgwUdjNS974pM8NMH9cxYR8vqEh43n3vGkW4HNo4jYbFv90
	 2BWGA3gUmzi/LHGhwR/EQ9KgP28/p+LdHTtNvyXLWI/gjhf3NUBnfNjmUr1OaKY7z7/hK
	 OZx98U1jkTY0DxHAdXAZq8spahxe5b59Gow5j18nqHbVPQXgTGG/UvGVRVIm/7MPVsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YmyMRjuq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A786606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A786606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YmyMRjuq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb61185057so88196325e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796285894; x=1796890694; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSgRyA6BsraFky6s6aaq6MMHk7fgtUOlYiTIe9mmVpI=;
        b=YmyMRjuqEW+dRJNnQks3plzxYZct6ktB34vL5hUEipkovC5uWjNe0grlRlJP+0/2uX
         iIWbsrNwV9HYgErKnUVyDMBgjfr9F/387ie9nIbEGtjCRNKkYtGmsg0jkdTwH47V1/LQ
         jgImVkTEGeF2drvrFXau/JUSGLO9ATZp6Ir3m9mGRhNhL3dRs/opIQRAjrIDV5M/Lw/G
         cgeqfAOtF1pQErV+ZhdSTwlY/nRPoLJY7d8at4khc9yeC4nSG4IgRwd6bcIUJW6HOKLE
         nZiHPQe/QPfxDUc9/QQmQrgaU2UURA16FVOOKo8rNvXzSqdLEXlwubCaM3Iz/s3yNO3j
         J2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285894; x=1796890694;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSgRyA6BsraFky6s6aaq6MMHk7fgtUOlYiTIe9mmVpI=;
        b=uO9RWxbPv9rGyVRyxHH9PIUZGSzjrf3mGMFyB7utXoRgSJDERwajwqn/pOYsEBD2Ds
         oMztAjtisBcRm51aw43jm29caMoBLZ9b8KjuJ2NCFff5VrVmhRZD1zMfXNKY9y6fa189
         Nh0Xv2hNyF8wDTeDLKt2jVxnpryIgOLFHQE56UKnt/Walb2NUOFapcsUgwWoaPHHJcno
         25/Hk2N2hHNvWnZVFRiWGYUUW84clOdE3LZ9SkyN6VbBCWtCM1h4L6q21YVeM+f434Im
         riQYOEvdR8JFWMk7pDHJ4zjFj5eYbiz4vhN6OeU1679bEwAVHGlYWHHOoxe1GLvVh8u3
         z+fg==
X-Forwarded-Encrypted: i=1; AL+hErHAfQ9Ui4Xn/ZEYXV6HRXZGFSMSDpMPxWk+5qGpolJLutEKarpTwKXBWUXPfzYZMzLLD781CmQ6YE0b9rs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fdHIDRDjIaCEiEbIIjYCjz6LbDrXn2m01DTrAS9q5d9Oun7wT
	+gDFRpxgZRZDywNsjh9p4zx6HTfYs8HaM6A11hz1LKbJkgLzrUnNxOKrWg0mx2YRZeo=
X-Gm-Gg: AZFdTZdiZLVB96DMNyV/Cdh89hx77trWyOrbXsM8p0RN3+ELac6l8PyVbNJRsR0Y1nh
	FksMj/LzwvX3D6oGDhA5qENkeawel3Durzdekwlqem1Q+K9XyPvVElCVXFcDPCaeWaXpxUDoVC4
	ke9Gwcy0XopTPEOIlAvz6c+/A/DLWFSWp3DStArE+7m0nv7PCVOgPEiPCRomZRDQAQ2CSf1sbcO
	j/OMUMKubXs1P7wEzuQ+bngMAZjMLhztjQTVHnmxQamvYvhGJgzjnreMOhgsbD3waruh7tKz7UE
	cEZL2fL9hPU1npDM86s/jzkiqsCfhwNm7L6zyXSuiRceZnhroHOocSy+3auRnmhUpB7xSn0UHLu
	b4vrTBakJzibiJun17Q47Rr669eMCQ23qjq/1qPbTPnpa0JPdX2biUXRckJFbh6BgMIOuIxGBbI
	qnf+K0mc46reHCCZACfzKYHHBMAJUtk3xJleK+JYMcxyDW2cLVzqM5Pff7zmpc5CNW+bNH4qr2k
	W6gqgQybK4uUFCVwMGqlpWfanIMdSsjKWnNVLAmFE26YvZa1qbRrY+DGXxcu5kfo3eaA3c09LNR
	l32LrA8ZzpkbzGXLYusu0DePa3kUVT3oTMRVnifWIxDzgDqsQ9iLnlEl3DqDMEI=
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr168436365e9.1.1796285893864;
        Thu, 03 Dec 2026 00:18:13 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm835743525e9.1.2026.12.03.00.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:18:13 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:12 +0100
From: Michal Hocko <mhocko@suse.com>
To: linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeelb@google.com>,
	LKML <linux-kernel@vger.kernel.org>
Subject: ANNOUNCEMENT: memcg changes will be routed through a dedicated git
 tree after 7.4
Message-ID: <axElxOlX-36DW-nn@tiehlicka>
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

Hi,
let me announce that memcg related changes (those that are covered by
"CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
entries) will be maintained through a dedicated git tree and all the
changes later pushed through David's MM git tree.

I will send the following change in a later 7.4 rc phase so that it gets
in through in 7.5 merge window. We will start collecting fixes for 7.5
and new features for 7.6.

diff --git a/MAINTAINERS b/MAINTAINERS
index 056408bc086e..3803c79285d4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
 F:	include/linux/page_counter.h

On behalf of memcg maintainers
Michal Hocko
