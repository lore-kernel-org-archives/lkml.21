Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090976;
	b=PBvPoE9NoF/naSVAWxm1BDRYZ/lSjQwd3sllYNPT/EipD9YKl1NvPT467MBF2ytYl42a
	 fN5mrU9RY61U0t9yejA7vMvKedIIhYQvtx83Co2PH9iM9ux2yWzq68KosP/heJMwuWxMv
	 YAsdVDzBOqJ9x796G17FgJh8aKR/ASSEGahsMsFUz9kmUhZB4l2AVHPLbfSmRhZjK6VCD
	 Li0QfQuHsPGH+dSjoPzm/GnRo0uNbKS/c87MrQXkf4HHJHbun9LifJv6zBJmeK5jow3J6
	 TZdFmH0VEN0KQkhiiGbB4PR2hBIuPUxsYcSUC3dMjt2PU5iFd8cbBkFyhpQFeqxsdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WqrZVCcRG2CX1D3yEF6IfK9O2fBUlk5FKzjRIGHqJPI=;
	b=o7JIHvZkY8yueG+NrT9fvQwB5Epy1xGIlueMyieCnOswaBa7KoWEiB9hg0s7ZLkQ8XuL
	 xAbI8FNtPiT9tgJakHVRLRF1COwqRkgNcLAxxkX3nJU+Zq8f6/OJQD1H/CXM6+mGYO9Jz
	 4Hb/xQ+ELruIfFLStHaILuVBQEQeGYT1Jo/WJ7lTKFS5D6JCSUhBKKyFGx5jT/yJqatmx
	 lyM2ZphZ0jpN8yHPy/QdLgblN8U4FZcvStmARofbYLNRijgdl7eZAYZ5GMa2uliGfRSBK
	 e/mmQJH1fzcHsVDA8caTwhe1fEogpRFQOCOcmwETswP76xfOrnWyrKQur5+o1x1IQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tS4ndX4S;
	arc=none smtp.remote-ip=91.218.175.83
Received: from out-83.mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6A0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tS4ndX4S
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WqrZVCcRG2CX1D3yEF6IfK9O2fBUlk5FKzjRIGHqJPI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798090973; v=1; x=1798695773;
 b=tS4ndX4SnnL/FtDz/IpExI7863w/PqdYjnpc0V7tHFK8OOWZjoYs6sXq9xb1XoJbXwsJZL+m
 XltIVqhPnQu6woEJKSL0lu8a67BbiDrlk2OfY50Y+j9g8Y+TsS3e8gNMRC+EvAWnpZIH/lO7T1U
 PeZPYqr3JsRKwNIQnpgkcz4c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 90e30b69d12ed0e5;
	Thu, 24 Dec 2026 05:42:53 +0000
X-Mizu-Trace-ID: 90e30b69d12ed0e5
X-Migadu-Flow: FLOW_OUT
Message-ID: <65544465-bb06-4e3d-8107-6aadaa5255dc@linux.dev>
Date: Thu, 24 Dec 2026 13:42:45 +0800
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
Cc: cui.tao@linux.dev, WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] LoongArch: KVM: Inline kvm_flush_range() into
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-3-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-3-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Bibo,

在 2026/12/24 09:17, Bibo Mao 写道:
> Inline kvm_flush_range() into its only caller,
> kvm_arch_flush_shadow_all(). This is a pure code movement with no
> functional change, in preparation for subsequent improvements.
Apart from the minor wording issue already pointed out by Sashiko,
this looks good to me.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
