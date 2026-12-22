Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920244;
	b=TdFB+Xq8BDhm+EsbTm+B6uQa/EbnBhwHVamKkE4EVBR1CQ3Xo5NA1uz3SkApUxlAPK5i
	 pZSR43sKDzb2t9ArIdgP1xEwatFyZSHH43zCeOvseWVFb8oHwLMQHSmHfK7R+Ni71Law8
	 LzKCLXfUR6BIGZba19ETkGNhKiJ/Bs+53SyeOaqBbttjCOqjUk3CNtWx/0OMt4L7I+WOy
	 4OGnQGMhxSvwNQR5zqpctibxtE7Ug9aqJJQoxxmxnuTD0zG/c/8f3/6zC4YnicSXub6sT
	 L5qxGXC1CpE4En/PGJ920EEYfhkcNnKiJCnLu895+2GGVZINRwylv0EoBe9be1f0mNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
	b=MNueElSHeXeEzDryo/9SsLr0e5q/pa4MJ5ca5Okvq/chLOWkYH87GdRi6GHd6qi0B90i
	 oXBUUviMhcKv4QSkiOnor8dGBfqfJsAAIqNGcP6zUH5+bv3Pw8p1pym1/VwqWoFeX4cNM
	 zaKXleOX3DHjWtT7XqmFLAMu+e4Eicd/rzL7Q/AIP1UncjEF6Hl7fj7KHeK/9/bVEHTcE
	 LneodoqvykkDEmnt1TxSSEnIyvNFINra70kumDQphtb7XizOWVCUKeo1xEk7oLOUIX5en
	 YHlchDPzCdhBy8aLbGX9YD0/kLXDV7FQGOmcge8FiBIalIWAuRrzGaMg06F6DT1bxsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnIH5kC2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DE8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnIH5kC2
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-5803be34d75so165585b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:17:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797920243; cv=none;
        d=google.com; s=arc-20260327;
        b=nqH9TvF89TMVBmczpatRE+lTp1VHHidM2+pHc/Tt0I3qsX9p68rqR01AqSHQCzI36Q
         Gfgx36Q56zsV+POTAY29Yf1GbMeoHsRmFDtmw6rIejE54YnQ5tctvdIlE2HAPeF1cFaZ
         3opvzkngvk6Kx/8cipLyKuiBzNr4nv9FlShMLIBm50aho0L0xOFQepO6wPiDWu1Xf1It
         tSjX7MbacZLZZlsGp2sgRP4m8dIL0DnD11eRgE7dfNmG95wZPItB+fOGGbaR1Id3AlIC
         eTX7zUWS3dPuotuoPhwROlSU+cH7UARDo1I5Zox615RwNEzTbgx1VOeQ/sOWrEoc8Sn/
         ktow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        fh=0VTcn95P+8QxLhaXrVs0BUi7ngy+XVGb4bhlp8wUl0w=;
        b=Zi0PkVUMt/hb8Jppek5PT7TjQiENAasa6yMCqPDOdpf0ZkccD7l5PRcXvqbLtuRvGB
         F5wYaKmMoPLH9l0bap0LukCQdwIxUPDNkBB1JduOujhHhWiEmV2fTk4hRzoYnzO703aT
         Louv86UGTZwFqzzV/+KOLitfzdJ/zlE6haGlhQao5pOkarqFtmhjQV/kB4X0Kri0OMcY
         KaydX2bQxcuqc9lGYu7fqq+spfEWjT9ZmzBlGouulU6EBGndO5xqeO8U46gXrcWn26yM
         6WR+RdPW8E4cqd+aHH3GORL/K4o2dzotppEu69/m1+kUjGwMSfIsvTBnnnn1c5juThK6
         uhHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920243; x=1798525043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=mnIH5kC2wFmSnqX855ftbdxf/o25kf6eETuZlgsBe2kX3TA5viEa+UILjxdC3ImTbN
         c1t7PD3IwTZWH0WNkbfqaJODGe557KfKMW/ExvqXJ9cChKwcgl+zY+4Y4EcIAAXNTG1J
         BDfH5Rsi1vYLHIP97aMJzvA1rg7cSZz71TvKYywXAmOSKRZCJ20Nd75j+mX3CV0iEUy0
         FcErE7ZOxIHvnysypVwW2PvqwziBgxGP2EddVBpRQRalOLeS5WiTmaIah/AcXW0QS3c0
         F/WeQjGJcX0+Uy6BKmUhE5RmtTU1QefTngkc88lFJKDq6D8v7luLGWqhYX194c0hnKHT
         L5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920243; x=1798525043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=XS041Xr2eK23tCxfzs8jbb9pRtcVkoP6oxRnK05SHvYrmIrHqgLU9HiumEH77AWH9z
         uARELNgeeub+Y6Cs5JmLFkMgpUEnoJyVwiyHPc1hMydw/l51o5ncCFjj03JB+f8w8Q7/
         I5zdNqKa1aybgphk+jp2d7qzeUw2tKs/BsDGEFluVW48y2+m0NypN0+H7a6WrQmVR8SX
         KO9g83M5dJ5G7tFlnF2WxjMGCPMIkyt6fpAMZAZ4qiLYf83i9z8jOkAEDwSxk0hrRkrN
         Ghyzk+lkmECmnMdntTnKY2NY5xr8mi+I5BgSY71/Jltyv1J2y+VBs2GgFHx7I+f2Zxad
         5xuQ==
