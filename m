Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955868;
	b=CVNM0HRG3oX0qXVJvpyCgBfTF2S64MklLVdT4ZZSbBSXX1o9ghGArZlDDwRNs3vcCpb9
	 J/YZAcQS216/f85ZiUvaWvp3kzbgjZVkwVLsvH10+D8gvqTZ+YekiTgxjivq0gvxyKt2P
	 UW67HKHBDmL98XsgthQNGW9RvDuUd4xErSrj6kEOIErSOWHe8siFFrMEeUr4QPJgXU5mA
	 C8m2xZ1JvF554JYE8mgONJ8H8qmpElsv7/FcMaWC5So2cPkNr/whhuTEmJfXPhxW2VpUL
	 EBliUmUAURpq1IjJNaQFZlQf+cCFx9h71V/uVYSveMteK/3ufulygGUkDApyTN8/O8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955868;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MWm65q5SS3dYVBOHsUTsEoZFd5YA5EYc4SW30pwERzU=;
	b=sGnxU8EtnuitCw0RrQdU558Vsy7LJHCFsNQgvy+Dlz0iGxhN/o9PrGIi+AftOyqan7zm
	 mV73reqZCA4H2cJ5RvEvtSV4Z0VNqOcCGiNGHBm/czLWNjLaBO22OQyqunZ+M9wkk5SeD
	 3wiEW0xVNDTJ6eyXd7isnF1Pa+AGtr7mhzP7woBulWTQ2zMU6Jabw06s/CcKeSapta6Em
	 7hs5gp7SiAkIO7zq6pP/+wqisLmUNgAXnMWBzXxIpMOKQTohxoN8myxSOCliPuZ9cfulc
	 S4B/BH7jeg22Y9wky0C0xO+/Ws0jon7cmNXSYbZQmoK7Vr5NOBcq8EqNCwApfkGBZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=muCEuBwH;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7592606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7592606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=muCEuBwH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7D6441576;
	Tue, 22 Dec 2026 08:11:04 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 935DA3F628;
	Tue, 22 Dec 2026 08:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955867; bh=lqdSKJWf91nG4V3k4jxtN5twn11Pp3B/XslNPx9aN1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=muCEuBwHHMPuTXmWZJGbVp/957YP2u0lBeapTd8eUrnJ/xSd/C/K24+Kz03YqTB78
	 Nd9LWmcQ9esAKpFbxMeujAxiPAgXhTlQJlTWHa3pjOe8lWbaCNzGXqUmh5qgu3QB75
	 KJXoP+/o7FXqrm+jCcRPhxP5+Xt+H6XEYDVrX2dY=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] mm: kmemleak: ignore the KASAN tags when splitting an object
Date: Tue, 22 Dec 2026 16:10:52 +0000
Message-ID: <20261222161059.2390225-2-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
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

delete_object_part() computes the size of the remaining objects from the
address passed by the caller and the one stored in the original object.
With tag-based KASAN, vrealloc() passes an untagged address while the
object has the tagged one returned by vmalloc(). The retained range ends
up with a huge size and the next scan page faults past the end of the
allocation. This was not a problem before vrealloc() started freeing the
unused pages as the other callers do not use tagged addresses.

Strip the tags before calculating the sizes, as already done for the
object look-up and insertion.

Fixes: 5ea8ec74c57c ("mm/vmalloc: free unused pages on vrealloc() shrink")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 0da7e64e217b..886c11341136 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -937,13 +937,13 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 
 	/*
 	 * Create one or two objects that may result from the memory block
-	 * split. Note that partial freeing is only done by free_bootmem() and
-	 * this happens before kmemleak_init() is called.
+	 * split.
 	 */
-	start = object->pointer;
-	end = object->pointer + object->size;
+	ptr = object_tree_addr(ptr, objflags);
+	start = object_tree_addr(object->pointer, objflags);
+	end = start + object->size;
 	if ((ptr > start) &&
-	    !__link_object(object_l, start, ptr - start,
+	    !__link_object(object_l, object->pointer, ptr - start,
 			   object->min_count, objflags))
 		object_l = NULL;
 	if ((ptr + size < end) &&
