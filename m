Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156678;
	b=KynpKEl9aydrcaeUJB2EcnmpIfADYFQ/O4qAZfl0FG57aEBRpRm1c4pk4MyNBaibRrAQ
	 a1zP6jxkQ+3W+qXQvQfUSS3zuaauq4L1X/5y7usZ00YmymL3/e+hecC2hDiQ4qujkxz0V
	 peUW1iH98tXmarzAtKa7zCw+SPlxiWCPFY+z3lQ26xYjDius127AWOaeMpg123WPeWQgT
	 LuEGdcFrZm/yQmS2LPiVQe7utHFjJaCqA1Rl6g4VPEy6XskZ4cwnu0YP4RlbgQ8aAB63H
	 9BzMuCePrSky+/XrN2Qq0N0MYwU/9CchAbDZ6bWYD214cJU6ql8NAIaxCpcAA4H91PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=pjmKdZuV8xmVnZIWiRI0w4w+TwiFmrQR0BxtnB4XEbo=;
	b=e2UK6Rj9W77aFELOHimVL7Vnc2p0pakpX9XOQk/Dv1Y06/BWyeWDUOYg4kWIUzJJz+f6
	 ZpV2Llj81kGldsyVoHk/6o74IJvZ2U8dXKBH1db5pNAJTjdE03Q01HS4JpR50mHGfD7sQ
	 Ih+uf0mUjiJtCW8goXl0VS27aA+C4LdDRCoFRkP7tLQSA0ZFcObjX+Gr2N2zcqjTTBnDY
	 8jFSXcKbnLR1VFEuW/ba8mQ30Pc8Q5kJsUEE6TRcsie1rV1trCpfUr59Oy2NDExD+uVxq
	 Yf0mf84Ozg1jPA+5fIChye5/pA3kjjEi3Th3hAEgC1Owq1bg/QTsM5riAn2SZoP6WlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soleen.com;
	spf=pass smtp.mailfrom=soleen.com;
	dkim=pass header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=BVRoZRKg;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E79D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E79D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soleen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=soleen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=BVRoZRKg
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d6a6776719so7486425137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796156677; x=1796761477; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pjmKdZuV8xmVnZIWiRI0w4w+TwiFmrQR0BxtnB4XEbo=;
        b=BVRoZRKgIdqicnI4cP0V/uXvn+awoezD7A2lIaVbGKiIQnWUA5qcVZXm/Poyi7Nk+v
         16JQxtVtc0e5t9UzwA9iOPJAUB27ECAtPL3pCx0I1FPtEX7HZ2aBCWhek+J76e2v9x4G
         cdLocvkEcPedkFqdscrKvYDowU+GdJ2P1msD8tRnLxGZGVXKlnEpLgFKrhYrHJ8fkGxr
         hNRvcqQZ0PS1IOLtTui+FmT8EdAu/VKPhMfKsQuLczMhKsVkmHWff+mwm76ppq/Zdhj2
         WaftzYZMBgksVqP0mL31YBlggg5Fj2+grJRMnTiDD2v9vz8zUU4NopFx4CitFlWpuICP
         B2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156677; x=1796761477;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pjmKdZuV8xmVnZIWiRI0w4w+TwiFmrQR0BxtnB4XEbo=;
        b=eWZ/7Z5VF4pAgg1lY5mUtg2G8UsEtwP2dd4i7/j4Z9/JH5AD+goJian6DDX664qq28
         2zSfkw19dX//pupbTDayQ9lISrad+8SclxCmJ7WNr72cy+yWVuPWbV4pfMwpk06FhOdf
         0O/BLI14Q6HWdohqhf5fsOhM1qdMrMPGvyOGNW9LYEtuunxQj2PA4dO57TNgO0P7+H3F
         DX+arNTxn3vLnww1o4Sytsqb5AZs7fKCbiAXQYMHqpmLzdxRFuhXC2hR7PAjoINvwJmM
         slIYfk0XnTRyHmxsXYO6Uxh5lEOnHHbyXyRfG4AIexmqdzbxwVqgH0NX6MeamM2QDyy/
         CRSQ==
