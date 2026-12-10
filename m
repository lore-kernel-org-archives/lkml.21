Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918027;
	b=UuEkIHjkLy0D0BTKPSpjQxGWdTeM/3cc7jx4giS0Vc5ovsnyYiRlJpaDpGy8bBzuVsku
	 F87kHbDwZ4AuMYBFTtoenkW/Cz0yMRERKe2Oa8geR5oQhKPDQ3nb0yBhwCnfYflJu2yk6
	 LNjv8XaBdjSxTHdR/jkDqEJMX99TEKeQrZEV3bKpsM+v5DrJC55G4mTxqIgkXbxEoHnmv
	 hGr8PbWKknkQUEU8L5gxGssQHcQlXYq0ZLv19jQ3pdA07+IRVIkA27wPZontPA0FhkYRP
	 UWmoI7sMGfdJYCCBOWb3fL3mE5fel77m/pZuf4YESp6ACdtB/I97xGQkFwkPXmr5f4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
	b=HEWbjr63hsQkIbJgWk2lcKdgiUUfwAJxuOjr84gaGQB6c2LsILJs5vjvuOEAqkQ8FQvU
	 gLrYNSPvjt6oaJ/UBDr1u2EQDOfchI8LocG6Phceb99ntKnKQD61ehFSxjCmc8DcADku6
	 ScNVNwbtm2H+mrkBP8q8Dh2IZZlFn3UccirknGS1tbtt/rY12eMzWKOmJL0TtKobnuWUH
	 suB5C+QTXvfB1sh8Xg63nEt2Jzm5lEQcxEgdTvwDgSExS+D0VTFxiX7LqyRXkPKFX64Bc
	 WZrU5fDn4ClKo5c9VHlpl3LMTAVTRN3VZpl14WRhpS74K3e3Bzh/6rSz7gq27tv68vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JapIedT9;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30046606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30046606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JapIedT9
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso2783a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796918026; x=1797522826; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
        b=JapIedT9eu/6y75JOKqA4FcCdxzceLnrf6Ci+5ruff7kgYUklt5dSCJJzZuCs6R4Ty
         /2yrXPad2P3zvTi3FvIT+arqIrZXCr4hEQyioKvqFMtQ63DlYzO+nRjOLgbyH6Tx8Ni1
         v6WTE5/qaL+tt3bDJA+1qfShIeUn75pY7LMbR2ji5WZP5kZJtfn4c/d9syTJaW4x8VoC
         qaOX0hF8205/ErAqxT4JYXAU0kTtFLKRR0hAF/sHEt2T/pMlcLHDpgk3lBzx/9iIbBCA
         52JfobYGokOhNzDpsV/u3c3msMbEP89xrNbb8yMt7jv0F5fJJmZGINSYyDZ3pkVivfVv
         z0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918026; x=1797522826;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
        b=IIE9UMJVEkWQYJmSuCI8Ljq527S+0Jlq4C4bXk8Vu39ZfW+28dkOkwHFAnVCEC1X1A
         NX7BEDh/Nouqs/r7qVY8whTLOsl3lMaAciYc7Ki+fS7g0k0K8/o3vJI1al0YF9WS4QUZ
         2BpHTzaBXtsdVIbGfhYFhT8oM9hDJV6TzJhKoSFer9KXodYFbNWZhdEAVl+7ztVCQm28
         tquJagKueTs/yFgfzPJaFT6loj8adkwBY5JgUgIcLeGIpoHHqntoPqpkS7TkkIdfM5Mf
         EHN4d6BLV4fuJzcCkEFjuvuWfGnR/9iMPvn331BNeZz42i84M509eDXkekRhDjxu4W/A
         r1LA==
X-Forwarded-Encrypted: i=1; AL+hErFUjDcZm6Lf8+Eux0dtv/1E3oCu8XRPOKe75MiSzElBqCmNyWrrWKGuXmAUh7BhhFCvgrYARTTVrYF2JLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG02n6oTpK9Z/qzhnioUYkICCN7kxxA/EJ2JcWh9PcQMJtN51he
	IQwA66g9o/NVw1G5/4sT3QOvDrBgIo5YpSpEyXFQKkgtxUafGTBG/N4DpMJCaRb9n1c=
X-Gm-Gg: AZFdTZc1P4Uzfc60ab4YqCYRYadE0eO+sV0pcCWDpQ342s/VKf5XNwvs6TD0LZFxA81
	lhC5OuCeoruS5JhfVqmuNv8XuQ4I+97E4M6hTVMZCkpdkFdLTyFe992ed1xS+hOoNKae55wDxgJ
	fz3RyM/++ZAW441op9aTrXjRhZB0FpR2vhSjYMi5ivbHerHZwe6l0RCHd3wLZAxFv7Dl33jdnDz
	XQXHHXcqDzYc3QHP9LWcKBb1RdHQvM9/7xpseV/YF4FHLavNYCrD0w58JKCG32h1rJoj/nGOO3y
	D7mG5T2f6k34UvBfV0VF+fLVfyo6l13whhgQgJ9r9eg4g5l3g33btRiJ6LnOhrlXqBZr7WuOw+Y
	pSVpQYhoaDxW4yq96WDR69XeJt7uVxF4Dko+7KKBVsx9Tndve30UhxGwQV1bvVUuTXoVlGOh2pF
	cgELGdzvRA+pjMF68fT5z7z8pWl/apEgqVbcOX0GPqn4+jHadD9dVat3BGeiTYvTXit6+WX3b/N
	bsZrnQswM/bVkpNpUxxV3Sm23Um73lSrinM5pbGdy6k0Zcdc/dp/POV1MbRTudjbhyWlcrnsJAb
	iljxYhsWwfF1kzyU4w38hYraE64h4WAx
X-Received: by 2002:a17:90b:394c:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b86f370315mr5954530a91.9.1796918026420;
        Thu, 10 Dec 2026 07:53:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357b68sm4596480a91.6.2026.12.10.07.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:53:45 -0800 (PST)
Date: Thu, 10 Dec 2026 09:53:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: "Rob Herring (Arm)" <robh@kernel.org>, devicetree@vger.kernel.org,
	m-chawdhry@ti.com, linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com,
	Bjorn Andersson <andersson@kernel.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com,
	goledhruva@gmail.com
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert
 to DT schema
Message-ID: <axrLBxGFoF-rYBc6@p14s>
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com>
 <179449169755.340135.1858110679427620923.robh@kernel.org>
 <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 02:12:42AM +0530, Bhargav Joshi wrote:
> On Thu, Nov 12, 2026 at 7:25 PM Rob Herring (Arm) <robh@kernel.org> wrote:
> >
> >
> > On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > > Convert TI Keystone DSP remoteproc binding from legacy text format to DT
> > > schema. No functional changes are introduced during conversion.
> > >
> > > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > > ---
> > > Changes in v2:
> > > - Removed unnecessary refferences.
> > > - Rebased to latest mainline.
> > > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1-41f7f078b44e@gmail.com
> > > ---
> > >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------------------
> > >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 ++++++++++++++
> > >  2 files changed, 126 insertions(+), 182 deletions(-)
> > >
> >
> > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> >
> Hi,
> Gentle ping on this patch, Rob has already reviewed the patch. I just wanted to
> check if this is good to merge.
>

It no longer applies to rproc-next due to this commit:

210278ab8b94 dt-bindings: reset: Convert the ti,syscon-reset binding to DT schema

Please rebase and I'll pick up your patch.
 
> thanks,
> bhargav
