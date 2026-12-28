Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798496187;
	b=r9rOpinrdFwBGqR7W1cQxFQPWNwwnTJJxSCfMc/6eDThyIV0+JZKrjfBmmxvRvy+v8fw
	 llPvBiBtfnFxfohelcHGp7RwBLzEf1EBhSErHgRtz3EJFO+um/DeKqAKNwzmWZXrXwQhl
	 KYSoEjEmOP487SFGw+W7xdQ0GOdMvpcyChT/koHID2m8mVwjkfNUaItQ/dwIErbIl2pE0
	 XlZYeaCc7Ya1VkDvGMHtZBawSwIq8owsxHUSx19un3PWYx4MU8vb5voU2UdF30w0racN9
	 qak7sP5yve2vnYRgp1MTS/Szm6PzP3v2smPGElazJL+AKzOSJu0QI36CoyHSOJOCOOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
	b=wg761ddAXXrrse89g2aZ/HasEjbohtrsnAV6CxuwdT2BzF8q7O0VjVgLAYWR+It7yhV8
	 gUog6gtqDEnoQ74MXahvY3WUF4Hiw0fkGfDc1B5cmd7FwjpHI3xvWG6LlG609paZ6JL7J
	 2c3wIj33ScsaEW1XrBDDRt4JKtRRfgZdhmX1ke3llCTh+bLYwY5OUixE3OO+llkxbRLZ0
	 1RFVtm9sD6f/kOJobgLyQUT7YRgtHgRznkqoMgOMuQa3YkVlTEpTsibNul9UFeagHd2f8
	 /m/mTlvvedkCetjhhpgflm62eEI688yicGo6lVOav2rAX4lE98YMZGR3Bv7VTzpBmLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lvX9YvNx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3025606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3025606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lvX9YvNx
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b8f0a24ec2so56672787b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798496186; cv=none;
        d=google.com; s=arc-20260327;
        b=OJaHzz25y9b8eMzHLgCV1kMagPxBF7fNU3xFrVn/lkpJx4OOpkn3maiQRBWd6saPLo
         xbRjmBUKA3CN3aSOJDkKVpOpaIWVo5ecMoZ7RsZUFw+gqxQKpKwxA6ombFfYNRyzzMa5
         RB8hsymPeCsYZ/x00EvQYD3R2nb9KBB2w5KwZCYp/8eNpvNsbO0jZ04U+ZRv2RBxpWL/
         WMo8ShD2ZhO1TIer7uYIneFuur6LjeVAwlbprHZZ8UfgtyYArpabLt2h4EJaG2ZM59Qn
         daDobFRxyMssl1MO6v8g0H9GUoDUMKWAA0YeGC6LPiwKonB9QpBtREYHlWap4XQ8sF6y
         Muzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        fh=kuMjGrMLlhlfpWMywechInDb6F3LMDDPMnsW1t3KQuM=;
        b=SsBwdYchhrj0Raiq6MIkGOmFJWhEewL7re2sR0YYzsaDHquext9jvf3eRSC5ducynW
         fHg+4ES+Ze0kcAn8zJk6b7gB/eA4O6Yl3Y+BiTypUk1XSx8Yf7W4oBVStVJ9XsJFoiyd
         FXW/PCZ3eoHTcqoqZnWMmp9KGlgxIDigSSeJFi5yg/CCn2ikZZ0+V7V+Bae6KbPKuplo
         09uz0N0s0jL+TJIyBdNNZwnscYm1JZCyXjNAq1mLxmBicA/RA+TrzDqm3QHJiSMS7hne
         vpizKe3u59yoc4blPm2aD34qrLIdHB8lspjeWfyzOH0QfhzC4Q5m4+xLFHYQFoXCxVe6
         /rmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798496186; x=1799100986; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=lvX9YvNxqrhY6su61sjyeFrGRsqtT9QdqanAt7DgHxEN10/0sXdzHX+8OXzGPtm4D/
         jiDVuPka3OFTzjXTWF5qSVNEfET/aS/Jl9x7/0kWw4uRBOBV3+tkYBrZnNZ4iKb1/7Uk
         OH5O/kYxb7Btj5W+VuIRp4V1tvM+ZIELfbXXpMav9Ci/9eH26ukyBcuiDxSduD9F5H3c
         7pxTjXSMuZQT7JQXytouLtcVzfnh5hu/bWefvc0BzRV1dIabo455BlQHxn3FrcqxvnlV
         rMwpWNiOmDXyQfuNv1AHGlJZ1yqeZCtXoGRBhxfMoCv283SZUuLzt/f6sPqEGxqzUEJa
         CpAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496186; x=1799100986;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=tH5HVxyvq2O+tDw+9kGxQFZ2psN4BfYRt2W+ooSKu9IG5vMplc/uM9n1bVm0WmCIzd
         sOmnkX5jSTfuFAV01g0PZB1Az3RTt//qArsfj42ako0ls8w4BUNoOOAILwPM7zBSR6N7
         n/f0j0EYRFg7PXcx3UhNwDeUBFGNYJn/AazOWCNbut1xAodxEWX73dY5ALESX5pHVeM5
         fd7dy23lywjE3vuVtXBlrq5WwYraWr4IKtLXW8zEGP6VhN4HdEXu/6/0LyYvxgT5Ygga
         YKV8sDDWQjzZtQKdmjSxDkIWUwl7Xmwus0XKV9rmfJG9RqFBl2N5mNranbM4ZUbRdEzj
         q7/w==
