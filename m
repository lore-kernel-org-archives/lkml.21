Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563628;
	b=y/JxS7IrQrUv48GUN+v23pjQZYjm1AJlc61ffXzLHdHdqP6P5ZNojTn+d+jx5Nki9762
	 kDEFrRi5HZ3IMBE40TWT5635SJCa/Q1Yrgi7xeea+fDMCWc2f+hTThdjVxvkcETHPky/q
	 PyFBSh954plJp/MhWQcb0BdOVhTUH8mopUSyyrwEQ1/aoOmI1q26QZ3NqRvSeQD4Xzcu0
	 S0L/qY/4ISB+9ky2TNe74MDHoq92lrdisvSMD9AOUNEjOxKeR9G2qPHPkvB62x3Qd3q8d
	 kQ9PBGa3apEAkrQ0uT8CmhdFWPJTPNbi0UNDn4Kx3bIEykFgQqFS+zRACKxawOLSLEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
	b=oepdrxlBh98HtSbLh3Uje306VtxzALtmcLe17k2OPDmVXNi/slSxtHO0hxVxV5Nyo2pq
	 Ujt9sziBj9Imf506HpBg4tT42zqEQzAveqjivrUDs9iwjK/FuphNtU93hoBIrQEmB/c8X
	 TuYZUrAfPybt7PLMwFfzjz7SBu6GuLsNrxR0xUk3i9Bgt0OBxpehS/PljoCD+f0Lhbrph
	 6BOaR5fgVsPRDyQQmsff26FdPL1i7QbxeF7H8nsyq1v7dc8Mwu2nvQUj02au5JAZxb1x5
	 mTKubsGA3J1z5e6B9lFexZQpO4QJmhytWRAYJzqzMoF23IT+REPUKPvxP1kLE3DqwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5XHrPrE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AEB606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1AEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5XHrPrE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso60079265e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563626; x=1799168426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
        b=B5XHrPrEtAncGwM4CPxhw7Ap2zB5groxd2Vjt4QalO1iIuBs0UugIhHOD6fjCc+ZVJ
         Ai/ZevtFBTLmK5RJc2Ly3CLufoJfvkyTJiXPgc8vhkn6eqC8mzEjy8EEZQdBcWMUYUwH
         kj4gYrCVi83nIpE5hyp4MofE5jaheOCfxBrQqE9d9pRzMpC5ZGtzU4pK7WzMTHlZ80AI
         VznCvdr8Kx+4BrXDGlrw+e8AKA+h9h3roukCYj4pUPnutoBH/RWRXB38KK6tvawBkS4C
         M3gbPqZsWL701gPKwqVjV1boQkaoEII5Oz86+WfzAPPjG1iNkbPi4jI+j8KHbyDCOdwk
         IF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563626; x=1799168426;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
        b=FBLiJ+lL94+hAE1lLAY3Hzv8+BTu+PxfyQgLcDD3C3XExsaA8r9DcRuXLA5dCCTh5h
         RQEzT+/C7MyoKPOtYupg1Hmt6zgmGN+/JYftslLi8jZaG44OpET7SDLg0Ci+LdWg02zY
         Kwfg7O0pYKWMs4LAeXpTM+/r+XCnGCpX8/hmZpPPWH8THgVAjcqAqAA9eK1oqWpejbwW
         yicj6CeMXudxCGncGiv4jKEA2IzXfP8zRb2nJhgjkCjwx4TKvOjHbQf6k9T8OuUUEVVE
         lZ7SNMmtnyMP9y9vBihE7LhleFrUQUr6KEF8Joy8bR3fLKllMhvikAmyi2dA1y1AskGj
         E1qQ==
X-Forwarded-Encrypted: i=1; AL+hErEqzOGdGLa47MCIlGdN+ZCLnFeb0PXKFQ0FHZRKg944+WKWlmOxFfNvbHsXdGhbka04YV/EwGytnmHswxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEic+UtV7nopDDACHp6PbmZosPLTdyyilQhbNIwvmlOwJa7rSHM
	RwgtL0RcfAhB716+ieUiHp07Rj9ifVjJiT4Ue+7DWO8LgJInymji4ANc