X-Forwarded-Encrypted: i=1; AL+hErFSannh5l+T2e/JmY+b82TIEC5eh+WRG7yin9fE/KpsZy+SZGMssGSTuYHPPsKjDSee4rYcLM332EnsnNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sln8uCMVjxQ6DBAmQx02erW25hDgh2OVKhiO1EN2gcrTWpzxI
	Jps7oLfSmp2BmYlryCpiGpbM5181oG30CiW/Vg57SmmQvPOZhjJc5XJsnJ1ByT7y85o=
X-Gm-Gg: AZFdTZfEW1SxXi6xCPQZuu8TNOxpLlpTTl0+K/hysUpg2lMUNP4HrlNFvyMwSufnNjc
	t547l80InkvRIWd3gz4MaWWBH2/YCshLT73YmNAaYDIPGRtih3Nemxxu1a/66TkXwYkWIv9HAPz
	sc/nXtCUSkYuIqdQxWTjJQbWsgduh1KkoXt8RL8g2T1RG5tyiu4uVxlhnj9aEExEaMBbjIUAUWl
	4ApLORAtVzdT6FE+VHPDgPNi82sMg7PnApEBth/pW//JfC/4eTq25gLwNK6cp5fKyilt24cTKY0
	xosJSZIKWwJC6LPfgmUoE21B0XjmqzCK90mWecNqGWZRjrlHt2Rf+qhfPIzzQKgdJQnbKLHwis/
	MUgGC8f+41rzXuwKZAaFLQoUYLVmNnrCxPxUsCfghR2NjLJiOoGtq7G4x+97zxfmJ1sLfSdj/cs
	R0i6DsYjPUUo5XhqoAn0VmQqlGVKdQQsaZ61DrPdN4iotrVLKTevTuMAdzNAOVQQNSawqcCcfY0
	sTVi6cTKbUovj6GFYENk6AKPu+7sYmlIt+cYbU2Uir/4fsyOsFv4A9ffM8ejksAIh3FiSGda+z2
	7gPUKOcNodXXoOEVDpRt5SVnEQ70ecpCbt5sTxPJmMaSHT5fRj4DO4Nw30USKjTbM1+B/lbJXpT
	ZSz1cNnIX9lOYa6aK+1ubcKKIOrMqNHA=
X-Received: by 2002:a05:6102:440b:b0:7c1:f386:1b7a with SMTP id ada2fe7eead31-7d739627ed5mr25263426137.27.1796156677517;
        Tue, 01 Dec 2026 12:24:37 -0800 (PST)
Received: from localhost (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99ef5ab0a98sm4629005241.0.2026.12.01.12.24.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:24:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:24:35 -0500
Message-Id: <DN9OEHNO7GHQ.1AG3M86U8TUD2@soleen.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Miaohe Lin"
 <linmiaohe@huawei.com>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Alexander Graf" <graf@amazon.com>, "John Hubbard" <jhubbard@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Kairui Song" <kasong@tencent.com>,
 "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost"
 <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Michal Hocko" <mhocko@kernel.org>, "David Rientjes"
 <rientjes@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo"
 <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris Li"
 <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat Pham"
 <nphamcs@gmail.com>, "Youngjun Park" <youngjun.park@lge.com>, "Liam R.
 Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo"
 <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry Ahmed"
 <yosry@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>,
 "Jann Horn" <jannh@google.com>, "Rik van Riel" <riel@surriel.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
From: "Pasha Tatashin" <pasha.tatashin@soleen.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Lorenzo Stoakes (ARM)"
 <ljs@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org> <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com> <aw8kM-3clJAUhGsU@gremlin> <03db4d1c-db7e-427d-bc0b-fc87bcc12250@kernel.org>
In-Reply-To: <03db4d1c-db7e-427d-bc0b-fc87bcc12250@kernel.org>

On Tue Dec 1, 2026 at 3:13 PM EST, David Hildenbrand (Arm) wrote:
> On 12/1/26 20:51, Lorenzo Stoakes (ARM) wrote:
>> On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
>>> So, we will have a data-driven removal process for the MAINTAINERS file=
.
>>> Are we also going to have a data-driven process for adding people to it=
?
>>>
>>> i.e., if someone contributes more than X% of reviews over the last 6
>>> months, will they automatically be included as a reviewer?
>>=20
>> :)
>
> Let me ask my 7yo daughter whether she wants to some emails to get into t=
he
> MAINTAINERS file ;)

Sure, you've got to start building your resume early. And David, I'm=20
sure your daughter would provide better feedback than some of the=20
AI-generated reviews I've seen on this list ;)

--=20
Pasha