X-Forwarded-Encrypted: i=1; AL+hErH70qRCOCgEF0fNVL6Wi7bdIE3fATNmD3+yMh1yCFHEYCWSGLBh5/fqjqdps+t0dOjerxl1tXpZ9lehSks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi8KgthF/jZAyyQwXTyl95fUQNGJyWCGd5IaqhxpriUG/2IGmU
	5C8uCQHmmPd33s0GXzk1OicSvp1QUDHEuov+8Jd5hckcfpxYshi3uSKJssmSX4BlJuff+t9R620
	K+H0+n+mlm3Lx8rePf5lIHdS6qTvR4hMtvFLqwW8m
X-Gm-Gg: AZFdTZcCDiLUJDsZc4d6kYMoAJw9OGXZT+QA+K+hk7sk7IE1oZh8+pQr/V3nfuMWgll
	yk+0IoJj0IunV5gAfqBKkhmxcjMaxRKGWgpHl766BncCZD44r9yfAtNYnOrj13Lq4379DWCaIY2
	54E9a8bObfOY1tXbWEE4jqvZLM+cje3ee3TgZ7dVswv/CEHBXVn/llmh+WsDUUds+NgpJfRyidT
	4VvHARfSivquh5ssuhYQzkAni+ElObmPhXilPQHe98+ss8/fMDJZ8aFfwBEyagXRX4Ohv0reQ3L
	4Q8gFEXmXDeIfeJPe/Q4Oz+bqbTU82j0daoqV+DtyIJzig67BU8lO7g5/hKUbGcZ5kVljZgb1VE
	p4AsEyP2EDM1Q9yuqlO/ZK1P2SJrZs6e/ONS/Ibn9CnKi/BlD0X4puJNG1KNElvsJKMgTQfXF1/
	x9lUWsOW+u6f00S/WpirYUIfVQSHwP39jCyQl5qrAaXh1/CHAbSFMqqv3i2pXtMn0DmANc9PbcT
	E6OLKvNQLXvB5EQ5EoLt7hP0WQZtOTDugTySDnngNFZ0l5O23CSXJpGCfY3jLqJz8+tXWQ96gTO
	FImwYpIMjALf1j8iAyE+YXXUZQP6sowgwTeqpasPkIbPAPSueuLfPczF14hBKSzLPMkIffsqpC/
	jSaphwAbSYRxTuzJHnvwgdpYqmgBg7E4gtioKEtxNgcDhSFbuuiCG
X-Received: by 2002:a05:690c:a846:10b0:8b7:f43a:ccc2 with SMTP id
 00721157ae682-8b9192ba92fmr32930707b3.43.1798496185796; Mon, 28 Dec 2026
 14:16:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222221535.3685834-1-julius@bairaktaris.de>
 <20261222221535.3685834-4-julius@bairaktaris.de> <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
In-Reply-To: <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:15:48 +0100
X-Gm-Features: Aa3M54qX3FULedW3H2tLTzwLEoQIG8nq-mwgurYjP_ZQlSDSy4-Wk7rlfcxGXfE
Message-ID: <CAC1t37KUYG9e1Vw+XYVASyWcXLXCo0-Rv41aKzPMWVGMGq_zmQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only
 for a legacy rate in the AQL estimate
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, jjohnson@kernel.org, 
	baochen.qiang@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
	nbd@nbd.name, toke@toke.dk, toke@redhat.com, ath11k@lists.infradead.org, 
	ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 2026-12-28 at 22:26 +0100, Johannes Berg wrote:
> That now fills stat->band with a random band that happens to match the
> rate?!

The airtime of a legacy rate is the same in every band, so it doesn't
matter which one is picked. stat is only used for this estimate.

> This isn't even the first patch I see that tries to look up things this
> way, I think that whole story needs some thinking, not just throwing an
> LLM at generating code.

I can also pass ri->legacy straight to
ieee80211_calc_legacy_rate_duration(), then no band is needed. CCK is
just 1, 2, 5.5 and 11 Mbit/s.

Which link the rate came from is a separate problem, no driver with AQL
reports it.


Julius
