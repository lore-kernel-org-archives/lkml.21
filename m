Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878557;
	b=VM6d7DVx5H7aSvNOfqUwbJZGGrbd6F+4GtM0aLijfMKbkPv0XuRj7EYgv8+4bHWaPFhr
	 WwtyCeYll3u7pHRi290a5IgwJbvAzESsOkchF/8R7dCTMjM1YnXRlH/yr9ngNXIhDblWH
	 x6Uf957lOMfqxzZx99Se9+uGBYh6KCV4Wgiz1PDKDGMnyIMiXaxLAPDYL3ug0MHmK19NO
	 NVA/NALNHzig2YWvVhfQhsz3bZbIuynSfWBMGmDmubiqPXWiEwVzz5lOC7bYTVZLZPaVF
	 Xsv0EpDZ1Ml15z07kk5QhIBruMX/r0NlL8oZYM59LcMqKN2JN+m8uit6M2r193Ff1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
	b=OjEVct0d3XEkYiOY8i0GhhtaK9wxOJmC5oHv6pEtB/7QVR9NreFAvx9KnjGDan8aVSQb
	 bwIti7uLEwGsz4zA6ziA7DLXq8YvoN0yuLecImkXbThDjFi80crKOG4nONooXp9Cm66A5
	 VstHiSwYtJd6tL/WX0/CS0lyCTs6CRF6m09qp0BRR1PC/B/akENRdUhqIeE0qBGP2abuU
	 8vYrXDizyx0IGOYRhFW/FABEavm4EX+K0AFlO5qnHg2al+x2lq6wtHw1wbI/mdTPB32jB
	 0RBke/tHnm6/FPBVe+SdXorWs3Rww/BoLKvc/xwz7ZkKUoZPIWfpVXopmWNYgMozdig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKvbTkGC;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274E060726FE
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274E060726FE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKvbTkGC
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f723cd65f8so2170545ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797878556; x=1798483356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
        b=FKvbTkGCjEXO4eOdvpBVPUYimUZ7dwNeei0jueYxvOWL6IGxEcDrXefaAApl/OsXLC
         y4lCt48NOG51sqCBQPGFhDztJj5jtthSxXjjDW24QR0cVRjSQ3vtVDO3P0Dgm7t6cO0v
         fn8iKpF2n1nqzyjflNJelyZxsgTd74O66zCcB6m6/0D+7O7pGTEsJrGUpNJkVu0c8GHD
         2CYE9Pm9z4lFBh1YhpUmJtexBYLHhnkYbO/PlMTN5y7fpXp9Obqvn5wAVvXVpFS2VjFO
         d1TVAUxnqdh2oObG0YqfEu0FttGlh4hibL+0dufF+Gq//OuNnq1j/1rwBkIQLjpk6eCm
         xSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878556; x=1798483356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
        b=VIXatW/jLmtUhTfvKRjnvs1rhZ4Siee0NGIJk/hdLRSASycLS9eP1zh3LVghtbixIm
         SRj7c/aSr5eZZgdB7jHzA0NzAZHuedvpi+v7ae3k+PVJZRWlStep867APm6yyFhJTY+a
         DFrQMu80JFuHcpE+OFZOxqWbq3s6NA+NaSz0hay0uOZVn2P9Obh+53S9aLQbTk0Z1Ui7
         TkMtEq73FeYtFCSGcmY5N9Q9YXp5on14qcxa+j8dNLYXes7fkpLIWvn5hTEHzsGn0xTI
         tdXsrVPXGpyPbxpxsciNAj5c9KbpKfT7yZD2HcZZhmpdtinsFdmVWp1IzkhRrg5VSj2k
         +jrQ==
X-Forwarded-Encrypted: i=1; AL+hErF7sDQ4/iwmOCRxrrwaPgPU1sYCnf+kPfTQWG4M51uO3g1MFbABuW5zGnZKIE4jsgjezPVJhwqJT4h6Zz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQi6k0//1y7sZ6Dj6kMRb404KHQDo+qQGPYA2jVCItZh8aPjqj
	nGlS8qEortGERVgrHHzu+h7S1G7tc3pu/mOOAjs07q4QM0od9tzdeCnV
X-Gm-Gg: AZFdTZdxvcN6SSZVMO5oLzMZQdMmx5iW63hdlZsFnevxa1ozRmKGXObxDlDxdt/JwYw
	zRUo/HfbFOuN0LbJLjVNxVIp+ZHAtjEFz0Wr3zPsnfRCdcIuCJ6J0m3B9uW4lMb4XOseCvL0JoG
	t5yi6LkWqap4SeZFvyhhTHumntETRI/odYwYuW7Bp6h7JaCRODpCb6ubSvutY7593eDDhCVcAuJ
	Zfz1RNIyQ7oKranGPXIxbNOFPPmjT6SNKU/FK5B75L3PrtVfuRwABsNrilmHlKn2kyY5KFN2ZjM
	T8rCol23gQ3zFjPoK+JWFAJyd9z3BxuFVSaMv2kofRpq4HUnhrJiEvWO0dpAv6ezZF+BOB3iO9a
	sCmog40nR6y0Ya9j9zIepCX10mkYwhQdpI11CqS/xVGcLk28asswlvdNLadQ0zuMZcgdcMFuTh3
	9e+txzLrdQD3QLxbBSfzApTHI/Q0Se5DtlQ52E2GwZyiT3FDLndaepQJvtvuWD3vlPeS8Bv/Si/
	TS3QbmeYCMN7AnV6+GCYue1A0uNSWdSjeIdxNGZUMGmxP3hNHRyXdM/dG9zHmSbbrDbmnk9ditt
	RRXwehPdWHS7Rw4ERF8LhrlWmoMo5ZpF9ZrZjBd04Kz8T7xQ2q0=
X-Received: by 2002:a17:902:da4f:b0:2e5:457d:6c20 with SMTP id d9443c01a7336-2f7659c4e00mr5417425ad.23.1797878556447;
        Mon, 21 Dec 2026 10:42:36 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm20236715ad.64.2026.12.21.10.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:42:35 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of charge_reserved_hugetlb.sh
Date: Tue, 22 Dec 2026 02:42:30 +0800
Message-ID: <20261221184230.3464143-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
References: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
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

On Mon, Dec 21, 2026 at 09:23:42AM -0800, Andrew Morton wrote:
> I've having trouble parsing Kurt's timing data but it looks like the
> new version only takes 1-3 seconds.

Sorry for the unclear numbers.  What run_vmtests.sh invokes
("./hugetlb_cgroup -cgroup-v2", 2 MB pages) takes about 0.6 s.  Running
both cgroup v2 and v1, which is the default with no options, takes about
1.2 s.

I'll also take some time to go through the sashiko-bot review comments,
and follow up once I've evaluated them, along with any further review
feedback.

Thanks,
Kurt
