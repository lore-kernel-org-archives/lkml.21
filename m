Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013831;
	b=i/0d0Tuk5FhsnU1IKPA+ig6AeGa5ZBlOdHj9kDZp27owbcMKMVduQvpqkJER//C5NHbn
	 BLsLg39gsFLfV5JApwOIfsjVyCfwjQr79SkICP4tlUQQydMYM6jXthVCXncEr5riPGI9b
	 HVdAeTW2mWdcu7Lzkp9GCCEoqae62i2zZQ3qa8E558j6okvHCWFQAav1SyiMyqyfpPUMi
	 rQRQPIbKA/AD7uLzEFUtVTzJn99m78nWBmOYNL1/q1tGdBu2nwblOWT1rFQGwmH2CpyL4
	 ZKTUu/AEt/ZzVcWLx7Ahwr5ay8hyUa0DGWreylYJfthqdw33+YAYcFvqupOfoN3eHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jMvzfQ8m08CgOR1vBefPrFYYe7gwe7TrXWiVQUHBzIY=;
	b=KGVEYt7WGIy6gLLIiPKc++0J8fAujZArx7LTDuHtjzkpd1VluOawXOXkUgU6YmmbCyEK
	 w4O7QmbQoGnaw2bEpcA78ycxN2/jVVWEyQLeZLZM5peGnZvxjmmy8wwpGg7liTWdyWIIC
	 /yxyIcdqgoyPySyzVH5e2a7rJnNV8NTabx2y1QbNQB1AtjKn+taycLn/aRYtWvXMokwGT
	 AIejHL31vtYXSJOvJePxD/wT2K7T09MWW53yJXGYOsCwTfHssHTrewmK2GtUvuQ994z6J
	 7m4LrhM4j433LaZSSJWFIsWps9tTg+aiVohMsMYmdnovITx+a0mCjmK+cS29uBHn9+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bobpW3xS;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B843D606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B843D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bobpW3xS
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so11359324a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796013829; x=1796618629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMvzfQ8m08CgOR1vBefPrFYYe7gwe7TrXWiVQUHBzIY=;
        b=bobpW3xSfTFdvW28zygnM8SfscQGn6kP/hoOfclUMLSkqaQRErOht7ZjXgmI9AFMDx
         csXbYTPLtSq5rtUmWjOlsfeqe6Au6fcvqBIa8IUxV3OlUZ0vV2yU1Cjjxk/+5BEEoTQa
         Q4jPZV+uhmr2EWXtpvsYDxHm1tLhNOhLfTea1mbnDulczY8SoDm7haox2bCHILJHz6CV
         WVw19iBYJA/xRGRmZPRM8zuS9PSWYyM9p07JcFPhqaokJ9FqapeabPZVkNg3nrHfGqMl
         KNx8PafwCJjgRH2cjeTyDA5ov5cSzdeWZ361Mb5vZzdzwb3ecMjq8ZBFeC9hztSlxVeJ
         OJZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013829; x=1796618629;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMvzfQ8m08CgOR1vBefPrFYYe7gwe7TrXWiVQUHBzIY=;
        b=MOMlGZ4hW+Cg0EZRsa1ifaH71BY7N2k6iVzNbAP7A+l5jVCn0czjaHT4Pw+TH7prkG
         fhRquewy7Rap4NpHW2w+uGKG2D5Q3ciCaRmWz0RosLB7Cecz2+MXef5vp8ByE0ypO79l
         kS39Kga/p/fYfMPGTr9gzV2q8eSNPnfGC7W9SfT3oXbQ0KKw5QjtNLlyybA+cFUUmgy8
         on1goOLcYYJV3V+AW1ttM5qZ2z38mI21+QGI6xW+Ygg6sij4VtsKqZhWrouIWlY0oBW5
         to9TgQDB8wBEBKGNuzPBrws/XUkmzZ7bxLvzg9vvz6KJRpJnIAdGWSnHk3HJyUzm10Hz
         5Bjg==
X-Forwarded-Encrypted: i=1; AL+hErFRHkw1q9jCFrkvLI2eVVObok4VeEFTrkD2KJW9W5Wvd1qhZ604pfxEoPrtZSzYfD0rKnizA340KpqjM08=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sYNyuB5d0jZwPM6zDnaO6ZObMxdGDhjzv37/hd14VAn5rsXLh
	CyqtulJi1XEymsk2Pjtn8NAkCgwiUqfXn/ytectGUuvHhdVv5B5+S+Gg2xhGxOCaH4s=
