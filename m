Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839501;
	b=c5CNhA9zoOVMbRRR4TuEH0vBwFsazNML8LjOWTSxGRmIuLWr870F2pW4WG8W9YpkrJFH
	 P9FSPNGO3ehvxXz67WMpOMm7RSJDpygACUREQiiO7Oy11Sm93dgRhTOrG9imghTXOTag8
	 2w95JIHp70LPjhoEzkBov7kHVX9UWrTAKdzPmQcyFwVjjX4ihr9mTPkaULaEVsPiPRlod
	 +ICjydxZNNUjYPAT7svZ39qkc8BMCdJvKKpCZ+VnZniBwlvhLJppVtFKM7F8dnt06rFTQ
	 MeeJfxuX35yFN73nEROz56hZ9JeYuATvDrr4nmu36h12SeYkk1cmfCWiHUaFDn4zybg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
	b=5GoM9F+gmVjKyVw3H7cuaoUnNhpdw2gSspxJQGlgiaf1Egn8wdL55Hq6XDYesXdddDe6
	 JMt4EdAfTDx4/a8+vpCZ4ABHcOYBWTunSwVsf1d0Rlev9ysj6yuI6PNDMb6bD6qwjiy31
	 5j2kMPbQSYZ9FrqQRkQnRvg8V1ZOdgYr5BKLBfVK0fAzlJ/miP68Lm74PB9hcaksa9Jfz
	 y6UlnTSDrMdEnP1BWTCxeMpr/Fhie135Db+wiYZ2Yqd9UYc9XV5SnOyE6rlumsO0PzGZM
	 X/7jTgUEfBUc5Cn1kXdeUYTQHxB3zK6hvR30QnbkgxZrAzCstIAnuYeE+QQaUiTQQJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY08HYPj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4D3606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY08HYPj
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566cf8359cso579612166b.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839499; cv=none;
        d=google.com; s=arc-20260327;
        b=i9xJoiGyPp24LRsy21QiZEbDPH9HGqulY3wPDvlQpRciYqTy9g1do9q26OtoOEAQvD
         GK0IKk9TQTR+325xECu0ahYTFrqRe6DXwqVG1d/kbIKKRhqYNaaV+UVI3pLVuk4YmMCY
         8mWEghB9VoIgn7Dy/gShPl98pT1R66J84ofBKP7FIwSt34F+ybACwrG4c/7y/ilhliU6
         /AbXHqFMkHLYzsITD6CmiF3s1Obj7Ev5OVmy0Bg7fzt0bUHghRbZbKAGncirPLEhs7P0
         8pCiPt7kEeaztS3z08PrjZw6+yoUl+lM5O4jAHysI5eX9apvpp3dRjMoe/LbJce8i2Fk
         /2Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        fh=+3yPQvDcEHrkfOFMl7e22CNmiqLTOXaHbNlDtICM2jo=;
        b=n8Xl+gpXpMSjbhlVPm7fEEVk9/Ypb4oSBLYK8eE/3IBom7V3in7fBTaBd5VeiI/hRS
         f2AGCBfWtsz6cV0/hpOe/Pyj4wKvMKR1MTB1HOz75KSv4gAGwTjmZAwg4AM9bA2fnrzt
         4maENtin7hVdVo4QYcw9Gps+YDwHj8PGuKLdIXR/MdZtci3+Kn0nKSga2OVqz3IFOhNS
         1vwqvdiWuKuZtD4s+ruNoi7vJkQVZNKldDOBp7j7ZoLmFG+Sj3cM5UCmJgdw3B71N/qR
         9RBhcFiP6wMOmLqwcKbIcrL39UuFpr3K3+JA0oY9lG9z9NlSjnCD7Pd/q0/XdU6eVPSn
         BJaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839499; x=1798444299; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        b=QY08HYPjHTHU/GTCvEWq54Trv5bEOSBqquo5Xq7KkaSGvOzn5blq025unyZFr43FSV
         yN4FjAct7+Z+r0n6/XAKxcGVMur01JC8sSz3i/6bMsst+hAL2irorBxNY/2Is/wGEqht
         Vit+LO5cZU63oilElaJiAZOVmqYy/gfn7cdxSzgNqGjkEDQDTAYxjmD3tjyBEDK0YcQo
         fkquy+/6hJZ0OmnUqE5avb9W9PSDZA/Gy8zG/Inf7WKrwvaz4dctxjvuQelYk5BHaorW
         FXzZGRWijgk9vyo32/2f9bzIAQwBa+03TTd6wTYJP4LGkIdYza3CcCOBA+P+/zvaCWLR
         8Itg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839499; x=1798444299;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        b=GW9GxcqiUZBXCY6DlzKERQMLTu9oaVqG5/Ha/74F99J69Xn55QYJFYvMcZiifXudcU
         r4C43z8JmOG+YLsAolo4uzRm0Cbf5LmaYGMDeq2W5olpXL7vsm91keUbE1F63jpbebap
         610SAqCbnpqj75EDYEC99BqS98QyJwRtvybT063yliDEojLj5+6CDvPPBd2l+T794UnN
         kfn2lYocMLVFEqVB/NBQ1NiqApN+3tb9ObySeeWg/tKejzCZNGOazrYGoICM5cX3fpmv
         1chxPxAz/o3Vp/CVt4K3++2GXg+UEd7YfyGcU4pkCsVepBAaByRxSD2LtNHmC7/diokY
         T0Lw==
