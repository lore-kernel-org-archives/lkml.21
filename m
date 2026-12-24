Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115696;
	b=1TnXBqrtaLZXtvYjMeEVmbAFL1XHetRcuNfpDF9G/sXMJp54DswdpCaNsnInP3zjIfxr
	 HEhyllYVZbegffxhre3vpvxzO2FxFAVc25av0G+Vx1pmPTRVhDGxZncN24NE+Ggxx8tW7
	 ndcH3MUD7rMmWA4Xa2yF2u8ZoTiGx7iKBxIGxvbfB5rTINfCHJQm545+E4r9uKroKl/I2
	 uzFtYQ0Y/ww+kEb5iZUO5imLdrSDl2KeKk36rsclLHdNRr/fz4aEyMhlra/DyiPwN8t6z
	 k77RuDv8+fgB7+QlbtrdVBDRTounKOHT6/GYodAxYpm+kJcXXp1XZzICIAMoRnEeiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
	b=XK1FRnRw89/MUDRhqD02NQ9tCCcQUia/+nzGCHqpDu+Ai1mSLaPL0epWZGSJRpO8eT3d
	 WURypxqGSqtqSDQXC+7qYWqx4jz4sITTA9hhTdBr5J7bgHP9irWqBBiBOnDkrhNekExme
	 C/xXZPr7pnrIJRoh7voYo2KmNUHTCSCybhRdNhECvQynAYWwEidvMivQcOH12obpuw4ua
	 Z/LZgGXBZz1iTko3mnugDY7jFdJr2MdNsBvjbPbtvVfgL2SoTdU3XeBuMngO6wXOBXgTs
	 pI3xcN0CN8dIqHBI7X9tOA54iVI/yOCpno+T8Z1Z6kAY/NHEFuNOqgpCk+wZuoSOkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5D4WiO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FDC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5D4WiO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so4388555eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115696; x=1798720496; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
        b=vU5D4WiOXsPO/im4in7Cbaf1Ms6gPtmCXWTTwIee0g4s4py6WCeNxKfjB2ow1PHxh6
         dzU3S9hKSwWiP1eFLlAyZNuGDjAJSchTCIumrlc32Rk0dQyYuJUSiGeEyeVWTh71mTzf
         4A+56YNMeB5+7vMWmjJXDwUVMNMzLQItX5oFV63vLeBW1DXP7QEEIL6gYzg8vQWXO9BC
         utYmUE3bnlBBAMha16z7rAerBT84LxJfZJGyhncQOLlbBMSoJqPYAuiakbdeR66tz9i0
         j4Uw+dbtkueNEU9uROT4jHipoT8pj3BQsWtlICQQ5d1+w4XbLLSfiiBDLWlWuVH8KcVo
         hZtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115696; x=1798720496;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
        b=uQvMS38Mbn5CZKVdSUnOmbQ43rL4HkiayQMn0Rq9CSF8eZRufyYmLRs2fIIRONl+zD
         TqWdLHcFmG64dQMkJNU4RASAuZ/eXqoyiUCMIXGQuZqtyA6vy/qh0mpi9TbvEcKqygnj
         IKFFx77csqBeG91B/4vFFGYjoiBVJUDDpjYq2P4gHRPHp8TtpXe3DbF5tWqbicQ/naTn
         wc3QkswTtBG7CDTm+6LRaSI4dYe+rCYpTIpwdOxqJKYBzTH65rnSFByRzwyEFilak2wT
         NkvVZaJiAPPQBOR1oVlVhzloSUEGyTzb3T57sCQTDo1zMU02J8ypQ3KMDeaj8G13Mpr9
         Z+zw==
X-Forwarded-Encrypted: i=1; AL+hErG/nmo+okik7ZA2lsONxpki9Z6GwslgNOO/DJ+2hjN5WIO9RXpt0dsI4Gd1aBHd7oKBIdosbdyXa8d3d4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoQluljEPzcRaYrxHHpkkgwrotFSbapNicsdzw3STahpTqdh+x
	72+nSj68Xcgw503l1JFzZ8UrR9OWDZiPc2xPAICjw0IgbfNKyoZjsxzX
X-Gm-Gg: AZFdTZeABZCWJQWa+WZGroK6/iJo/G3OGdUwTUV2l2BR3lOzsP/ts0HaZYsLrOAqI8D
	1kMMXSnhTKgVaBMSQR1LDwZdoc66u4NgfLWeve1oRSxIaAUu8By2fkV2TDVZL5HGwExKOvLPKhm
	9Gl7RthDLzJJxXkP7o3Yo7ixjwwmGgIwIz7yJZKdRuY2P7bXGwmsnd5JMbnTEGmuXd4VKVONPzq
	Ov18emZRA8/KAd6GhOcjqQJvXeT+tv8DlKlST3uofu3kNIUwQ6hFg8Tdod5nj6wVdLQAw0nkiM8
	PKmtHKT6UrehZep+x7/dxI3jzHFu6JlStoPpJMhidtqX1nKsnqaBGd/tc3giOH3JLV+9+ffs8e+
	SBlCAN5smn6Nb1JtMHXVu8KyRATSh2/6lNMh7f52q/LLor9Oh1zV9qzS45oSYYxIzuM+V1FepsX
	1xTe1P6PVFjs1iGYD17fbn/khiNCApt9iahAtCqiROBstIORIjWxucMEaCEWmetMxNZ/re4i1jX
	0N0kqg97k6unZqXizf7t+lxf83uBJoQnu1U+nFh5c0MPTtRYe+WXMCizcR3dbDx72uSgvTGDYco
	RIMVAzIvMSPmahVHAoRc1w2/zhqF+9Sd3SdwU7W/VyQMjY8Rdxobd25Urra7srwlLnVT7LcMXTH
	J0yF0eA==
X-Received: by 2002:a05:7300:cd94:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38b27905a8emr12617785eec.29.1798115695596;
        Thu, 24 Dec 2026 04:34:55 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm6202239eec.20.2026.12.24.04.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:34:55 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: yangerkun <yangerkun@huawei.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>,
 linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11] ext4: keep disksize grow blocked on failed zeroed EOF
 writeback
Date: Thu, 24 Dec 2026 20:34:52 +0800
Message-ID: <179811569264.3109.7791015358800507925@gmail.com>
In-Reply-To: <b8f39ca8-f700-4a4d-91ea-8a2e004b8ea9@huawei.com>
References: <20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com>
 <b8f39ca8-f700-4a4d-91ea-8a2e004b8ea9@huawei.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erkun,

You are completely right, and I sincerely apologize to you and everyone
on the mailing lists for the noise.

I was experimenting with an automated bug-finding workflow, found a few
bugs, and asked an agent to help write patches so I could report them
upstream.  I mistakenly let it keep iterating directly on the public
mailing lists based on Sashiko feedback without stepping in to review
and simplify the patches myself, which led to way too many rapid
revisions.

I have stopped all automated patch updates and submissions right away.
Going forward, I will not use the mailing lists as an iteration loop,
and I will review, understand, and verify any changes carefully myself
offline before sending anything further.

Thank you for calling this out, and sorry again for the spam.

Best regards,
Ruofan
