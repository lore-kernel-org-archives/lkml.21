Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850418;
	b=PHNy8bRc434Tl0xb969+hyNxNm3aUAaj/z35QUG8wEq9RvaqGRpUrrMBw/kvLLE8T00f
	 PTRnBHd0xW+qaClM39S4rUe1jPCrSCr7I4PoEDIxtlS5S8bx0X0xKuiNPBSpHv50Xyn6t
	 pE13moknq0f7GR4eVPu/HXRVJ+it749p8SHEdke24/8qmaeVw9QUErFVankqBjEijrUbL
	 xsanFN1iE6CeAl1W0RA1q2cijtQwI/+ooKGAz/VvpFApKfNY3lGSXj2qMDuyWuCjlsAHD
	 Zgop70WHfZfyQ+Fj+iZScCWHeBmmkrueE1ElxsSCdTH3uniZrfvO95uYvwL9eetJd7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d58y1IGSzP+2ysWGhEbuKWcKz4U7eeFSJ1Gv7xMx5/M=;
	b=fJ9vw5TlhS3a+scva65A2G/+h234EJBYWg0NvOS1K5kOMuhRuRDSqlBhlMqpR0/0mMOx
	 nWT/dLfncwTPZ9RnipEwsb+nVKIrDTLTpSQYkls5+0EjMcJKj4Gmf6u2lThoj4iXohJOr
	 hIrS7XN3l/j5DtenNBpY4IzN8iQ/J/dMQZPgZw2U9UyrKI8PWclSNbmyQZ4R8zRNTixRO
	 21dfmKe/H57dyKG3Dz+mzuiuV4EJ7HzzyRYkuTzlWXcY0n6uNIEUpq0Jjl9FDywM+Ja14
	 3w3TmQ4O47r9g7NMswZG998M1tAvxfHBCU5ZzSV4N2fI1Hs73mjcNSBY8b2Df+TWZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=tJfLmKD6;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A210606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A210606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=tJfLmKD6
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso666932a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796850417; x=1797455217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d58y1IGSzP+2ysWGhEbuKWcKz4U7eeFSJ1Gv7xMx5/M=;
        b=tJfLmKD6QRdqVLr2AH0ji1N5pw12SwIA5jSW2FmsLX9/dHGGbPekL0V5yvcAiB/6yW
         2pizM/CoeVOXQRUMhsQRaoqB9FhpRYkjstbE+P4VfKC95Zsegwjk8b29y1bYt0uWLs5Y
         QTPkl2CTXRerHZ9Nmu8cSOMYDn6OWNtUD5nthEV+psnU+dCKk3cA8tixHzqxmOafugOD
         xbpfw59ZsTG0Jowpr7MIrXZP7JI46fFY8mNta6/YTR3R2fjF7R8Fk5jDyxxdRt/S9HFZ
         Up4xyjf4D9/c/L6f1CGlwsYoqPe4a4lX/1cc4uv9JmiHbNs1aIkXTb6slk3PRrVyCFVb
         LYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850417; x=1797455217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d58y1IGSzP+2ysWGhEbuKWcKz4U7eeFSJ1Gv7xMx5/M=;
        b=z/RsT3G5eY5PK7H2hynJ3y9hA/Z/rlIbjvmMV9aEyaXArut3IYarDsj1+1f5sVzOo0
         27qUcbDwIJJC6lLlN0wmo3odvP2UAsBV1hGy4HPgphO+V+H9a8Q4DwL7FbC2s8zwIu1E
         tuZ+FSfYX9XUTp3WtxEAjgFPJ1yxBpEK9booHZKEwi1j9tME8KLiZ9cJ2kCQkGLu4229
         4leGOOPSRmMmelHZA3wm0hRmSjKpvlgGO5sPZyNSK3MwGha2cNoIQsRUv8A4UXD479Y8
         1K/aaXLc/8Z3rUv3QU+tfpTz1RkEujMY757M0UlIRqbqJlJYsi4mjpbcUcgaqncKodqy
         1Unw==
