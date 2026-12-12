Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109746;
	b=GNz7Fei0oL574tzL2ivLJq5HSDRdnHtZdQqcNxBXwoGjC+1EQ1qpalz7pDw6d2+4BfNl
	 7tZAnlpmLX9mc0Knn+AGa3WG90iXRfVBlIJ6LFwudUk6fe1KfyZggEXQVP1y8HpXMm94L
	 a8BSxiobNHYST6LiXxQ10WFfLgUi4JHZXIk2rCqajETVfcVPpmjT5uBxT8CBHNP6EPLbp
	 rhokgbcnyfzrdpTE12gD9F2Pw8FkKGHM0jpnsYTSx3wnVBZxCqnMsrdWVg9KwayWOfmJ2
	 YFOMtCO+2TnRIOlxGIDm5uvQPumDVzsdqkJxAoAEZxB+447JxhdS8ecTGwPIvRVoFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=zgxtwNQyIBEBMEPK55Clvoc3+BVI4AW7+Pq3VvcA8kI=;
	b=RX/6ObIy4NuUXpf935V5pya/OQM2Z50+/mMdaUkoj0NOiHYP7yLcFyFLFTu24NXRv0Ry
	 bkQz8fgmOU/EXV3OTBoz2NSiM8vlXlSRcE5kK7/+LeCwC79cSaDQbHLCKJAD/h4JJHrSj
	 JHo9dNsoz8/zF0tsar5WKAeX3WeGyfl72zj3dO8urjqVS2fNgZIpaga6z2+PwAjvpYdxM
	 yGJTUTRUBlKHPhRX/GIvV+iOL9vzECHtsmwdZG5zOi5ySa72pFcKbIj/MJYJS4901OOjn
	 I0UPceuNkIFdXHAIQdWVg+oIreqn/YHkEy4KZBBAP28MH5Ijtbz1k/ZHQiZLUbPzUWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O3a/QNgA";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BB7606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BB7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3a/QNgA
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so38915886d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109744; x=1797714544; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgxtwNQyIBEBMEPK55Clvoc3+BVI4AW7+Pq3VvcA8kI=;
        b=O3a/QNgAgJkKs8gjRnvH8uDESMNAhVcC36dgUktacEHNndUUixB/Ol1P5ULrvylkjk
         67leKUGF6T/gw/MongHYkVh2VOYFvBvAaJf62XXRIFUdvPHzA0+cV8AJjqRIjupRbVoA
         vN+oxGvHB9qqZlI2kkeQJuXsQGo/Pdmz6X/S818bBjlBU5STTYr11d6ExLtyObJlNN7c
         SpbJ9lPXAoF8apOK+FhbPG9z/C/Zt6Pogus3HRZPVSPQF5DhKqn8UyaKxYl8xUl5zcCL
         1V03gQZFTK+kns0/OaJLsKkygVyTU0jUauQQt3gEhH831o1/WnFPJXPJl201tOFjlw9l
         5YpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109744; x=1797714544;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zgxtwNQyIBEBMEPK55Clvoc3+BVI4AW7+Pq3VvcA8kI=;
        b=kZIqB008n1O7k/xO/eS/b+Wwwl4bHJDIlgZEPqAn3X757UA9DBsW2GZVLsEN5Zfjcc
         SqoLH1x22bavbEukpSRywBxv0TYzVQvWvj8tBFrvMu3CSXptUXwvEigOUwugh4z3hZI5
         I97r1QK5iYmMHRDO1AkdOUn3PzYdYHzg6mFnnNpHachB0q60z7GTP85S7CbcXFAGFfL5
         YgrjKx0motUCN6P5XYKs4wHAvFcYlGZfKyEFWktD1z+noQOc5maeu7d8/GjiC6ydOaJF
         iBIS9KyKXmxL8/1KEUSnQof9RQI98wFs/4hCw4rsO0LQE/COD2bm9mOKruyagm9OsqtK
         VrgA==
X-Forwarded-Encrypted: i=1; AL+hErFPwp9Q+fJJPdMjqTdUlDsu8pBaz5jkIYs/bdGcjtX5/sQIIpMjgiMp7L+TRVpgMPk8d033g8opIawh/1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGednyFtRHuk2YnRjH750zyufrBRhVEkxTpWZ/L40pALVvDFaMp
	Q5qUxgO/0cRpz2UOZ8qPLeKbyXBKLnCW+x0YaZmVfHCyUdwZyntagdFT
X-Gm-Gg: AZFdTZcR9XBw+UbTHSGHlJ8jiVFfNaftcQWoY/tH3vCCZ2HWPl8UgK28wDP4fYJjFKc
	cnr1fpms12p4xURG3wxIsVvy4GG20e+G5GPH+O3LwG+Y//Kwy9bn4NTOarYmV875Zvm9kEd+cNS
	Y7cI7XH4bQ/mKaaP9kMw4TTqU1pLKerCeiDpW13806Qwfv9+IcH930k+AE29l5BAgReeP1KJtU0
	fSt/iYdxuPGaQQWga7+rYWCrTgI3LEbogNDyr7w05SI1xAuQ+o1jeAF038k/QETJx6yGKcsuKMV
	uxsUA6RHpi7ZdEBXtb5E9RULIZ7Q+uscXnBOiAD1CT3DJPjXGAfnRAQvig2BW3xFLvTRQ+eE4iK
	nOrwfsusbRwZlkc5bLhaLaCE8FTddKeVaai9sxs1ZPvLtTOoTKhYqIdu4hCTQLvn1ep/qWv8VBV
	k6EjeMJ9dR90seZVekpuL1+CGSO6u+q5lyZc2QWz7ZZdC4f2B5ReMADWygY0fuAy/IJOP4GGsre
	GueybaFdwalF3YLXWWejx5DnrECkbbIyjfwVXY10SWFLh4qNsPLSFnzymkzIsalPdjkJ5XrwXh/
	uJMBaIlXPD/XAiQE2ZGeHLBPWYJv7Pcah2aBFVKrbDV5mjLi05Woc3kzW0mqg8AgX0lURdN/Bfg
	5CFl8dGGfwsHPreG1vPHbFGBnuw==
X-Received: by 2002:a05:6214:ac2:b0:923:e15f:7294 with SMTP id 6a1803df08f44-923f5c1e92cmr48611356d6.0.1797109744311;
        Sat, 12 Dec 2026 13:09:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405aea83esm1341416d6.44.2026.12.12.13.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:09:03 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sun, 13 Dec 2026 00:09:02 +0300
Message-ID: <71f37a8fb35981353926e21fc25d09ce.ndokutovich@gmail.com>
To: Muhammed Sariyildiz <asiyee994@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
In-Reply-To: <CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com>
References: <20261101194814.188536-1-asiyee994@gmail.com>
	<0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
	<CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Muhammed,

Yes, please go ahead - for the code as tested:

Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Andrew already queued the patch in mm-nonmm-unstable, so he can fold the
tag in there unless v2 changes the code.

For the record: tested on 4ec72f133408 (after v7.4-rc6) with the
mm-nonmm-stable cleanup, CONFIG_CHECKPOINT_RESTORE=y and 300 pre-created
queues. The baseline failed on the stale queue stats; with your patch the
test exits rc=0 with no failures.

Thanks,
Nikolai Dokutovich
