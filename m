Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878450;
	b=zFG1YRnHgYXNDYrIG5eEgBNKf3VH3hW/Bkes+aq6fo17PcHP0DuZqsZZs7cJvHvC4/x1
	 3x9utYweF/7RiuBz4GvUPBdT12V12k60lBo7zhJgX2tBAwdHA+Ycgj/UnP1Xv/TeDtGX+
	 PY3Is+3gNJlUkyGFKPcQJhPh7+uvunHxNKUQoBMWkpbH9iN4ZkBt34oJG1ezIlvZLJO7V
	 fZgTGVx+FkBtveg/Sq/vOG5C+Mnu6ERVIOUcckTVBhKnxy7U3wpsKSc018SKtkRoP6aTy
	 WiFJHxGh2EBgJ0KbrVM7hRU+vxa0ZYqdP7sMcEf25ggc17sRsZXZNzsZRbFPGa3RbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
	b=n5B50Z+RzX/DXRuRkjSHK4q/bfic41/+7pIAbx7W/O9mQjZmGJ6KXZCrPcyiyp9De4xA
	 0N5cthLHyyufI+KgcCVN0hZgPyzqUQEKw+cIqsnvepPGlQPMXgYxJ9RKivv6mLsM4Lmrd
	 UWFkllmVQYh07bI2fCd9pP7oqyukMLIbLGHVQ5zTLDHy5KHHJ9uvcBkY/7KKYoi+eB5Nn
	 22TgbSp+kNP1a4Ov0Id1v1fGRVXIJljHdmLX7KmXIdRi8faS69J8oE9CWudOPi7RjdBdC
	 lvxW8eTcsfsyWeCV4DNqQzEMScYSjm4hABOxTAtszJiNbSdtNhlwfnvYNf1ey2biH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ0KtUjc;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A7F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A7F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ0KtUjc
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so321633a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878449; x=1797483249; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=zZ0KtUjch9UqcPLRRCaoasOeo/XrIxN7XMshXP6+xQbM+e4ATrnvplouXXtDDtCeji
         9fqSjhDckg0qvCljQOwLtmw0OrCjJmgP8SRwz/N9ga29vEVX2JtxeADyMIIW7XKo5An6
         s7Gmk6C7SaRLi7A7qw1y/aFw7mVMJ7HYotjF/FR4g8oFZcN3jPWMyR6dQdgEqLxEMq3h
         FFkLocN1vu2Kc6XaxPO43Pg/Wd/y4nsk+ExsyGvA5/V0jLKXzv72X97oxzI0CkjCbcHC
         meALlPF7LZ+yV4Fz1HT4wCOiDGN43fQvNZ9cJ08IogauyRq2JUnflu/LICwQ3/CLamtH
         C2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878449; x=1797483249;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=HchCUDpaJ8ZIIxIre8R4lVQvcExTfXhZWfnPsFOAamjOqd5kF30perlRHwh/cJIlo6
         XU/BLxUwH+lRgnVwrytIHyy03XryZ3HpbGG501O6hUNR0RmJazC3fQztqFsfRvJodip/
         hd5vKzujdj3+K0FSFEs5bDclWZpJc7ZCmL7zsy9pjCM8GyEA09M5p8cwHtFax9Tz0iMX
         iY/oDFgqhvx5qb0FTFj98ppzjRdDWuopQ1YJ/Kv8rkwmSPLXARKsQtLDS91lmFzAoFRW
         /qaZmrhsBhmG+eI9HBw8Sp8H3LA48P2LPz0ku2CaGf5GVX5U+BOvNulEcgUO+9cmvC4X
         uEPQ==
X-Forwarded-Encrypted: i=1; AL+hErHd4971LEDa9wSyiKf9V3X4IGVwzkomu9umHOe/IirIaBwPMMjN1cxle1A1AFK7agZui0pE5tuKSiE0xFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvl0eFtSKXwWBD6NBRCy0vTCrjUAYsl3gcg85UgKRNqkbm15XO
	0uCUzsweT8zl3hb94weveBskvAx4LwrHZ9dsHv2vNYYDsqTqUjTl20OD
X-Gm-Gg: AZFdTZdGb3akUpyMiZ85ZzTzRMXab1FemBKZOE6clpDc/Q1zTdoS/8HkyJT/3oJl2n9
	QD6VRhVLt9Cy0tP1OCXtSefQIO3xBckhiLcL+yZLU3V16n8A0cJEtE5J6ZZhEJHh6PfZPu0YwaX
	agl6kGvyw9t0CAkd1oaxIf1RjSXlyeDOikFWvJ2JBy31QFeeP4uqy44fzrFyzDb3SGGyyBNe4wg
	1cYZQq/bsWAnoczf3CcOiJ+V/KkjpbDm6s9Vr9YoV6fV7Ry2gRY/TST8Xav41dep0OJYcRuybcu
	1bersFszXYbfqMELXGln+OUF4DPFhEoS/mj12zHGMDSBqgKXkR1Iv+ZrfkKxE9oZ8J3vq1uJurJ
	621F0Otzfu3l1tkDzE104SDwUYYXNoV6Vnjhdz8I7T23DH+mRCQ9t0R5uMzzHF3v3njGqPy2a0I
	d6cpI8VyTz6U+B6Mhx+kctWKyHE24TFPzqtz0DlDj0t9sv3dcdfBHUoPrn22naEQxf9jZqnNmCs
	q1lXzRogG1CI+X6abzj7W7qCDcKzeg4MjvX0o4OqtGEqHTrcmMGCoTnDteTLJ6GIlwyLUolfsWX
	xJLtF0xxN/GunOjpQ+6xsBeajlHtxIFj64E9H60lEWRtwYv6Ou7SCfA9jRf4oAEgiadEYHNzvcK
	te1EXMegC7kw8gc7lB3R8WTG6QfnGyLI2kYSuhYGVsjK/4fF6mApOOdvUzeKcdf8=
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr4563855a91.54.1796878449039;
        Wed, 09 Dec 2026 20:54:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f99b243sm904074a91.4.2026.12.09.20.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:08 -0800 (PST)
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
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:50:30 +1100
Message-Id: <179687823067.2.17019287329055344427.b4-reply@b4>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Ackerley Tng <ackerleytng@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zhao Li <enderaoelyther@gmail.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-debuggers@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Omar Sandoval <osandov@osandov.com>, 
 Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
X-Mailer: b4 0.16.0

Hi Vlastimil,

On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:

> The "below its minimum" part was a kernel bug, not a normal state, right?

Right.

> Will it be still useful in practice now that the bug has been fixed?

I think so. Even when the count is right, it might be still handy to be
able to tell which file or private mapping is holding the reservation.

> Which I'd say makes it a better fit for drng contrib directory, as we
> discussed on v1?

That's the part I'm still unsure about... If only a handful of HugeTLB
developers would use it, IMHO maybe it won't be a good fit for drgn too.

> Yeah I don't think we add maintainers for single tool/ entries, sorry.

Ah, I added that entry because I'd seen one for another tool. Some
guidance on where these scripts belong and who maintains them would
help here I think.

Anyway I'll hold off on further changes from now on and I'll wait for 
your opinions to decide whether to drop the script...

Thanks,
Aveline Noir
