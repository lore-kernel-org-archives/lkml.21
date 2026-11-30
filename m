Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027853;
	b=MVGpFIdI1DQyM+IBGlNm7I6lKbCAq43oSpoMKiRVHo+p/q0BRoDLP1fpcYDrpWFAKQt0
	 HEkPHvex2k5vL83Akm5CtpppUtXUUo2MvUha09BsG1iWQqDcXL8KWc7MGbfct7wr5elpK
	 6OzdsTs8dn8i0hTb3eVefPP+//1WVEI+tpqcVLPVdFYyRVfoIjnnrZfPC8NqQOU2rtyGq
	 zTMDMKrqOVADv33x9OonQPuFFmK1jUurnxhkimgiKL69xyC35CNeCMNBB/8nfwxUWOmeX
	 GubbuyAi59k5GTR7kPr0bmxkzF0q7kOis0I9RP0C04Lq2fPcC3wMmQ99Ver4rPHq//Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
	b=u03oHKYbebGElHX3gPVv7xi4bt63jgtU9NjAAzA5yq4RDG50mfkCdohjNl1tn5F3LAgF
	 AK2k2iFpdhuWvciV6DJNJbG5wBMI0HrVMw90gcSdpnXxRA5NywuYAcQ9m2UTRQ+aI300X
	 2vPQFCXskbP2JsfPWxSxO4NnbB7zX3yN11vYGpSdmw9UfJLbjmoxpwpi/2mfNa5WbgOOW
	 lQCWT+u0tddN4NnwsZk6wfmTxBAzZsfhPhWA85bq0yb55F9TxYBkhXZ6G07cePDQdMHV/
	 5u8qA4nB5C23xMfkGKNK/ajIYbc2U/D/gUyaDiWG//EJFxiPDWEIWXWgxVexkpqymGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XJZARPNG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FD8606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FD8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XJZARPNG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso93422285e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027851; x=1796632651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=XJZARPNGW6PHHU7JWTjL2/ikK0xo+pe8MrLRG2yTt7WZkMGM+A7IaFT0LjZbq88B1h
         W7KOSKiXsEUA2N0xoCSEu6aE2bVAStK69LwQz1HDWGG1MneBUVsTy4fQ4iS/ZF3AfhE1
         AvNgebw7zC0kNj34iAopISo0leo79baEqbu69EL6kAJUCZR5sOK/qrvaf2Ei1qvA1kl5
         YArM9NCfbgohoWV8p5S3wp8/FheYX6iq9jTgZrhj/5l0kNBzvXa8+4ll3I3SriB1xaPC
         R/oWU0dld8EuaQKPJ2n+T2ZRxdZjotG2pkYqtlTPNJgQR17wEhwJojRtDe5MwtNUHmZz
         ifIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027851; x=1796632651;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=pZ35CxSbVrQjj4kLLDSYNuYCdRYao2I1PWdIVD5rsL/Qz3HvNHa9c5lHEMvGTODfET
         ZhqHjEMW/bRlxFD4QAMra3eHr4MOIksW8e+vUAqk6SdZpfFjHxVkTPPwSy6UnohsYhBX
         WNgZEVpyjzYu5R3EhEEjp9c2K4dqZ9gNJk/OGrfmcxP7Sjskh4WMttiRhcgrC7+Tix6C
         MuoMHoB7e+rV10hfv5g/RGXl9m4XFU0Nt+aNeWf3/IeJdbMzhkkTbXHz3KikFje5enir
         J9dzb9zR5Tvi3JS0k4oWY0kAdjwp6fhRQ3nADlZyM2s6NgDW39buw9X3B59iTCn7rR2p
         Dq3A==
X-Forwarded-Encrypted: i=1; AL+hErEa6+zdA1Q56qvN8D/tzMI6dEy9eOnBbQR1gfYbolKCSqSVSKo+x2nHAwyEAu1nT1EP6+GEYL3pxUyuPS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QnlPtxY9Fw1M9Dl6p5MwNngQ/siD0aJe0nCh/dxHIlnQiG2gg
	HqqeSoriF128/zMeNhQ+iggYhRDt96OEnd9ysEmEdYGRm/pae9wwK8NDIOwvIV8bpkQ=
X-Gm-Gg: AZFdTZfBOPULG9ML8ZOj8xhLUqOnqTHUIGJDfRQMiYzjH5krn9i5SP83/Ro2GMwxAob
	SfZautjKPXkXqaLc1XFHPnIEtCK3JhJ6h2LRlEmtTHhTmYppTPVrfxoILNWTnx2ig4ftxMkf5gq
	RbY2V6CxDhCZebVkWt98hViYHks2NffxDDaDY5p8NZvk6iGjJI/Q1bVuUD0jmr35Ch0zq3QUID0
	esh04ulsUwTIbfiJbz6sWejZvSeZFdzU2T4kI1qxQ8/Pb6hx6ALlS1empf79McMmhZex/lngP0U
	8ZKwQI+EqSgg24zN8JrP8NP6j8M5a+ge/Daoa6o0WOnWeDltqKbA3IAIw6PjJM8xbUu3s76mPTW
	7A/r3cxK1zVfDPvyG0dCTdRD0J7+lzSHXOMEYGXf017uwYatOPuZoytNKRfS9NTDdWUibeAml5R
	aBGo3yRrma7RxqNn1KijWPTD4C7V0Wq3gKfpCNj0ka1Qa9x4ZKvJjyNNjfb9r27bJsqoh9HSyGx
	dXl5u9nS3paeMbnKgy/UeKpDeNFSvrEWc5bLowf/SqI9Ix+bBgQeK230C4iVgo9sI2fioo/fx+m
	At8tqYBX9Vi0LNUkoSW9Mybu3OAyp9RB7BNbQP7iJEe5ta3KmvQ=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr749435125e9.9.1796027850962;
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, Ulf Hansson <ulfh@kernel.org>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
References: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
Subject: Re: (subset) [PATCH 0/3] Power: Add power domain for A9
Message-Id: <179602785027.1116420.12436969011085611399.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:30 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Wed, 22 Jul 2026 08:39:30 +0000, Xianwei Zhao wrote:
> Add power controller driver support for Amlogic A9 SoC.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[3/3] arm64: dts: amlogic: a9: Add power domain controller node
      https://git.kernel.org/amlogic/c/c12d57bbfb3b1e15bdf31f1f7eb931251eec1e1e

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

