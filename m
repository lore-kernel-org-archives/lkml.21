Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100958;
	b=nCrXHR4RqS8J79hbq/wc1BhK1SDIy2Nnd54Vz/JO+N/bQIYdZra5MLDPBdfrRirqu5k3
	 r5PaXEXKH2UK5jzbv8kCSG8JpIqGwAFsKCOBWATSVR4R4DUJA70Pi352spMCvn0RouKd8
	 P+ycd+/bqbPVquoTXdu0gycu0KStndI6S/xW97kf4WsPU6YV+ZI8MU1cZId6wOiKwTg7U
	 0DGSGYOGjhv4aQsuxLGAyC7qBtjqBqhtlEP0K+/6iKXhbhJeHn65QzdoozsPR0Cwwswz3
	 gLXHGBfD/tL/fuIYeinWYUW3t1c+/zgYvlxRfc5gGncgrlslTg9MiCvjOo6rykgbVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100958;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
	b=rpMGAP8X94cKEdrAXRAf8sLGlxoepCu9ki3aMvtLbeH8D3fqBGNZNAaAxJ8ScRKy6cRV
	 NaF0kMhGfG+gFlSzpMgTmJVkauE04vZmKtILveSLSpeYvi6lKAu6lnLD1tIV1uSrVSoZ9
	 UztE3w/9iSj5Bz+n82xgqDQ0XMYTy3/8+n2cnoHLk7pbOj0VwjoqIsM+cNuf/Z0xQX0GS
	 ovpkPVF+m5dB4dM5OSSy2nBF+oPoBrysJF/C3Dg/RKCDYR7b4cwKUFOVfop716tmNgYf5
	 oBa+n+iw6q8045ky7aw2+yky+gU5WkOmLFikr/OIrA0ynVFnSEtf9kWFWC0FF0/z/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WP8yRW+4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HK3PBCNi;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6FC606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6FC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WP8yRW+4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HK3PBCNi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
	b=WP8yRW+4iiDGSZyqHBhatEZxqjCLkfxvLAI1WK+VV0kgTIrAuPezGFIMI00PQtOX1eIMem
	8WnIXggQLDGH2v+JbUK8RZkOAbSnav3lsZ3wcOpSJ+uCU/MvfsFQ083bRhkX1zwo1nl5pU
	jaMDnkPHmz1nY7yMM+PJDdImYcxYmT4=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-ZH17u6hcMomAki44xbLFpg-1; Tue, 1 Dec 2026 04:55:54 +0000
X-MC-Unique: ZH17u6hcMomAki44xbLFpg-1
X-Mimecast-MFC-AGG-ID: ZH17u6hcMomAki44xbLFpg_1796100953
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3adf93810baso20419961fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796100953; x=1796705753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
        b=HK3PBCNikhNjJmWuZKLtBOR8/7aAixMeCPks6QwSLuN2X2dr8iPyv6a3tda8i0tjk2
         zs8RR+mhnwKkOP6ZW1Y8/EtDjTL70VbpgV8gfL/JSg8SqcJj1VJNTLl5cHm/+R5Hc0eO
         P7t51qdfB6Yj5wIDLz6zt/KqzmbyZNxidrgAVXm7TaeGYZT9opJzEeP0W7E8arJdvpdv
         ldjAosKUMw/nRS6u0lfmoC9HDr4kdrhQ5DqfqxjcK3sUcKc9lKEWBL1MAFY69bubUj5y
         7SfKB2oY/Fbkmc6mSvMzYSgkK9n1NBLla8cCGwcS1th/hVJC6DP1wskl5D8lbbIT4n9l
         rZhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100953; x=1796705753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
        b=tn8wUrErR3915UbYfnPVas8Ur1tQej7Rl42AJEZPu2nZ+UH5Gpc/jxB7Vr60W9E0N1
         spa9v5rp9vWW0iFGraZrwr3QhEJgVpTA3GIdhl62/OLRIBbcm4e+OuoigIBps6gVUDgs
         /hjIx5s3Rr/W4Tr3krCvXw6Bj34rvvn5etWYdvCtH8/+++ILHATESQ3vQ/KQrACO1KOE
         Uuk809PmK4/qt0pjSkw9e1hI1dqGHqYqWXXEYHSmGpejVppKjbVeEwptqITewwJpguM8
         aybqwc+1jz42l0Y4Lz5HFaBtB5PeOVBt3W5xfICyPvfEB4weMKBQ3qFrvt/dUin5Bm2z
         acSQ==
X-Forwarded-Encrypted: i=1; AL+hErEOiD8sdleI1qA6gCjcvW1b/U1xqGgw44cys8Ey/d4I51AJSFH2lM+Y+GauVoxzCcT6Et1CKMLj/aeh8lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aPDWdVa7Jore2lC26adg9LTG9IeWmcEjTFJTUmJFYKkaSkDq5
	KNVKwUFUnMm8Ou2mLbAmd+s9xeXeSjkyg3UHGg9GLwFJIqHua74z6aV3mHUSQmESakgnR/zXyHQ
	xVnW0cRaGiLZB7N5Vi5RRPBoCQUDQhaMq0QvaRBX+N3aQJK2kPx8g82Sh3uB21ZpL
X-Gm-Gg: AZFdTZdxAwuKeLz6hZspGIC+tNgVlkdIiTmx/MfRY682cy4Nd1MCdu50ow37qYnxTpv
	W69RrkMnhHBN91XqDpxUxwSaOn1SOM3Qo0e86sScBT1cKs4jBfiOFVVbizI751N2SCkGRhEXNf1
	0kEtT9DpCGFLozkfuZvZPBAWbSlk7FeqRdyS87/L21HzIIlRooZ/c/KpjHjUs1uuvzLzvSnzNsp
	XOIJSH0d3bIfsDLdzBlPQiejOtfDsiK1hHQWtHvTbJKqM0lQgUB9OnyJ5fpsMvKoqwUnIguMzvy
	Mg2VE3qSAT1HItvrZ1QnM3tiJmzJUj4rgTAQqJIR2biS7OzPbEuOtn3uZ3HmuN4PpqhilouRBor
	3897/QE5rHI4Q0+WfvE/Nof46OYT7TfhHZbJHMuWf9fEdekp9AMHkjYLAoMXs5aPsCmTFUA==
X-Received: by 2002:a05:6512:2352:b0:5c3:239d:57aa with SMTP id 2adb3069b0e04-5c3239d5e4dmr7839433e87.37.1796100953274;
        Mon, 30 Nov 2026 20:55:53 -0800 (PST)
X-Received: by 2002:a05:6512:2352:b0:5c3:239d:57aa with SMTP id 2adb3069b0e04-5c3239d5e4dmr7839411e87.37.1796100952807;
        Mon, 30 Nov 2026 20:55:52 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:55:52 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v18 01/14] mm/Kconfig: changes for migrate on fault for device pages
Date: Tue,  1 Dec 2026 06:55:18 +0200
Message-ID: <20261201045531.3622535-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mika Penttilä <mpenttil@redhat.com>

HMM depends on MMU notifiers. With the unified HMM/migrate_device
page table walk migrate_device needs HMM enabled.
Enable them explicitly to avoid breaking random configs.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..6fa03655b575 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -682,6 +682,7 @@ config MIGRATION
 
 config DEVICE_MIGRATION
 	def_bool MIGRATION && ZONE_DEVICE
+	select HMM_MIRROR
 
 config ARCH_ENABLE_HUGEPAGE_MIGRATION
 	bool
-- 
2.55.0

