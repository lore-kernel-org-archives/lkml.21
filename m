Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588906;
	b=0uxKShlicBQg6hP4HxeJcMmBzbuP5XghRevMALD3IxuMoTOM9dl7qjvd8vAawFJsusr0
	 0Kf31EBj8MxG+BbJfyVTvWUS8iPhcyGICO1cTk1uzwpPEAmERLLGyoYXVucxcHiSR6RRX
	 4YvKKrTqUOtmN8IeAJpI+HcMFRmsSxJlBL7wjoNPhaTmGMA37k0peB2slBb1In/5NnjeV
	 RhGACnLuA5JsZK3DYB6D2yKPxEbXFw3crdH4vSQ1JvV7qyK1uRp1zR/VXmK315wSR5Spt
	 iWhmDHIbC/70ZHkG9np/uNJCyOeZDXzQyST+gRX0wH3MaDIcAJ3rt9oltCcXZX+nMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588906;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Uf/XOMTvOpPULa2lVAbGrga0OZp2StwS9S6yEvqK9qY=;
	b=S2sF0f/jMJrMwkrkEKrRq3OFTY4WNNhbwQlwZ4R3WmeTHit1NBg3uIBYH6i8eHUJtdGu
	 9KaB0htaii+xDSNjvOnl5FN7ofIVhvbzbRjHAqMowc7wF1YfvqUIZlBEAaVWxIHrr1uzY
	 Zhjxs5oKpN5YsO5p2xzAjsGVPhq+lw7H9SX0zMhlLScOmct5apwOD6CBTL+9pJMqRx9rd
	 rjfpe7kt9ya3HzGRcf66aHg8H9PjT1niBUPGDyKgLYX88shd2p54jK9DIc9ckLDsqYVOL
	 bvt099l9L7o5TRX/Wk9Gfep9ISx/zAlyJdlv4o/iUh4IPHGxAntpNZ2thl3d6IAtYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TUycp1ne;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BA8F606A32F;
	Fri, 18 Dec 2026 10:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TUycp1ne
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DBACF143D;
	Fri, 18 Dec 2026 02:15:02 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.81.85])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 191EF3F99C;
	Fri, 18 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797588905; bh=E96bIAoHJGeJ+K21EANeVrq9SsIbb1FLcjfF26Mxf8I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TUycp1ne1GeYRSbTrISEH8Rd2Pmx0ys1SD0tQX4gqf66Lg3CLkefUqAU7iN/jwymT
	 9XtzBUF+V1wElgnittRB8j3JPI6wEiT/zAAH4rnOyJEPgAu+PTD5iUowQFazLwfRFi
	 eS6AS538+anR/uNIBqMF7CBOqHPhu5TFomnv83S8=
Message-ID: <9a2b9bbd-21d7-4195-9a31-59e692c21bfe@arm.com>
Date: Fri, 18 Dec 2026 10:15:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] fs/resctrl: Return unhandled monitor read errors
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
 Tony Luck <tony.luck@intel.com>, Reinette Chatre <reinette.chatre@intel.com>
Cc: x86@kernel.org, James Morse <james.morse@arm.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261218050656.295783-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261218050656.295783-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiangtian,

On 18/12/2026 05:06, Jiangtian Feng wrote:
> rdtgroup_mondata_show() handles EIO, EINVAL and ENOENT with special text,
> but other negative errors fall through to printing rr.val as a numeric
> value. For example, MPAM can return -EBUSY when a CSU counter remains
> NRDY after its final read attempt, which would otherwise look like a
> successful zero occupancy reading.
> 
> Return unhandled negative errors to userspace instead of printing rr.val.
> The existing special errors and successful zero or nonzero values remain
> unchanged.
> 
This looks like a duplicate email to me. I've replied on the other instance.

Thanks,

Ben
