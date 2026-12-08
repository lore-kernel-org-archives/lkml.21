Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758063;
	b=rdwaB/TkF+SObG6Xp7yZwXwSo1k7ugmsczY1j1nW7tavLLM7LtdrUrfF6Rdby2Y6+kqL
	 8wtShrnEBenQrfgJjgddu/E+pzTwU/1MTy3bWRnzSw+mCqoT3WCm96PG2F2K8vtXngZeV
	 0S9BOw/yj8FEFBXpwcZMlXrsRBDAAIutl8asdZrA0/J3Gafq5n3KbgiyNJJqaVyKPSKQQ
	 UC2Ig1tDi7m6UuPSHuqcD1IYjAMHbWr/joUXKwz2ujgvkjj+V2bpZKyj9G92wVDJnZZQ0
	 VuROsZ5+hCQCL6Bvh0jdyqsvolU8W5piyhcmrIghOFevqgBFKMDwC66OYefV8QOLnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758063;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R44xDMCLtb8LGta5UhBHWgiI47+W2FifxixiDSGAP2Q=;
	b=exBUv+VQLuUyb1Fkw9AJb05zlSLKGmbh4e9he8SUfs2tBwouifm/5Ic3H3S/+qSElcBA
	 bQG1gZxGyRr59U2xQzLP77FiiFRhQyrI8w49Pr7g8BCEaWeHrA+IZglcPvnCHjNOEq+mA
	 WYX5yV6dkH0ddNeQz9wuwaNpFjWhzcrLrmotshX57f0Xa4YnHz4tSJ47jcoa8puyCD//c
	 +LtsF2c+QPfQ3MjFi2Q1GQoc1Ssm1TRaQCdtWgNCGl9ItkuWcMCk3a7YQA9JO6wcS9oK5
	 P5sTZD7KLpy3Ytv1VP+98JoEBsBvyL/qrQI5h9wAT5esFSrdlpTWwJAyr+2PMWmagkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Q3c3waE3;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C24B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C24B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Q3c3waE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=R44xDMCLtb8LGta5UhBHWgiI47+W2FifxixiDSGAP2Q=; t=1796758061; x=2112118061; 
	b=Q3c3waE3NJ0yPeaRsfq4Uh/araPUb+hwUelThvflTEYah1xDPzTk68uS6MYTcC7YSlTEPvsvg4G
	a/Yc2Ea1d+++tsmgftekq/shEJ4jtsNeNnXJt9DdmIm+Y2/XuCQovqqBtipaVenwmg0vjz0JD0Mx6
	+XVk6aZPnDaGm7vgpFFEu/al1Y/uLDIBf3M/mIQsMtYfMC27O6EHVh1pVlcIQPi2V7eIjWJxPYx5P
	amMI7zMGXkEWxksWBKXV5mvU9ZqwwepERQA2526GFwC4XvuOYN+GPBuRZJ59Qyja/ZNHA4uSWhee5
	JtXBsDF8y2bC2L3nWa7MthupjHI7slODEOCw==;
Received: from [179.93.15.111] (helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xb0qg-00000003cKb-1KK2;
	Tue, 08 Dec 2026 20:27:38 +0100
Message-ID: <5c6fe68e-7514-dae8-5f18-fe566e87895c@igalia.com>
Date: Tue, 8 Dec 2026 16:27:34 -0300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH v2 1/1] pstore: Use match_string() helper to simplify the
 code
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261119115312.1304807-1-andriy.shevchenko@linux.intel.com>
Content-Language: en-US
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20261119115312.1304807-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 19/11/2026 08:52, Andy Shevchenko wrote:
> match_string() returns the array index of a matching string.
> Use it instead of the open-coded implementation.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
> 
> v2: fixed typo (LKP)

Hi Andy, thanks for the patch!


> [...]
> -#include <linux/string.h>
>  #include <linux/timer.h>
>  #include <linux/slab.h>
> +#include <linux/string_helpers.h>


Isn't match_string() declared on string.h ? Checking 7.4-rc source, I
see it there, instead of string_helpers.h .

Other than that, LGTM.
Cheers,


Guilherme
