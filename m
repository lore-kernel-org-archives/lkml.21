Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845465;
	b=uRmkyvUKIRcUmcsZ6s+iOf978nVm3e8CpxZybuseyv6SBx5vZRlkyS9lWquVEQ0tAlvT
	 3reRnsajQz1THmvrESd/SGFO6h6u7dS9kfQkuc+on36B8xmRNhMMYBSDsQaxRh2ZjLOMK
	 p0VlTXYUF7N9KFpmlrhCdPEXteoxn5yY6TlLhGJky2Perlw/vZPuiIrMulnip/UA0MmTq
	 P/nn136ZzqtuMBZy006pIpeaHHvEpDalixW87f15s8m95rQVtSDvbYKDeMi66+/5iLSmK
	 Y8ZWvHLr8fV+xY2/7AZzpf2IsGoagdDNp1T6M0NRyscotxSMYIjty0b7RqCeoN4WIpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
	b=1nqeV3sM16pbEK+zoaETJFDbq7ArVOXZRxLAGQIUglizePahH1op5UAktWLKMuc98ZOb
	 WPh9TAeSW/v+8j7xB6qgiLtt7n7cZpnaPcTi9a8dt0SZ7Kad5Ovb8R9Hw+mu7ONL1ClHZ
	 IWLGK79rhPDMdCJdmWOwgCfYns/6FA7NdZBe+HKmtceCdpr61E6vaKpQqf1OejRBk5ZU3
	 vTKLWKLMqqfUChFKr7tNKDbqyApawo7x9JxT0mAEWDUIrmH3lI7+RLKLqlQ6ZP/JpTfvF
	 cUkqT2Geh9AonCfeAG4VJXtD9ZN0kDCelDL6siFRruuAyVTSlnK9CL3IBSC5pLS68dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN+wvUv7;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A862A606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A862A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN+wvUv7
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso2193286a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845464; x=1798450264; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=YN+wvUv7QCxlRNaIl8HFpOSPkWf3Ea/WYyXMyR76sv201w4gGyMmSLud8wmCf6Myl+
         SvxqljxYahWrFoDi/TuYiMQljEmnikfBQBUsnFRbDkK9nwbJ4gCCjNsB1F4Qw/ftM2fW
         P9Jo+VEwuiimSug88MdiDU7losHotoo2ZWR55xl3F2drG5Wjg/v2pFB4Ke3dWUL7KMYl
         01AuAkEBEhR0RR3NN6SI/O+qS5wEk8FAAtv3dqWQ43n2tQcwFsYLSYjBK/rgd3K0DjR0
         VXIiP8GR0tzedF5VL9zsR49qrNRqCO0/rQkP49seO4FO/d2PzcK20sPZLszMpNcgkIPT
         8f/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845464; x=1798450264;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=Ghx6VFBmaxyCwq7x/XtYsOTNYj85rQITbCWGURystOwlDkpM6PfqCUu1KUmKKQShLC
         a+62AgMjbTgg1PrgZBVrW4rb4o0xAJVw6wgJfvGj0/AN7tXJjfaPFRpa3gWs+PqNc6bT
         UEojv37jMeqnNpwiZfCMgPS+JiuoZDQqeC4jpCOjij+7D84GVekPwH2LpnXInVfSfXic
         ib/veTXZereae0AfAFe8DXYmKKrU5jQK0Z5FG7SJiIVAqsSfX8auThw4J8++4THxdmc/
         0CJgawNBxT4unoJ04PtPfIilYUBCPwZSdTVaiKxJrScJ11CoKkJxxMV5Sfjp/pfTYF8F
         uEUA==
X-Forwarded-Encrypted: i=1; AL+hErF/IdqcWn1N6SIUW/2mDQ2LtCekROvMaERT5CHUcjV+6s4Jv+9NADx4obx7OKJAS0IsCK7+fpUbPs6wEKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5r+EEWFo0PqbZhjXc0vW9dRfPsr/lbQov/aCR26JSgRRMjiol
	lkiT+3PBpjWUjylfAdcWZ9GhhyWAUwc0pFSOLJZ823T8Cjco/R0zOwhg
X-Gm-Gg: AZFdTZd/4Fe8jIpvoXu2g2jhovk714gMXWm/UbE7jDPa2O//tfsujVa7O/izkvHwEB+
	zgsN23CtRteo9G3WnGfWgfzji0sG44qG2atBLHDGP6OSnd7rOdE1pfv0yjgWqw6HHQOFiozm7QE
	QraRl46tgcCOMTrjtkFPrTJ+EUL5a2+WMK7isAkog804tm3kh7eIt4u/8HdXxGl0tnMUdGY5WQC
	kXqUAfdYaEvP5tcL8/52KDcNCjXlNTYj8BhA5xX3YSIPiNvdrViCsEam6LUb2LdZeI99Wa4aXtp
	hSmm8aPyLCMqG/g7ll19dZNxL8UT+oeJMM4n/odTa+wJMJQIlYykr5RRN/+y0l6jpxq+jSv2I9G
	iTQuVqCcA5zqGrq06bTVXUpP2ARQue02Ws9yMYWlWLwXxpBY20T37lL0lBOJlSehUalDsHdVbIZ
	gHsopc18k2wURVb8a1USLc2zOtaC5ShJq2+LIrXZgEU/1WhoupQkJQ8Rk3950chZJqD3vUrdD2w
	43ROurIbC4upGpYFohm1oTcPKfiFRDILWKMndVBbb7KERkBUCr3h26f8PFQEgLs0rB4QeVjolSl
	YTAYNsiouHcBXpD7tEMWlkmV25xjOa5wudkZxyQXwkI6AcCCPxVeV0eQ/3h8AV7BIGt5zv6EwjD
	V3xq9OWlfCKVqrsu+3PWxB1HkhhHKyHaCjWxtCy/qN74ZaFmqDTc5lvnqeZvweAz1iDtvhJZu0z
	z5H1dhhtA=
X-Received: by 2002:a05:6a00:94c3:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f24613da71mr5261826b3a.50.1797845463688;
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm5115642b3a.21.2026.12.21.01.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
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
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 20:29:37 +1100
Message-Id: <179784537748.700216.6077791876406439182.b4-reply@b4>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
 <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Barry,

On Mon, 21 Dec 2026 17:00:44 +0800 Barry Song wrote:

> I'm not sure we need all three Fixes tags, given that they were all
> part of the original MGLRU series. Would the first one alone be
> sufficient?

Ridong suggested those on v2. They all landed in v6.1-rc1 anyway, so
fine with me here.

> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks!

Thanks,
Aveline Noir