X-Forwarded-Encrypted: i=1; AL+hErEJFD82WqN4njuHWp2rNf3CphrqmLYVG88mEb0T+89DjiaSvexvpVMno1R3OpatkelSl2Rfb7CznhAq1iQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3n78oH3Xr4qtrfFdFUNgLmbvgQqD8a+WntNA4/E8dz3cRWHeA
	37LX14NgXbVgh8utwc/w1k+fPPOo359rbcQ+f38ZZy7gwUdI1R8Z8kip9xIo/gOR+BTi0v4mzG8
	UDSKXdij/i2x/P3lwa63dUqqtgSxHIKs=
X-Gm-Gg: AZFdTZc0NKsY2v9zL3m0dF2fHzfgE+MKEdyEMSG7D+fF1OLn4E5HhmuhJAnSI/eHG9J
	ccOehh9u0nmPvK655lkTd0fGomTSooNB5yG2hv04x9OioXeoFSMvGtGgqbiPTXA2CqojD47u22j
	orbd+wvroC6MTaAe9sF1U/Hya5QRk5ukfgE1X8qOVW4N/Xa4hnjzQlogHuc253G8J0iXiKiPGna
	IV4nH0ibxzljgGgCCg77ccqjx16yqxCFe7u1BOH8+AKp3uu7BXPi3AXroXYiNEf1uNqboaTvj/3
	1cpZkXxSZ1/GwHCjYk5afMB0ACjRcJdczB3dbLWofrPhh0hn2Hb7LGN3AmatFhBrkgbGLCTg/0X
	B6LflyjE96ehYx0guVLN49R3r8VmOFBbv7EKU99ytYjI7l6U+sF66kZ9mV7n4lFlpGxMQDPbd7V
	aW4VB9QIo1vPH8TW/SVntwP2klaEnsiAANtR4Pqjf3j6CV8VbY
X-Received: by 2002:a05:6808:1b0a:b0:57e:e1fd:f9e0 with SMTP id
 5614622812f47-5899e4ba965mr970131b6e.41.1797920242984; Mon, 21 Dec 2026
 22:17:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com> <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
In-Reply-To: <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 22 Dec 2026 17:17:12 +1100
X-Gm-Features: Aa3M54okEFy8rCwko3f_TTBfpyQT5FjIiuqc2uuLuFSpMM8w3cX_FPrNDXZaT3k
Message-ID: <CANOyQmF1SE5-JCf+D83=dp+8xhsaG6VVSQ_=o6_Q6jpX3xJUUA@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 5:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:

> Is this urgent? If not, it shall be ignored [1].
 Feel free to do that. Happy holiday :)
