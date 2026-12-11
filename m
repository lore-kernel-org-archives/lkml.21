Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007141;
	b=YfXBEn1ifjW+OoWUZogZHIqO6Mf8ErkAYpjhdCZXtnvLa0lswRlDWSg0oplb+NGyVOjd
	 9LAdNg0vmtKf5vaq8HHC5VKCt93pJwqz18EI+HQltbki9QcNI1A7klv7Ipgc0K8h81LdR
	 eHqGfe4oML+VwtKtlXW2ynU8B6anpweMmdO3SzfWn0f1mC3FrtkLOMS+Qp/UPsa7HMfSA
	 L22LnuC+P2JP63CJwkUOqUIMdZ3YShaw0z4qtTFDPaPmwMiOylR99nS1494qobDm195Di
	 +YfJ9lQo+pPpCDXUawBezo0lzxU3BgPzt5ltS6RszkfJCSN/UH7s5Offe8MdGKlYg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
	b=FE5fJxA4MCUCJnCScHYcsbzb0zq4cbHv2G723QopgOHdtdu5MaaFzcaf0uRN0dSUnPUd
	 E0udgVpPjCUV/A815SL4vJQ9O4Ra9c1rxO5GqFy6QydqZpve1xCLytuWkK9ZjltbWvC0I
	 bM1AE1hWuXaw1BHtnISCy6Hz+qgskNkAICy6aBwoECD0+nIkpXTa9XD3Bcs+wo4fgFTQw
	 98aDAsX0sDdArIG95OcIH/RmFGYGBKNJWs9fkWEMUs/QufYSQC22uVC9U2YldaZxUgRvA
	 doedvknm5R+RsoP9sRDkrQUqWUWKx90J1+NmFUsW+0kDIelTParJcnNlCiX7nXMeiqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CawGvUQW;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0879606A698
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0879606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CawGvUQW
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d3563e50eso15115431cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007140; x=1797611940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=CawGvUQWxFxCUx1CFEb1U7uLH0dvQ8cdhIZu6hGIWUzCh5CDxsUTDl2WvD4hoKZv+q
         xtP9f/7nhzsIZ+nIlLipeGXVdjSQN49lEXjWzORqGmHscJ7nS9KC0ESkoVird1MKHExf
         ikcDV9BpQxQhD0dYWIgw6KJyCtkABLSFDzXnNL5hyerd/uYN4YPc7Q/STIgppIlKFvUi
         PvPfhh9hnkAC5/eZexcysbCMQ2PnsXWiSB9JvDiumWhOXS8ZawoGncn+7EQ5BFXMeRZp
         hTqwxn7CIDU0lw7P1HAMcNwF7dqXOwYWsK9g0MHhRyn6A/DcQ+lyD28k0cfVk3G7nucn
         s1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007140; x=1797611940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=s//E6hvmG060vZP5Pp4pG4TNDvO5cL/TZSgMy5UIpRS1AJ4Fb8laJZqcUQYanihb89
         EURdvFNCIYidNZLaz7ZS0K/mEEJMVbVVOrKNOURWQNkJzU8J1iQ3usryQy4lAZ5jXAv/
         WBu6bw1T6Hxvs0pfEY5r0UMlydv6NC6kzZRaaObtuMOK3XaNGcUhQX/niUcKabF2JTll
         3TcqKnnaKDZB7qhXMAC4Rb7SAdfLJGUhTrjtehigNDYxh0oliQApV2hSczxlAK/LoksL
         8qnO0rDIaAQKiPh0YCN60oAFPtluV4dJ0JLEoJgTTDrKXqYn9VQ5+bbTSVvdXybLRv1z
         gabw==
X-Forwarded-Encrypted: i=1; AL+hErHKT+blzWif9glytVOCK+t8xrYKaWoaUIJmQ2rf+djR/8jmaIh7Q6a8EWJbYi832aEucETfU2bVNjBsEE0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sWSUJZhnf0sRcxdq59woDQsPuAqvk/L0rkvm3L0gNWF3W2onj
	LEf/7VE6o7kUVRQKhZExmzW1aBKsOcXcBgJPdzekj/eV1TLhBAcijrRMt37NQSiWiww=
X-Gm-Gg: AZFdTZeULeSTEsOxZzp4d/Vz3uIb+h6ZboXvhRK8Cn7SJbEicLPnPWkjBNeIpppdHsb
	jUXsJwfQIsoiZz3Ab4xmxfz3V5BpoUbPNunkJMirJkfBfMrO/K4osNJk7CC99VTBEUa+3ijC8B4
	13FRbYtNvGDWn2YOTv1Xdp1y2jhJ7mzFXSPEe3CEF6c/SruXlsdXYxFoOI95POUrPyYXXpTLYvU
	4CYGGyP1cKZS4ugX/KoCUMtJhj+QKfZrc708Z8q5TLc42Tb7P1CVBak3opyGd/NtJ0UCJQqeWvV
	Db14rs39Q23auUIww60ByIUjH8PVKP96g3hUFnjejnB2mi/tN0s+/qd6iTphCAtDd5c2g1Txc9o
	L9tF+bhLIt1kxAwJlsEzK00Pny4k3CYAMpJfttJvegOPCjN6gKNNgfd0C/feXEOtOBi6erfdxOu
	E3ngSxxeFX49IX0sRU06F+YUz0WFKeIMRtFC4vhnVXFnOyl9Tu/4WRyxmt3yU7rPtMRVhBCz5eV
	X2G6pSn5+w1/wX3P9qZYDmLt9/iuiXhEve9qnRJhuZ2AsaeIpLgQDy5LCnN7vmSd4seI0HYvt7K
	daNb+sMQBjfDMaxmD16EzrBaYD9kA0zSRwnMgjGgnM8A4safeRUfdYkG/1hZbIwSsI5AKfVFk3W
	9OwPq+fY=
X-Received: by 2002:a05:622a:1391:b0:535:8519:6ebb with SMTP id d75a77b69052e-55e98fa98f2mr55838381cf.4.1797007139741;
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:40 -0500
Subject: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1595;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zLYUhD5cc3Vidnfx6xRsFDaaLs9SlElkLFx48TqALtQ=;
 b=UfJxYukXy7+In6lLdbACYwNk5FP3DqA9rmFtFKDaFpS2g9EozrbQHhberIYgA+FRxHG2KpzCv
 bwD2NYYDYM4DERAcLHtVnh65OWaO52L8fPNoSmEYyf61OKCbUEV6ITx
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

On a native 64-bit kernel, get_mempolicy() with a non-NULL nodemask and
maxnode == ULONG_MAX returns success but leaves the mask untouched.
Rounding maxnode - 1 overflows before the output-size check.

Check the bit count before rounding to reject oversized masks with
EINVAL and keep the copy within the existing one-page limit.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ac5645f6-43c8-4fdf-9a38-f894e69f9574
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a126c3292727..bc05562ddbbb 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1721,16 +1721,18 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
 			      nodemask_t *nodes)
 {
-	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
+	unsigned long copy;
 	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
 	bool compat = in_compat_syscall();
 
+	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
+		return -EINVAL;
+	copy = ALIGN(maxnode - 1, 64) / 8;
+
 	if (compat)
 		nbytes = BITS_TO_COMPAT_LONGS(nr_node_ids) * sizeof(compat_long_t);
 
 	if (copy > nbytes) {
-		if (copy > PAGE_SIZE)
-			return -EINVAL;
 		if (clear_user((char __user *)mask + nbytes, copy - nbytes))
 			return -EFAULT;
 		copy = nbytes;

-- 
2.56.1

