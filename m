Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622218;
	b=ngnGeX5XMnd09NoAwLqgPt0CRsme021WyE/ymptIc3MUuVdQLnrVh6e67OfFi3JKCqb8
	 VBfob7eeUjr2y08Hx+A/zcpNFZXZm1JKm6KL/vXDYNFBzLH8bvBRYMN2+V3FC8hC/rwg8
	 AtL2qml5crM8ZSeBfBb6CHb8/3MfRtysrlYHo29BlA/TQcRsjmrginQj2B3FJqgrEQwEZ
	 Akaa8VNG2WAbtXfKMQHoGts03azjwd5rH1xXALrJgYYpBmT8JdPwrtcsl+e5G+y8e9BKF
	 9RpVRqSa5ZfMjTZ0T4XuBHEZjFoyn0KUY7uL6dbHHtnqUJBgqCeMKWCM6GEKx/orM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
	b=01Vxf8uAR9KQniNPvYu62Znbv5Ba7YofUFuapph7JufrvMJGO47iplSm39Auz+CwDqY3
	 VH9TAfhPoa52hndhHg4asdwaedJV+q39FwDo4Va24ZxejtrGs58YaW8LJoavNrODoEVH0
	 /msS+nTVbQ3Tz0If3PDohh28nZgmzR4muvjvPOIfOlCHdqMmG5mp7yG6MSUZiKR49hHDT
	 HHss147t09mthaQbqisf0aPAQXQIYzUVWOr50tMgZs30uY79175kF25OFBDoJIzwoQhAT
	 UI+zm/tkYTgYq1I0OQSMkU+UM2X00qNxK6yg07zKSAxOMmh/82ph88uWRZQSTv8aUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQnjLXgk;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F77A606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F77A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQnjLXgk
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1682993b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622217; x=1798227017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
        b=nQnjLXgkb2oq1ULlGUylgkQQIybgBT2Oa9GLTZ0XahWCMdDVi+37kz0aYaLJcmciBd
         Lvkt6ieviSdoUbcrxAsnAs+XjxvkzLxMMKX2lQoHhBK7Aw/M3rJPuJnV+z/NOz8ZCpol
         ob/c9+iPWpzeibEtLhpbUPp9qlsn0W3w1rxI+xc5qEJvQL92HutnMaFpzKEX4hZWAp13
         aem920sJot0sSiluELJ5hEo+h3BsYlswuBg27FC1hZ6OuUZalwqLQsLmtXso/bmwFLOY
         ULxtggE8eSdjP3lXADGwKmvGzyGkwqktemvvS3acijsbGO/heUsbzReccBm+TrU/bFb2
         mT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622217; x=1798227017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
        b=Jk0yNPklzTWx/cd90Tmyyvqrjj6Li/1QCbVcrg2VERBkW2OREAvSCp8TkwdIOX66xW
         zGH0ZV7z5Z9dkAtOqHT4eXrdQmBhLKA24FY2s+8pI0fC435jwEDORlmd7XRCu/xgOpIf
         AUFwZM1JbyAHpAiSTT5ZZ1M4R3+/Y1tVTXOeHcMOXimYAaWfIfZAt+MEFwoxOqYF3FBj
         DC4ywxsEZiBjxJRZ3/9ekQOJzYSAe6EO0nhZEC+uDqA8qQkD1jaATfGliPRg5xona0jg
         xQfMohK9VKaGlMW/QKXMN7N0hGpTmJsqHZAdqb6vaGtv86IY1dd9iV/dE05zadT5ihUq
         ybTQ==
X-Forwarded-Encrypted: i=1; AL+hErEw2hsNv2H4ZB/UEo0kE56wdaeHOVNEaGZ08cEj1ilhMOBXken+hPfrErcKH032ay8fMfM6yIej3cbiEtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETsbqoExlIa1PVQ9Sp12Dz6ghRRwi8wTJbtydgx1kA8rfVwU6G
	YX2aQ7BS5swcDqNC+Nq6Q9M0prpESzuruK3HxWV9U0UoSjZyesX6ha3q