X-Gm-Gg: AZFdTZfCbmmyHRLqx1OIGcBlAm7VFvMyQBRadndA73G1cEvNQDVwwoc97yTx8k4Zx2o
	38J9KZKjIG+nhYBkQ2BskH2MyBLUTIhkvitC0v+KSXd9zbiiHacG4rBT7XoZXU9RqsTN03eAe5e
	VKd4sLTCh8xaU0i/2+rOnaxpf8fZf/DbHoxQm5lA55vK12eDYbzRyMmIUXjIQUBgA0GxNkmJQdc
	cDBRaoDgJuDlFoJbJYcufpd3vOCulH5lh3XJAqYDeYD6Pan4sHjz1fIpJY4zQaV7m6xriY+0Coz
	8L4AA4leIJlRsse06zubPn/koUEIqWVs3ZE6Mrkzq2lJhPordtuK5/0xihuJmV4mX6ixlPYvVnH
	hPm01AyrAOOdBpzVN2UTfjZjBomZEK9DKhgiwlM2W4eZ9eisEHOqqjY/UXcsi6Tw7LASzU9LRPl
	GaqAL1TP1y2+eKrlDuIcQI0Kg1zvDyGP/Xq2D0a23lK8lsJofMNgo8Jv308vDg6FTHAo7R87CsI
	1u+J0Gepd/h0yWhTC/PuOjE/E4I44im+6apFBKICh1u/A5KtZUAvPnBgfRpFSuC4exQBeUGtKkL
	aEOJu4GLMB7NxdlvdqsCpRyYtlSNJlkexlqiW9p1kIDL
X-Received: by 2002:a05:6402:1d4d:b0:6ba:d1e3:17a9 with SMTP id 4fb4d7f45d1cf-6bad1e31cf4mr16578577a12.22.1796013829099;
        Sun, 29 Nov 2026 20:43:49 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50123267a91.9.2026.11.29.20.43.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 20:43:48 -0800 (PST)
Message-ID: <4f9e5037-58df-4d03-9986-0baebd957cdd@suse.com>
Date: Mon, 30 Nov 2026 15:13:41 +1030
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
Subject: Re: [PATCH 0/6] btrfs: trim unused space when relocating data extents
To: Ismael Luceno <ismael@iodev.co.uk>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261129133125.3293-1-ismael@iodev.co.uk>
 <945b0a58-b806-4f97-a685-70387235b9c8@gmx.com>
 <20261130022002.541bd6d5@pirotess>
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
In-Reply-To: <20261130022002.541bd6d5@pirotess>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/11/30 11:50, Ismael Luceno 写道:
> On Mon, 30 Nov 2026 07:30:17 +1030
> Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
>> 在 2026/11/30 00:01, Ismael Luceno 写道:
>>> A data balance copies every data extent whole, including bytes that
>>> no file references. Those dead bytes stay allocated, and an
>>> overwritten file keeps its old extents until every reference to
>>> them is gone.
>>>
>>> This series copies only the referenced bytes. For each old extent,
>>> the referenced ranges are collected and laid out in one new
>>> allocation, and each file extent is remapped to its own range. Dead
>>> bytes are not copied, so they are freed with the old block group.
>>
>> Won't this introduce extra backref walk during relocation?
>> That can be very expensive for heavily shared data extents, meanwhile
>> may even not result any space saving.
> 
> The data copy seems to always dominate, I couldn't measure any
> meaningful difference.

IIRC the problem is that, now we will need to hold a trans handle to 
iterate through the backrefs of one extent.

Previously we only need to update the reloc tree of subvolumes, and that 
can happen in multiple transaction, so it won't block future transaction 
for too long.


But now we can block future transaction when doing a huge backref walk.

There are examples like doing a million reflink, in fstests.
If we're relocating such extent, I think it can stall the next transaction.

> 
> I'm looking into how to optimise this, though.

Maybe something to fallback to the current solution if there are too 
many backrefs.
But I do not have a quick and reliable way to do that.

E.g. if you just check the number of refs, it can be wrong. E.g. a 
single backref pointing to a parent tree block, but that tree block can 
be shared by a lot of snapshots, thus can still have a lot of roots 
referring to it.

Thanks,
Qu

> 
>> But sashiko is already reporting 9 high level problems and 11 medium
>> level bugs, I think you would like to get them addressed.
> 
> I'll look at it and make a new submission.
> 
> Thanks!

