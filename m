Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466437;
	b=pXB0fL1YDw56E4cKP6wRRGGS49060On32RE+CllRrpOF6lsq5TYPyBYBd7EHt0HwCVsQ
	 6eNR2B22LyrjNDMr4/d7LvnRDb3Hfb4zuVYE8yzg/zOy8ed6/WuK6MGEd4R4t3H+27Dbp
	 sB2HLBu1xMhU/qazFreWGe6I/b4UzfSfuQz8gwIcwN7RVD8vXIa6F5vJRMo+cvsWCtxCy
	 HACodWxKWLRcogCCWEPOpiCeftcEsfysCkfKvgw3FxZ+hkl95w1TiSfu1MEDpmtr/NOV+
	 K74wNGY484azLnlF4SqeC79rXAZo4qjhDyhTHvUUqg8XkaQgSpcT+9L6MGO9YUId5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
	b=zXb07L9kgxJQXMXnaAFulg82SwHmSqP4HfjNBxx6d2GwHLJIPHzBmWG+cRcs/DLtkawD
	 wlKO7HSja0q3Sm9jOSVDaxykDmdNLYL3ym8fcsBplaNQatdso7R5wEQgA5EKcnG106ICN
	 Tvjpsg/tQf06qVCSE0We8ipxS/0BznvHGDmY29UlijuX640n+D69N9FmqoE0Htf29InId
	 7WqWdvP43sCZmn/AxjlbQ3hH7s2SIqq8j5RzhrCBqk92ylYrq3W9el/FSS5Fq5j+641Xj
	 R/5ewmFBEYylwh8vG4CLBYuaER0IOOx9GLKtONq3DJwul5bSs34m3p9iQCy92sDU9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TW2HkxFW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFB0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TW2HkxFW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1477945e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797466435; x=1798071235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
        b=TW2HkxFW8SYQ//pIFziXojau8Y/9ZZPrWg5qD/r9qrvIIy+O4/auL5X591DgOTq3Nd
         Clo4jNAC0ovJGVzX6kbXFqN1V8BXB2nbhbcMy3lALA+gmg6c3ObbJaV5F4y1fHT78O6J
         i+MknuNBhJSpc/OjMd7eN2ulFNWKBQUelYRJu65+3vhKy47OmcRGqgzQrFBDtwyqVCCa
         cDI5K99st2/2B+061YeUCA4yLg4vbaRvRAqZrf7cC/YXE/eH5LoR64wHbZhJRMrfG0/R
         ReDq/GtFLAYqc1N6sjCm/wCSCiWUhp44wPc52EdXjuCYeKvycT31iVnT96TFnnOo4E5f
         YUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466435; x=1798071235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
        b=EEE/Rq3bBUaMDR5fYuCx8Sg4asMdkjpLFRMf4D0s+vX12UhnRTQhR066YTIxhEHBZp
         4f/9oNw6/RHxTyWKWI0q/1DVuEq50aX3v9csTJiKsJzQgaP39Rq8nkrkY1sdQPw6Ti+k
         +5+/3sCy5e0OED3Xeu7iSaac1aR5TqSuoDnYYMP3aJlg+/Bhz92lqvxb9yGrMxUXOGBx
         nc4y5RRP31kZgRVad+GbdjUMb1JGhpbf91WTQNpFyQHWZ4MFNPxUtW2OrO4xmr4upEfj
         pWKGmfY/dDJE/XkXeEDOM2MqSUsSweF+K1+HZFeAffceYZ6h0dsVUC7PLONICn9ttQ+N
         3rKQ==
X-Forwarded-Encrypted: i=1; AL+hErEIrMzy4FvyFRmc9Nea173LewIbGX0MBCsoaoTCBo4dH2afBr0gJUn/cUKgdiQFg1YthDIXivCcYuZ9HwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhWtUALqDfZZib5a0QP/gd4SdRGRG+PeINNbIM6qHMGbRheYfW
	ZOCcfeNVuFJgK1dW8u0wvg9/Lb6SzZOW76Iex9+ew76tTdaTbccpwaDrntaSMvDHt98=
X-Gm-Gg: AZFdTZeBwbZ4sD1yoHywbeGekRSRnPJa/pCCWccTguCs73oet9yyiNL5KWw5l8tudxy
	qeeA9HdDaKc15sKzlVLhAMwVco7qI4aAkLyZ889/dT9Z5y3RULLz9j7GyOBWk6lqBedxuGQI359
	AhOqL5vRayUqjKZ0LUQSAuZb9oU6EHmxZf5zJCRtDjaKziduiwGzSq7yFx843gHP+jD/SjxekL5
	pizF1OMr6cB4wTlKKAfK4xSD1beqnbVmV93D5E0p9F2giSBzJcp4aRjUgc9rTmirf4pRegDxJMI
	eqVEtQG4EDhWQQqlBgdLLuV07OY3sTpOPHH6QD6t5SuDjrDnghtTQdOs/mwhdZyCrrWknKHgBnM
	/M7yKdIVWqzI/6bFSbm0ZHy+hWbsbish0hNyGQwYIjZb1dHdovck+SuettGFsErAcnqRewIe/RO
	jyhiwZA/FFICZizs9NZ53bo7f+VjZkWLTw3NSZJH79iL/LhXtZgvRShy4owIwDyjuHOapAgnxWn
	irkAj06b44XbqHGzecm9IeKnstAofr88uQkBXApLFui49aljpjvEfn6kXI+R5Oc3Yaqp+qt0I1Y
	soQ520Vd62myauO5EFLSmNawZBU0fjfsctQXrYfkSR2uw1erOstbhZ8rDMiDYJudVMPrSui/6dF
	AFw6dYAVpQPdxxl71twml7PgqnwL+son68hFxN5boXeDD/v9erWhP3d0X9bkjxBUnYx9Ih5oMJR
	r0VIiPiBY=
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr26792245e9.1.1797466434827;
        Wed, 16 Dec 2026 16:13:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm37007a91.16.2026.12.16.16.13.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:13:53 -0800 (PST)
Message-ID: <2cb89710-4977-42d2-9ed0-02b203dc62a2@clyso.com>
Date: Thu, 17 Dec 2026 01:13:45 +0100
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
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in
 ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>, Xiubo Li <xiubli@kernel.org>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
 <20261214110600.3744103-2-max.kellermann@ionos.com>
 <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
 <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Max,

On 12/16/26 4:51 PM, Max Kellermann wrote:
> On Mon, Dec 14, 2026 at 2:22 PM Xiubo Li <xiubli@kernel.org> wrote:
>> Two things, though:
> 
> Both things here are older pre-existing bugs, and while fixing these,
> I found many more old Ceph bugs, turning my simple bug fix into a
> rather large project. My stgit stack is at 15 patches now. Sigh.
> 

I also found that many new issues found are not introduced by the 
patches themselves, in this case I suggest to sent a new series to fix 
them. Else we will need to update the series again and again without ending.

Thanks
-Xiubo

> Will post v3 soon.
> 

