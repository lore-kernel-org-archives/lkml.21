Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796649489;
	b=QXP5VvoUXzCQHjma1gLzjlLOMzQmkkklHqsyb4ZibNt8uA7MTP8OtnVh78Pb8DaZ87QX
	 BjgBSWpUA9NeETpodFe96Odx4fy6eDanruV4Wx5E1VKjDlnJRX1ZrtXzoDX5kL5MM5+ds
	 xiVlZxUiablI4sFcw4HUJZjNhy6cDafz7/VPPHRzIOZqDIuPotyC54zFxtTntRo3gRFJd
	 7ngdxBAL+lzoqpiDdsn/Q8YSztSdB8+/bAMrxEoZZ3/uAyFPCPrWIfc4ACr5CdJP0fz7d
	 ILDFbRG3Ao4u1u//90ogtycHIJuFTh0hgUJVg66r//HEK0NlQ8NL5Fsoek2s7tXhzjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
	b=4OEjnjWhKk6SPNx4TL3Snm6O2MIf6jXWF0j8Q+DLeNV2ufKYhD9jE2p13yOxrCEPIxbq
	 3CRn3szMIB1nyS7oywPIKwueaOunqoav9nQOT4MoJrfk41dd5cCmn1Jb0voMMhJ3XL6JW
	 YYQycXoETZNkE1gvXS11q8EP6E8wfkH9wmhogkiRAHeNhuzT0Zgll+leZNYdRA1gOmNUV
	 q9Qi0Pkmp/2n+fGEhsPfE3HrNSBAf5TqabYRWaHwyf+vp5xx3b5iDRaWcVR+0Tbaw9HFs
	 DI6u42tjvQa1Hx6AKTaKuOyecqIB86hZBjc5X8OayRglUfLeTmel/30+hMrpqKRit4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAEg6DfB;
	arc=fail smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4BF606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAEg6DfB
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so22990211fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:18:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649487; cv=none;
        d=google.com; s=arc-20260327;
        b=sPXHdNbbsus42U95ftG8Ozcj+kEjf0dF67CdhPtFsurX18f4SFhWDqNLZCQboJekQe
         IUmsP2tyJGbiBj/jUdH6IHeXJLRw4BfUusq8qItEDDeo3M3H/sUAi1e9jKqUjp21/O8O
         DH2Jho1eljgcYCLI1hJKNOCG3SCyQqTcH1yRLOFLlBYspL7eQ3LgUZf21/VOYdxIc5Yk
         8aviVl1i0xqhICmdJkwHVP/t5wf0rNEAjnobz04ZHwLsa/UqbbhRfo2Rgry2f7Twv6Wr
         SMDoA5xaOG+XxZFAjgTL7k0Pwb++CitzC3hTuoemsmQcCVbVatbI5WcgkcnfPzdUtW49
         2ndA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        fh=3EptEjjFs9UcwkF80zBrLYUtzC5oCbhmLbIf8ryWZcc=;
        b=TekTcxjsGf1YLJvgvCYp6d0Z15/Jwxenq4RIFUQAcU/DiI53tTMv3DvT2scopjN3ud
         VbnpWcBVXg/LG6uO760DUq6TfTDX22JhFMo7mOJFhWPb0LRQgRz3buQQc4vhDTolbzxN
         e3ibPjWO5hybLYbO5WeyB3PMtPSd6ZvCX9Mgk/boFrwhBmZNWD/czrUn022WGf8/+Yxq
         cjQHQEvWCWla8V3kBwP13K0SC16mgBTahWsjrvS9zWmQqiLK4U4rhtiN5ThXwRCRdLNV
         Q+m/eA7qDGjUK6qWdAQBeP4+hPDVTO8gv+18ly9aQoj1N3RcvOCpoDLA9J8NUq6Re3yX
         DONA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649487; x=1797254287; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        b=bAEg6DfBJmZVk4gC54FlCvOZvlsMHMmOCbCUuMWdqEnL1xmqDHIztDZgke/DhFJuuU
         iWZpHV/yLQbcUKuUa9vnKsgiT+I3kYCWI47BZCD3msUwGAVV/htMuRzn/UP1ceq4ue5T
         o/TnKIB2dvAtA+OwoHW7+zBUbrbGbK2beAaGmqa3vW57MwHlT+F+zba6Zqcz8OH9EuPi
         6/AydL82XFxkvaU0CTmA/H4o6n8DSA55XJ03DVmEilYRoXeEqgJAh3QkNjuxOXtjMeDP
         im4vqBWN3dQF4gEed9OmWypmcrNm6+fzG4ltfOCARz4H/o0jeNV1WEOOa4zEoUOr5bmB
         ZNNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649487; x=1797254287;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        b=QO2tt5qNW7kB2nhsVUWc/O3WLEI0Fy14hZuye3gbbf5+J5xnv4qha1MFruiO58Ybgl
         yLt3V+yn91I5ScqqtIgrY/zNhGN/1yMFIGbcrFuHlYg1yEHjop494vkIb1ZQPb5UohLx
         +zHywMRETlxS11s9rWI7UN5zZfI9d5N8MAYOjb2nyIiRVgisiC1tbeoE838i1ZEKg3uN
         TQfcwx/YqO9bo9tQIC7RWNIQ8y0RrGYUbEtBR2OizVvNiuZ//9EqTRU1zBQcBP89wanG
         uS3CVE4FYos7U7BWAYwNUd81NWnRABDWQanVjbWRj6eU5Exxb8CXC7ZkUCX07HE3yPZA
         xZMw==
