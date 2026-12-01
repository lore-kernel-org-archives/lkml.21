Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153604;
	b=x0xoY+MejP0yC3s+j9WUBWdj+OGOhG3hdlzpHmivO/vFdEhUFyot71sNzvJdjViDibpl
	 7Knpi36oW2xPmRsVdP1LZHIgRs0djNRt/MhegC73vZaA5rnYw2l3SwosPDCa6+eLIgzNT
	 BRAOoKnBVSb5mhgwYxNMYCtHcqUWeqW7zCxRxHV+IN0eaJkqeDV5yO0s5SP6f+RyNQdca
	 qLcU7G23iFowcgIqEK4YAej0b4ppEHw35iD/6EdXfYKdP2hkIODKjVXou6E27zoPVNut1
	 cR6IuoznmVsf401bnnp6KTHEmb401KkdqwBHycP8vQVkVeAAm8Qbu5/QPd71jlZMpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=7mAQxNBsoNNp40Q9S8VE/V2iKl5YdCy46L/xUWOWalQ=;
	b=vKKWQiPWZcC7VmfgAEuQm1Z6qETqb+ZA2i7y0FNp23XBOtfVt6GM4d3YbJBW6Xukl6Tv
	 buQBg9fqGYAkn4FvF6zYbEurzQVjwS1XgoUyLvny0AqM7dhMnVIKSKEU5LF2TldxQejU9
	 J9V0XLjGXtopKg3B0x7o0Sq8xUdS8mzWFiF3jyHcUMTn2IaU5K7GHm+8kBnPTvD1x9F0T
	 E+nA5r36vJ9ieQHtJpURn9a7kOHoTwx3B+hsVBOC7woKvRIdBYNUsHHielWDNoE/bcVxv
	 fXoO4xKwX462kTXB9sR7hV1NZhj6Zm2OIwnnZUxGJ0t8yvTvcP+pYmFu2zcbqH7BAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soleen.com;
	spf=pass smtp.mailfrom=soleen.com;
	dkim=pass header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=idi6Wt9Z;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30214606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30214606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soleen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=soleen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=idi6Wt9Z
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-74ab99038afso7842534137.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796153603; x=1796758403; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7mAQxNBsoNNp40Q9S8VE/V2iKl5YdCy46L/xUWOWalQ=;
        b=idi6Wt9Z6b0seBR2ftEUz10C2l/v4GgiLp5lBAYy/NdjaUWfMp4rPZ9i6YZWTdP9fV
         eIMA/KTQlgEkTm8BBqXqDD8/fplon+H33TN4VVrEBve8ySW1G1eIoyNd89feLW/m1Ft1
         DJbHq+Gm6Nf0+kPG3HyStyvpbhEoPU8TmrWhrEBoiMsXT3UgHoF//3sqhvmlVHAUlPgO
         iDaXWYPkcODyiACUT6pFwl7yqBUPdtWrdqWWDGaqxHWyFu8tdWYTscrWQkPIX2q8zJwp
         aA4HnQVPnaS5HvlL7gOIzh4vIQS/NyN6DDjxwhifHpYOVzxcTB4mPfW8jMqzX4MHHY2r
         TSJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153603; x=1796758403;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mAQxNBsoNNp40Q9S8VE/V2iKl5YdCy46L/xUWOWalQ=;
        b=ePyhbxSsLYetQC1jSyQ3mJU25ufe5+/EGeefV2dsc76aBHfX3WEW3Mz8h91/ayBF0p
         zGtSosWrTyYaxUUaSXppB1l7tpzFuGZKPUTPa4A71qMAOpNpriNaPIULvPVsEAZK66Nz
         W/byRZRdlFxjr4czUIeRcINDRp4/JQlnbkQA+rQn1hyct04JTzeP/rGFYp0Uf9yBSvFX
         2AJdflMbU8/rFm8jcQ9Qg4pU0konr561GVhGsIY+wzUd5rwm4pUwJBwFYNntkFo/OUgm
         TmHhFgNSrw7aaJ1BWqhaFAAkDHa+d+s5qN23Jvw/SOcTcqkP1vBUnaq46yPSea+MRuv/
         XaDA==
X-Forwarded-Encrypted: i=1; AL+hErF4i9I9uwnj+k5FOdWxVmxmtn+LhNqiW31OaqPQ98u8SYDSsyDr/9b7ZwFj/6q5XStFEhN9UM7C+FIgIZ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o6MOH1ofawnfkAonnGjgr3rKv994ODJ2i4i+pdV0iNT37dvkR
	rsD9etheOhR/NWLZP4hE4RuOPvrKeUjO5wFmvZ7Ht2HjsPoX8jkSGuoyihbiPX1GP0Y=
