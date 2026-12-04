Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796352002;
	b=CKNh5t1tltyu6rIg3F9QbugHTW8KDRGnztARpODycEJawW9VtZhDSdcNK1c+Fj7pQf4Q
	 9HkGQA3xb1CUQUytFYOkl6u1N0qjW2y71JkyKCrZHgR72j+XcQm1IqM9L/XbJ8q9v9xyn
	 JxRsiJIsQmxJxktHus7J2Y49xyYnbSRoN98ZrMcIteE97VrzmWVygQryblLtwDJ8tPv+5
	 K5kGTr63gXU0mV40Zndm8F4SqlkGisWVRuhhKASXxI3CvsGlMz7ys1NkIMAPHehE9s4Za
	 jOMzpA7Jge6Yazpu3yNoTiz9GVhrbOqhI7NEZNHII3DbGJdmgd9Sp9aquP0RiivXK+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
	b=YYeieiF1qw0nfNiQQtXRdsQHx6LsO3HfQX4qcwTgKxRxpW8kqo7DiopiivkeTj9jWDum
	 tRP4rMRxJU7P2jO0cA3xC52iJq4czY9W/4Uh7/oSretqW/OcO77hOG9cVXmNJ5XarqFgz
	 d0SynMI1YkqADD3p3D4rVecfYEUsNKee6FtD52/KJZb9hCw+rmL0EedQyXpRd7poWH9wf
	 hk6hwloO/48V7t8CFjcnExsUyG/H/3g4LGa7VJheMvrpN7qja0TVyueMvIdAk2MQuUfrX
	 zm7KX2XPLL13h5JbGUyv3B70GqlAKk1/6htQpGnEOoeqtddIskigf7agBjDOAksbt4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffsYIzZe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DF2606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DF2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffsYIzZe
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4adade2ee63so53789fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:40:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796352001; cv=none;
        d=google.com; s=arc-20260327;
        b=iFqoWcRYeXl9buzqJvX4CwbbX5+69mykJ9dsgZot4Z0PxrJUKqht6wVCBLWmAjN1hh
         LAxSB1GquYksGfWrHMHoH0kzwdHAQNnxH7XBz1TszyTrTDZVNSqDDlfQuu87WLgrA+jT
         AE07IM8go4/LVUlNv5deUl8WAmoe8LhBtjQva29k6OHaEQRR+f+tULy6EOd6DD8j7Y1m
         oUx6Q1OjbVnGsMmQ2fgOMViGeUX8IH/wt8ni+PTTDp0DOli7WSWVEPMz1C5d2syk7Qnm
         uNpIighYpy6V6A38/b3hQnnuw8/8sIG+4NVgha4/ueYDJ5cNa4YW05sZl6T8BgFwZWQF
         AWog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
        fh=0+a7H3fZkC9sfXSJUc1MicMt9I6NoOPwpzkVh3rJz/Y=;
        b=oh7l7/vm4DDpoFL1Par4sx2SzKrlLLY27I0MkjY65G2tKE5MYVa+xF+ydk7SsBKogI
         oN0o1ktHImdBaBKfJBOk9fgy21YmJzKVUGoTX0hHr0lQD8V9ZtoJepxGE+P7yrxYL3FZ
         H9TfvwFn4RITpoF9R0BleheEUVj3q2Lfd1fGnLGyJmp3oz5SqLObA3dsvsCQgdyYV31p
         OCwGxFsSNeblMoZFrwuS0I2rDsMjiiYVgWjBzlt2cgvXoBel0zzzxyEp6dbkCNDS+AEf
         8d3vjTvBgbzjwbpS+UgtfqQ5k3NBSTVd9ujZLjk5Hs32nZSFD1v8cJO85MmNjt91gGgq
         z5Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352001; x=1796956801; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
        b=ffsYIzZeF2BTq1rpklLJZOWPKawANFQZYJSqZG5xlV5GSGH1A/GyEH6cFHG0ISA44D
         20iO9GhdKC5M+kPyT4NT6ER2xP2PJgKumEyNjRoVmkiBbMJPt+ij+4pC0ZcAdh0Xmihh
         O03lJU2qFgn72QdWh5uqEk1Jp9y09aps2BuMoz/23N+121zBc4zH8CQxW8egnmeR1VFm
         n4UIUzQFcZuBjHoGREMIoYlk/gIVnq669H3Cl5ZbUG0eDhvlCLSwUnTGeHc7YESY3ems
         cLr464Ue+TRCdnFN495Slpy9Et2OqN/JQw1H6ho3wqMC7ymqbuZFDx3gN/BgshHy1Y1g
         0KaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352001; x=1796956801;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
        b=Z4Wx+fTpXdNObYjqRuf0RTJHlmsAoKn0NNNuYy+EnnJX5gUZ9pEE+IDzYo4zNTFbBO
         GChy/Ihg7AV/t/PdsCpD/a/Gn8pBiRpdjRxUc6FsKUnou4dmf//Y7Vph2z/Mwj9BSfs0
         +7Iggyn9iuPmL7r0ux3ArYlnbG+IvKDUhkpexSHGE9qk31YjU/gDG6wahqU+nADNDIRS
         ObKn1SB8fI4h2ar0OmKx1CGyBvyfN0v0RkgMmNP2JQPhMzfXXE3dIGDE71Hz2eVxM3Kk
         XoYkZmgUFEiQ4NLC/Eo+2T9OFMLDVvTzRmZxQrWKstTs/n215AcFMKgxyBkzer5Y5C4p
         Xwrg==