X-Forwarded-Encrypted: i=1; AL+hErGXiz30Udm6RADdAzGjBWGSWqojsaYAz8PtdBzm4m4TJ88+6TbqLK/FxekWhbcxVwq56SmbW76rDOMUUVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEweOtH3lfwzD5dJxJQ9pqWoqd2MT92JDMt9fFfUTwGo8QIdpsh
	YNb8Vco0+Jklm930u7Maa5yhe9XTS3Xnz14QvJUs7TBSFHI02pn8rIDf2re0PBz4m15UT0HpFmk
	VoPN7v8oIsGq8OuyVDKvypxCumNMoFduBqVF9rcY=
X-Gm-Gg: AZFdTZfqRwXbTqksI9ZLivEbaKzsr9WDTUIVWUfPRb7a7XqH8KiWe80Q1vy24qqaB32
	Q7ar5DZ+r4G3ooJGubJqKDvwH2RtYjU0rEh4ZV19On3Ir4RT/jBmWLPCXIn+RMiFBskd4v9ElPC
	3FjFZ1//G04d/uHjN2o8tfILhtO92y44S8XrRC+6+EEbPt2EC3QoG8uheenRXCMbHaJeFZ/Hcva
	n5jF0R1B6mZfvs4PlQfVHyhvc7WzoapxYsQtnK3qgsTueTQDz1/L+5cpjD9FU1ZZPquPCsGZLZW
	gR6ZdWvFHMdqzwmtdnZ8wIxzeNiuEknZ4I/lLphRKowrhvKzuaQwSh20vezZW7xKseTreGwxR7/
	5tCOEY966D13pdDANSceYqrV9RulB0+CWoCxynjqra7EpS5typRmUUBu09fc=
X-Received: by 2002:a17:907:60d3:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c599c79d212mr396706766b.46.1797839499212; Sun, 20 Dec 2026
 23:51:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org> <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
 <179761627632.1326392.17995499648514288394.b4-reply@b4>
In-Reply-To: <179761627632.1326392.17995499648514288394.b4-reply@b4>
From: samera liu <liusamera@gmail.com>
Date: Mon, 21 Dec 2026 15:51:27 +0800
X-Gm-Features: Aa3M54oFHtbUCcc-uO52fSXTJiYcRhjffvNuigZkE_h001uDJUfDbHKRVJl6LCk
Message-ID: <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
	SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
Content-Type: text/plain; charset="UTF-8"

  Hi Aveline,

  Thanks for reproducing this on mainline and confirming the root cause!
  The note about the first access needing to be a read (since a write goes
  through wp_page_reuse() and resets the cpupid) is very helpful.

  I haven't started on a patch, so please go ahead and send it. Checking
  cpupid_valid() for top-tier nodes as well sounds right to me.

  Please CC me on the patch.

  Thanks,
  Samera
