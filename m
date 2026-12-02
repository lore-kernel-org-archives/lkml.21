Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193134;
	b=VRiwo3puqE4mHPH/34N7JxF4tTWBx3eA/9UWznd/qe+/pI1zSXfoAUzO66lKGS++Ovgg
	 2vo+Mu2rchZMSsE58mwIMG8whXf0XvVxR3UmaIsAzw5PgwX3f2URi6Ov5cvpPkek90Mcp
	 y0QDy/jFbJMJgRqxN1uqbxEFqBCtrohoklaXHQNxXk9K7993Q05qjbz2PXyxFYfTsGeqf
	 Z+bgCl5O/9gTT+1nY861vgOzxLjE05fGgLmJVkC+uo9tVlfeo9HEX6gqtliBs+AnQR9xJ
	 Lh63A+f2cf0K70mGOJvgiIA20PQbvQ/BG214vHevwHmYH0Ryi6pcU1RXeVj8b+IPd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
	b=ma4m4vcNQzIHlLvdyRn7wprwQG0+euyesT/sQ/4NesX2u/j8nF88uxbd67TV5FBqZyjd
	 Xjds6JVAEArDJ4nLT7Us7dwMGypoe4jNKbcpfTIWHGrWc6nqBXrQCzFd3kQDPiFABQEBl
	 ciLEUcLaoiQwvNStcM/Bz0pmp+S7R/rWJ5aB39Lzr/3ybKPQH14Cf8CYfh4FgUBgVL5mX
	 2w5DiXqhndSglZMGmCS77aSvDwVmIbjan5eE/lIx01etuf081WCnRdEfdIkJunPsOqD0L
	 3JJ0MhP7ffBVTPw3TqfHYqXx+LTSXEHonsK4HeZvqQ8MgXHzMZ534QFqzbaTuU9Dtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FzqDNLWW;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745E0606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745E0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FzqDNLWW
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso112568377b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796193133; x=1796797933; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
        b=FzqDNLWWf/vBhhjgeTcf6kva8l6NYc1aQixc4oukUZdymQIEnlbrPcQIxOi9qQat8S
         CTllogUfnGQCeGjJ5lCPNIlQCuZRjUUMCFm5ve5KTsVlc90NITyNsqMnZoq8HDIXcuhA
         ZpUdq7Um607T7HnVUFVzmXLtE0DsFG6p/7R34=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193133; x=1796797933;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
        b=sassyIsS0xDqPhS26E3XfZKZvFmCCRDsISsv31On3nlOMUpMuzex/FOkmfGPRjPA/E
         kXNsX3SlP0ddAEqqkYR14VZnYQa1ynhgdCfnRaspvRa676KCTVkHIQvaGHru6OjUzPBd
         AU8sK2qZ0uw8PRT4bHIPWhYFK0//Swe3ln5TVA8avr23dvfsKp/WEnWtPAxV9sBsUEtm
         JXwCP8YT8bBiGUDdOsJNWZby7qIGJfib/WsKn/IkVuZPDmNwf1O2LxHc1/oDdDdg+AlF
         vo2MvQvARg9regIWRy9GtmsipwKjjXn+aVoMx6vngPmhbE358KAyVg1iM9V/T4Lbofuw
         8dvQ==
X-Forwarded-Encrypted: i=1; AL+hErFWGw+5yeyDVJwAzvE2dIHldGSpMXigI5neexNbFieERnLHHYjXWbY+Ddb9knersrVS64KLbSaGrgmJdr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CP/CO5+7kYfq0bVeLRxfZj49H8OvC0+uLmso/fMh5skojoArO
	v9A6cSWrN9sSGpRS+N2DuPp9md1+JhGpE+stHcQqMnoiCnxco/rcvNwKR47RBjzZGpk=
