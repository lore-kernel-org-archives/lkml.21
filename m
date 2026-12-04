Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405546;
	b=vsvCUrsJPK/yXuHwSUnsEO5D69HXA5K5S39EDXTYiCajkWl7GOF2BzX6Kz72IWAxjH2n
	 E9VJWUquk6F3wRjh6aBekyMqZXjlbtXAwU6nznRkAvwR9TOa9YRgaDvQVZvv1Wia2LXv4
	 F2RfeUpiQvBfVHlPmumYJ02sKV0KLt8Xe3n2W///lKzzx+eLam6SwqMUJxjzWaEPL/mNO
	 ObVi2P9HTpkZJWA20NeRnIj9UhHssP0qcCzQ1f2bjzuZJMQ5Co7x1rD87oCB4HvEDPXpC
	 Z6vBSDPch9apURXIinm4h+OdHF/Mkj4eRzY6ppIeEUyl21MW2nYV9OfKXp14yV/okLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
	b=3uW3cR4/bfNrKPZlTCvALxA4/SagLFUMSd6N75mBDANr5xAROY21H5YXFSLiQvDWr+59
	 9Z8wAb9xxj/nurlK3SfNR6ikowsIBXK0tsF/XkPaH071cDzFwNNJrUieqRwSzOT2F4H3Y
	 2p/7xqikIPD4AoIiCWOp/uiNtYDUjXPw05SVL9EwkvTjOLTvI1Fli/F4v6MlXSGEGkIgc
	 FGsx2NtBOX4TyC5HTfzg+td45tUp+beYdljavd5EdzV+hCjg7ySOWZTQ7ri7Vu/GPMx/e
	 wNdYlkQTEQxq/D1p8wV+jHtmFZDCiXKijBdlsm0tdwUHBt2GU8hs1WcaNiBPE3bRsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3jr5C4J;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16346606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16346606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3jr5C4J
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso641405a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405545; x=1797010345; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
        b=g3jr5C4JaJBDDUFFuLvU+nuSm34jnnKu7dAPubrigNC2+aobAIHRykXASX2QZBnQNy
         ua7ISlMB2qkwh2rFyN0V1pAT6H7FVn1tG7FpCp5TVJpJO1i7Z7omtcgW7hmDTjFoYXSX
         IiaakLxL935ohk8q02n5WopVjEAkw/1cCFG2b//viqADlmZ7KR65FdFYSYBWVD6Azdcm
         RcqElHESC5WBTeZJwuRETPPGy6uOtrkbcBZAQG0EYlHUW6IwW7UURCDt1vkgMsegxOu5
         GrWxR8EFnNyE+AVtlDlHmYx53M9IoBWhmaIs+XUByw8onYcS2H4MUbLAy9MCKIhX+jCm
         lAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405545; x=1797010345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
        b=bl15l2FYQrOJUFIPiBsGvkkbWIvwuBuBbEhLBxv8RSsiIWjSaCJQVAkGkPPkp0INY5
         SH5n9rOd3dJdybKbjl3J3+Eydpr6HXVo7brjqTMkRXcYLe9a26szptyyOVj6bqSUjkmL
         ZBDO3eUDkrGS3x9DMQRRUycXXs5zlkDKAdcM7LDdGl115dQDaeSZJxjBOhQ+zV6bfLSS
         epZLrhGSoifPdtliR7IlTdoicd2pXWwxcrsPv9lRkcMEy4ergZNsV1vHBjVh3qy8t1zy
         xvryBjHmi+SAZ6o1iZC7ud+Lc0pwoeFCuIb7px4vmRFP4xJnuJG9LMtqJykJOwoWhuFu
         bMXA==
X-Forwarded-Encrypted: i=1; AL+hErE1wx7Opb/DZ1pwwgAOIuEjqkZUspaKKYSLf0DYqFPOxpU+c6Sm6IL6j2EqvoVauOeJOMoGyOvQO+PkS/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uERP48R+SK1eSEu42GNfomJh6j5E+tbpUnVNOPHzGJ2z0zbG5bE
	+tnRq4iSTZXx/ccca8F9lwMprfla4wyN2gFMjD7SnsQn0jtAdsh2O2VX
