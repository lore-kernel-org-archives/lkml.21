Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405559;
	b=ioc4btzwnBgwUfRQ1yqIsVtXEqAiVZFVgTH6vLDdPzB5PUb137B9Yl8IGtrh412/YETX
	 nYrPU/MPEpPRQU6MK70rGMI/pYd9C9JzU/VItS+plYMe4Y08Gv2lphLnDh0fGKBQYRNdL
	 xLaQaGGDSSkQw0do9yoly3KvF6o0xGPirorttNQq+FOzoWJEl8HykhouKOLJvnDl2e2dL
	 wbbBoeIDx1rxDN+Gc/MAG8JensRoyKtK122s2wL79Bd3PCrRfj2WLN1F7EHpZYM5LQvSs
	 vSL9veuB3jUdx6y+gfviwvnhKlvHmqMueCIGDISS9F3R9DfXG2T+PkhPdHyGoKYqsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
	b=H831MrfcJciFevffH6+JQt047lmDErJQJfy1EoByKDEWSAmU0T9dOTmXDoBuUePkwfMP
	 ftaO8CEYrv5QTTs1B0dMYk9lX8OA71TYaGpKndgqHyGHcTRkEyYzXEwhV3/zk3HR1JJfm
	 jwtQrdx0NP0Vz6vYevJblIp0mILWVcgBdoPCxQH6ZEyh29I5Xho7fq2AKbIKbdltn5i4R
	 OJoVJqYHAkooLogeZP5nH7B14SicPCDQnCqdnIin21Plmsh6D0f3q5r09KBtj0/CsGnQa
	 9GVaJCtsPlv6niLj7DLosM0QCleuILheExASkbYTIHNOeg8OA5bPRPufczSi6i3pcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvWWoHDR;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E00606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvWWoHDR
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so637172a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405559; x=1797010359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
        b=WvWWoHDR1y9T4G971L9gjUAf1esbccHUbHjN2PjDN7atk7/kflAyX8whRws7sidWev
         jTZtrAERqeFcOBMNRtSL2iXtkQinyrzCAlBlCuQWllk1ZJs23lJzeZ1N9QiA54S3dfHp
         mI1SZLndjNhq3OLfGM00fQmPEQrHhHciDE6zHGSwsQKhrvuXGgQS0h1/AQ2HF+SUwVFr
         UZb6hjmVL0ya8qqd3XiSxAr3SF/ePRPKCiUcJMTlyL/P6fBXhOOsUXBOCNT9iGZUIY0g
         hbM3M5DV6FMXjiYUHB2Wyv53A0ZSwiVagv4vzxMkIooeCJMjez5qc9Buei8uFGRHADmR
         Ytnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405559; x=1797010359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
        b=JZztX5V7gsM3hf1POqvoQYqtUdQhOET+lZYn1KWvXvUbnn4x7N8UfLn2fEwaP1kl4U
         TeBuqM4WeVrzP5pQYzeGnkqO9wF//tAPRp+Oj1ZNXuQuFkRmLH/AWK5F58bAId+4LExO
         greVtNJOOTchihm5re9ivOlQNP9U9dI70ekZIynUTPfLXiM2xSFreheAdaEawcfOknVf
         njmyVJd6UHpsvAegeMI7M1SVdP23OVcFYDMC9f8pUGa/CYayR6j86aPyoOGRLsWTWKim
         S9hbGVqKpu5r/xSI5TlEM9sh47+6pKhmwRZ+Z02idxXyp7QPqZ8jqywK18y5Fp93RdS6
         PlLQ==
X-Forwarded-Encrypted: i=1; AL+hErFKFXbRa++1C5eWkaN19Q/LQrxey52SXLmLqa+pL/j5txwSKs3JIxm4Za9d2HjBk0nZ/1jEBNRM6TWOuu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkV6svzhp3CzLfE0DdI0Jj9Xt/ibouutsZG5+clQtlWdebnTzX
	3UDWBvWWcgDfVU0Gh4zV65TimWyvFltzE6blrtTBWUUTWb+DroF5Ucgk
