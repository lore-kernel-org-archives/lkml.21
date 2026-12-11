Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955122;
	b=yhcm/FvfiaId2uIqxkxRRMjkZ3aMwKhPKd9QMvpZSqbodF8e50Sc0d2zzSyHemheND6D
	 q5OjRmddcObheJ/wkqA4G3P+KYRtvp0wA6hkHAHeFLo7efjbPuZqb3hxLjBbiiBJlx2Fg
	 iszp+8jmHLVnZ3261badu6X6xDq1/u6J8AEM1OJzEliVMIziAYlGDSwqJzgkU3jZLozci
	 0aJlN2actSKTrYSFrdWdsJHVrPQePPu/uI8LWSvUZ0h5YXvQASIZO8tGH5pi1qkd5Uev3
	 HRzHTFv4IyG9MIbKXKiilsCuC5Sr6D0Ln6EFqGDxuJcfTSthbao9kEIxw3EjrqByHjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955122;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=Gf3p9YDBO/nVi5dkbwsJZLfuC+AljsX2aOnKcaJS0vY=;
	b=QEZ1E6lIe29M7Y1DcJF/cf7T1yMDwsDfsIgEzli+h1FYOtZP13/kiiHukcMkcZ/AL33h
	 c7cWczHm4RIO+GKvIiytQuktiKzSsf1y+uMqTjJudT4+KeotQyImfkhCVQspeW7JZwmSS
	 IPfiK8e/pbetehTNUME1ORoNy2v/bJO4jmz06X0dnP4qWb0L64L7HkoePSK7Uwu7dBJx6
	 HIRLtNp7GvTVuXqyFNJbqRDKBRBcOer3OjswIQDaU/Pe0dExxp2+mSwUBJzQlvuTCB+9a
	 n/zE2gvHz4HrTjvVcwgOmeHyDA/zvNdzz0UilOcWSZ9wxxiZs4HyV1tTUydQ1UCdETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y3nyzY0s;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F020606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y3nyzY0s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796955121;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gf3p9YDBO/nVi5dkbwsJZLfuC+AljsX2aOnKcaJS0vY=;
	b=Y3nyzY0sGyLC+hovSae3bvGZz0OYRn4GqEusUTdQHenfLlOBe4/U3ZMteLAfxyFvZm7tzi
	SnuxRMVjgKzhMU9PA6xUcfDhkUmxfADl813UM8JTzthSekgzMdbtyNfZvGh3sXjruXmprA
	IwG0vDDtR998isYGP8zYWTxrbT73pnY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-6TVg8tqSNwW917fslUtRPg-1; Fri,
 11 Dec 2026 02:11:54 +0000
X-MC-Unique: 6TVg8tqSNwW917fslUtRPg-1
X-Mimecast-MFC-AGG-ID: 6TVg8tqSNwW917fslUtRPg_1796955113
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EC4A3195609D;
	Fri, 11 Dec 2026 02:11:52 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id AA0DD1956087;
	Fri, 11 Dec 2026 02:11:51 +0000 (UTC)
Message-ID: <089e26fc-8c2c-48dc-a455-d01cdb555ea8@redhat.com>
Date: Thu, 10 Dec 2026 21:11:50 -0500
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
Subject: Re: [PATCH v2 2/2] cgroup/cpuset: Skip v2 sibling checks with an
 empty exclusive CPU mask
To: Chuyi Zhou <zhouchuyi@bytedance.com>, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, ridong.chen@linux.dev
Cc: linux-kernel@vger.kernel.org
References: <cover.1796886868.git.zhouchuyi@bytedance.com>
 <54d010a3af6a82e116592f3805c5860f694ae1ef.1796886868.git.zhouchuyi@bytedance.com>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <54d010a3af6a82e116592f3805c5860f694ae1ef.1796886868.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/10/26 7:39 AM, Chuyi Zhou wrote:
> siblings_excl_conflict() skips the v2 sibling walk only for members
> whose exclusive CPU mask stays empty. It still walks the siblings when
> a partition root has no explicit exclusive CPUs or a cpuset clears its
> exclusive mask.
>
> An empty exclusive CPU mask cannot intersect a sibling's exclusive CPUs
> or contain a sibling's nonempty allowed CPU mask. Skip the walk whenever
> the proposed exclusive CPU mask is empty.
>
> For partition roots, compute_trialcs_excpus() still accounts for CPUs
> held by siblings when computing the effective exclusive CPU mask.
>
> Suggested-by: Ridong Chen <ridong.chen@linux.dev>
> Link: https://lore.kernel.org/r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev
> Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
>   kernel/cgroup/cpuset.c | 8 +++-----
>   1 file changed, 3 insertions(+), 5 deletions(-)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 8dd92b2be967..60fb72efd8f3 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -726,16 +726,14 @@ static bool siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial)
>   	if (!cpuset_v2())
>   		return cpuset1_siblings_excl_conflict(cur, trial);
>   
> -	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
> -
>   	/*
> -	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
> +	 * On v2 an empty exclusive CPU mask cannot conflict with
>   	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
>   	 */
> -	if (cs_is_member(cur) && !xcpus_changed &&
> -	    cpumask_empty(trial->exclusive_cpus))
> +	if (cpumask_empty(trial->exclusive_cpus))
>   		return false;
>   
> +	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
>   	cpuset_for_each_child(sibling, css, parent_cs(cur)) {
>   		if (sibling == cur)
>   			continue;
Reviewed-by: Waiman Long <longman@redhat.com>

