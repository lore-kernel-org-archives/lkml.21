Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322860;
	b=a9s/HofEmqWD8dGfsFZ1iBnLrPQ/HVJ/vLM4QQl7X12QGnxQTS8DUpaQfRKLyBq4SEdk
	 mRJDbxUHHdRs3wpCb7d+ZIGnj0VAkENhXlobprSK5e13DSKF3mFwSNfl0c0LI6k+NW/yW
	 9kSnpIisXweYfQUeIbXBKAu8Ji8w2DZOqXx9sNlFXRPDwXZecezJBpW9YqFqklDUe6Bfz
	 HT9ozKWUQ9p991LVWe+S72+3Q8xVpHdtzInoxq7m4RTZ/DuohSSWEuO1pdh8hcOds7pHs
	 VZtt70RSVSyUgnAHCdqdVbAVtFw22W0dardYsoieFw4qE2R5BBZFp8W4AxWY1/GMSpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
	b=S90OXWvdm6lBEt1Eq8iHVvVtNQWbwcPFTxd+mzWELhxDwAqtNjwc5f0vhIRcQ9iVtJ3b
	 Sq4y/yWvzrErAyTGtoV7LozZItDUR/XMtXyS703dAMbvGKnULn8gblrnd4ecj2C8o4LcP
	 atFvuDG8YEx9tnVUahtWHDLOy4eiFtuQ/QvZLfdE1Nb9Kw6A7PiOHApphv4TPpqJoQgs0
	 l9HnKtNfbpLPszvn0nTh0bgNCYbR7vc7WzX9MDb5uniXGiNvEfQdQ0mr2uVwpx30sFWme
	 BrlUVVRLzD1oLTBTdoRxs45PiSeuUeKJsM52on/UkzDJYg93StgkOvBNJiKM1MHmVhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjk337EW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615C6606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615C6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjk337EW
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b7aac1211so163237eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:21:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322859; cv=none;
        d=google.com; s=arc-20260327;
        b=Ch5zhP3NSTKW6E0E11IXi6akxfdRt+cQ0zWCG4vovI0NVSTjP0a/ckAeoUpGtlf8Op
         rYaJjEslmhL1i97KLjYbWn4FUnLOYvk8jaA2RgOniu05DLervNTjb0IoGftRfpuBELuY
         b19UHljt4V/wM+n05YLbo3Dd56duI+BFIeTh3l+KeFThC1U41SMPSrC7ps+cVakmLmvw
         np+Tv8AMsVHsKi3FYuGKVMi9Jj/ru7UwjrywoA+JQLm1cHw54jrM4MlZL8etC2GJk1SW
         x9m1KP8TpOqBhrmggj81VRykt0POy/lNiKuU0ksnj8aeug/Xo2PQp7SdTd+yyicSYbE9
         gCxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        fh=q8yJ48JxhmHeR8taJDmqOMemZgw/8D32THXkB+7KYb0=;
        b=AZv0eHa+CfzndIIVhTNH4730jS14V9CUIXa5eB+AwwfE77KsVIJrBSkBNHpygdmkt9
         zehze4sNLP4wFg29zYyTkTvHI1xdUFo8eNLUm8fGidgPvih2vRh+wEt38+sJBXpGrYEg
         dXdVaBSr+GS2BE3hKgeXL5DUQUYIgSr8dEdpyJZkRWSoRpItUEfG124fW5LyYx6CI960
         MPYHmDnSqj5q8+EH0vrSLViWTS+15UOcNQ+SwR8T25AyTSEGkoW0Ilncjf44+IaFsBVO
         MQ2JMXVCV4d0Q3e+7bo8nK8xIBXRR5EsqfHs7qEhp6gtDApPKkfaE0COyQtuTk5wT3ir
         Tzkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322859; x=1797927659; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        b=Rjk337EW2gtR8UMgHKJTYWEwFaDmwrphpZsoKwTpVixelQY0Vmhah6rbNn54HiEvTj
         DPlOJU1LtO/bu56ay8l4+HhrtoNsosOFFTRYOg6wfZbnls7jIL4Lv9hU9Qt2c/K9vZlv
         MatXknHne4e+vLhUNZa/wDoW+L4yYW5fNboSKM3cR6zH4dBzoamerzvjb9b3q1Tuga8C
         2ZsCBdbKJSfdX2Ad6t3yDQsF7QyIZXyBfxWtRA6qKz3LNPonontZbsUGqVFZeiJhEzcL
         YazO3S0V0G1ClrssIk+pNOLfJ5inVtSsnfgxRnHpHW1uL6FRLJ/eNF0WlI8W8fPT/UiR
         VWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322859; x=1797927659;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        b=sm5TWkYceb92hggyvhVyYhXsy2sa50p0Ls8yBhen4vuGZVJI6VyIHTDiec/GpF2u7s
         oX3chwehtLVj0/FYGdeJGlq3G0pEdD0yW3rHPH0fpsZSkwVtQT8rTcN83y81RE+wNc3x
         E5HkkdjAVj4coI4fWFQhwee01UPmrDsNw6cvttyD92Kds5v9XCc16wp0hCZENALBXJZi
         LXcY2knBctsGM3Ml9NB2IKJkXefdFBRAiiZSwydVs3Q2ipiurGfc2sNxVGWgAdSRVU2s
         4OeHrLNm0oHao5IIpJD0TROy7JaPOpDUbcUgfHBzMP4ulyHkDFzEuNZ/ySkSJEybGDwQ
         V0zA==
