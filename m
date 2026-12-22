Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935084;
	b=5Enot9Z7JFPpdEBDFPk5DSGx9eVuK9TWz8jlOKGuj3TwAhp3WMOyLoJLZ7rV/RuiiCE/
	 1lFHvBOxJVDaPzofZ/1ppzG4c+EpGE251SQ+mDw3WH2b6NoZVT2v/iy6O+924tevV/DOV
	 ejc5ZVrImW2peNiBWnBghmxDkPISVszQh6YH45NKEbTSqZrXl8GAErSETGYZm81xcWz6i
	 75d+oZSqyR5qmn6cTSqCiekcuZNiF/yu3afWgt9XicwsaKnM9shxALxtCmLoYynBs/pBd
	 fdjdIR5Dni7XDb3nBduXAlOSF1t6zXY1NYQ8hobHm5lloaG924uK+0L+obrY2irAcog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=peVQCl4D3LKDHosBYPfKQBmT4Ot8ZG+3l3TZXMAPEWA=;
	b=3zh5X6t+6U7R70jGzYrKSzTZIupjVguLiMscizJMBkI6W/0HU4BwMY8/h5rRiqcgKjIk
	 V8ACkaPVvAHhkq9shtoWJ9TD6SfK7ybwMGoKvHJ5dlS+xFugNkiLFOuMHlei8YTlDKf+S
	 6G/UPWPKYoGUS3LXn3lUFlmY+/Od0aR97POzXWBbfSxxVTwsIw7wwb0nLAH1xPDCULitD
	 L9I5qwI+pv+madi8Bl9TVrc1OJtMFv2oQUEsJGu79OzkQep29FrF1B8YStFoIdsTCSixq
	 Bbn4QY9B1cC3Udxfqp3uZB2dub2YlI4YfuBXj3M4tyANbEViZHieYGxUTOajJmZq6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HM4zHnco;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFD8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HM4zHnco
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so384003a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935083; x=1798539883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=peVQCl4D3LKDHosBYPfKQBmT4Ot8ZG+3l3TZXMAPEWA=;
        b=HM4zHncoBpg7npoDP2pzP8PrOnY6c+c+9rsWuJp6e37gs2SVj5+Y6cqRL+on6LEVlD
         fpAMCzZtQIF+SeNEVQMRuKANk0ToL+X/Qe6ih5xZSu6VQ5TSdxtLFT2ceHmsbxyV+nDI
         3C0iyElek7X7LoNVB3nG316hSyAF+RRFnMde1Zyq08lw1APp4eji4EaQehooohFtolX9
         i7EEHKaTsVNX+dkVfiU+x3bQHaXVatyrFtUae2yC13Xrh6AphHxkqH8m80mWWgQs3PSB
         1u/fjU5q9OkSgoTOuyN25+aAfIs4aPkrX3sQwYKQYuK8pW6GzZOQfR5sKckZT7eVhTtv
         gQOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935083; x=1798539883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peVQCl4D3LKDHosBYPfKQBmT4Ot8ZG+3l3TZXMAPEWA=;
        b=QdfDmPRGuUkhnzyKNV6xfn2bMfKG9NRyFt2amNbZGPBnsxO4UV7x33B98Cm/MHNrsO
         g87wN5zHJa5T2A8oukApXwRJgXnd0Sln1pHIA4x02Yyvz4SoA+VY7JAvG4V4rlPjZXNg
         B6NU1fNg+fFKBdRwFiB0jgijqMMsZZ6eIO0+Lccz0vQxl2+ieciOqsvGV6ROxCCqe2oP
         JfibuPxvw0+0sryI/klnWkBJn+Ykp3PqAHLyNOaogv42J3hutr1i5d1CylyaMAV5NRBi
         TuUa2tYEPtTpSSlnQFoM5IpKpw856bsRO4FieM7XBG045p5pNoq1v23cRmN5EVat347H
         mFsw==
X-Forwarded-Encrypted: i=1; AL+hErHt78WCjceZQLGKxds6eTdKsTLUtgOmhF+LDPMaG4cPRAVPJ8nEW86dVarfwlbxrJmx2iR0H+kj2UtZRRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFWMTB4o2FWnK3QmmyXM7nP8SKnOIBj0zZnvu11u7K7/AwyUhz
	vv4zQjfgjj0JGmo51tXnBAgvoUJ9e6xB9QMKWslBs438qXuZfFl/l0Yq
