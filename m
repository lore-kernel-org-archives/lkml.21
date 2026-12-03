Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330598;
	b=bc1sRvMLNy6vtCMw4rbAKxRYOrxrxrjp3mb5ABnVyLdrCeqcpoSFMn6k1s2F1TWhXmg+
	 DlaYz9V1SVTWu57xHhTiW+j/w8sOLUw6kAF0Pr0vaPeN8c5SYXWjaeknLhwvJXTj5hTNc
	 NXL0zb+49V9NhRHuiw1Ra99qjFhPieVghAZaI4M68hmv1228tHBsrN6eHS3UN/C4Bt69a
	 HANoSr/ujEtvAd9Zw3/qbnkWAOcfb57s2NOvxzLWdmoctd67YMW8EShyhChQDv8y4yTks
	 SAnxPvBzIMf5qCgEiKYo3aho29cxkPddkt7vMLFx/7BwEAw26kvF4RaJSUfcJBVAgwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
	b=VZ5M4MVrRJgN976E2jD6WEOXFRN5hMduoRjJU09CuIOCZ8xiuC/fIIXTeOR2O0HO7y0o
	 tFE1u4JYEguhnyUNlCMWyW44EjWQbvFl8tgLnHxTB3C2nfZHPs8BTGClRo9C4LZ8mRyMK
	 /KjiDC5jQb5kMrCP+LEq36BQedP5xkMreZWHCW9SSAIwg9T4ZrtbnNgKILBXT0VoAwWTR
	 7aaBPf5zy4ChKgUUCE543Mb9rwnJICpXsWEazCN/Iy8K1x6i/iZMQyAmmsntzq/3P91ad
	 Wqd4abakdJnVAPpRjUuxkUpBdRTAkGLOzPxcy+2K0fOUJtrh7Z4aYeDA+xos4Im8W7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZMy0zytT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A100606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A100606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZMy0zytT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso1573735e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796330597; x=1796935397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
        b=ZMy0zytTEDghWzOdwlUwWqb30kA71Vguazr1mhoHzUs0p7kxYF3/9iqklIZfwmwwkG
         +qKgWf/pwBAI+e8YlPhhgwXgjrqnTA2rt24Mn5YO0S4+bDVc0B48UtXy1NeytWaGUx7U
         GTySnByVaN5HX+Ugl0wCmetLyqXg0xCoNMdDLoW7MIvoUYpLEslgSjS5FNa1G5DMuqw+
         AOFnqDpXCLJjEVru8Y8y76eKFfcnFkV2LG+KNDdRBHioXB1LiMitJ5gu8NspmLrpXCvf
         QPJLcKsh8M2sSNDNG6qLwWgldCCNOPoE1lWtvcY/QxIKbQ3cY9oYB3jHIQO30IYAmJ0X
         5KaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330597; x=1796935397;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
        b=pyeM2WMO7Sw8duQm1tHPyuD8nwCXClokrlnDlkTcco6gRqr0/tMBgP1zwB4v+16xa9
         wUq4AdcYtfyPu5cabr+BYZiAOcpgN2GMRioLZZba5kFYeNCa6BhBGRtyri6J21n0J6Cu
         iWssbRz4jwA5k9bEqkLKY6LZIjPkyunbPGn4k5TLc4m30xdg3Ascf52B8gb3IKDyJE97
         gHBqWMsmsvs/ECNfIVArS58DyHi2mLm7KEOAl3iF5MYCMoWkhAtuw7VAb4YmeOD5WRcQ
         Nl3uBpecj7oVUkJpY8OXtn2xD+7Xe5p9WJNwIyaNvUAhMntybYmsV6MnkkYBh0GlyJ/A
         urfA==
