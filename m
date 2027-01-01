Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.236
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798798814;
	b=lWhPqs9wFEWhcE4k5ptUCjr6E70DiecVQg/A3lmynsSLeQnteoqjkX9n4YsrWiPT6Hkx
	 iN1JNXUl9xn1Zl6XnfI2jPpAqLHGb0qzTfrwQuzJ8waNKnSofdrgdJJaZSo73zb7V5LPN
	 i3EXNy0MEZ2kfLLgVrGoiuNUw46y0x7dH7IaH8tWh8vw2tf1KK2LCJvXbLBfRbCoTGHn6
	 nyRpLd2xBSiAiac+PRkrNOsZ8MTWMAJPEdba9abhW4u1zRyEDkRO08SsUaaatQNgkvHSd
	 GUQVoepdNGnitGq1ZRY8aIzmo7pv9foQO1ysnfSzBRvTtOdTme5RUDMVhoyYw9jCOPw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798814;
	h=DMARC-Filter:DKIM-Signature:CBR:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	b=nArws7GBzwEN0zw6gBHT5QNlOAnKV5fgcxtQ5NZJf8DMISId+k9R7ezsvCgf8/0myN8V
	 B+3zJb/TunLFYiayswkZsCh5K2+fgfPBJ1EVOSFUMswIkW+7+je3PA6SR/u4pkJKQiS4/
	 ictPlh9Qk/5c0GhVfFTcwjpGQyguCaUpBg/ZX+lkset+800Kq7HBnc8px942c3gf3V2Ik
	 NGMOAS2/DHQ5HBNHkkOiUb1ljRg3lLZGTAAOpdcbuGCTin+pnr0S/n2LO3XOnLm+biAGA
	 lKSZzMJV2l5Pge31SpSJxARmczKx2M4xcC7Jv09d+Ehy7RerTSTr5pv9JUk6t/Cjkqg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shibaura-it.ac.jp;
	spf=pass smtp.mailfrom=shibaura-it.ac.jp;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=VQIPI0wl;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=P2Hb4EsW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.236
