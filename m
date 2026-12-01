Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097380;
	b=slu6LTAbTtHDikaMCPbvwVGzgi5ikqp/zu4aE+Bxoqew7zo59Nhy7RB5S9rGtKUP+o2O
	 EOAVWX90RJYisKXDeQO6QZEACMTP5diDE9OZde4Erz21QqHUH3Yez8O2SI+OKXfNlfvFk
	 lRmg0kVcthK4nzm8GRI28hWXiOy/g8LaH90U5o4e6I0ps0y719/DUCNybWYOlw0JVuQ2x
	 bFgpALlbRpZgJVgrkQxRG+WsuQmgwf7SF03zs42yEWfDpwqMtbhjUSvsery6KWIwe3kbp
	 pixP8wi7Fc9DFrhGC3r5KUQVMvnksrDRp5aUT9oRFZEcJFD5UCDw862fbNTTJHQ/KFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rj4iL4m6WaEX0TfsgFHCGG/m7Q33mPmfnAsog3dby7g=;
	b=Rp5fxuxSTH+nuquzAvYndM9plv1LxooKHXXBn/Wkx/Wm27bsMHYLEOJ41I7oGYi6QvEJ
	 2RfgL3lyTD3SpfFNp5WOQk8I74wZUKB7I/yjUn4zPbmAlsJX1V+f2gc/j8vozFDa6JSSa
	 u/kXDCLtXrimES3LWYlt6nLQX9LlgH2vXRn8f1NohXAFacEX1K2xZde1ZfFYYeL1U9fy0
	 C1nofhyHVit+XbJDyJvN7+fEsDtRqb+WfppAEVIQUh6OtQtYR7jrv9nk5kMU74l/cbny5
	 bOtBd3d+Ai7EzoxG6EhR1oQyEiPmvfz6QGK8d70N78TIi88hobnlsQECwKG8wpBsbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWGNONUw;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D67B606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D67B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWGNONUw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso15524963eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097379; x=1796702179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rj4iL4m6WaEX0TfsgFHCGG/m7Q33mPmfnAsog3dby7g=;
        b=vWGNONUw1k40Hjn1v3/vBvtC12unjCbFOXKbtuJFtFiE/v7r9NaTBBYAW7FAuE8kdB
         lBYtoNRdQh5D3irImtpO5RMyyc+Uq1FTA2Ji3dvdjB1606kqH97RBhrUUNHsGPgyM1ru
         aGDrqMlMDLjHNA9tOp7wYQ1R9eKA7oqT7BdebyrOy/rQ6EUiMVRpGXuh1zBNuawiWHis
         mTAF7qCjf4lmN60COET7A5OQ9Ug50MWC7GaNfjX0e1waJHRexzRyL1uZICkrp/mQe8FB
         mG4gIPtsYOiWmZzoLAwVRBUTVqxIPq3ukCTVvSTV11Hn02SADx5EtSO1ZNngg8n2zQm+
         +wXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097379; x=1796702179;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rj4iL4m6WaEX0TfsgFHCGG/m7Q33mPmfnAsog3dby7g=;
        b=yDB8LiznKCOH1kaF+cAZPmTQ+VK/0SE/b9wKmanfZfAc9Ev0ADDzFmy+arxP0Jasri
         ixbO1B4aae+FspWMe5ICOSCoLz9Bl4k9RIJOt8ImsJSbLji1sRqDiwBm//sz0eeX9+rV
         gnZBz0/g4+PV0Xl66YUZ5urRLgOTBn4cc05qF9hsI9gf9WuQ+9TXr97ann41xLqSU2sJ
         3XDa4AeL10vryyEco+XKCVdN6/vHYR1U67NUT8leF52GJ86wYPErKIiiwM1NO3cPaub2
         sGhuPguXplWv/fQt6kBz2RfktwEajRQyVzHT5HEgVfURdvHJquPDIsbApJ4LzS5RrgVm
         iZ/w==
X-Forwarded-Encrypted: i=1; AL+hErEuis8qglO+RAvSBYANRqzHrDKZ4dODW1l0xQZJAsCfz9YBCIEdRLZlcHc2MBkr+OLZU0hXtk4HHJQE4Zc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ATPcvbSPHSdpQ1r1mY9xnIPkRp3aIITVhRZRQj4mnXe6S2XR0
	XK6WsSMYOZ9cjoIygfghr2DPQmzTxCfI3ts8TGo6P1R4jeK6SFV3ge/0CXM6ag==