X-Gm-Gg: AZFdTZe3RzhCnietJqBpUaCYjBbjRLOuSL04W6VGm0vbD78gh8x46xbihA0PcG8KbbX
	NKtpZellj1hz9/LcLuoqUJx+95txMMoViE3v3+2YB+FT9J+RsfOYJ9zxfhFLLDGSeh/heUy48sb
	Y1jxXGQGrY9rszsW+4tgThP6v2QK6xIFD8qdBMnqd1eqqmaxqyNfhauszuaw/ZLbPaigxdz1T0/
	Hj4h7H7AeRYPTFdFkuVBK/2vHYxLy6PWxKb3bC3qzeJ34EEbJU/ujVWxCpaV8COVoHEHh06g9tN
	HklZQFjk7KuP4hHvxX+0eT9+EjEfvNLodZ33n82NsHGg2R3fiGMEBzhKO3yULMl4/mFoJHFutDh
	5uGjG2N2JfgyZkhUEAqwDuWsFaGwhtVd38YcEMv0Gz2341Sx4Z4AwuLWl8kFyZu35xoWy0ChN9Q
	h8fdVcdhgFUAEJ9XCpQPK73NmIeQYWDzLEAnMJ2CYOwamHYxZUmO0XuuuNYrullYZaQ5CmDhP+a
	4eGGEVth1dHKeAP79KVIs4tEElIn1+OiiuWDwUZnDpPRlbkIZ0D07eWLnoCJQU1hjbg+2/GWfgC
	lbHFI3zyL18raNKjsru2tnozSBZ5FPwHt/TSiEhQ1kqlWachaDIAHYkO3NjZWP4ySr7rF4wklax
	efX4CytT28TfZkotaT7lx311byfXHRUi0TDE=
X-Received: by 2002:a05:600c:524c:b0:4bf:402e:9a2d with SMTP id 5b1f17b1804b1-4bf402e9b6cmr35632685e9.33.1798563626055;
        Tue, 29 Dec 2026 09:00:26 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm400623925e9.0.2026.12.29.09.00.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:00:25 -0800 (PST)
Message-ID: <fe69a70d-a591-4eac-bcd1-1d91c7312a93@gmail.com>
Date: Tue, 29 Dec 2026 17:00:22 +0000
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
Subject: Re: [PATCH v3 4/4] leds: flash: lm3643: Describe the LED on the
 Lenovo ThinkPad X9-15 Gen 1
From: Rillian Grant <rillian.grant@gmail.com>
To: Lee Jones <lee@kernel.org>, Ruslan Koreev <koreev.r@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261011191026.149338-1-rillian.grant@gmail.com>
 <179198409516.839288.2293417415100693160@kernel.org>
 <20261021144034.1636708-1-koreev.r@gmail.com>
 <IvA-bOWrRpaeGbjjXz1l3w@gmail.com>
Content-Language: en-US
In-Reply-To: <IvA-bOWrRpaeGbjjXz1l3w@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ruslan,

Following up on the ipu-bridge integration you mentioned, could you 
share your branch, even if unfinished? I can test it on my X9-15 Gen 1.

One thing that might impact it: Sergey Lebedev's VD55G0 v5 series adds a 
similar DMI table for IR illuminators, so it may be a good base: 
https://lore.kernel.org/all/20261114095815.74012-1-lsa.uz@pm.me/

I'd prefer to keep per-board limits matching what the Windows driver 
uses, including the 400ms flash timeout, rather than sharing one set 
between two machines.

Do you plan to post the ipu-bridge patches yourself? Either way, I'll 
send v4 with just the binding and the LED driver minus the DMI code.

Thanks,
-- 
Rillian Grant
