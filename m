Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269222;
	b=iAxQbdCWQUdraZVQZvCX8Ry7FkvuGRazGhRAwfuYv8ornsHNWjxm3uLkMNLcN5EUNoHo
	 a9ZiHlhHW2Nl6mEDH0bCCcGsrc0syI9fbRWQmjza7z47iikBZP0ar5kZm9GO6vZyz8+Q8
	 +VfihUPGMaAcNTpsLuQYZAopXzxflNkwG+H2u/gVaJbIdOa5C9a6XqiFaDx++zocG9Z0G
	 S0zCbhFBXaJcy2GUBIbb1A8aJsWLJnmnmkZxqo5gLRHm7t/XjyNlTUFY0Nre3Uci57hTJ
	 ft2N05OAPwgd4dcUrhDp4jKPV2OiiOwOAbYn+IM2WaZvKrA68BwzBFrUawNotAwpFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269222;
	h=DMARC-Filter:DKIM-Signature:Message-Id:References:User-Agent:
	 Content-Type:To:In-Reply-To:From:X-Original-From:Cc:Subject:Date:
	 Mime-Version:X-Lms-Return-Path:Content-Transfer-Encoding;
	bh=oysx566u3muLyhL5PlVk5PsXumjmSUaLnSWlsaDpnCA=;
	b=K+yMuxfgadSVPh/czkTWf1iNBAL5xD18sFNq9SJS6rkOnA/xfneINy7kNmyXAVDQzrWL
	 sQAs2U77np4qACGXt11nEuXB5F0wHQVBKzaR3liO+63HDe3JSHIrBQ/bxD8D0lkntuwXI
	 hP/+WMY1xdFHYunLVa07Z3xt4BW5+BUHKPIyWa59Xvj2kfl7jDApMbNxlnE8CL4cILnJ0
	 841A64cBDD2mbwdFjCFdkaKBEJ0NKs5zUzzOH30P9d22JpH6VBr8yM02OXWXevWcOxHQG
	 1Gb9D/PSlwoDMwTPQ8NvXOA91my6gYoS2Az6hX5HCxOO1jX4nJRwMp48ITBxw6cUyJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LmPdNZga;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2B2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LmPdNZga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796269216; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=oysx566u3muLyhL5PlVk5PsXumjmSUaLnSWlsaDpnCA=;
 b=LmPdNZgaP6+PZ2DH6vjvnkm4j4CWLrrOh3F3Hb7TnZpabK/gxa43EDVObFaPKTnmG5Aqad
 kY3T2auzDFRtTntVoUEYZIo4HnTLjOZqA40G6Wr1Mc8jaW3mNqzY7//G5hUvBddhUF89W8
 v3K3Qzd+Hi1a5fL1ccyVR1fOlEjbFIwCmosUbXfqmDLv6Bpt+S8rmx98zMplKQQlfXr7EF
 s2ImWZj3oUmiH0CfpgscnaAJrdEDOgPymH8kcXbVX/fVR3dIAlJ8PuzpYSsaP8KO1Guxne
 NFZ0r939V+zZn7S+ODy5vIwBs2ph+HYPxpacMPphG8bypHwu+ciXdvoaCEYquQ==
Message-Id: <377f489c-a391-4414-b189-01857dacd195@bytedance.com>
References: <20261130125820.37165-1-zhaogongyi@bytedance.com> <axChL0Zz1JvUSIGf@jpoimboe>
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
To: "Josh Poimboeuf" <jpoimboe@kernel.org>
In-Reply-To: <axChL0Zz1JvUSIGf@jpoimboe>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: <peterz@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>, 
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	<hpa@zytor.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] x86/unwind/orc: Read the CS slot without KASAN checking
Date: Thu, 3 Dec 2026 11:39:59 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b10e49e+b50d7e+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit

Hi Josh,

On 12/3/26 6:54 AM, Josh Poimboeuf wrote:
> The fix itself is fine, but the comment is worse, please leave the original
> comment intact.

Thanks for the review. I'll keep the original comment in v2.

Gongyi
