Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120438;
	b=h1t2nssYFLWawz01DW8L4Zlyv/9S0+Dkko65JH6HE72A12uO1oVSk3D4w/RSPNYdzUHd
	 z1iNImwx29MC+ott8lrp7lzp1zHj2XP2QGb6gXoDN3kzJmmmvKZDOneq2GAF5qhL1mwhh
	 dC2FH6bCVqKdfmGZe3iFAxUSQHRfBmndVpazdMOZr0UMJRwB/RRm3UIAnGhTFS0gSC3W+
	 uEcumyvc/Rvkekvhbzw9T0UR5n1KmY1gKWxIqvCRhwVlaiPnWN2OULN435fP+Bly2vonk
	 6Nrrb2f6kzd9lp5zKn5ev0noXGZfANWoZpgl4byVBOq1mok4o5QwbKh8YdMgp0nK9Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120438;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xxD75w5U0R+E/HKT2UOmEitO9k1oIat6WIIpn+APKdg=;
	b=UwOyxIyx/PRh6xA6MP0SiBS5+MeR8VOb81zD2Tn/81kseeiTjbtnbwXO+6CWGZR7S/zf
	 1WZuQzXViAuBkReY/3dVDtCkHWizkNCc2FnHsvallSUZClFH4KMYEIjidI/wAVbpl8ZP7
	 BsGRwxtzuTFeA5o43mY/4VkiCiYkLc3r0m3yWuotDEHqxgJXdyQYQQttG4dNyo0r0kmvs
	 y8whRoMrHOPlgAJAvumufJWUMWbCoECydIR3IL6b6SWcT08M0gl5P6BLdPZsW1IYsRd5q
	 pxX3fg3qX1lcRifTm0VWIaVsWSGZLj1dnsz/nWzjd0yESWxjPd84dwlvLzNi5v4l7+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2Qi+7+d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE98606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2Qi+7+d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADCC1F000DC;
	Thu, 24 Dec 2026 13:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120437;
	bh=xxD75w5U0R+E/HKT2UOmEitO9k1oIat6WIIpn+APKdg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=o2Qi+7+dmxbLMAtUSvHyTs5Urz6pID2c2rWZ5Yhj0SKwOmnsAOBMVowYUg1CwwFwe
	 PkfJVapgqaRE02tLActJ16IzIyilDeQow/t06j2PRFipOyi5itT7TMWWCszE9VdqhY
	 wiV2XjJItto8bG6r1tjokIpXcE1qZ/nwpl0C5eF+dbAwYx69rMzdFBHg2r0TGLfmGT
	 ya6D5aWxTGuL2JvhnLfwhW3ZgIOTsFKgnBfniOxolaVOMhQ8VbBPsDrz1l08hkGpDK
	 UG9RMpSBDl7KTUfIqBYDwryh5Rnwc3C4f5ZLygvGjPaXMwCMgvFVDZFL5JXKqLVQgk
	 yykP1exoqr6oA==
Message-ID: <380bc670-d771-4268-a9f3-434f0faadc65@kernel.org>
Date: Thu, 24 Dec 2026 14:53:53 +0100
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
Subject: Re: [PATCH] mm/ksm: reject a zero or truncated advisor pages_to_scan
 bound
To: "Xu Xin (vivo)" <xu.xin@linux.dev>, Jinjie Ruan <ruanjinjie@huawei.com>
Cc: chengming.zhou@linux.dev, akpm@linux-foundation.org, shr@devkernel.io,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261223071623.1954855-1-ruanjinjie@huawei.com>
 <ayt6tQmGufqOHFbX@dgvxl46587.localhost.localdomain>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayt6tQmGufqOHFbX@dgvxl46587.localhost.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 08:39, Xu Xin (vivo) wrote:
> On Wed, Dec 23, 2026 at 03:16:23PM +0800, Jinjie Ruan wrote:
>> The scan time advisor only recalculates pages_to_scan at the end of a
>> full scan. Once pages_to_scan is zero, ksmd scans no page and no full
>> scan ends, so the advisor never runs again; with pages_to_scan_store()
>> rejecting writes while an advisor is enabled, only switching advisor_mode
>> to none recovers ksmd.
>>
>> set_advisor_defaults() copies advisor_min_pages_to_scan into the unsigned
>> int pages_to_scan when the advisor is enabled, and scan_time_advisor()
>> caps the unsigned long pages by advisor_max_pages_to_scan before
>> assigning pages to pages_to_scan. Both stores accept zero, or a bound
>> that truncates to zero in that assignment. Reject them in both stores.
>>
>> Fixes: 66790e9a735b ("mm/ksm: add sysfs knobs for advisor")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  mm/ksm.c | 13 +++++++++++++
>>  1 file changed, 13 insertions(+)
> 
> 
> Thanks for your work. Make sense to me.
> 
> But Just as David said:
> 
> "we're closed for everything except urgent stuff during the holiday season, please try
> again next year after we had a decent break"
> https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/
> 
> AFAIS, you can resend it in the middle of Jan next year, since it's not urgent.

Yes, please. And also re-think cc:stable. if only an admin can shoot itself into
the foot, likely this isn't cc-stable material.

Happy holidays everyone :)

-- 
Cheers,

David
