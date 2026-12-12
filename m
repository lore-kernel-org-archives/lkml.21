Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085642;
	b=10asfaYgv1Cq3MjelC97lCtuZ/Lb6Addp4SBnUSrN6M9mMkbvNCWQwFGFDTpX8iEO4Cy
	 pewM3U9ENl2dGcAGCcibQAs1U65Mv4U/ZDJVcQHa3X26mFYzxXFVp42pRgj3U52MlRLLa
	 is8oAUMIgbd+ByWzjs7l994Uv8ecALJjSR+O88DPWHNrbbwkPWeDOhtEp61wLSOcse5g6
	 xFe2BaakF8d/8j3WgF2996GM+Ln0FDPVJgId/oHkgB1xe+Arl6OV2XcgtriPZUOS9PWzu
	 Xk552q4s5bPsifXtR+OVebIAgAa6+azQFF1BGM8JGgFHToNUhMw4BGJXKhva+6LBHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=X4Orkl9w46gcq9dG1ls7/XpGUHtLyToTT0aE333d3Bs=;
	b=Mi63bxz8K5dLmxV3n98+GftzWORXQvn0CbSsqOJ7XdhySdKnuvV1T3CVYTw2dJw1Mgj0
	 OoR+2kUwI6hvlBkJ2+hOMvjESmHY57yTpl31JRJjIRp6W/ZnaXgCnDvuCqZn6o98+qKaO
	 JEva5KEYB6+Asu8nFGGUwnQ/CxbvfW7dt9bY6x6TWH5pFvGrJfmn/rxjB+kpLHw/ypNov
	 coanhUlWR7sASjjXe+Zead5PXYo6/idOiqwlq0YPNegpKLjqSupo9m3nAGwN6EVdyK8kY
	 09tSJ486YowAxDQK5Sw6RycTc0LX0UEhAF9GuKcecwND8ISIuAgnmOKmNDEIYBL0mPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=x0o4xYyI;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F5F606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=x0o4xYyI
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8479f46ecd8so875899a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797085641; x=1797690441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X4Orkl9w46gcq9dG1ls7/XpGUHtLyToTT0aE333d3Bs=;
        b=x0o4xYyIqj83dTcO0MHWV42dCeA4H3ZpTbyKIqoYmfgoLdl/x81tO/92vGPYMaEHOT
         +sCvIJBTt36AbRbX6X5r3bNgLHgNqbmta6jiUO52AhHE5feRAnsA4akZp15gCJ+Cq6ey
         MQwXibw2etAqj1Fp/FbXuINPqK6blF1VDXh8uZqt8gu8dBecCPQEsrapRLDC2YtvtcBw
         iw6eH6mQnTHQccywFvp7g5GL6exl5gp3+s3iCln/ytz/0C96g2C9OCrhUhiGQ/cHpvUt
         2mrhXQQz70D9TcNR7u40W1WHVjINVNynGw8DBgmCMtHjewwCE38jiGIC6XD6KUuv6cjQ
         8Rsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085641; x=1797690441;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X4Orkl9w46gcq9dG1ls7/XpGUHtLyToTT0aE333d3Bs=;
        b=NjyO/WgP+4npKZ6etqsibNGzrY01Y0ySovECa3oJbDuvt3We+iUpVccPMiBVgafKWA
         27yIPxs/0/Xm6UH1tZyUBvjqZtS76/V6jzAxN3CoeNCE/QKqs7fWFzKqhw1HsIVDeU3y
         SEc2qkDb5UtBt11R15b0VpKj2BNdW8Qc4I78Q5ZFVV7poA0TJqrFAao/Qm1wP34hiLl5
         HCZ02MmKM2Z4s7uk9unrR5IcSHbb0tGlz/nqHy9wPTuQZBflqEoebcOSNpblKbx4SchJ
         tAP7dESu3XR5stAyaHrSqseQxw4rE24gPCX6lw2dzLi7Myc2NUavAi1XRUTWwrqW6wiz
         dVZQ==
X-Forwarded-Encrypted: i=1; AL+hErGR2Bw0cZu+3ovmNMN3rvZDMAkOQ4l2IPTyp1FUPWAtMa2myYmmXTiMbr9f3f0PKPlYFyuOzeT70/nwfe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z876flrs0d9p+JRh+oIWfo/3582JpPvWOmo11pc68qxC3YsQE2D
	1oVggs4UbC/54q/sxT/0kZV6NLrGKtcYJ4bluD7YXGP/ND3VY+6pnddfBu8pHTN/f4Q=