X-Gm-Gg: AZFdTZcx2D4W/Wdu8O78aX4VcVouypYqnWf8D7p8Ns4uSaP+ezqnPFzYJgnpfxPs1Cy
	M8FfVMwALQ1u3N740OSvcK+7cv5D84rKWGY3woL5Tk4qpoIvK/onXWhy45X6nBJAIeEu54orPVw
	8VsuhjzWRcZZfjuDPn8HUHkXdg2GkcqMaM3oeGroWPUcF4jq1CSuZHrO4rneh+kXP22MPCyMuuD
	hdA7B8n3hD+M1mpf+4aS6cmQ2XBff17M/pLQy8RowoX/AYpgN3uSuYnOL/r4euiEs0Z35pETICU
	AaUyBw7yltJTtSa+8ehmjCf1+5UFu1TVl34dza15aDdGXrzbzYa33fu2w8UxyUtjxnBCJnmw2lr
	T2x/bkkrtz4LgyLHW4QmTLPwulzUki/Xbx/nKV7WmU5nwNCYqTxS/pPfKfeYKZyKnWetjN9HjdB
	lc06bjIXbXlLzUXlL/IZnj4UeBTuNI6cibBAoFRjqI4eJbUHVurD0eEsQ5rEHtV4plYTzAmqxZU
	ja3IVPRzJxmmazEA6Fj+E6QI/9Xotghpz7MWQBdeOInaZ3OXDczT4/brQfQ5ZuuIUt2eHDDMSRX
	/oIr9LiYGLfKY9hvSdbkoB7LAhXBUTp9fkYxTjf2ca+1hf2jOcE/YvCBNSi9Zk1jOJVkh3EM36l
	5Ubq23eB9o7Kb3SFbQ0LOqhMqA4FJi41Z/5zJjsQgcSwoDfhxUP8X
X-Received: by 2002:a05:6102:f07:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7d739444d6cmr27844199137.18.1796153602738;
        Tue, 01 Dec 2026 11:33:22 -0800 (PST)
Received: from localhost (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d76b74sm39136320137.1.2026.12.01.11.33.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:33:21 -0800 (PST)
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
Date: Tue, 01 Dec 2026 14:33:20 -0500
Message-Id: <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
From: "Pasha Tatashin" <pasha.tatashin@soleen.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Alexander Graf" <graf@amazon.com>, "David
 Hildenbrand" <david@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>,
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
 Gunthorpe" <jgg@ziepe.ca>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>

On Tue Dec 1, 2026 at 1:58 PM EST, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.
>
> Therefore, this series removes maintainers and reviewers from mm entries =
in
> which they are no longer active, based upon on-list activity over the pas=
t
> year.
>
> Activity is measured as replies on linux-mm to other people's patches whi=
ch
> touch the files listed in each entry.
>
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over t=
he
> past year were considered.

So, we will have a data-driven removal process for the MAINTAINERS file.=20
Are we also going to have a data-driven process for adding people to it?

i.e., if someone contributes more than X% of reviews over the last 6=20
months, will they automatically be included as a reviewer?

>
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
>
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> Lorenzo Stoakes (ARM) (17):
>       MAINTAINERS: remove inactive per-cpu maintainers
>       MAINTAINERS: remove inactive memcg maintainer
>       MAINTAINERS: remove inactive memory failure reviewer
>       MAINTAINERS: remove inactive GUP reviewers
>       MAINTAINERS: remove inactive migration reviewers
>       MAINTAINERS: remove inactive MGLRU reviewers
>       MAINTAINERS: remove inactive swap reviewer
>       MAINTAINERS: remove inactive KSM reviewer
>       MAINTAINERS: remove inactive slab reviewers
>       MAINTAINERS: remove inactive zswap reviewer
>       MAINTAINERS: remove inactive KHO reviewer
>       MAINTAINERS: remove inactive THP reviewers
>       MAINTAINERS: remove inactive userfaultfd reviewer
>       MAINTAINERS: remove inactive VMA reviewers
>       MAINTAINERS: remove inactive mm core reviewer
>       MAINTAINERS: remove inactive mm misc reviewer
>       MAINTAINERS: remove inactive rmap reviewers
>
>  MAINTAINERS | 28 ----------------------------
>  1 file changed, 28 deletions(-)
> ---
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
> change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
>
> Cheers,

--=20
Pasha