X-Forwarded-Encrypted: i=1; AL+hErGg8yZ2rjsVJWRgcCBOZIODz2Jfzow58UTq3N6DRardCLL3g4YqjD0smbclctB67BxFaWh9L8WLh1cjxoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JAplDkuatxXxVWj9AWnDsvXsikEyjkhVqPeAMekmaCyncdqwK
	7JKN3yntrrxaGZdiD+XsE0Nza32yr4y8RC+WTB4JPvcMjt+Z+dZpIWTIBBopXyEzfiU9tmWbkxY
	FnsVz3g0PV2ze
X-Gm-Gg: AZFdTZcH8EJ7ReNg/RIX+OMygqOjWtvNYRhUpmrqbDcg1VSCUjMG98zBWMJ30RAt+AX
	RxZum/N/K/Yf6hKrSrbw4rzxgsE/I2Z068lrgaJMZSHe/8MUiwXnyquRdvOuJNHajC4bLm/KGDS
	tKW109eb47OH0LRsA8Ce8SBfwXe4c7VMd9veXHO9aQcPeDtdpTggS7Y/FVG2Pj5+lFdDSvByzjE
	y7DwID3wgZvZoNY+q6Tr+WL2jfru1eZnTNmr7OgFqlwaYqqeAbtKHoQNtVF/Wz66fXIet0p+wku
	aB804LXN9y+hMa/0jk/Hrp5oa4hzlwJ6rQorS+LBn1NkEMVge1/uYIaDz/yrdf5N7SfNf92nB0w
	jxlO/kbXWeu+qC/CFy6UGvsXXhkDC3mGDJVOjwgd4/JP2TKMVPR+mkO+vm8ApuJ9emoxtq3MnW6
	3MP1sbiQKg/od+8JVfAmSc9H+MgWnkOnosulUChySRGUjyHlX5qkbL9aqEpw0tXmffohnhw96Wq
	8tluYAFMV+qZX9ActyStREfG0jjL2+QKnWkWVtdLJWbApujKxq1VHhrjnQ3JysrpusEP6Is0X/i
	E9IWOZHZlRr+wPxVnEtC
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bbe40234eamr55215695e9.16.1796330596720;
        Thu, 03 Dec 2026 12:43:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm315465ad.13.2026.12.03.12.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:43:15 -0800 (PST)
Message-ID: <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
Date: Fri, 4 Dec 2026 07:13:08 +1030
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
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
To: Pedro Falcato <pfalcato@suse.de>, Brahmajit Das <listout@listout.xyz>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, clm@fb.com,
 mason@kernel.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com,
 peterx@redhat.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
References: <20261202041853.4184717-1-listout@listout.xyz>
 <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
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
In-Reply-To: <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/3 23:58, Pedro Falcato 写道:
[...]
>> When the read completes, the folio is re-dirtied without notifying the
>> fs:
>>
>>    bio_release_pages()
>>      folio_mark_dirty()
>>        btrfs_data_dirty_folio()
>>          filemap_dirty_folio()
> 
> FWIW, this sounds like a variant of
> https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
> (which I will respin soon)

One assumption doesn't meet the current code.

 >  - ->dirty_folio() relies on buffers/IFS/etc being attached to the
 >   folios. It _cannot_ attach them itself, as dirty_folio() cannot
 >   block.

Iomap is already attaching it:

iomap_dirty_folio()
   ifs_alloc(inode, folio, 0);
     gfp = GFP_NOFS | __GFP_NOFAIL;
     ifs = kzalloc_flex(..., gfp);

Either it's already a bug, or we won't hit such folio without private 
for the non-sleeping routes.

> 
>>
>> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
>> touch any btrfs state, and the next writeback calls folio_invalidate()
>> on a folio without private, triggering the above ASSERT() in the
> 
> ? why is writeback calling folio_invalidate()?

If a folio is beyond EOF, we have no need to write it, thus can go 
invalidating it directly.

Or is there any better solution from the perspective of MM?

Thanks,
Qu

> 
>> bs < folio size case.  If the folio straddles EOF,
>> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
>> instead.
>>
>> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
>> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
> 
> NAK to this approach. I need to think about folio_invalidate() and its
> interaction with GUP a little harder.
> 

