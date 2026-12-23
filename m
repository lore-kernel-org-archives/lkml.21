Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009286;
	b=AlPwQ+4WNEUQAHKyyZiX1/FNu04EOoue+4pUmJA4IvqqEwwS7S/Z/yCNVJ81Vn7wLA31
	 yRwuFZIroCr9kTXsS7lhtJENmUKMddSyg4gYDbjPZjbQofGV1kl03/G754U6OeI8I/4j4
	 lyadO6R7lb9zbeXalPrCWWoIr6mbvjKhN46Y438B1/4xD1lO5KLB5unbkU1G+AodRdulu
	 7k9YYt30xUqceYOhHRM+8Tz3wwgm8erEP+QGJb9J5VEaopoCOicL064d89BASQYJlpjwI
	 MSHhKFRM9tnQm52JleQS0LDUQlu210w9mTKhxuyyzKJvdf23EbXAN9kHP5IGTud/POQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZFjahoSPkX4I5PbHY+8QMAmmA0d1d1RetP8a5S0RGY=;
	b=E9lx+3cDycqqFfzL1w6IV64L3z8IrvZ+cXKefYj3R5xL4gP1DhiICYv1LoI14DmudCGG
	 PtA6xwXc/6MuG8t24Bs/UR1Lp7DsraLmsBUKtSaF0ztJJDT9xiuxWpMqepZmOwuIW60ny
	 KRcMKPJOTDAq39Kr05FEg1VFsTacLI8hLDNG3+O5wpArQ+2iOrWtNzT4Q/Rp1S3vFK5UK
	 kHtzQV9RKRLIvULtdgwJ+hezW8ZdoMvsl01BgyhZFZ8QVSm4Pz1iGnxKbq5Nma5jcrUSq
	 7BT9ENO0ZwsfEMhTk/tBdZMmon0T17SEwi6WBqdmqIPMNkMEN5neFu77DEG7SwxkWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fPIYSOZV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FE0606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FE0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fPIYSOZV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso11565605e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798009279; x=1798614079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZFjahoSPkX4I5PbHY+8QMAmmA0d1d1RetP8a5S0RGY=;
        b=fPIYSOZVo9+Ffm5V1cRIPjsmwWPoClVXA+pFdE1vbfHBCfkcVKRT8Fn8t9LoOaRAPQ
         66+znLPVEAM87dFtJaNWwo1qpH9qcKzOymifsE6Lkz8J0zGTq91LYLZzdEnHD93GHiBz
         mMYiFn64hiSkMC19U17FAIVrYZtmM1l1r1Mz/H+cVSV+QcRjrnpG3/DqHtuhqTz9wGcn
         afEM6OGPLyWPX7p9nxk1t9D5EOLR2ailCXMq5J8NLywYHXc4JxsoMfAilbiZAUsMahDB
         Np93BT1CKTSUZ5q1jqPDHSqreqvlVuxxi3Jzu1RdiqUguQD1staHAH1g7AlKpXPdK86P
         5apA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009279; x=1798614079;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZFjahoSPkX4I5PbHY+8QMAmmA0d1d1RetP8a5S0RGY=;
        b=v+x3QCt92GH+3OVXv0BIwOFWgc1ZxkAgUIzPJGtDoylLsxIbcjfCyk9hCNtyuKxAnG
         5q/TaH6m7qkop3iOLENG8COYJRBkKQvLC8Qhx6GS59KVhoYSYCipKEFgJYfVVz5HSmXJ
         XwEcwTiWP8uV6UWl8p7/tuZ76JqI7Mn79RIQzhCdCoidtmns33trn+lRU8aM5jJZgJoa
         A+HUTT9zL8ohfg6k/k1ORMAZNnDB7Uysqs63zdHajsaq7+Vh3kHKFP8S7YRSBpTDFdjC
         4tgzXRSiosVRi2o+ge4h6Ci0QLk8cLim2VfoMY4mZItyNJsCMmeN2cb7lqy+y3cijbX2
         toUQ==
X-Forwarded-Encrypted: i=1; AL+hErHhNBEbXjx23q5+W2lGeWezJbN5ZjhZk6/KGEwevsjMLtRNdtOP//k527AgLAJRLwsTDKa+Rdp0o/fnPr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdLisOnzeTqo2JD9mxqSHetm1FHbmUdXtK0OQSRlS51ZkoqcyC
	lyCsk1MfMe783sGMZAzZk/+QmlR/o0WpCMlo6PB3DQ3va+rs8zzl31XNb6LFuh/ilII=
