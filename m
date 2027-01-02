Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875339;
	b=san4qlkIIbU1M+y+2kVdyMt5uyAiPNn+9LqVY27cskjmihp6pKNbcOBgvFR+D5b4NbM3
	 qwnu50AxxBgEvD3x20ZuZ1PyITCMHZZrn15sjLCoJX+j+ekJVEZsw+D/QwuHjsAn7Jjqi
	 19dg8h8tSdw4XzMQPdog1gVyalMwXPxazp23nIzDNeKBc3AlzKiN4K+GsuMF2oCLSxxJI
	 lzdm3RNOwDd5htWhVzST0sulq7nDlVfg16LNqMRQVYa0WZcSTJUoy72eh9Kz+mQ/5kXGs
	 Mk6twNQPtwmLJrmoyiGOQGFBTyy1IHgaIfVopHLUWJasE3cI4JgTwvnyNdiMrV1Nj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
	b=TPeXD/l4Hv9EDyCpaxpYOiXLfFAv8mcr272B6tFeF06EWzuuXHZUREn9tm4S12FFPHex
	 uc6y1jkiu6jHzA4cDsk9iwOiWELdmEHhFkKwZW8xwi4zC0aqGH+YVqoyWZd9neMNVpubb
	 6JeJc6HHRZ6tuOrRG9V/qQoFS0Goty1LWd327vN6rc67gfCS7jb0aEweXjk2XBOSPZLeJ
	 cEpMq+Ek6no/QSxvahBbYkjs3NfLgcGfMtZHvGu8o0hCyJgGQwNBWCQ6fMDt8VZ6aK3sB
	 sHf3kgAYK8YVt22V/ydcVDjg85lK19/p3LgkWpGuOK+f3sTSlc0x8Wa38QbywGTiU3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SOTSoHSK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CEB606A686
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CEB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SOTSoHSK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so423850eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875338; x=1799480138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=SOTSoHSKbe2+O4v3TeJHWjS/mxffEqnlqjIj7bYntCJ06dRE5OcnSdOiBCOH2WqkrF
         RYrdwR90/umru4Y8jMird4QcwA8qxysJZ7wAO8qJowR3s5UNvImxRAJ4+Wnsne8OOKCD
         ZbX0Dho1lS7Jjzy0GUXFbyJd6jXA9jVxIEbLJkv5PuyVHVNa6ogelG/Nh/Jp38ak4Q8g
         6XDOLBGWHykjn2iYmA8C3xAfuoHbBIDSSjRvRNtvBBDFWu1EO9BvzvmzkanXlQyrUM1P
         RbnJWz1fMUGryQYf9b96u+ts2mETq/JSqJoFp/EKdY2EzLrmSL3LTLpqeceyaZf7IuEr
         Ee+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875338; x=1799480138;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=aXin6XDnlg5vThk9Qw2IlxiJmV+HcEXv934x14j3Pfq0tGB0hMSNrXWpswHdWRFxGv
         0BBj56IRC4MFUeFU3jwtVGmjxO3DoLNPcu6k4OA0LhiHpOqrxxFzqe4GK1qQhWjJb21H
         UtYi8hVewxDWXkWDuE4qRGknMkKB0Scwh1r0AQz4nc82U3fNzdW2mXofR2fZdORS16ZR
         P47ctQpneYOvWVkWgOVwIS0aF9zvUkWs5yplc/NkI1pHJ8Jj50CR14MUeoESnRQdOhqR
         RI2L1qyVb1APc+WjBZLbjAKE9Xn+eyAVgFtrnkV1tZrmOlMz+TW0rsGA3mu0ph63aup4
         eEMg==
X-Forwarded-Encrypted: i=1; AL+hErHt05TU8XXS8EQ0jAzOuq+oKzBH+jxHuWuwRpSb0+y3PhySS9jzXER31sIDSLOMhQYyeDbDxMIH5ZVlSBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESBCrgxud4+r3aW1fLbCwhRBcV+kjiyqErkfOGQNCbkk+SUpkk
	S+Fxz+989ljwr9x+U3rlS4CV+1yaSlTn6PK6oY5v5HXpICgvpveGGL4G2RwJcL02ZMU=