Received: from maildeliv2a.shibaura-it.ac.jp (maildeliv2a.shibaura-it.ac.jp [202.18.120.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27C606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C27C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=VQIPI0wl;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=P2Hb4EsW
Authentication-Results: maildeliv2a.shibaura-it.ac.jp; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.198
ARC-Seal: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp; a=rsa-sha256;
	cv=pass; t=1798798812;
	b=DgyiLoFHO/SmoZF01+pvLovqxikzpTt0VQIJmptmvjhydQRl2fReilD1L0wdXPjZL4X7
	 RTV39kKfUv3CvE0ZIaYcZm9IVw9SaU5pBqif3QWKvIAL7lM1W8Ns2qiFZ/4b4AR0bGnQA
	 h7hkaudHZzA2wNKfhtJl46opkbJ4DuZK0g=
ARC-Message-Signature: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798812;
	h=DKIM-Signature:DKIM-Signature:MIME-Version:From:Date:Message-ID:
	 Subject:To;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	b=hgSYsYaTSSMzA6CbIp5mJ0K6WC+HdItIfucP1ekNNTjNyEJbuL97ceRTHs+93DKMt35b
	 CxZ3k4tzeSYrxl+CTpW6UoHyW1vLgC77WfQuXiCKlZUeu4ywzBnk6ZF1S6FIJ+3ck/2BS
	 06EmQSooBgSWUi2Xs6lcMzbLFZJGkwbXf0=
ARC-Authentication-Results: i=2; maildeliv2a.shibaura-it.ac.jp; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.198
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=shibaura-it.ac.jp;
	s=shibaura-it.ac.jp; t=1798798812;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	h=From:Date:Subject:To:Cc:From;
	b=VQIPI0wlM/bnBmfcB+8sTZRM+KavAGyi3k0qzJhKg8wFFcnwU2xywiKGWr0ikuHOq
	 WKnPPo1/Ij5W51RoqAf5v/6so8VfFX8XUGhrzCt9ENajvyhxk3C7D4x6mWMPr6JIJY
	 Oy8SNjSpEwr8carxbMwyV5PKHZpQqJ/TTfTQ55H0=
CBR: GWALL_O365
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by maildeliv2a.shibaura-it.ac.jp (Postfix) with ESMTP id 4165B5A03F9
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:20:12 +0900 (JST)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-58b2e1bb8a3so7084626b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 02:20:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798798811; cv=none;
        d=google.com; s=arc-20260327;
        b=JZyEuO0NOd/3KhA67A9FWHvI1CSdk84KgmzsvK7bacuWL4PBoLZsh2FOeKQlF/Wg4Z
         XFDt5ERKCpuVWmE0qZzRUHdV/GplYBu7r578ABWaMhPrfUzdhY7MTotriyZ17WFjHcWP
         F7ebqiRNgcFc8rdnlD6pbiPf1yI7nVpEWOlh1FcnPTE0yX+EV4S63erop8MLfaicZYBI
         mUrc+bFMillZzcUKJGJ7ai0W5N0QbtpFypdDZ8i/XrcNgpB5V46paeD+uVp8uyvW4Pxi
         EdyEMDJdvJ6vOeDZVOlAHQ7CrmjxrJ10nBpGTwTo4ieDnyr98vIJQWjO9IhydwgmGTQl
         tFKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        fh=HSf9Qb3aI3tOeYC37lobTURv5dIfDOUPmLHBKRbHVnY=;
        b=fziKWczmFk7DHm3atqa+X0sCw0wx+SeoxotcI6pfBz6wV5uKeApBYlRpIjhzyoKe0Z
         km2dkFthUwZ8wfPEgXe+hY92akr3Y/UeRA8JZHQ6OMNMtOZCB5ZxLIwpbU8GCF/LW4yo
         axYd/ERueG3YLX5aqzAsGaoq/oQX5mLHHsSCcSu2JviS9+tZfN0brqY4DSN6s3WYBDY7
         RjbXwPTDU8aoZXlYnHXKIGXHuUI/uXQYHbZODPAgoRkn5Bgg+6q9mOmcZco5SibrkVno
         LP8zMukDKsql2VILDsqWnfL4pw8N6o6erLT/mRRkfX7VDfLbn5OqY8iqehy8x4puw/ep
         m9Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=shibaura-it.ac.jp; s=google; t=1798798811; x=1799403611; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        b=P2Hb4EsWadUv1W2RbNB94UosQ0pftkk+BCaXoErUSEv6V/CDSHyJ6h2o7/536Lt6h6
         CeGsJZdrrNVYdvpc45x0U8bTiJJdh/aXrFcdxNPXnUqljpnh5LzHjko4oUQyqLUvmlNt
         odXgwBd0U/Qkd/UJOuTdGGWlQBqZC27tIt6Zk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798811; x=1799403611;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        b=bMO+MB9vLondcvxquSn0OSZ5/j6dlC3s+WNdgSdUSWXJ/yrqHuTZyhxvumjHaD5hLO
         kRQWkiAvYRwJpOmdviEs78rUkAAeQimQNSDAy0jpJN0kx2pUfFvKjIaSSYVrYgPHFetD
         Xx8o7HVP32nV2kTXFZCrQNFWBbSsUPK1iU0NCVU/eylzJObj2DYj2rKbVXZ2s3ye1zxC
         inFXrUDIVBaXgY9gnXyVUBEJUAZ6hg3pXX7m0FTHBkmdfZF4lE4ixGH+EtCzRGRM1K4P
         oUC9xiFNQdx0jdAepzjfIMW+Jgy3oTKCkExczn7O6eN9m4kFAQmQCckMpSFaIqjrr+3W
         wblA==
X-Forwarded-Encrypted: i=1; AL+hErHen5LclHPP0TVSbsRZPPlcx5RxGk/+QC/vOIEex3ebkSl4HVeAawyVMHE6oYf3cQD9wxAnzTsiBLssaKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtvHDTrwmRlQpnQfRn4Jh9KhCSGD/YuNeVxN8ow8cO9WQ4u3W4
	9bVzdwfG+lOQP4/8jRe/FUaGFrZqedMjpP7GMb1AFtNcKI8kXEGr2QrJnXBLIRXb3QKUXBgXPVX
	uo9BW3h2JFbtT3jgSrnpKWrXcdZtfbElkVR/WGtF6O31FVnuxjhK7lizX4D1xRhjzF/fDAuBMxq
	6nRsMyffFxQSXEUr6papFhcfW2ogqUsMQuljoi6MLNqedcklW+7v+DSI2iaUHTTTU=
X-Gm-Gg: AZFdTZfnVxiglnzcShit124yccJTrvikenP8pXqYSqY1mAKNOUpWm4F8G8of8NtFTus
	SWeNm0L9WgLaKTjybpzokeiWO2IL2ojngSGTU23gUsfsxTEHEgGAz2yzQj/XDxQnztmVHD8BVtE
	oNY3ws9tkEQPZE9MfFR+AhOpHfJbQpnPv98hQtCnY9iOE2b7wnwPtdAES0TnzKidEp6ZOnQntcX
	4rzDcVZcPjIbPT9n6wlmn1XDVk=
X-Received: by 2002:a05:6808:6616:b0:521:561a:8e90 with SMTP id 5614622812f47-58929937682mr23292469b6e.3.1798798811274;
        Fri, 01 Jan 2027 02:20:11 -0800 (PST)
X-Received: by 2002:a05:6808:6616:b0:521:561a:8e90 with SMTP id
 5614622812f47-58929937682mr23292458b6e.3.1798798810842; Fri, 01 Jan 2027
 02:20:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>
Date: Fri, 1 Jan 2027 19:20:00 +0900
X-Gm-Features: Aa3M54o4vRWs6HVQi0-uA0v7hIa5nCgZH7YvTnNTb628dDbCvGB5w8_VpV29teg
Message-ID: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
Subject: [PATCH] gen_compile_commands: Drop *.o from the help text
To: Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
placed at the head") removed support for passing individual object
files, but the help text still lists *.o. Such paths are rejected
with "unknown file type".

Update the help text to match the accepted inputs without changing
input processing or compilation database generation.

ChatGPT assisted with the source and history review, reproduction
tests, and preparation of this change. Claude assisted in reviewing
the proposed fix.

Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
placed at the head")
Reported-by: Omer Zalman <omerzalman42@gmail.com>
Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=ShsG3BwVqx56-3FTXRARvFXVoXEJmj6Lg@mail.gmail.com/
Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
---
Omer proposed restoring *.o support in the original report. This
patch instead corrects the help text, since support was removed
intentionally in the 2022 change.
