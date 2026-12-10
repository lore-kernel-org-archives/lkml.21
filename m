Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872628;
	b=KqeFdXV+ieUOHcCEI9yLQUVBY+358/FljTO3Z5+AjOjQtcnHM9oSF+GmfN25kw1u5NU9
	 EJnu8rfk7qfvlIwbB9IeUXn7sM1kzfSf+VYUHWFrMzG+r8p7HBeb0D630rfpFpQ9yUSRK
	 gS4DHRt45+cshpsUFPXXg/VpBSxA0lSYXOzqjfOzJklivrS/YxKg2kElpsFvwclgfRfqz
	 22RDEIN6Rg0IxgCjYhcydTmx3u5r/s8aYYY3/gbjw9JsLNtSZL7s7YYDvxQPzTyydVVbe
	 hIyLPhpxq7UAvA4eDyk1rHcniYMS+exkGSiCAvucvYIXWiWGNR5W0LeKml2tIZfVMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872628;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:X-Original-From:User-Agent:
	 References:Content-Transfer-Encoding:Content-Type:From:Subject:Date:
	 Message-Id:To:Cc:Mime-Version:X-Lms-Return-Path;
	bh=SJPs+a25hoikcdrgxCOW8ly6X5KQYtnxgXLrzOvSQ4c=;
	b=aWFDqeN9KDZuPBug8xA08UMEKMIYk93DHU84mnOu2+tWSvlEEBReBgHRdXE6jYWAi7nz
	 XndfhAKxqFcCijjMstqilJRF+8Hroh1fsWfQsaDjLaI04KMmITMrlP0pQHcXyVsVaNJgE
	 2TXRGCpGiEvveaDW1NlYGCKMU7AyNvtodTjUfUg49qBLxkr7kEHLRp6G10LueQlvXAVq1
	 zZQxIwB0vYl0cVzRWy3UfQEX7gTU+1NDzfeIaxWClAG72+iYP/bih32Umu5LOPGEamuU+
	 0VkSbiQpI30q2v66tRpBTr3pf00luxDTOe1oHd2HOTGIIMYkMD4cWK/CBxkPCEeDWqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dbupmQkK;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5224606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5224606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dbupmQkK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796872621; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=SJPs+a25hoikcdrgxCOW8ly6X5KQYtnxgXLrzOvSQ4c=;
 b=dbupmQkKvJMNkIGJoyOxQmhUfA2KJ9rP+Lr+jAfUp1ubyZ22ZWHwf3FzAKSOe6x2glnQej
 2DmWnVWwVtXj0Ui9ufCqqBnnNjVP+PYhhlzklvhH58TPXDXn2V69cvlP80nQxfL/5ZMhrJ
 dBKMYut3u9rgqJoI2d4Gnz3HJeVDGa7n1eLV7bx5i7hk0StlV7Y/tPu050cSFnFwZtdMBG
 fsbewE3yqTrACmAREd49DA4EtJdSG1LebJYlG8ntsa4//Z6fU5rmdkuUT4CC2/L3hm2lku
 WzyDn//nQf6ZDoXWLsyTrUTU3sr+BmG/elZrddMtgjs3cE6ghm+wZ54FhuTW8A==
In-Reply-To: <1f3280f8-e2e5-4668-8db2-11c9579c4ab7@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
User-Agent: Mozilla Thunderbird
References: <cover.1796202058.git.zhouchuyi@bytedance.com> <fc2977a8dab92954e1663a161ba6110178f50726.1796202058.git.zhouchuyi@bytedance.com> <d762fc19-1aad-4100-894a-bd7b42c49109@linux.dev> <1f3280f8-e2e5-4668-8db2-11c9579c4ab7@bytedance.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [PATCH 1/2] cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask
Date: Thu, 10 Dec 2026 11:16:45 +0800
Message-Id: <15fdd8ca-f904-42bb-ae63-4c5fef7108a4@bytedance.com>
To: "Ridong Chen" <ridong.chen@linux.dev>, <longman@redhat.com>, 
	<tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Cc: <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1a19ab+2db276+vger.kernel.org+zhouchuyi@bytedance.com>