X-Gm-Gg: AZFdTZfUcnoee5cgo2KbRKVCVqqgl0jxrgKaqLSEP29IItFkp/gmhLYsoRR8wBBJnLN
	I24wpQcUkIbR4QlDzxtx7u9vPBvvb0Hh9hz3qT+Njr3Y1BgDtKA/8WYXZTfpFhY9LfaTMNCxP6H
	H5y2oYn+xsLUmC6C6uxOPpUl6PTy6IP42ONqdN/fY54UvXBeHfjPDCW2v34z3yTFB7VfqozlwYk
	MyDsibR0M52Ab9iDfW2OVBVXoXWngTnub3uUK1MrTQdAt60VF55B1FmVUq8Sc7A1bFg5nRMIx37
	4bnOiuG28VpbK/L/06nr08Dig3qU45k/hk4aOvFyF/5TVvNJZFHO5gouDKQvuB62p6ewlrr7Oqm
	4IS+j4YckSLRNkxm97n1N+JwsJ+gy/zClVsAMJR12f0i1FelHp+tAZqwxd3RRdCs5hPzPItzmRj
	lH+J0Eh8QnYJdx9JvgrjkvQa/ILqCHXtp3SUiscCZzgD7fejSkuYulwh4CCMAA5mC9YX+LmG+K/
	JDK5TsP4It/SlDOUnhzVQYFq7hU86yBYNv6XKgo4e+ENsaP3z1nNv6KpLiK18S/vZcyS880oWfU
	hKKPhRXvNJxZpivEgg51s+3yI9Gao26ZYj5gKg==
X-Received: by 2002:a17:90b:280a:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5e0649312mr2356472a91.17.1796405558509;
        Fri, 04 Dec 2026 09:32:38 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:38 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:59 +0800
Subject: [PATCH 3/4] selftests/mm: restore hidden hugetlb reservation
 scenarios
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
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-3-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3

From: Song Hu <husong@kylinos.cn>

A stray 'continue' in the main loop of charge_reserved_hugetlb.sh made
the "more than reservation", "more than cgroup limit", and "multiple
cgroups" scenarios unreachable, so they never ran.

Remove it so the first two run again. The third,
run_multiple_cgroup_test(), is separately broken -- a backslash
line-continuation breaks its local declarations and its hugetlb
reservation accounting does not charge as expected -- and has never run
in CI; skip it explicitly with a comment until fixed. Also correct two
`[[ "$method" == 2"" ]]` typos (harmless empty-string concatenation)
to plain `2`.

Signed-off-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 92d6a66e6a84..e43b7bc1ad1b 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -450,11 +450,11 @@ for populate in "" "-o"; do
         fi
 
         # Skip populated shmem tests. Doesn't seem to be supported.
-        if [[ "$method" == 2"" ]] && [[ "$populate" == "-o" ]]; then
+        if [[ "$method" == 2 ]] && [[ "$populate" == "-o" ]]; then
           continue
         fi
 
-        if [[ "$method" == 2"" ]] && [[ "$reserve" == "-n" ]]; then
+        if [[ "$method" == 2 ]] && [[ "$reserve" == "-n" ]]; then
           continue
         fi
 
@@ -507,7 +507,6 @@ for populate in "" "-o"; do
         echo 'PASS'
 
         cleanup
-        continue
         echo
         echo
         echo
@@ -525,6 +524,15 @@ for populate in "" "-o"; do
 
         cleanup
 
+        # The "multiple cgroups" scenario (run_multiple_cgroup_test) is
+        # multiply broken and has never run in CI: a backslash
+        # line-continuation breaks its local declarations, it passes
+        # reservation sizes in bytes rather than pages (unlike
+        # run_test), and its assertions compare page counts to byte
+        # values. Skip it until properly rewritten; the two scenarios
+        # above are restored by this change.
+        continue
+
         echo
         echo
         echo

-- 
2.56.1

