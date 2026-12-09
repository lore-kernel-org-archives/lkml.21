Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813923;
	b=xpp28Zho3PMTR9kCjMRgmVD00MWvWqGbfwNhxOwUBxCwl00L4Y/DH8T+trvbTjm3lAkS
	 HvL3OiPejlcz+gahybgVKneFlP8z0QmoVsQyc9n1TXAEwRY/yZO0hWqKBa3fQF1MPCYF4
	 2bDpS27d4+Ksox7YPAn+Hz+jBSg3A8izAYcZUdck4JBHa6rSnPygorYsOHuarQDpWOSz7
	 m6i8qShKQlaaHzQyL1qO0/wuaspQXrjAFldfOt3Vff+Gn7IiS6CAtPi/+mRrm0/vPyefx
	 AylUBG2Z4/qOfMSRTc/gFrqA4rrRYl8ysEY4GTq8+VGySQOv+NyL6dliqZQ/afx4XeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
	b=ykSUrullUSPE1cqRKDoT6If9AV6SnRN28E08fa1fG0h65pRsDBn0C2Z9JtQIt22u2F6S
	 wZdHVriWdQfguVfO6NA+yYISZdSYVut1MovAYXQR18x+1Qcb1+GKv+uznK8jraKom32xf
	 WMj/748tuBPJthahJV2D9fkInaZZ1d5tISWWLo0BbcLcaJBp/p10/VRt8ulCxrQKPPAGH
	 8gCIJvEVBcWiW96z/lp+zgji5kWV+hsf84cH1L2XmBpXiXYSoiDcAyDbWN4dtXocHu5j1
	 gXxmecSC7q1IlHU34jWLmWcUWOWqdaFID0sROasg+V3gEn548ps0ZOKknSQ14XgbxIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK369jLV;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C919606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C919606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK369jLV
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad047710aso474321eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813922; x=1797418722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=DK369jLVJNDYOscbi/nqFDohBaZklF6CJqfYFl44WUPlem4SeySzJM1e+SUX63r6Ic
         opLZWu0JAiC9OVpyJ8HgwIWiTO5EIMgxFbPxJMScAkVpeEj6Dg9iAbsEfowIZI0OnuUy
         iCY2TU8D6oDUB2P0cAija92i9Dd0jiC9WGQEkhmre1TjaRls2Z6r241Y0WPOdeI65awL
         rVCXuLjWBN4/GCr6m3UhgAFp3SH1CkKFahlLZiruI7WivauOLkvGsCEFerMkS2KcSc+d
         LzuDjEKPtc97oaxu0NWAtip6phY9ddVdNOs1WQzKpsPpwhzpoJYzScUfqAhse7/ifxmw
         29Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813922; x=1797418722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=KbPm2fY6hob8AevhsZ3HflBei2DJGumbpbYbCPQoieBtxwmqruK5hcv01sFJa1HEfh
         GsR8jyrwQHrzFYXzdT4DnkhQidqbHQro034oH3DUHZoyOu0dQjISMKSEB9nptzOdcGaP
         J3CHuXIZJT4+OqmgLYfxmeLAJgcJkKjE8qlYQLLFqlvtH++pjbxFC1KpBZPwGIgNdTM6
         AIN93zUXKaI16HoTMcBvAWaWFPzJDUfZ8DnIuPFmPOsRmU0U3xIytNXarZNofAEtqTvS
         bGNhp+i7rjxGdy60U1VREMHilnOukGhu+w+OGR61Mr7UYOuuufzCikXdn2omF401wJpk
         rCEA==
X-Forwarded-Encrypted: i=1; AL+hErEt9Ilvh+y5GXG8C4Uupy02rWVAAMBgZAbbU9MdwAlRKNMPJtzWJwodeyzAYCjM28T1euX5m4Bnrbs3BGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z87a2AwEvh/OZNxIdfYULbwWiC6KfIWJ5SLtEkVOK6IkEnl7KXN
	vaokZfg8Ou26SY1lSOAdsnAmNB1HAWKiTcoTLaocEDBSv3ZT6ySEQQed
X-Gm-Gg: AZFdTZf0S6azj5MmCM2Y6ix582FwJAmygEoNehPRmvvrxS4GEoYtNT7BYadU0oGx/RW
	MpbB0TLuOuLCy5uq7pxYcBuvUqboYlAEAxO9Fv4Wdu+UNJ9bN6xwapzTLkipSzD9qLKeaz0V8cq
	Z1fJIfAbs5dLexFYl06EJuQc7m76OxSpELQeDmAQk0Oi1a0epcKIKIo4l+4tya7qFYcMFL3/zGr
	8LPamhAwJWuR8eATqW2hPUfeximYinr4knKRzZKFjLaJdpjeZzxMkhw4iQM2OdIAcvA86wn0OLp
	ksDsElVXk4IZ12PAG7kU1tfLxKVtO7SQotPgWrBcqxMKxh0CxDXqZ03zLWYYMUh/HV401Z2nM9s
	2X8jfXm3IiCeErJYIOzdgVT9T8sYvjwtetf2Nb278N4ZLkDcR7byR/FlVkMc4iJYzQm+776zp+T
	haXfcPiR2eDmzmhZKqmZ95GqJqZ3ZASMycFxzIrWje5b2EtE5J0rORQMENu9wBNfiLJtosBSEAh
	/b+JeDXTmiHrU9nx/4r76iIa/s4gOv94W5zc6qaolKHP8GmtnF8n27L+uDWh+jeg3J4XCf4rwo6
	LYLOlqlbi6UoRgv0fVpcjNf6mW2qd+ZXW+DZ19/mIGcKWVY27exVXhZb4jo=
X-Received: by 2002:a05:6820:83d1:10b0:71a:f35e:584c with SMTP id 006d021491bc7-71c29b8b99bmr1104017eaf.43.1796813922008;
        Wed, 09 Dec 2026 02:58:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ab4649fsm2062797eaf.2.2026.12.09.02.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:58:41 -0800 (PST)
Date: Wed, 9 Dec 2026 02:58:40 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
Message-ID: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:04PM -0500, Chris Down wrote:
> test_kmem_memcg_deletion removes 100 child cgroups and then expects
> memory.current of their parent to be within 64 pages per CPU of what
> memory.stat adds up to. That allows for the charge that each CPU caches
> for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
> which is when the charge cached for it is given back, and the last
> children go offline after the test has looked. In a guest with 2 CPUs I
> saw this leave more than 128 pages in multiple runs:
> 
>     not ok 2 test_kmem_memcg_deletion
 
It's always difficult to think of a good amount of time to wait in
userspace to monitor for kernel changes.

> With the rest of this series kmem pages no longer use up the charge that
> the charge stock holds for a cgroup, so even more of it is still there
> when the cgroup is removed. Then it failed quite regularly.
> 
> To fix this let's look again for up to 3 seconds before failing.

But 3 seconds sound good enough for me : -)
You probably already did test for this, but I was wondering if you still
saw any failures at all with this fix, but also with the remainder of
the series (I guess they are kind of competing forces?)

And also no Fixes: maybe makes sense since the problem doesn't seem too
frequent until the remainder of the patches in this series. 

LGTM! Thanks for fixing up the selftests too. Have a great day, Chris!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Signed-off-by: Chris Down <chris@chrisdown.name>