X-Gm-Gg: AZFdTZfFvhkwuRO0gpc+qAxm06bfv0LTXKJgOBazXbuxI/KX2qPoT0AqUL6IQwGozSo
	5BKnvKk1wyLEfKypKdefmbwn3oxLcfkIBckbdhPbNLkOJI8igJ+MUHNjocogqj7N/cpACMBsa1C
	W6Ay7znCby4HaCpf/YCsSr+OLMMl7vW66jhg4TsTXKVb/0ng05IIui2ECk7z4F41Frl0j987RcB
	+glwSC2sCQjoQDwQZ5hT0R5ln30IWYdBYiRbSLr3daJ9+nIJgADBdSBsWM8hG9aSbtRDw/0VQj4
	X5FfBVQdQcmua7JVRPu9UjF6z53jnOKpY9VuujDDfYAL8kKN87DA6Z2OyBOqNHLsNveNWYU1N46
	ZpqYdDpWfP9shlAMZU1XeMvmbomJP/D0Z91Vg8yr2a0jFM98lfh5GvEojCCVqVwrCW3M2BDk4N3
	epjtmOyswyOgTv3WAShKrPpCA6ua4xauExvTWFpydodm/DuHOnYiQPqrIJjtFNlqGBHF7b1jxqf
	ufN6uWfW2bDcqEE5bZ8ls4dW38ExS98RI50xVJjWlkYlAb0JO8T8zTBmca23LZiO2tLtdZTuZmk
	2BTa9408uVTUFvcO0eqDguLiHvX/WvI8c1XUjhaWyjHu1FsaH63GmUtidgqtssEey+ow43uE
X-Received: by 2002:a05:693c:8210:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-386b0f2fbbamr27919594eec.18.1796097379422;
        Mon, 30 Nov 2026 19:56:19 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm46500319eec.2.2026.11.30.19.56.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:56:19 -0800 (PST)
Message-ID: <24c590d4-96cc-4c8d-ae2d-d6435690d807@gmail.com>
Date: Tue, 1 Dec 2026 12:56:16 +0900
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
Subject: Re: [PATCH v1] docs/ja_JP: translate submitting-patches.rst (patch
 body)
To: Akiyoshi Kurita <weibu@redadmin.org>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261128050834.865751-1-weibu@redadmin.org>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <20261128050834.865751-1-weibu@redadmin.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Sat, 28 Nov 2026 14:08:34 +0900, Akiyoshi Kurita wrote:
> Translate the sections describing the From line, explanation
> body, backtraces in commit messages, and commentary into Japanese.
> 
> Preserve the original patch examples and reStructuredText markup.
> 
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>

Reviewed-by: Akira Yokosawa <akiyks@gmail.com>

See inline comments below for suggestion of changes in the original.

> ---
>  .../ja_JP/process/submitting-patches.rst      | 112 ++++++++++++++++++
>  1 file changed, 112 insertions(+)
> 
> diff --git a/Documentation/translations/ja_JP/process/submitting-patches.rst b/Documentation/translations/ja_JP/process/submitting-patches.rst
> index 49beeee915a1..c98ef4b5b527 100644
> --- a/Documentation/translations/ja_JP/process/submitting-patches.rst
> +++ b/Documentation/translations/ja_JP/process/submitting-patches.rst
> @@ -780,3 +780,115 @@ Linux カーネルに貢献していることを確認できれば、黙示的
>      Subject: [PATCH v2 01/27] x86: fix eflags tracking
>      Subject: [PATCH v2] sub/sys: Condensed patch summary
>      Subject: [PATCH v2 M/N] sub/sys: Condensed patch summary
> +
> +From 行
> +^^^^^^^
> +
> +``from`` 行はメール本文の必ず最初の行に配置し、
> +次の形式で記述します::

In the original doc, there is only one ":".

> +
> +    From: Patch Author <author@example.com>
> +
> +``from`` 行は、恒久的な変更履歴において、誰をパッチの作者として
> +記録するかを指定します。``from`` 行がない場合は、メールヘッダーの
> +``From:`` 行を使用して、変更履歴に記録するパッチの作者を決定します。
> +
> +作者は、``from`` 行と ``SoB`` 行に組織名を追加することで、
> +自身の所属組織や作業のスポンサーを示すことができます。例えば::

Ditto.

And I guess your uses of "::" are the right calls.

Please consider updating the original doc (as an independent patch).

Thanks, Akira

> +
> +    From: Patch Author (Company) <author@example.com>
> +
[...]