X-Gm-Gg: AZFdTZc4gvLoPR9cJMsIKUYcovfcU/0gtQiTXyM9E11D8cR+25/TFL1eHyaWPwvpnRh
	ftqWjDguSUiTAZTzzRg3BwZZE7x1vqoIn1Vdm+baHn9l2N8CFEuv9MeziJabq4vH8jietdlEqBE
	kBGwp8JLYmc8OALR3wpvGmlMwo5DPl+d9iYYHZ14+hPpvIYQhw+kQiZss26P9yj9RLS+S3i36wL
	+rgH8fIECjjPWQhEPZjjLPcMjxEpH61SNHLp0K6GVzIMO0A9ijy6WWb3mrGUpPhWVeCGjgE6Twf
	aOz/cV6V4cNFyXwTzJonfaWRp3XohJBP9H93ltm5ZlY937zcFMZaevtRV3moh8Z6cW7V+TW/quz
	Hl47j2E8tfo62nIC+feHHZ1oCTA3LJ5EA3iAtFin+WGwY7XnsvMwaceAk9Adls5+d1hXBlXP2JM
	UOyojmrDfGO3Z7jvgFul2CM4HgFaDwKyxZsVwd4w656BjxfUbpoS7zgSsuF52NApx6NSa8NNh4T
	9AbQ4j1DKJ6270jdanAi7LI1CLg2aY/P/fuRVYCNHGz9UeCB4ObuzneOS3pnTsZwFf3KmrtLasX
	d/vsPRM6NuLmmF2b7luba+HToV6uwrNyNky6wCszZDoRzxjeQnO8Uww=
X-Received: by 2002:a17:90b:55c8:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3bbbbbc902amr1448421a91.62.1797935082990;
        Tue, 22 Dec 2026 02:24:42 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:42 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 00/15] powerpc/memtrace,papr-hvpipe,papr_scm: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 15:53:47 +0530
Message-Id: <cover.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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

In part-1 [1], we enabled Clang context analysis at directory level for
arch/powerpc/{mm|pseries|powernv}. That work enabled the checking at the
function level for these platforms/subsystems and had discovered few real
unlocking bugs.

This series continues that work further at a per-lock basis. This series
starts with memtrace, hvpipe & papr_scm drivers and enable Clang context
analysis for the locks it uses, by annotating those locks and the data
they protect.

This work has also uncovered few other bugs in these drivers.
Posting it for early review. Meanwhile, I will test it on real PowerPC
hardware as well.

Note: This series is re-based on linux-next master branch.

[1] https://lore.kernel.org/all/cover.1795147055.git.ritesh.list@gmail.com/


v1 -> v2:
=========
1. Addressed few Sashiko review comments in Patch-10
2. Added papr_scm driver's lock annotations to the series

Ritesh Harjani (IBM) (15):
  powernv/memtrace: Fix error handling in memtrace_enable_set()
  powernv/memtrace: Fix cleanup order in memtrace_free_regions()
  powernv/memtrace: Don't free the trace memory while it is in use
  powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
  pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
  pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
  pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
  pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
  pseries/papr-hvpipe: Remove dead code and a few misc cleanups
  pseries/papr-hvpipe: Annotate locks for Clang context analysis
  powerpc/papr_scm: Fix the bounds check in pdsm_cmd_desc()
  powerpc/papr_scm: Don't look at struct page in the MCE handler
  powerpc/papr_scm: Read the health bitmap under health_mutex in flags_show()
  powerpc/papr_scm: Drop the lockless list_empty() from the MCE handler
  powerpc/papr_scm: Annotate locks for Clang context analysis

 Documentation/ABI/testing/ppc-memtrace       |  10 ++
 arch/powerpc/include/asm/rtas.h              |   1 +
 arch/powerpc/platforms/powernv/memtrace.c    |  81 ++++++---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 180 +++++++++++--------
 arch/powerpc/platforms/pseries/papr-hvpipe.h |  21 ---
 arch/powerpc/platforms/pseries/papr_scm.c    |  59 +++---
 6 files changed, 212 insertions(+), 140 deletions(-)

--
2.39.5