X-Gm-Gg: AZFdTZdrdfySxBzUoGjFBS3Ci8ntlvUP6GEVZbEGQE/gG9vCEnagC3lIF7tUBl56ytt
	aJ2l2AgvL1RZSUDjEivDg+6hgpcMiIOxFj7NB3T1EtJAB3OksgKeMrNakbXdJNbcMScIFozAgwW
	X3OFH2ofGbKTfDGxy6RbEqakdoTCCv+XwlqD2UG9aDY7FXHttOAhA9HboftwirtjgFNXWfRwgyt
	5YnvhpHq8dQoqqrqp5VnMD6kIBgp/hEvIGb5cK9eXOG+eYdqs8OHPz5CVfJSzMDsblRcGqnRRTP
	vl6EruzdDy0zDOfbInHEtZhQMEZBr4JEHfYHt78x7AyyqRdITHiTLefeGN5rDo0cmSJIHQs7Ry3
	h8b3qYk5h1suike0PpF0GilkcqOxDe4CqpXAZGBMyNiOPE/H2OjaKMWl0Ugwc+3Fi6Y38szFmpg
	/VcUkQmf0sUdaSnjd74aIjXglDbyYP67xmCRGAuiLJCx80oUsa4f1l1mxWq/iz+68J8m/8X0x65
	3Kz0YlaM02VDvlIiSVPhVcHUIvO+Z9Yqt8g4XxG/1FsS4cA4Lwy4ypOqLYxrL6wCWe8WQBrrpZb
	KUjjSh+xeg1+2TSPN7A9T0VvaP33mG24rBX7gfDYGI6D1Q08S//ffM0vvIZRt9YbvEQ2i0+h1A4
	lmSQMymDoatYgScPmyyA5pcfG44Vs9UwRvY+2WopH/kOCsfmVrGqlFhpE164gQp54kiz6sNL896
	3uQOY5DHCHpd08Px55FHvV/3SLrmmJVIIJDagMlMh1Izt05iJndsIOls5/J3XVCm0AB+kf0qcfS
	A6RPSv3y3DFXkIITIUkOdM=
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr173902487b3.0.1796193133469;
        Tue, 01 Dec 2026 22:32:13 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201bb6c7sm153849427b3.6.2026.12.01.22.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:32:12 -0800 (PST)
Date: Tue, 01 Dec 2026 22:32:11 -0800
Message-ID: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
In-Reply-To: <cover.1796126791.git.chris@chrisdown.name>
References: <cover.1796126791.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] kho: drop the handover if preserved memory can't be
 reserved
To: rppt@kernel.org,
    pasha.tatashin@soleen.com,
    pratyush@kernel.org
Cc: graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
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

kho_preserved_memory_reserve() reserves each range of preserved memory
in memblock and marks it noinit, but ignores both return values. Either
can fail when memblock has to grow its reserved array and can't find
room for the new one, which is unlikely but possible. The boot then
goes on as if the range were reserved, and two things can follow:

- If the reservation failed, memblock_free_all() hands the range to the
  page allocator with the previous kernel's data still in it, while its
  KHO user still expects to restore it. A memfd preserved through LUO
  can then get back pages that belong to someone else. Oh dear!
- If only the noinit marking failed, the struct pages can be
  initialised later, wiping the KHO magic, so restoring the range fails.

Let's return the error instead. The walk then stops, and
kho_mem_retrieve() logs the failure and drops the handover. The boot
carries on without it. Ranges that the walk had already reserved stay
reserved, since freeing them would need the same array growth that
just failed. The rest of the preserved memory is released like any
other free memory.

reserve_mem= revives its regions from the handover before
mm_core_init(), and relies on the walk to reserve them. They have to
stay reserved when the handover is dropped, so make
reserve_mem_kho_revive() reserve its region itself.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
 mm/memblock.c                |  8 ++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 43ecef317cfd..a0429e85132b 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -623,6 +623,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	unsigned int order;
 	phys_addr_t phys;
 	u64 sz;
+	int err;
 
 	phys = kho_decode_radix_key(key, &order);
 
@@ -630,8 +631,14 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	page = kho_get_preserved_page(phys, order);
 
 	/* Reserve the memory preserved in KHO in memblock */
-	memblock_reserve(phys, sz);
-	memblock_reserved_mark_noinit(phys, sz);
+	err = memblock_reserve(phys, sz);
+	if (err)
+		return err;
+
+	err = memblock_reserved_mark_noinit(phys, sz);
+	if (err)
+		return err;
+
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
@@ -1731,13 +1738,18 @@ static void __init kho_mem_retrieve(void)
 	const struct kho_radix_walk_cb cb = {
 		.leaf = kho_preserved_memory_reserve,
 	};
+	int err;
 
-	if (kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL))
+	err = kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL);
+	if (err)
 		goto err;
 
 	return;
 
 err:
+	pr_warn("failed to reserve preserved memory: %pe, disabling KHO revival\n",
+		ERR_PTR(err));
+
 	/*
 	 * Failed to initialize preserved memory. Clear FDT and radix so KHO
 	 * users don't treat it as a KHO boot.
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..7b29b657a348 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2746,6 +2746,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
+	/* KHO reserves preserved memory, but not if it drops the handover. */
+	err = memblock_reserve(*p_start, size);
+	if (err) {
+		pr_warn("KHO reserve-mem '%s' could not be reserved: %d\n",
+			name, err);
+		return false;
+	}
+
 	reserved_mem_add(*p_start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
-- 
2.56.1

