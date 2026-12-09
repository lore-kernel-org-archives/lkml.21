Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845513;
	b=lTb0dzdtpK/obXirHKNZmdUd2Me8KuvX5RL2yo0uW7KM5D4B5r+AJf0uBuamk4063NAJ
	 IRcwLMeYy3IATOSZ0cpUyrSrCfqSjDxSvzw5Io9UShEi5t/PCQkrqsmHjbieOtKlf039g
	 4ZlNBF6Dg9EItmrh8l4ZjAVpr3IhmAcCXX9e+sm6JDPcmFzgIiVBcPkQCTwWNuVnOylUc
	 vPE+Ke9IeQa6hstGPPCZTfWzircAWhAFZvreHYYCySuy112KhxvgxyMZSaFLbPpqYYFRg
	 NECg5q2FLnmJ0fr0Eddj8dXTp8320XS1LR6pUbo/NdQhPIF7UkSqDz+DWUiU3EDItMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845513;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=NJllhW9pbKEQx9gA172/xA3ZDMipwNMh2n5hxvK3YvE=;
	b=g/qgeyHGa4b5AH8YAP1bDDhsBmD0Lof3zHHQv65wUeBw15/Kj7M21+96hTfMQVokY39Q
	 nEJwXBgrkQPld80AS/vJhdGuLK87HrK7BogSzKqNOrEjS2IhqNrY7LL488oViieLvgGOz
	 /Pw0kSpwvKSc9HjkstKwBz1bfB1inypCTsGmBUsY5TnzTk/NkC31qAiY2y0ztnf6Uvh6p
	 nsa5DsIsR5VTRV8kKwJepNhlZ7Iem/bLbAebTsPSiTGl/PKHmQ3hVlhIGK4N4b3uxsTCt
	 QGV4wUA27C+3J86IKuy8k3c6VxjnQVsnioLY0YvNBT3JFpNVNNAXWFqxP45Gk8hN9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUZWY9A7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A35C606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUZWY9A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3267C1F00A06;
	Wed,  9 Dec 2026 19:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845513;
	bh=NJllhW9pbKEQx9gA172/xA3ZDMipwNMh2n5hxvK3YvE=;
	h=Date:From:To:Cc:Subject;
	b=AUZWY9A7pTA7XUY+jRQnUF7hi3fo1kxdPUYoJ5Al9afcsXcDfa0lNq6EHxs//gcdO
	 2Ol0DGBG6Ap81iwXm1Gi4/4I0F9VnorAPg0J9+bgRdnsc29WW511O0TdY8cQJddX/1
	 JzJcsDyTyxmZsqWX8HLSYCVg3+My/qHQh+Jy5B1inhHIi+pyUvoA9kcE6O2xK3SOkH
	 gbL2sMuUyD6yicRnszZOQEU8AFhMgUbD1JG0hUPX0U6OVBBL2Sln9Po8rUomhZdC8l
	 u7zFnJTkdQby4TBZby7x1Sw/u5lGYxffrLMxI+T6yCNgHhjCOGCkjihPEht+hnR1qK
	 WuyLCfIe6dZDA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BFBFE780043;
	Wed,  9 Dec 2026 14:45:12 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:45:12 -0500
X-ME-Sender: <xms:yK8ZawUFoPTm1IfOT7DesYyVjFi4TAD8v8pEI6CrttrakWKyCuij2Q>
    <xme:yK8Za_Z0z75IkTnkEoIFQU3vqDMyvUeDZHyxXgxbimruiNTU2jTvLXaxGDI7CZmUD
    GJUsZpRLIGZQneWYjAWnMKuge_55l1BbzjU_2IVXLpiRvFzjA6yl1g6>
