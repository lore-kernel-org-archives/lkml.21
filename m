Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885405;
	b=RNj0RhXcnZrIOuxi+bpU+fDEJ23acALS4WiLXafHtLtxw69efm/7WJKC80iuOeAUNGvW
	 UGA3sLksCnPHAeeOSLBbaLCqoLEZb/QqYLqIBfUaXsyjvdZhpqjc3J1fPHvgPQJfm+eis
	 YBf9c0yQcnyS5dnLK92OYPgHIprBrkJ917/z4nggNp4AGUOXEafm2XF5Lw+20w65dXhY9
	 DaRx3DFSUeuaB+r4dFgFjFsLhGgMGhVRH0S4wQDLq351gaJcLrNqvmQ9asHS6kvBVxsgP
	 y6MvaVTJG+bQwu+yzTK9M//rEZPE/nj7Bp3sAmVhjqA6iHBmjmGrejSVGslXioUl+7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885405;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Content-Type:
	 X-Original-From:Cc:In-Reply-To:References:Content-Transfer-Encoding:
	 From:Subject:Date:Message-Id:Mime-Version:User-Agent:To;
	bh=KgpLuU50u/9oIoIzzTh2fQ24OWnVi4JMjlKsitw83D4=;
	b=AE43qOSVOY2JM57VgRwmjW3rwyiH8AOTFgRge5jv6CS47KFtrpa75emWYhIIq12HiW1x
	 rkKn0KWl25kZ7AK3qxm5U0Wd5etDNzT0KH1c5IonhJ8pyEC60BGvzxfTLpCJjm0mrvC8r
	 tgCXnTSkKgAOGMRfVa61Fv6/8B7Gc07HCLryqDe12mkPkL8TdR+yml0b4v2+tSHGwqLt1
	 8+Gr4o8FJT5Tmq43kZ95U/rnNYDhSsHKMGoDK6B6/sr+oObEs0q4jf4ohf6Ca3kCRzx6q
	 Has4qO2/ivsRLnGFyv1bkIVIA3tcC48xOBChjE1g/fDUx1HyOhIlp182X+FtUSE9lJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="C/FsIHUu";
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79477606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=C/FsIHUu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796885398; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KgpLuU50u/9oIoIzzTh2fQ24OWnVi4JMjlKsitw83D4=;
 b=C/FsIHUug8tF9iXyZOpH6pt6pf5C8SmLBfTbaAyGJAUQhxFkdc0Kt0LO74R6F5j80Sss5t
 TLuH8iJxp70f3UTwH0Jt8bd26wZbbwaOTYowwyAzt4TlIeNVEQ22Cpz4qF9yoIcOL3j2gH
 bVrjy49ZeWrqMeiu2b0EwRRWSH2NlLA/S5n9g9pvu3tJTOxWGQ4q5nzMihN6+LaKYLN6q0
 hIAhvsd0cCydagz759yBWolWTfJhDaTs1VJzcLgKYucMDjt1QBaAzOwig3Jnaccu4v7RDw
 LgXTxhovKGtTBddGPbX+1TeEA6sBhokeMQ4s1AFIW0vhwB8TKlvW6iR3INjZDg==
X-Lms-Return-Path: <lba+26b1a4b94+ecb1be+vger.kernel.org+zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: "Ridong Chen" <ridong.chen@linux.dev>, <longman@redhat.com>, 
	<hannes@cmpxchg.org>, <mkoutny@suse.com>, <linux-kernel@vger.kernel.org>
In-Reply-To: <74b052ccc6b76dfdac2454ec6e7ef73b@kernel.org>
References: <cover.1796202058.git.zhouchuyi@bytedance.com> <fc2977a8dab92954e1663a161ba6110178f50726.1796202058.git.zhouchuyi@bytedance.com> <d762fc19-1aad-4100-894a-bd7b42c49109@linux.dev> <1f3280f8-e2e5-4668-8db2-11c9579c4ab7@bytedance.com> <15fdd8ca-f904-42bb-ae63-4c5fef7108a4@bytedance.com> <74b052ccc6b76dfdac2454ec6e7ef73b@kernel.org>
Content-Transfer-Encoding: 7bit
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [PATCH 1/2] cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask
Date: Thu, 10 Dec 2026 14:49:41 +0800
Message-Id: <2389e235-0bf2-4b47-89d4-d9c877247e60@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
To: "Tejun Heo" <tj@kernel.org>

On 2026-12-10 2:43 p.m., Tejun Heo wrote:
> Hello, Chuyi.
> 
> On Thu, Dec 10, 2026 at 11:16:45AM +0800, Chuyi Zhou wrote:
>> If patch 4 stays in cgroup/for-7.5, I'll base v2 on that branch, split
>> the v1 and v2 checks first, and then simplify the v2 empty-mask check in
>> the second patch.
> 
> It's already applied. Can you send incremental patches on top of
> cgroup/for-7.5?
> 
> Thanks.
> 
> --
> tejun

Sure, I'll send the two patches on top of cgroup/for-7.5 in that order.

Thanks.
