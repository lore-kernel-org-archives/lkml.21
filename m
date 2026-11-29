Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962390;
	b=1wkFdp1mToaxD7HwFmVANxsRIcdij/XrRanwqifza3w7YWNO5bt6UmlIf3mkGOdCnJKu
	 EgZs/RwkSOXCUyPROh6HsVkmMX/zcVHctVY+Mi2saz8upsh4Xn8t3n3pAoGHsxnx7RYgz
	 +5bX9YnFPUiAMoReR1gC+5pUYbtl9WpM+cAXG8JL/7tVjspaAYK7PATe+cpQejC55iz5U
	 gUSTZTvlyKlD4xeoVskSbEmUnPlvu/KSZBz5bEYsXEkg9u6+UM92oc8cy5A+Ks3hoXz0P
	 ++473Te5YKnXl2WLc6jsUBwyE8xYerZ6iWwBc6XtE+7HGER4g0w8CDTk2LjL2H7cb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=E573PvRHbR5jFieI3tHNnjnNEzYHLf9B5KorJ/Y1jIk=;
	b=p0v4FpQIHGyQC8oU1LJCr0mYprxaWFOkoFUh4CayfRv+xd7hUCb7BEweSWA0qCgPIfk9
	 M4uWTK6cT9a5jLUE2VrEai24DajjOFnbYqoAamGcwztfqM1MNHeQlZBsjzkMk4kVqkkwL
	 b4Ion0WsE6p2NA8i0ZYCotGQruHPtLFaarrPxoXw6nNNJLlyhWCiH/CisDTYNFWafzplu
	 lCBmHowSYj8it1zQYtl+MjZucvQWWctB0UMzhfU4m2ADwftKEWmoyMxIA7tgIpvpYr0zm
	 rGOe8kmJRimcln4udMk7+CAlfQ+00g4iUe5Upp7LSOeeDNs1mim+wTrksMHM4X16DmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ogoblOB8;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFD5606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFD5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ogoblOB8
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so67057067b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795962389; x=1796567189; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E573PvRHbR5jFieI3tHNnjnNEzYHLf9B5KorJ/Y1jIk=;
        b=ogoblOB8u8RKdADZIg6S3wGyapTxIz0fYYjWCFJDCoioOpwgPJ1dBtaysdja4KOUOT
         zpXuo7U/jxl20WRTDtiVfkduddJNeesHOHoy8jB86pKxc33/A/vV8ZAj0DVe8T9krfvz
         Fscg4vBEUcf3Uml3X+pu5fTJ5uuYPIekOCW38=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962389; x=1796567189;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E573PvRHbR5jFieI3tHNnjnNEzYHLf9B5KorJ/Y1jIk=;
        b=hw1va0IPvR+nLU+uw4pPI+ELzh8YzH/tOWvY33lvlv83PVf7C9Yo3YlGD61bhk0/W/
         afUPzyC5lU8PY5Q8U9Rj1VozwrVcLCKGVz1BKwux4bzL16QjglVeo5t9fUBHDNYbduxl
         tmkuelTG3h2vD97TYenrzVMcKPkb7RwOMz+bslBPig/n6wIpG4z+tFKHcw2hz3lbtA0A
         W/y6jJGEdz4YlU4Vh7vNCqRE2SBMaIVP4eJ4OiuDVxCKCycOOdii7Od1s18aZPIa1l3p
         3IEqAr0c1SZ6naMWRr2BFrOyCkn1/9g0TxhpnZFm8OQBquQfCTNbrRSNBxtngbC4zwjO
         pfHg==
X-Forwarded-Encrypted: i=1; AL+hErEMxX66bQsPHSNqIPKa5kLlbGbNquJ68kvA66uzOSztw7hLpbk7AChzl9brpJDabgqvR4Addf+EvHK/gLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eHaVvWFTIbIyhfADhPNIPBQqqj7VZYaiThqs+99xXChDIBQS5
	YJed2t3RfqbIWNSwI5LikN2uxqgQhGOOESD3pbnSYGWzTwX//ZvUg1ofnP1KY+0Gmp4=