X-Gm-Gg: AZFdTZfN5ZWTuLgs5FPH2q0nWw0REKDPP5Tc8TEyXCTedccDIZNK9SD2SpCHUnR4Tuz
	GYfJmvzxqicdjT8XaaMuBxeQ+NQHTDMKUAGVylHFb5sRS2ykGBuCRuVvi28x87djtKcKYdQeUOR
	OFSoSC35rT3A4wVykjZ262QQ8/551TPpBEqDxD/GDdKOIvk4fZvVD+EHYkEJET70++hVrU5rXUH
	2pXcAQW6HUAoPflndyBSkv/bSiEEI6Oh3/mqtvn1vM8WDpLcNZv++MJu39c8BiipCNmJqTSC4ey
	5uRSWGev41tkWDontE0gm/RtdWx5mi1pJCXuK8xt6VaX9p7m7gk+rx4sFghETD8+c1Ex3ZGP3fX
	aM+MYl4Bt7eGzuXTdB51ahXAAsNIYCJwRmN3pjnTuAkAvUUk8IRarWBhVc+wmK3/vwPHXDz1mcs
	C30tjDJDhfGpuWw/hdBawzYMxskEP1I4A57uCf87lIeT093quvPPBu0yGP5dB+qZ1yMbmUDclHi
	dqMnZmFYXkLF7/KOkWVfHYtag23l2WkO9Rtf0VURcJRGx+302R9N0LQi0Pi5e1Z3SegIZh/gF9U
	slDH9aXkn3WI2lS8ANOERTU/TnFV4VGJyHSXQ5OvHh89xcwBz2I=
X-Received: by 2002:a17:90a:e18e:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b9702dec00mr5055372a91.60.1797622217506;
        Fri, 18 Dec 2026 11:30:17 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm11378766b3a.11.2026.12.18.11.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:30:16 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Sayali Patil <sayalip@linux.ibm.com>,
	Zi Yan <ziy@nvidia.com>,
	Song Hu <husong@kylinos.cn>,
	Li Wang <li.wang@linux.dev>,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation tests
Date: Sat, 19 Dec 2026 03:30:10 +0800
Message-ID: <20261218193010.1244446-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
References: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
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

Hi Andrew,

On Sat, Dec 05, 2026 at 12:33:59AM -0800, Andrew Morton wrote:
> I'll grab these 4 on the grounds that they take the situation from
> "utterly awful" to merely "really bad", but tokenbot tells me that all
> this functionality (plus the functionality which the script fails to
> check) can be tested in about 1 second.

I'd like to take on rewriting charge_reserved_hugetlb.sh in C.

To keep review small and avoid mixing a rewrite with new assertions, I'm
planning to split the work into two parts:

1. A C replacement for the existing scenarios, removing
   charge_reserved_hugetlb.sh and write_hugetlb_memory.sh. No sleeps or
   polling: counters are checked right after each syscall, and SIGBUS is
   observed via waitpid(). It covers cgroup v1 and v2 and each huge page
   size with enough pages (growing the pool when needed, via
   tools/lib/mm/hugepage_settings.h). v1 is skipped when the hugetlb
   controller is in use on v2 and cannot be mounted.
   write_to_hugetlbfs.c stays, as hugetlb_reparenting_test.sh still uses
   it.

2. Follow-up patches for documented behaviour the script doesn't check
   (e.g. MAP_HUGETLB|MAP_SHARED|MAP_ANONYMOUS, SHM fault-limit SIGBUS,
   shared memory staying charged to its first user after that task
   exits, hierarchical limits, and the failcnt/events counters).

Two questions first:

- Keep it in tools/testing/selftests/mm/ with a small self-contained
  v1/v2 cgroup helper, or reuse tools/testing/selftests/cgroup/lib/?
- Is it okay to leave hugetlb_reparenting_test.sh alone for now and
  handle it separately later?

Until this lands, the pgrep fixup [1] and Guilherme's /mnt/huge
patch [2] still fix the script as it is.

If there are no objections, I'll go ahead with part 1 and post it once
tested on cgroup v1 and v2 and multiple huge page sizes where
available.

[1] https://lore.kernel.org/all/20261213105029.4146866-1-lylin1023@gmail.com/
[2] https://lore.kernel.org/all/20261208173952.565813-1-bxrrosbusiness@gmail.com/

Thanks,
Kurt