X-Gm-Gg: AZFdTZcqiinMF9nCHIOew8hm2ZRMHtghsnbz9/jjS5ql0huiZWN51FV/cs116wlK9L8
	P+soL+zYJJRq874iNyro2g6+xcRH0TfMevY1z5Manh1+PkjpJyzc6Lqv4UN3rQHPuT7VK68LJLz
	4iqD+Rg4L2xhNsiqclgVsG23sc59kc4ZojQ3PAfqAomNixGJ0CUQOSXB80caaBcl2y0c8AO+C7x
	6MiBxCRYh+WwxJFZ9T1355u4PCYhmL/Y0QNixgsafpwMpb2nWoN1VM6Y8kKAG6EunDQ6g9I7SUa
	aCSUrAzl/TtaPDYITvSwLI+expNnZSF3k/KUHLnGpU6tlHZmUWz3UyeYyYBfHSKJUminYK20vw2
	Sxp1Ea57Sua1SXxG2ohRYLwmDfXL9jnI1dgH7pm8AllgeqVYevRRyke9IBTGW4NLzvqvClpldmR
	19w9fUvNY3n7VWFhGS6oQjZUGSrzWWJk2MykXha6ZIVUUhAhKj3GVgJaE3CeMu/RLxKLiPGr8JB
	sQVxPmpyuALYfNr1XZT+UDi2GPb8g0NhGIC6JQAYA9DMdxnf2U2KAJNRpncnCMVJ4zSiqpt9/Ne
	xVe2WRU73woxnhg/hIrVw3htP7tlOqmQBQ==
X-Received: by 2002:a05:6808:1527:b0:57e:c958:59a0 with SMTP id 5614622812f47-57fedc7bc4amr1430868b6e.46.1797085640965;
        Sat, 12 Dec 2026 06:27:20 -0800 (PST)
Received: from [172.22.22.234] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe713766dsm1444403b6e.10.2026.12.12.06.27.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:27:20 -0800 (PST)
Message-ID: <ba6e2921-b964-4f3e-be14-49767b8fd0c9@riscstar.com>
Date: Sat, 12 Dec 2026 08:27:19 -0600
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
Subject: Re: [PATCH] irqchip: include "irq.h" before "irqdesc.h"
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org, radu@rendec.net
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, linux-kernel@vger.kernel.org
References: <20261212142148.687154-1-elder@riscstar.com>
Content-Language: en-US
In-Reply-To: <20261212142148.687154-1-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 8:21 AM, Alex Elder wrote:
> My #includes are typically listed in sorted order, and as a
> result, <linux/irqdesc.h> is included before <linux/irq.h>.

Subject was supposed to be tagged "irqchip: tc9564:" but I
guess I was hurrying too much.

Feel free to update that as you see fit.

I also was a little uncertain about the "Fixes:" line, given
it's for something on the tip/irq/drivers branch.  There too,
feel free to delete that line.

Or...  tell me to send v2 and I'll happily do that.

					-Alex

> 
> Unfortunately, <linux/irqdesc.h> does not itself include
> <linux/irq.h>, even though it needs the definition of the
> irq_common_data structure (and other things).  As a result,
> any source file that needs <include/irqdesc.h> must include
> <linux/irq.h> *first*, or errors similar to this arise on
> (at least) the x86_64 build:
> 
>      In file included from drivers/irqchip/irq-tc9564-msigen.c:5:
>      >> include/linux/irqdesc.h:82:25: error: field 'irq_common_data' has incomplete type
> 
> Move the line including <linux/irq.h> up to avoid this issue.
> 
> Fixes: 50116671ec439 ("irqchip: Introduce TC9564 SoC MSIGEN support")
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
>   drivers/irqchip/irq-tc9564-msigen.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564-msigen.c
> index 7b1fe5554d9a7..489e0dc9400e4 100644
> --- a/drivers/irqchip/irq-tc9564-msigen.c
> +++ b/drivers/irqchip/irq-tc9564-msigen.c
> @@ -2,9 +2,9 @@
>   
>   #include <linux/clk.h>
>   #include <linux/interrupt.h>
> +#include <linux/irq.h>
>   #include <linux/irqdesc.h>
>   #include <linux/irqdomain.h>
> -#include <linux/irq.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/pci.h>