X-Forwarded-Encrypted: i=1; AL+hErE0lAnOOE5tAUMdxivOr/7NmgRlYdFq8ihwuBJbVJ5HYfChjZw3+OqSB34dacaSRRweSNUMzwN1HPzxzsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWL4IEYA181TDwv6j6Q26ACAcQXVKkKhiyUooTIT/V9GQDZXiJ
	sRTPg2i9Z9/8WqZ/k7bkiyS1QboiONslyXh+1rWymGjA8uCJ06GnJm1Dl+TJGqdLfYQ=
X-Gm-Gg: AZFdTZfBXn6JpieLM7p5EyIYXLv3kGQddzvP5mRA/DyfAHZh9TOGOh97iCFNUKbDMgV
	xiQ9SOi6153qJrau5wMOArj+rzZ3tedHuaevYSHw1pnjCs/jcyKrDor2VehOTUPOhCJZNS4MRXn
	lCqfRsPMRKeo5102lPAsmScRd9P7k+S9kbhZa/bi7lSs+HEDc8WWxvmOAlwWOova8qBdRyldJyr
	xberG4m5qKiUj1XRoJJPRHoRDFv6F7MjMbCC8fEK7v4G/ixFhDdeYEU8a1/PcKg8J91dhXOaYfE
	bSitRrjSxaqf/zP9x4Pje7ioGAmmffVWPd7HmhZ4BMNyDxHkONKGROMsGIIvJgMy/zeQrs0EYWf
	1FpcNLfbzbHEcAmMsMazKSbeHO2RdbQ3NndYqfHk0WYvq9feVBjFnC6/+0GclroSJ8sjUYe0NnR
	StS3+luCvpg45RSYO5R6VgHbPqQe6zq2V3860xo6f5PP6azYnrxrl/XmlqixBFI5sR98EKtoc4L
	/LoW84KfErJUfEAW8hxe0bTbsV+MZEUPXFfwtp6Zzuncbkspxo1onRd6wa3is24SLQALe7IW5W2
	+Fl8uqNJrh09sttwTo8hvz0lwn0l556NlrZTE7IY77ZtfCAyO5YB7CzExDE6PVPv25y6Pmns+wk
	VkdeWDtiv3NNbR/q3maQEpLL6S18=
X-Received: by 2002:a17:90b:4b83:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b86f38ca92mr4207754a91.62.1796850416885;
        Wed, 09 Dec 2026 13:06:56 -0800 (PST)
Received: from alpine05.ht.home (107-190-31-93.cpe.teksavvy.com. [107.190.31.93])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm173105a91.3.2026.12.09.13.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:06:56 -0800 (PST)
From: Emil Tsalapatis <emil@etsalapatis.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 0/2] kallsyms: Speed up BPF kallsyms dumps
Date: Wed,  9 Dec 2026 21:06:51 +0000
Message-ID: <20261209210653.7460-1-emil@etsalapatis.com>
X-Mailer: git-send-email 2.54.1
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

Dumping all BPF symbols during a kallsym dump is quadratic on the
number of BPF symbols currently generated by the JIT. For machines
with a large numbers of loaded BPF programs, this leads to long
kallsyms read times.

Modify the traversal of BPF JIT symbols to be O(nlogn). The dump
time is currently quadratic because we linearly scan existing symbol
IDs on every iteration, one scan per symbol. Replace the scan with
a lookup on the already existing symbol tree (ordered by symbol
address). On each iteration do a lookup in the tree to find the
next smallest available address instead.

On a VM, this patch cuts down the time to iterate over 10K symbols
from 378ms to 9ms. Iterating over 50K BPF symbols goes from 22s to
28ms.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>

Emil Tsalapatis (2):
  rbtree_latch: Add lower-bound lookup
  bpf: Speed up kallsyms dumps

 include/linux/filter.h       | 20 ++++++++++---
 include/linux/rbtree_latch.h | 43 +++++++++++++++++++++++-----
 kernel/bpf/core.c            | 55 ++++++++++++++++++++++++++++--------
 kernel/kallsyms.c            |  9 +++---
 4 files changed, 101 insertions(+), 26 deletions(-)

-- 
2.54.1