X-Gm-Gg: AZFdTZfz72i7lakwLeuB0e39nq2eFhvsH2HJcL/CcX5/iMG6UQ6dV1gbi8NFM0msrvu
	mYEg9D/I534YakL+/nU0pS/E0YrT+MHawwPwmZmBVQs3VTUR+tHW00gg59b6Hm9b8+IqkK8cG6u
	SWQfm5cfmcA1AcVnSRwkGl731DgRIBCFGLe4FtGQcMcjUsp+RYE93Zn/fEaO8uIolOIMf3LNhXz
	nb9bSPQll/a9edBlDqTD2nIc4/+Y8kRYmYigXBeo2aRsGLVF7VIrA0dbGDBVdncJAv6sT0zEvRp
	Nk6ggSIqQtXg9qB+OCawIPXQCGZnQLrjBZL/d9SL2G0YM8gYA+KhIAo6zhcyExPj6eDsl2HN69e
	y+PjpnbIVBKDhGNdbc7sxgJA5ATP4nPPs+6DE7RWWli3LX8SvBYnNt/HEtCvnK7DqpqGCx99rIZ
	eb00U7k0tjaToVOWDLxnOcM5JKUbp6k+vxSS5n2unzGpTyNAfhdiVYCnAnIUn2Yi1eaYQTR8bUG
	PZU4G0WUv+Omv9UcmzBgczwVyECH3kUcNIfC294xjYx9197/yDNYhwV0wiQZtZnuPWSPSBiNJZI
	Z3OzTRCrAE52i1dhG2/Gn5XsC55kkmsFVbNQPkayzES7VA/aE3gEzePTB3eOnFzcnvMZ6SupJSw
	SoxHQCmk866Pc1ritGHuD38Dl1EivNVqhKKcI986IhrPbtrGmY4IFTkdYQHxquzQWSFPLvefp84
	jJgVXpi1Heskmv0umKsux/DTW6V+ufdjU25bEeMRb+DcP2ZJ3QSBRl64I7OussZ219W3hGGmTKT
	jmSdiL+GQntokhgNjNNbcA=
X-Received: by 2002:a05:690c:6b0b:b0:8b0:cc41:a124 with SMTP id 00721157ae682-8b5204de3d0mr147151867b3.49.1795962388945;
        Sun, 29 Nov 2026 06:26:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201bb6c7sm117557437b3.6.2026.11.29.06.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:26:27 -0800 (PST)
Date: Sun, 29 Nov 2026 06:26:26 -0800
Message-ID: <ccca086acdbb751951febe187d0cc28a87102f4c.1795933309.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] x86/mm/pat: Don't leak reservations at the physical
 address limit
To: Dave Hansen <dave.hansen@linux.intel.com>,
    Andy Lutomirski <luto@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Borislav Petkov <bp@alien8.de>,
    x86@kernel.org
Cc: Rik van Riel <riel@surriel.com>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Jeff Moyer <jmoyer@redhat.com>,
    Dan Williams <djbw@kernel.org>,
    David Hildenbrand <david@kernel.org>,
    Xu Yilun <yilun.xu@linux.intel.com>,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

memtype_reserve() and memtype_free() pass their physical addresses
through sanitize_phys(). Both take an exclusive end address, but
sanitize_phys() expects an inclusive one. Commit aeef8b5089b7
("x86/pat: Pass valid address to sanitize_phys()") fixed this for
memtype_reserve(), but memtype_free() still passes the exclusive end.

So this has the effect that for a range that ends exactly at the top of
the physical address space, the mask turns the end into 0.

As a result the ISA range check succeeds and memtype_free() returns 0
without removing the reservation. A new reservation that overlaps
existing entries takes on their memory type, so the stale entry goes on
choosing the cache mode for that range.

Convert the end address in memtype_free() the same way as
memtype_reserve() does.

Fixes: 510ee090abc3 ("x86/mm/pat: Prepare {reserve, free}_memtype() for "decoy" addresses")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
v1 at https://lore.kernel.org/r/avAH5XMCbIWvdD8R@chrisdown.name

v2:
- Reference aeef8b5089b7, which already fixed memtype_reserve(), and
  point Fixes: at 510ee090abc3 instead (Yilun)
- Add the same comment as in memtype_reserve()

 arch/x86/mm/pat/memtype.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/mm/pat/memtype.c b/arch/x86/mm/pat/memtype.c
index cf94fb561310..11e1bb1e7097 100644
--- a/arch/x86/mm/pat/memtype.c
+++ b/arch/x86/mm/pat/memtype.c
@@ -613,7 +613,12 @@ int memtype_free(u64 start, u64 end)
 		return 0;
 
 	start = sanitize_phys(start);
-	end = sanitize_phys(end);
+
+	/*
+	 * The end address passed into this function is exclusive, but
+	 * sanitize_phys() expects an inclusive address.
+	 */
+	end = sanitize_phys(end - 1) + 1;
 
 	/* Low ISA region is always mapped WB. No need to track */
 	if (x86_platform.is_untracked_pat_range(start, end))

base-commit: b1e6233ef68ff994c924fad46a728e7191175bef
-- 
2.56.1

