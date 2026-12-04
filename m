Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405556;
	b=Mn71mxciBIH7Ha8xx7Bal89kaZx9D6qp38v8ph+MQexPmC0bp6Iz5yTdcbKNu77rx/+r
	 CNw0TMflMfAVQQ/1dSSVzlAX+LbMiFoTDYbK81N99sWEOg8zhiGSLEytHAa4dbaTc3XOm
	 HXYEfuOPlRfMtJybvYDJxOZTHqPV31++tOFv2/U/e2KA3hr5zsaoqir26qM1ayxXTTaYl
	 D0IdQdJzIGjqKGpHJz6DVVh7s+aTS6pYqSavxrgygJCYI9+MCq+eDSi7FOXkBC7N17KUS
	 iiRWWGP/TeYClByFa1+J5E9myjJ9LttfhrZ4o+vww23rxswWa5iGO99M9HrK/8AR8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
	b=JL1Q2N3TwhwfYS7Q3FNADb0AsWwdX9lm/y8fc+uurRKne+kji2BNS8QPYcJa5HORoevj
	 IcEs/A2fsumPIBjUurtYZs//hhUY8FDJ/TTj4CxKdHRPN2NGuFhKspMDxFPG3e7lCKUDK
	 5Cj8Ht9vwn4GvrkKCISr9+ggkg9a8s8N35Xjt6xCDuOdzOFMIessYzmc8VvDOZI/b+8Fn
	 az8qMjlffMasFDIJzJts6299y94w/o06BT+BtFmeDiFqfSRnZLyny6L26OrEV7bf7sa0A
	 SRsH7xZV63sF3RSUSiwfzCiQPv5HzfgLYMU0xO+6xUzTYSaE5qd+EEQrmF0k2pPSWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDw2Mdii;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BBF606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BBF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDw2Mdii
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so876205a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405555; x=1797010355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
        b=qDw2MdiiEhY6YMvUUygo47k29xYdFdMvLSUSdychQ6BMHPf8MDBC1CgGBhWl8W54TD
         yXfarfEV/BDJ6dKInon7GowtXYuvyhaO8t11L6JSQQNWUy2q/NUWzy6t1joy5XwZK7Ts
         H72iFYo7fAxbz3/2oeNQ8HgSf7p+e4r/Sz/cR5psLbGZx1kFzG+5UR/XPJlBXDngVpg4
         b81CD4tacDYEDrIqo16OkM32n3ET71ZQ7k0x/rwj20yeLOCTlGZ1Czqr1Sl5Ml2nnS/o
         vf4gpca3EFW8C+rlOqvq9UHsPsuzZSAmvrhAX/YRaZn1we+UGFUBh99ZRrtjNivSJuk9
         aEaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405555; x=1797010355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
        b=xNoXpC+zV1MdFGRY3vgT7AfRL+dJx8uXomTuY++wm9PQCcGSNDI0JuMCRsRRyCKajp
         +6nxRyFb50K1pNCFaqFjfsagsmPHzyU7+RuaAN1y3n7bcsJyR4UxjSZAN0RnGSkY8pm1
         0eMD/YkVIY4szxgc2mxOeFEu1GVfCXl42hL0wOWP/Mq0su2+NISQXyPmjPMrLAkYp+MA
         usEpG6S2ICX8fiVfH2OfvUAdiG9x5bnz7jozUHpa5agEccRhxbeOIAeKkXoyvqaDYCvF
         mKufMNYh9zRVll6qMqtOl6neanXOIUDBsdg0rcsAdbYVRgY2uAvtufCIN1+y9Wr+DreS
         CMlA==
X-Forwarded-Encrypted: i=1; AL+hErHbzCy23u8nYzyKxyCykdn/Anz28aNUnmJz5RuVrI1DdA2NqG+u/0fxUf5n1sv4NpAYXmJmLNUofYM90GM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgIbiDmkgPG0vOvMSyhYJQzzAoXr69qvoZgWESOr51JIFgi4TG
	DaVqdp8ruVUmudjdO25HKjlavWYWq5xSzCLz0xSZ42u3llg2vDlX/29U
X-Gm-Gg: AZFdTZdE9O7BR/5uVJ0yydwjoE1FK5dOuyNle9Dz66mKnt7hcL5mdKQWqtFgTyTehNv
	Yq5pWNHtqdZsWX0p/RUwveTWts05UpJcfA0RHwBkm0PytWvqy0L1LiFvQDZiJyFz0PJ+IzzJzcA
	xVTOp38eu+DE9d9ff1MH2/744Rb/TPRIxjMyu3VQRL/uyEkhAYCQY2xWOsa7Ye43yDCO5iapdvw
	wWO4aPjThFo9ScsPBberczjxV3hMJvC1lWxqnOPndXaPU52utHNQWO0I/kpuJO+YOCucJBtoQQ7
	k7+ic9AIAE76DI4nv4O5qVCqH8KYOPHEFrk3lloz8itw8bDu7+hSxDZK0XsE2GNMqrIUpT5mjgQ
	2ybfGyV14IaQTDc0zZ3XYsG9an+DvoFzSxzEjIJ1xjq9mrSJMXblwOnOqbQYEx6/vVn3ULQm6CF
	VZODYsvOi7Lfhm+K+aS193wbyVdpKkzBlRpRVDByhEaVdxOO1fiu7H59wr0RbmAGkEMYlHLsVJ3
	kxeLkYktxjBcqG2GRg1X8gnG/D78lCQ59HGWZTAZy7NM6coYEl6ijEFJHJRV4f2I6t65/+t5AuK
	tbGOSJwq1q5rZLbyZ12yKbgmWv8NPROl4UthvQ==
X-Received: by 2002:a17:90b:2802:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b5e0688c99mr1691294a91.37.1796405554382;
        Fri, 04 Dec 2026 09:32:34 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:33 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:58 +0800
Subject: [PATCH 2/4] selftests/mm: don't use killall --wait in
 charge_reserved_hugetlb.sh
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
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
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

killall --wait checks only once a second whether the processes are
gone, so each cleanup of a write_to_hugetlbfs process costs about a
second, although it exits right away on SIGINT.

Poll with pgrep every 0.1 seconds instead. With all test cases enabled,
this cuts charge_reserved_hugetlb.sh -cgroup-v2 from 144 to 62 seconds
in a virtme-ng guest.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 043cc1b1eb5f..92d6a66e6a84 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -286,7 +286,10 @@ function cleanup_hugetlb_memory() {
   local cgroup="$1"
   if [[ "$(pgrep -f write_to_hugetlbfs)" != "" ]]; then
     echo killing write_to_hugetlbfs
-    killall -2 --wait write_to_hugetlbfs
+    killall -2 write_to_hugetlbfs
+    while pgrep -f write_to_hugetlbfs > /dev/null; do
+      sleep 0.1
+    done
     wait_for_hugetlb_memory_to_get_depleted $cgroup
   fi
   set -e

-- 
2.56.1