X-Gm-Gg: AZFdTZf3gsaP8XO7Pzk7HQyTmZiqyPbvwil2X3u575M5ufbh2sq4sQKyplA8wsZwva5
	jNCBeMKByfqvDmJc9m3vNFCDNCWoSHG7GK1Cdhxv1dEQMBaoixR0K9HTNObZz2BylE6hIXu0BSw
	kPibjNhUUQCC8hBdEebETdJTZVN8S0z1OkebzQvR0296Tkj88imGGY+2ZBi/5LQSZRJi8KPpltO
	yfKpwz5lQyDf/3zaGGBCluTbNAZfoSOJPWldL36NnCExp4+y5ys/Bk/zmGqUTHs79nDcN14umom
	TNyIH4cJHQVtgp2NG9qz5sYMhjohX9kU1ZTtSWKbMrnwgRz8AaDPFekO2Fy8Zfo8Z6BtBHVWgIe
	lIHJmYItEK7WvXyJhdfvCn/xG6UzRuJZ8GQRKrfKo8Zfmik2YiVb21i2Ti1ZrxoAWwIX8t6pN4Q
	zsRQI8GB6VOHswyPBh7sS/bjHHUdJuPoMFpMCsQ26uGaBK0sAWMDRZskZYnZYbk09lnADRWKv5p
	6Z60zXAYA7YQgKYI+toGNBZ0abdE0Xv55J9UImo4UhplLibkYqN3EtzCJtKTgAnbgnLTXyXkvEx
	ehFXHOuHHkg1oh5z5cU8Ci6SIOdpEcTIh90K3zo=
X-Received: by 2002:a17:90b:3c45:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b5e0636800mr2515604a91.25.1796405545185;
        Fri, 04 Dec 2026 09:32:25 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:24 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Subject: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation tests
Date: Sat, 05 Dec 2026 01:31:56 +0800
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtowxzSq4gfrottwKmkVgbFu
 w/2DvAaFjGVggEamlxadN8wgO8AY563JKRvDIDs+OnZ9ZRrknN9UcyzJaFPXU+lmGyvB0VmHh6
 9G9zisQM8TBb9/vdxuu8fLdv9gW0AAAA=
X-Change-ID: 20261205-hugetlb-charge-multi-cgroup-c222845080f1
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

Song's "selftests/mm: restore hidden hugetlb reservation scenarios" was
dropped from mm-unstable because it made the hugetlb category of the
linux-mm CI time out [1]. The time goes into a 60 second wait in the
cases that expect a reservation to fail. As there has been no follow-up,
this series carries Song's patch (3/4, unchanged) behind fixes for that
(1-2/4), and fixes the multiple cgroups test it had to leave skipped
(4/4). That test failed only because of bugs in the script.

Tested in a virtme-ng guest on mm-new: charge_reserved_hugetlb.sh
-cgroup-v2 passes all 84 checks in about 62 seconds, and
run_vmtests.sh -t hugetlb passes in 87 seconds. It also passes with
KASAN and lockdep on an mm-new that includes David's "mm/hugetlb:
various fixes (2)" v1. Not tested with cgroup v1 or other huge page
sizes.

Found and fixed with the help of an AI coding assistant.

[1] https://lore.kernel.org/20260714021630.1063823-1-husong@kylinos.cn

---
Kurt Lin (3):
      selftests/mm: don't wait for a hugetlb reservation that is expected to fail
      selftests/mm: don't use killall --wait in charge_reserved_hugetlb.sh
      selftests/mm: fix and enable the multiple cgroups hugetlb tests

Song Hu (1):
      selftests/mm: restore hidden hugetlb reservation scenarios

 .../selftests/mm/charge_reserved_hugetlb.sh        | 62 +++++++++++-----------
 1 file changed, 32 insertions(+), 30 deletions(-)
---
base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
change-id: 20261205-hugetlb-charge-multi-cgroup-c222845080f1

Best regards,
-- 
Kurt Lin <lylin1023@gmail.com>