On 2026-12-03 8:59 p.m., Chuyi Zhou wrote:
> On 2026-12-03 8:54 p.m., Ridong Chen wrote:
>>
>>
>> On 12/2/2026 6:44 PM, Chuyi Zhou wrote:
>>> validate_change() skips the sibling walk on v2 only for members whose
>>> exclusive CPU mask stays empty. It still scans siblings when a partitio=
n
>>> root has no explicit exclusive CPUs or when a cpuset clears its mask.
>>>
>>> An empty exclusive CPU mask can neither intersect a sibling's exclusive
>>> CPUs nor contain a sibling's nonempty allowed CPU mask. Only the top
>>> cpuset is memory-exclusive on v2, and it has no siblings.
>>>
>>> Skip the walk whenever the trial exclusive CPU mask is empty. For a
>>> partition root, compute_trialcs_excpus() still accounts for CPUs held
>>> by siblings when computing the effective exclusive mask.
>>>
>>> Suggested-by: Ridong Chen <ridong.chen@linux.dev>
>>> Link: https://lore.kernel.org/
>>> r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev
>>> Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
>>> ---
>>>  =C2=A0 kernel/cgroup/cpuset.c | 8 +++-----
>>>  =C2=A0 1 file changed, 3 insertions(+), 5 deletions(-)
>>>
>>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>>> index fb6359d72b68..d2337f817568 100644
>>> --- a/kernel/cgroup/cpuset.c
>>> +++ b/kernel/cgroup/cpuset.c
>>> @@ -805,14 +805,11 @@ int validate_change(struct cpuset *cur, struct
>>> cpuset *trial)
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 !cpuset_cpumask=
_can_shrink(cur->effective_cpus,
>>> user_xcpus(trial)))
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto out;
>>> -=C2=A0=C2=A0=C2=A0 xcpus_changed =3D !cpumask_equal(cur->exclusive_cpu=
s, trial-
>>>> exclusive_cpus);
>>> -
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
>>> -=C2=A0=C2=A0=C2=A0=C2=A0 * On v2 an unchanged, empty exclusive CPU mas=
k cannot conflict with
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * On v2 an empty exclusive CPU mask cannot co=
nflict with
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * a sibling's CPU masks. Only the=
 top cpuset is memory-exclusive.
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
>>> -=C2=A0=C2=A0=C2=A0 if (cpuset_v2() && cs_is_member(cur) && !xcpus_chan=
ged &&
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cpumask_empty(trial->exclus=
ive_cpus))
>>> +=C2=A0=C2=A0=C2=A0 if (cpuset_v2() && cpumask_empty(trial->exclusive_c=
pus))
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto valid;
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
>>> @@ -820,6 +817,7 @@ int validate_change(struct cpuset *cur, struct
>>> cpuset *trial)
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * overlap. exclusive_cpus cannot =
overlap with each other if set.
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D -EINVAL;
>>> +=C2=A0=C2=A0=C2=A0 xcpus_changed =3D !cpumask_equal(cur->exclusive_cpu=
s, trial-
>>>> exclusive_cpus);
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cpuset_for_each_child(c, css, par) {
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (c =3D=3D cu=
r)
>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 continue;
>>
>> Hi Chuyi,
>>
>> Thank you for patches.
>>
>> I don't think this should be a separate patch. I know Tejun has
>> already accepted patch 4 of your previous series, but if he can
>> update or drop it, a cleaner way would be to do patch 2 of this
>> series first, and then filter out the cpumask_empty(trial->exclusive_cpu=
s)
>> case on top of it. That would make the changes easier to follow.
>>
>=20
> Thanks for the suggestion. I agree that splitting the v1 and v2 checks
> first would make the empty-mask case easier to follow.
>=20
> Tejun, would you be willing to drop patch 4 of the previous series? If
> so, I'll rebase on top of patch 3 and send the split first, followed by
> the v2 empty-mask check.
>=20
> Thanks.

friendly ping...

If patch 4 stays in cgroup/for-7.5, I'll base v2 on that branch, split=20
the v1 and v2 checks first, and then simplify the v2 empty-mask check in=20
the second patch.