X-Gm-Gg: AZFdTZeCSoXJga3poeviphmdwJSv09TC5pdkih1QGt7Is0BmzbHrrLiNdpfHFA03gU8
	PEIieTQUW4gEozIKVE/s5D5XMvTylEJzBCkXd3tjh4OYiGUoPz6Y0BMMQ7uDEDeV+stU1k6+cv7
	apNr9/OJnpvQMILQ+DVGHOzjHUG269FMYyY0p9gGPqs58W92ZETIXgeAbbiFRXGZ2JPPtNeKlpq
	ohnPCfsmN6hTl2MB615NmmKMcTqr79j3FDjVH+kk2l0iCKgee4LBGrnGF5DNPO95Xmw/kQlP/aL
	rrCyekufMBKe0TjPjK64OnBKTprvHd9sojNmxZhoARrM9bVj00NZuM8N4J0L908/LTC5eoT9BCx
	Qxn39S4IMS6VJWzuTSM5mT4MH3s7ModixL6dcvWZzBaWT/+4N+bFGCWzzBVv+e7ln/WViwmcBUZ
	9Zpi9PUFWpyNOVV0Z4xJpYuGGo/pHlDb1exPtsZSFjGsH5ceoNEEyu/OFQZl+LaL1cYFmo3xi+P
	2+hwHwIKfi+99S3ryyjlnPshzIu2ainfC3yDfJ91df0NQD0qCzZj4LLevxnMuKYbBLxHk99sFOr
	ptI8RkgfI7hwM2ixgPYszP1S+chmLTY29KBCnnQueJo=
X-Received: by 2002:a05:600d:6507:10b0:4bd:b035:9cc4 with SMTP id 5b1f17b1804b1-4bdcf85c89amr54569055e9.1.1798009278954;
        Tue, 22 Dec 2026 23:01:18 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm82417065ad.1.2026.12.22.23.01.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:01:18 -0800 (PST)
Message-ID: <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
Date: Wed, 23 Dec 2026 17:31:11 +1030
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Qu Wenruo
 <quwenruo.btrfs@gmx.com>, Kaixuan Li <kaixuan.li@ntu.edu.sg>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Hanxiang Xu <xuhx@hust.edu.cn>, linux-btrfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 17:16, Jiayi Zhang 写道:
> Hi Qu,
> 
>> I suggested nothing, don't randomly add unrelated tags
> 
> I disagree. None of these tags were added randomly.
> 
> In your review of v1, you explicitly suggested:
> 
>> Why not just if (READ_ONCE()) other than taking the lock?
> 
> https://lore.kernel.org/all/5bfd69d9-5922-481b-b992-1a89a30216ed@suse.com/
> 
> I incorporated your feedback and added the Suggested-by tag to
> acknowledge your contribution. If you insist that the tag is
> inappropriate, you may remove it. Documenting any Btrfs-specific
> conventions on the use of Suggested-by would also help new contributors.

Review is not a suggestion, no matter if it's btrfs or other subsystems.

I didn't see any subsystem uses suggested-by for addressed review.
> 
>> nor I see any reply from the other person mentioned in suggested-by.
> 
> Hanxiang Xu proposed this approach in the "Suggested direction" section
> of his original report:
> 
> https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/

Again, it's not suggested-by.

> 
> I would therefore like to retain his Suggested-by tag.
> 
>> Now I also strongly doubt about whether those tags are really useful.
> 
> I find this remark unwarranted. Kaixuan and I have put genuine effort
> into developing this patch, and the tags accurately reflect his
> contribution. If you have specific concerns regarding our authorship,
> please state them explicitly.
> 
> As a new contributor, I welcome constructive criticism, but I expect our
> contributions to be assessed based on facts rather than assumptions. I
> believe mutual respect is important, regardless of how long someone has
> been contributing to the community, and I think you would acknowledge
> that too.

Then don't do any stupid assumption and add such incorrect tags in the 
first place.
Just tell you agent to check and follow the git history of well known 
developers, there are tons of examples to follow.

E.g. btrfs: fix iput imbalance on failure to allocate path in 
log_new_dir_dentries()

There is a link to the original report, which has a suggested fix.


Furthermore, it's not common to have multiple authors/co-developers for 
a simple fix, no to mention you and your co-authors are not well known 
inside the community.

In this LLM flooding era, we have all reasons to question uncommon 
behaviors.

I'll remove the incorrect suggested-by tags during merge.

> 
> Thanks for your review, and happy holidays!
> 
> Best,
> Jiayi