X-Gm-Gg: AZFdTZdTaHnxtZJk5CghmpIghxYcwZmGljaQUj0/Wtujx1wwcY+tEVsfNbIl+gFdckf
	T901+oePL0jiFZR7nLO7a2JBZ1kF3+QROBUqOY+7drmr59b/Ty72JaOU22/ylGzcKPXKKkIFByk
	PzaL4Z5b38ZnC8YKyH+OhtA4jzV/WUgvGNkhLFopjmEsHkyf4O9qbyzT7Pxjr3Pw9BJEMkIpeI/
	faY1RfC9NviWVACedY8p/2UGFSgKhCRPrUzNE6OPA2jt2nhFEKK7zQnEyTmnf4KppvQuoEn0X7P
	eG0zCJcqoT+Vmr3qsvJlcLox7ySIyWfD8AhLK/kBqffJNpdZuEzC3H6w7hnSwXswOsTZcDRzQgO
	EEv1HyEHVXH4V1hjwP01gF58JFqC5HKfy2u5HYoHoR1y8JZ/CirO4+jsNUV1zzoASUKFs3YP7u2
	AuYdK+NIcFUMX2WR6y81PiwoE3s+DBvx+gsQZWuWKU1KPcIUzs3kY0ldtHwaAC1gOEE7oa4G92i
	T6X28bs0ioXjf3/q3BTlWKf3Cfac7Zql9ObBipY+wJFjsC5CftBRtTRY6N/dm3qfbmJTGIxfUbS
	/c2m+OT559YGTDUN7UP62b5/lQwYC1dliWAoTwuEM+LUD60WjEkH18XYzuTQ6plL2WRVaddHM9I
	RAsKwQl4cf/j3pNLL+pQDDN6H13mCWruEmLhYp2HC5P9mnZIrvLG0skJa7vfryKCZpC9DsEV78N
	LmboQuwtE3YNi38FoU
X-Received: by 2002:a05:7300:3b1a:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38d7240d562mr18586503eec.3.1798875337842;
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] powerpc/64s: No KFENCE reports from creating a hibernation image
Date: Sat,  2 Jan 2027 18:35:24 +1100
Message-ID: <20270102073526.32191-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With KFENCE enabled, creating a hibernation image on 64-bit Book3S gives
a KFENCE report for every protected page of the pool: about 290 for one
image in QEMU, and 488 on a POWER9 machine. The snapshot asks
kernel_page_present() before it reads a page, and on powerpc that is a
stub which says yes.

Patch 1 lets an architecture provide kernel_page_present() without
selecting ARCH_HAS_SET_DIRECT_MAP, which brings in more than the answer
to that question. It touches include/linux/set_memory.h and a comment
in kernel/power/snapshot.c, and changes nothing for an architecture
that does not use it.

Patch 2 provides the function on 64-bit Book3S, from the kernel page
table under radix and from the slot array that KFENCE keeps under hash.

An earlier version of this that I had prepared, and not posted, selected
ARCH_HAS_SET_DIRECT_MAP for powerpc instead. This is the smaller change.
If the hook in patch 1 is not wanted, the message of patch 2 names the
alternative I can see.

It is on powerpc/next at 18aa406c518c and applies without anything
else. The tests were made on top of

  [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
  20261222230445.35663-1-8@tle.id.au

and of PowerNV hibernation patches that are not posted yet, because
that is where I can hibernate a machine. The message of patch 2 has the
numbers.

Trung Lê (2):
  mm: Let an architecture provide kernel_page_present() on its own
  powerpc/64s: Tell the hibernation snapshot which pages KFENCE has
    unmapped

 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 include/linux/set_memory.h            |  9 +++++++++
 kernel/power/snapshot.c               |  6 +++---
 6 files changed, 66 insertions(+), 3 deletions(-)

-- 
2.98.0