X-Forwarded-Encrypted: i=1; AL+hErHj4zZtNQ4Jzv3NvjBeHiGL3bfeRay6TslK6m3ccsJp3fFh0yAwXPk2RAjqkSK0u/UyMCK1ZK/sErl1zU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjH5WLZC2ZknPalhyeIO7hYxl7MUYU3U7bDBS7z+c/JeKfKWCO
	Ycakkye2cixfV0NlpnWalR1Q9jvXAo5h0pCTG+WJ/Zx7PwaAAcAwRc6zo4YQCvSe0PYiOb2LMOb
	b0t8vUPsfqOf9z9LEuTqNNEgYYazSTZY3Ox6VhNY=
X-Gm-Gg: AZFdTZf5HVnD2VWzYUTF5/1gIzI+rzF2jvTBdpWuRYqg0cM5W7Be+otw1+DlbDjrMO9
	gYq/XKJTM6pFAAaqh4VNLjwUgu7w/lTIfbOcEKJOllrsh6hbt/SE45Q1WwkusFBOVub5V/s3nKu
	FlhlDMGJGO267R4rQq0uTvB/R88IlmvfAnplePjZlx+k0JLHsTVHlNM4fMyL8w7c0+pppDgO69o
	Oq8zS6cAuqPnz2jQpU3gnthQzHrIG1bHGYNyHYu8TPf5/ifNUgvqDF+D8cPR0x8W4MJW5p5OBVA
	J7qMP3zcwlUTvkEDrAeu1XngsV1gjcWQWAGFdNwtPTVp4xbTpP8hHITu5n0JwrWsiYUDOgnlX29
	A6wrAqYtEQgl+t4vM969K7Z/qedhGv0cxUh9/EXZaEIxr3MsrJaQQzoO+nngrRe3cZkvCI86eQV
	CureMDUCgswCz6JIa2IglZc9aKRd5y9ymmoFloNw==
X-Received: by 2002:a05:651c:111b:b0:3a6:636b:63c5 with SMTP id
 38308e7fff4ca-3b00445caefmr19888681fa.16.1796649486894; Mon, 07 Dec 2026
 05:18:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 08:18:05 -0500
In-Reply-To: <axafvRaD8vIEnxzP@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com> <axafvRaD8vIEnxzP@ashevche-desk.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 08:18:05 -0500
X-Gm-Features: Aa3M54oNXZBUwqKQpGZPpmzm21-dLlpIlVLyoKbctejnNgYkp_Hw2yleQhpnQx8
Message-ID: <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Andy Shevchenko <andriy.shevchenko@intel.com>, robertijtsma@gmail.com, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
> > +struct tcs3430_scale_spec {
> > +	int max_scale_int;
> > +	int max_scale_nano;
> > +};
>
> Useless. Just use 2D int array directly.

Will do in v6.

> > +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> > +						     prev_time, val2,
> > +						     &new_gain, &gain_in_range);
> > +	if (ret)
> > +		return ret;
> > +	if (!gain_in_range)
> > +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>
> Why is it not a problem? new_gain is still supplied below...

When the ideal gain needed to keep the scale constant at a longer
integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
sets gain_in_range = false and clamps new_gain to the minimum supported
hardware gain (1x) so the integration-time change still succeeds without
saturating. I'll add a brief comment and clarify the dev_dbg() message in
v6 (and move 'i' into the for-loop header in probe).

Best regards,
Robert
