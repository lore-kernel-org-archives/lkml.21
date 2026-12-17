Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521660;
	b=PM+zCaio6UtdxAcdtql+bSgWlfHQWMOtsFypJGEH7S9/Rhs1UgCbff8oplp3XJCjL6I9
	 uXj6OLwmFmpPQdeSoNOtxqkKESc/d+340PmncaiURJa0JJfC8NTjydNW3tC36b15xTL8a
	 o2S1zZaM8hTytrsxAERLG85EojlnIwm+kfnBGAONJP4jrGkx/xEdjh9reNDYfDXWc25na
	 T1QgYI2PdEaVfLXVQMZ4UBOcabe2UvI+4ndeB9l018cnfyCibBFKFO/bo/VoBI3tISBKT
	 K9EnpGNsIqDbzIl8MaNINr5SzwKjCeo+qZx3yObCiwdikoi83yBEz/PeZX2gj72QLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521660;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aKwoCJWRMecft60LEVxbJz/Ip64Qf3jhGdadmPnuEDg=;
	b=B220G3JUPlWp/bpiaC1rlnRLvoS7fYCD5x2YA9eeGVTw4uzS9qaykG7+FiKA8mEdnk+P
	 Ga+w8XNez+0TgcWMvcam5fTr9J/3YFd856WwlJDPw4Sqi4C4aceUzB2S3OXz/OhsJkCWP
	 KCk64IsoVKHB+AHoc+PqCwUttY3fgHPdXxQzVy5p/6KnS2EAGpduJFGnskTPqXQuivv5t
	 UMt4fe7wAsNxFxtISuYX8YpjoiHFUpeO0FTJ0AHijvKhXuhsIHlfm5K6gzZCKJwzoqfIy
	 TrmcmCDcaequzzBsN6sxOe9yrEcLgK4oQBP1S+vRumnHyxjxH1s8OiMkZJHbpIkBSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA037606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA037606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9443805e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:34:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521658; x=1798126458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKwoCJWRMecft60LEVxbJz/Ip64Qf3jhGdadmPnuEDg=;
        b=BszX+HFtqKy1LIhFFVpibP4L/CPcNJaaQB4qIcNEq68VMLg7BRcKI0c86yGGfGM8K5
         2fHk/DAlvoZfVI15RF0oMdmsocow2AjPyOwIwS6EDDedJukuYHpaRHSOIzUASBXd2uut
         imkrOKr81bwj8iMcwy4RJcyYdl30ssCp95CraFMNJLrH3Lb2CgGzKiEVruszj2HhHfcQ
         0MQEEGQevpBiSbGVpPj9y0VzZ0ZO3GmCsIXGGZtTtP4AgH1sfsaYwQGugf2eLsQUD9xi
         tpEJJqnTwyDBTISpJXeVyYxHfJjCq/AFBJM/NE9LMU89NNVLF8mrxaZtqVvm43etB1tJ
         SBvw==
X-Forwarded-Encrypted: i=1; AL+hErGZHhqJevjjQ5yr5DP12NrCHt8YKDjD7wVwSJVgahIeLNfdgyuUouQcpU/zfYVWXUTaCA36eT9tPGXiWSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGk8Jyy+mgrmWiyOyLZVUo5rSGvIIWflC45bJPErIHLt+K+gMq
	Dq9EsWCfutgfyEVtdzCPoAkV5NbpT3M1bhg/5KCTFqMCwak1WZhhCinfVzQrQA==
X-Gm-Gg: AZFdTZd/o3ru0KnpWRldfPE5mpuitG3/5u1fN+MuGLFavvBQwP8V7LWJ3JtjCYocRzC
	f0pWrUqJ/II/8+UeGi1a06lYaB9Mgfeqq9OTZkVKaaL5RtH1iXqylKZQg6E5XCyc5Krf+CekSbV
	NkOmqvCtF32a+PNK1ctqtydsckSsly2n2IOQAZqEWCccWCuHB+vS8txFqXNSlHZd+tEvxQC69Ul
	fnvNdK86wa779Q+X1OPW1mA0OHzTIaO/AjRy/4Iw0DeEzElxXxFovZQ4SiIUk46n/Eou1AOL9nx
	EH40oyJ2vdnaaBuZt8XC4rYEkDMyQDyKJ7ky9HsestvIBUB+BMR/y1RueRWPqQF4nu51WLukzUc
	UdpOZLHDRKGg9qw1WKQ0hdYwbYBGCedH9pWeZoA10+E3cNBBdy/iqiUCTWToxC2zSbUXClo+xr7
	F10NPZK/87WYQcepkH4GSdbcJLhvwe6MhNX6bPt7EkT4b7fwl6b9yRIrXDJqAJgFvDf04/k6sS7
	kIIg/qe7IEFTB8paQa73cMy7+W5BUAFWk8upXca8lSZchQtHVIIiIr6+LBiQqLHl8ZsNbmeSG81
	P0Dnnbv4M3Cg7797LvuurSPKOKGppIxRgt0vIMCSM22GMvNO7IKYu50h9ESbos8st84=
X-Received: by 2002:a05:600c:6303:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bd9df4bde6mr42816815e9.4.1797521658063;
        Thu, 17 Dec 2026 07:34:18 -0800 (PST)
Received: from tiehlicka (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm214545815e9.12.2026.12.17.07.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:17 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH] oom: oom patches will be routed through a git tree
Date: Thu, 17 Dec 2026 16:34:04 +0100
Message-ID: <20261217153404.454039-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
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

related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
entries) are maintained through a dedicated git branch in the memch git
tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
PRs will then be routed through David's mm tree.

There are not that many changes to warrant a dedicated tree so this will
piggy back on the memcg tree I have access to already.

This is effective since 7.4 release cycle concludes.

Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4..c4c4c4603a5b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17758,6 +17758,7 @@ M:	Michal Hocko <mhocko@suse.com>
 R:	David Rientjes <rientjes@google.com>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next
 S:	Maintained
 F:	include/linux/oom.h
 F:	include/trace/events/oom.h
-- 
2.56.1