X-Forwarded-Encrypted: i=1; AL+hErFyCjWIGhA/P143BCBUZ5cCSpTA8fptMVadIZ3A6nohj3zeuFU5RSfcgT6uAq/JcOuBQK8+tnieICh4sfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DZu9GCmPlDRiOvF5IzhbiNJ/dYBswklTmBdquvQmFt4VHXupK
	7zsZLMJTsG14DwvS7+Sa4uHV3E9ORsc5P3RJU8C2n9fhrKz7GFKLoQWkDlVOeYR2Jx7HnJZ+MUF
	LIFdbnd2loEV2AmbRbKVYd5oGieGzBJs=
X-Gm-Gg: AZFdTZcwxG02QWrF6i8jos9X3z3IscRTMwJh6IocabmfJ5k+IygKR1rvX5h2nxurSkL
	6xhnqUda+MAwf7JLokRQHRRqnAclzA5gNDCyu4rPsk1vEAD4Qdx6B0ldNQrww19lVpYyi44tY2F
	fUMxp0rsGSLOYmh5yNHv6e3lE1bNhZpRGTSHXymj4Q3yF1wb4txjyMgEzCAeRGGBTzXfvFZ9SWw
	/Hg2vF+x4SQ7KSJKx8X+vIKVDBjmmI3mFYCLnWk8lztwi/t6SplW6N5bLgBy4dpu3WDC5sdwaeL
	cB4VRo0ObKRERqn4h12rrXV8nA1m3xY4317WiUcRBCKzLovoB2X7MSH19wM56Y9ETFfRv6tJmTp
	3RYLHl9B+bYEH6VTanWHYtOBGSCSZgp6cSJ0Dh67kzXA5FUkQp9TzFMikQWTx8jzf67cUiIduLS
	vQ1jbxbesOmLgIlV3+MsUo8X1Mu52027hcr4yNuyU7Z2iJIGz9nPP/q+9pxY+4GSt79ZhUeklXD
	0teYDPrvdBvzKc/0YcGW/Q=
X-Received: by 2002:a05:6820:2915:b0:71a:f794:49cd with SMTP id
 006d021491bc7-71c623d86aamr7748052eaf.65.1797322859397; Tue, 15 Dec 2026
 00:20:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234108.29596-1-dennylin0707@gmail.com>
 <20261210234108.29596-2-dennylin0707@gmail.com> <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
In-Reply-To: <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 00:20:48 -0800
X-Gm-Features: Aa3M54pAmhdY6DH01EBQ7qUP4JDnxXWps_cpAH-z6yBC_VyRJAYxiRoz_K9vj5U
Message-ID: <CAGEkeHdgbtk=9MnHTBEJgDH9cDyJtzPsy0RQoLJ8DPyrFLWdZg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] filelock: don't hand out a delegation that was
 just recalled
To: Jeff Layton <jlayton@kernel.org>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, mjguzik@gmail.com, dai.ngo@oracle.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 4:54 AM Jeff Layton <jlayton@kernel.org> wrote:
> The more I think about this, the more I think we need to unify the
> bloom filters. Would you be amenable to lifting the bloom filter code
> out of nfsd and into the filelock code?

Yes, v5 does that:
https://lore.kernel.org/all/20261215081231.96219-1-dennylin0707@gmail.com/

Thanks,
Hungyu