X-Forwarded-Encrypted: i=1; AL+hErH0MzgI5S1vqym23cLRgUjRZOtm4HuR50mK/6l9hEMWQ+FQsAefrdJn5VfSJJn5CFhCt07aMLHFmrMT4cY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SYi9KBtBrRtUc2DvromjKf/T1Xl+2x/K/3XO/jcEejwI/lwsX
	EC6hXjsDGgFJNwF7K5AcBIWJtHPbGHcodexoUAj/W6lbcN2LtO7QqbIMh2tlyeoT3eKfmGfc7ZG
	R1syg455/aqWINxYNKJdYX0Ad3KCGels=
X-Gm-Gg: AZFdTZeBOAeZR9jYle+kjHwETjkc0Qt7lFmhsjcIBFhu6mIMkxUwND0QUgscmldRdr8
	kYyTRtbS+uKCZ5TiTji0QIfkXL3WjzwkNxjpikmJGDB11XooJf7XvXBvyRRBnx1KfOzJX8PEWbV
	rW+aGiR143EQ3WXC1My81062amxPQ86RsrSi6/d70LAP/E9nhVm/YqHtfT6IEwimDcvNhERLAxG
	pGMPDS2hgR1/J6ahzDSKszTaNpT7Z1xW0SN8OQv8pj5YJQegedYR+Djy8k2en4KbxR4KaH8NBFg
	lto2x/MvkmuSQUQh2uN1mYAgxvsoAguKXjSOJWzKN8LE9W1GXOTTpiGD7kTm1yionZSgYlPDVd2
	CdFBs3DurgnzUy3JWS6+0EG+8MHsKoDop5BsEJJH3I/eefdPbVsHjLTRDut8UhHsOx49WQb7Wz2
	v9483X13FNm6t+pOO+R5iTRWZOyd7TMduTWhmgUT16mg/hqd+q4ZeJ
X-Received: by 2002:a05:6820:55d0:20b0:6cd:3fdc:a932 with SMTP id
 006d021491bc7-71bf22d1495mr357790eaf.79.1796352001457; Thu, 03 Dec 2026
 18:40:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117173757.15066-1-dennylin0707@gmail.com>
In-Reply-To: <20261117173757.15066-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 18:39:50 -0800
X-Gm-Features: Aa3M54rTh3ym4SGNXsZxMb8WvW12Ufm0eeIIGOqZqji9h61IACSLtqTaMi8082s
Message-ID: <CAGEkeHcjO5mr91FSQcskTD0yaVHdCiP3C1Pgh1GwhmejjwoxCA@mail.gmail.com>
Subject: Re: [PATCH] f2fs: reject immutable and append-only files in move range
To: jaegeuk@kernel.org, chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jaegeuk, Chao,

Gentle ping on this patch. Please let me know if anything needs to change.

Thanks,
Hungyu