X-ME-Proxy-Cause: dmFkZTFH/bTvFIlpLEQNKSEzLmbPqKlioMnJneohfw1vX3h4d63OYkuS5BJYE8vNPC/Eb+
    hcQTDK/T5m/uQ7776edRJ/507phCtmHEeNxJBLkVsUTCiiAYKoV0VQ/ydxdVLQUks/9zYc
    y/W5TP73IvhoSW1tVnCSw9qNgNuY9ndfHAYJOW841ggWX/H9GN2OrUrshOjeX9k+RU2To8
    cIg2kQAx2vdqYYz+DDLgWDzDiA3z4RpbFYw+xIIJytAqBFLxdJzvoEIZuFGsnmnv29w/tG
    HRkpUh9IJqFUNs3rVyG/akuhKuSOabMqgW0K17Z0N2oCMVzIgTJKF0bnFMlpJ80sLNdKtJ
    JizZZSZIfmeA9WrAzdGAwog2+kiCWtK2Ki6A2Qk7V15VXFIg5imb0Wqzz/e78uYBtpSQ4Q
    uf90NsyhfD1A0ND6nXHN+LRI0Fs7X03RowAehL1iEI1q1yvHkjsJM30QHnnPlMaIOPTS4o
    NN4T/7bK9ZBfti0rGqcqBgjDJKpR0e0RbHwMh0PinsFGIyYhccwotGfhoEtaw37OYn7Ggq
    5ilzmTB4sdolaNmdlfhiUCJNrG5z6QMFEVPrC9JaSVuJzxE70o1agnAUwQrfPADnReV799
    oRXLlzqoPTOK+OJgUhV6nJQYeXRlJ7hBcIq3PUrskX8s+/HPSDmp19WYGxQg
X-ME-Proxy: <xmx:yK8Za701i_CLKly5G4zP-TXtIpI0tdwRshkolbz_UcY9AKruIJa_Hg>
    <xmx:yK8Za9KwPh5N2j6EpRx_JjO_Bv5MuLhj-4dSuQuyNb3Nowd6b8uwWA>
    <xmx:yK8Za2jNQ61yOvcwhFjIEWnXIm6desab7teYRKIIeCzAnfbMsjS22Q>
    <xmx:yK8Za9BcTBXCSwtfS1tiZoEA5F7n3kV3GAQJHe0M5Wxo86XJKyKbNg>
    <xmx:yK8Za47NZjDvZLgvRBiuAhY0I55JG11emvA18pNZjmz12A8JpGvI8rOj>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 67666F60088; Wed,  9 Dec 2026 14:45:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A4xjOfWCrvER
Date: Wed, 09 Dec 2026 14:44:52 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>
Cc: hao.li@linux.dev, cl@gentwo.org, rientjes@google.com,
 roman.gushchin@linux.dev, david@kernel.org, akpm@linux-foundation.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
Message-Id: <20261209050705.18210-1-mason@kernel.org>
Subject: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for __GFP_NOFAIL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
another task frees memory, instead of using the reserves.

A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
short. Then the fallback can use the reserves. But the page allocator
keeps retrying small allocations even without __GFP_NOFAIL. So the
refill doesn't fail, and the fallback isn't reached.

alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
For an OOM victim, it can even fail, because the page allocator stops
retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
that, and frees VMAs that are still in the maple tree.

The fix used here is to let the refill fail early with __GFP_NORETRY,
and to keep __GFP_NOFAIL where there is no fallback.

Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of slab/for-next.

 mm/slub.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index c0068a7e47398..e68057b6a9d8a 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2911,7 +2911,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
 	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
 		return NULL;
 
-	gfp &= ~OBJCGS_CLEAR_MASK;
+	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
+	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
 
 	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
 }
@@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 	/*
 	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
 	 * succeed, nor to warn on failure. Leave that to the fallback.
+	 *
+	 * Dropping __GFP_NOFAIL isn't enough to get there: without
+	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
 	 */
+	if (gfp & __GFP_NOFAIL)
+		gfp |= __GFP_NORETRY;
 	gfp &= ~__GFP_NOFAIL;
 	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
 
@@ -5247,7 +5253,7 @@ static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
 	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
 		memalloc_allowed = true;
 		gfp_nomemalloc &= ~__GFP_NOFAIL;
-		gfp_nomemalloc |= __GFP_NOWARN;
+		gfp_nomemalloc |= __GFP_NORETRY | __GFP_NOWARN;
 	}
 
 	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);

base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18
