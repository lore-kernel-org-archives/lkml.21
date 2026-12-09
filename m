Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830910;
	b=A9hFWy3v931+GmRSLhFV2fWmVRqgsA8jEzdfXlaAVPxC31m0Lz3T+U9SMyHeQE3uDVHD
	 KTA+7iXNFs8Y/NrMRhNAtaDNmLOJmriGQY1n18e6g8Z/vOUxe7Lx2GQZA90n20Yoj6p1Z
	 /15Hll1CTUApr95t9/2cnXdMnMwK1fV9iol4nLKfIXzUDNpLwWaU/IDmstrYVprZ1+RBD
	 nE7QueRi2oiwDJBboGzsp+i7OgXY1nTmWF21M0x9k4xf9rbo5RP5tHw3+H4/p4WOk+RCV
	 tTlX7kX6YlIIXH4LWPKKpgSD2Q8486ZcNZK2diyw/gZ311XjwIPER02TAAxyqwamNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
	b=Pji1b0FHS/rUixbcK8GWdVpE1dCrPt1aOn6Q3NUDubdafe5TPBSZ47i9Nm1pfUtVJntJ
	 ebGNPLdHsROPhhjK68AeTZB33coxljWID3XtgnrB7tig9uapu9hdOzdNi0YVUEVAwIcdm
	 n2xkdngwLI4Ak41SJ48AkASwvAt6jNfhPuKiaGvMIKZZWgOqzNOfMMlBpCD/sr+JDnaAw
	 AEdpgKbfovpmSXM+WSpIe4w9KbKEi+iifKD1qfL6vguTBXINJ8qZ/wp437hG0O+Pfaed3
	 mJxJYURmXJe8qGTObPuCHKKfV6f8uUKtHtdBQ/Oo8kR9ffDyravZ9kMaGNFapUlgAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HhkQ/rhX";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A499606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A499606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhkQ/rhX
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so859054b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830909; x=1797435709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
        b=HhkQ/rhXdKe08okmFTYDX+c3MbNwbRflgkSkryQGsC8zNEZimjsKO/MS4IFVq1A5CN
         qecG4do+luPLxGawJnFHpvG2r59btUWI6QEdtFNapuHWbqEoazgrqhFA0ZpNcBslzEuF
         uAZVGv/9eLIN2u7X8oCnrdCVk4nxhN8TEIKEWDQU3iE9ldq7jP7tr7Yb+sh4VkH1r3i9
         wFV63vm+8neJLjBR76wl/MZCvzddZo7YGfQ0MI0D+4OSk8U9+Nbk1eUR3jMeFUKG5pR9
         EBvOnq7R5X2jX8WS/DoefVqH8JM75f77JhA7j55hgcYefG1wFarMN8npLzz91jmzBakI
         gQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830909; x=1797435709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
        b=LeaRz7jV0IgyRgs24EtZWJgoQA4HjokvZ8Nr91WMuAknK11mW0+L/aLhX7NInXhQyc
         AzpkhBE4zf+T6O0y4tvnHhXcXz9REOf1QENOFkSdZPShthA+JDmsmXu7orC8zSAei34z
         R1cXcRDrc0ux4hZ/CJ6C1jy0PuOSo78W9pQrzphIAijBJTvzFQVBU9Y6bS44iW0Gdp8x
         jZeiv8IqR68+1a45swfHyBhgeEGC2ZlPvdCZkEsktn71veIAkqaHD9n9DwF+GMTzrCH9
         SzdZrlGEA2tt02gnEON/rXW4+1QsxswbwZ+3rHpusAV+4i2byaFtQie4bDhlR7UBP1dj
         mqOA==
X-Forwarded-Encrypted: i=1; AL+hErEx6yXbL6ckbaSegKi5HAG3ztmpb2177a16YSrPN5F4IVNZd8WuxxFBMhTzSifJCl3cgyc2/ZtQllFkzUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEV9Ay0fPFYEAd3AIGd6uoSeruEcqJJIjeg4aJ87c4sE52zjq/
	BWF4QY5MeE9F4jjt7OTUQfrUzn7mPZxf6hfgF9CK8XOjwKrgZIezlel2
X-Gm-Gg: AZFdTZeYV/QZZI9RdxmVL6LntI2eTjexbXeJeU1Rv9kY+PlIToW4XbWFu9ddbRyLkUm
	6UMrMz2DEWhRJWKjiDfvYCleSTPZEfZFwhqg5Bk2ufUyLyq3r4uKl7s6pZsbeg8tKj5cNqlam12
	SmmHbddor6TfTQbgpdYjUQPvb0l/FofyhM1sMjsxE9oyCaE24pWhbM3lrwMn5x24TuGD0RUuUP6
	/HkYbTL2f+qs+yvQ0Yfza74AzZlC/Fr/yFx/FLKhvNo5Z+16jvlNaOP5TVbZD3O8LlzpIysNQ5v
	e/0vWWMgnjfCToUKYSosrAuxcZBejGTm7+rLf4MM1W4GudgpIa5fpBL1d3CEabpJ0PDCDqM4zHm
	vL6AoqShOoWmoqAeoHdR6S7aZ5R+GQEjCYqTmsOurNfSBokBfQldo4fmy0UIMl5/nu+FdX5tytN
	RVs6swT47pfYBJ3IoP0YyWhsKrZ4luarBouOyrfIOOY0eQxGJrTyQ5U5p/yc5FZD4iodDsDoAK+
	q6tBUYgcXZJUeE7AG2uo3vk+CzqADdmoB26gCDFRCvkxkk/CTrR07jBLiJGORJy1ICECaWl8YHL
	W9LnB6cikk2fWBfi+9loZCMkRPBdmg==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr3685457b3a.25.1796830909352;
        Wed, 09 Dec 2026 07:41:49 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc579632sm1990442b3a.42.2026.12.09.07.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:41:48 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool on node 0
Date: Wed,  9 Dec 2026 23:41:43 +0800
Message-ID: <20261209154143.3403122-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
References: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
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

On Sun, Dec 06, 2026 at 07:17:53AM -0500, Qiliang Yuan wrote:
> setup_cgroup() restricts each test cgroup to CPU 0 and memory node 0
> when the cpuset controller is enabled in the parent cgroup, while
> run_test() and run_multiple_cgroup_test() size the pool through
> /proc/sys/vm/nr_hugepages.

Reproduced in a virtme-ng guest with 4 NUMA nodes of 512M each, on an
mm-new kernel (d0d65ff2e433), running charge_reserved_hugetlb.sh
-cgroup-v2 with my four patches to this script from mm-new applied.

The script itself only enables hugetlb in the root subtree_control, so
the node 0 restriction needs cpuset enabled there already, as systemd
does. I ran it both ways:

  cpuset in root subtree_control   without this patch   with it
  no                               pass                 pass
  yes                              fail                 pass

Without the patch it fails in the first case with the same rsvd.current
timeout as in your log. With it all cases pass, the multiple cgroups
tests included. On a single node guest all four runs pass.

Not tested: cgroup v1, and a kernel without CONFIG_NUMA, where the
fallback to /proc/sys/vm/nr_hugepages is taken.

I tested this with the help of an AI coding assistant.

Tested-by: Kurt Lin <lylin1023@gmail.com>
