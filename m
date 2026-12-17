Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482562;
	b=YyZpwrOnghhzGSbIT4WRGPQLGF1qIjmVrNqggjqwYRXaUCrtPe7hgtprkHaY0VUAsvXW
	 G9jg9/xAlXbmj9SIXDpihdaIldsQHhur2daDlTn8XD25y/dAM6MelCDEQ0tirBIX34Eas
	 HtoD1MHVqyjXPOLLfTCMEqxxFW6vr0e3CHPp6G1pQsLwA8gCwf8XC6BB4QTAI16k2BweL
	 Gd9I2FbbxSF2q0KMmgNs6b93kPjFEVobaaJazjnP5MirZtk3mi5TOSVOjM1Lox06VVfa+
	 MRS4rsJjRUXZEepxHYhuU1dSSJooH1L5DtiYxQFH+2+piz589kd0UKm5YGz145HIF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482562;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
	b=sKJ4uMrfEGKEZK5As+bmN3lGqnNjZPgMPRUW6+03m0KO1QBmaa/j8TyD58aKWHACvg6C
	 WV/jbz9ZvFZTdP/o8gEYqEBMYO6Xr3J6qLpcgCwAL2U6dypQLs3TgueQLjFxClYQce/K/
	 cHLvxK7kiKs3ic++jsbWZhEhHfl1NIsNM/jgu96PBNSNuYTNAIySA9qI5HcwoFMx2iViu
	 ME2QTXZsnHNzajEjof9+ZxXL3+Gtrl+9u2+/7eREW3VRsFerSOJ6OYXkG4Mj90bQ8WG1P
	 XSFYzHrXhcTr8pXD/mBcOwPomFQYRHHfx2xSjSGyrkr8V2Fl6dUvI2TA+3TXSdeJ3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oqu5qtPr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ji9MNnod;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9040606A327
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9040606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oqu5qtPr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ji9MNnod
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
	b=Oqu5qtPruuZQAoDIAasNbcsyQYWun/L5WD27NUen7J/NHfNZhbyAdqOsa2WyHf0bSg2rxl
	tqCcTTBIj7Xc9QHENZtmAs7sMcGA8GjJk3u3p/6CGEDM4Yf5mriCAebcDPx4JfAaK3tTG3
	GogQl/ISM3m1YzHgNjCRnPZarl29uMA=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-8bdbwg9DN6mM2CHBLDvKOQ-1; Thu, 17 Dec 2026 04:42:39 +0000
X-MC-Unique: 8bdbwg9DN6mM2CHBLDvKOQ-1
X-Mimecast-MFC-AGG-ID: 8bdbwg9DN6mM2CHBLDvKOQ_1797482558
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ae8023da24so331621fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482557; x=1798087357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
        b=ji9MNnodwORn/qJbyP5HUfd2R+CXd5gl6nsjS82bDiyGhsswnDpQf3rCxkIqt/fVCa
         867p9BmUT/9c47e8ouoBcOw5ytaVmhKIVzW1/kikzsr6U1qi4VlGN7hv1ZGestkPWdw1
         J/NfZBOnuVSCjVcXZ6pkQX3z6S0GXubkAVwZSgLWxbARk1gTehwTL8M+Wf7fbdZQQ4cv
         hTbpEXLX1Ox2T/kl5tLvPPvgKEzaxyQNXPrIFBSiyqXlrqokw2IYhu4C5gZ/V1ZKcm2b
         oYxYwJjzqrMjU4ul84S4L4oBbwzSzC0IXo6ChnboxpETDuFLY1+2ODkfo4EFPGC4JnRf
         B8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482557; x=1798087357;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
        b=wTFwi98Nin+QiCskQvflN4CGF3r1d00ENyQdn1qZYqF2EekEco50moJDqJoTFjuxew
         dof1kX0XLWJISRPoWNlXKW6ZnM5THDwlpHddDBkALYchuxDiS6LuyWKz5CHJxADqhSnc
         u4jkRf/ar55vIuhhwuf+tZBQ7V4FHv0CKpcsblkkUfnilAFbdK4xfnYpaQqhkCfyZGhU
         MVnhMkf1Cf0VUyCUhlCcS9IUluc/3wD3+QaFhHnsdt6saxSN8NYMD5mAeuRlmoF5NIZq
         Mjgxj+E7sZG63A9pegAhCIpj6VcIu55bEr+rfAdCZ34npoIxHf+eg0rMpeEvJc08S3n/
         KqZA==
X-Forwarded-Encrypted: i=1; AL+hErEjejQ2T40CGVxI2C+aOiobiXoZ5USL0WqhbvtKTSGdsq0/chL/XiUAcPoKbxpZ0Zvf4UB2Sz70LHEK6Wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHULnhhrLL8UAeJTmpvSZ/R1q/D6ILNyFbkaBqlbkiuBpDWh0Qs
	OIHzkArE9KUGQkEts3ELlAA+plz7csw83xhmnA2BBPNOj9QcFm9YAFSGLxrt+FFrfvsJbT6p3OA
	cC+U7cUdU1EEeyUJCpTbDkEun15RTEs3AArUtGsLpN3RUWYfOEBBKjCpBJg4rjQHU
X-Gm-Gg: AZFdTZd0Art1T0t/pK8YZwgBTcCYYSML5+OFg3MKb9ryM83s7tCrKDeFyUYz2NFSez+
	E9vJ8W2q3CbJR8QkvIIoG+jgat+d10O2jx/hyaZlYha0d5E3m6h3MnJt+d6EhL8+TF4g4NFJOpN
	LZK9rhDutAQxlu9TdDzbrocNaPvN5OECqXuWY6basfdG8YeaEoBT+liwrah7h09PSbFrra9bTRQ
	/h7Rq/zTCJHVONN3WioDxQsuPT6ZzlKynmHKMAveMqI0Sf6mpxLoAcrGKrNKHD2zF4i8WhtwnWK
	5/hlyeVKAYJA2RO/aYXR2BJw/b4xMR97vA9viRQkQkEZ27LJC2T9fBlpZHeBhcNWqrCXl9VGndv
	DcM5lvFqp5EL+9QZKvYvDljHOAFD6AJ2E9v6pb9P3b/Z0yo9pBoLcha8cwSTWqaVi/0WngtL0Gv
	1qGxeW
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id 2adb3069b0e04-5c55af0a4e9mr174048e87.17.1797482557485;
        Wed, 16 Dec 2026 20:42:37 -0800 (PST)
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id 2adb3069b0e04-5c55af0a4e9mr174042e87.17.1797482557021;
        Wed, 16 Dec 2026 20:42:37 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:35 -0800 (PST)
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
	Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v19 01/19] mm/Kconfig: changes for migrate on fault for device pages
Date: Thu, 17 Dec 2026 06:41:50 +0200
Message-ID: <20261217044208.3464597-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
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
Cc: Vlastimil Babka <vbabka@kernel.org>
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

