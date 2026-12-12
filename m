Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084153;
	b=Yq9Ly2maXpAf9vQ3rVfyScqFYREPyIM5SEdSHvMBPSdw4zDnQWrcLnso9WsVoYLEGUol
	 a9WaYVvJH5hwlYcfxAEChxBL9yZOebhL7WvrZbJpol25ZAUVWFQecYsw7RqAzEiyqbYEy
	 eYZ93Iy1t7cyJIDNrT+jRzTRCZ/tC2xWvZp8i+ciLATl8fzcjASGBKyOaAg9S8Ggb+IoE
	 CWPnlBEHvRnKQSHMoJuH9VKy1KVwf+k7/URLowQvP31SQ8wMCGq2ghYUhZ13eRpLejBEG
	 82doe1ADM/wEGqtMoqzYhDcE/O232b8a33/NjfsMUMXxo6GnmvGvc77375ZrVDQIo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H2D9L+AyzNTQB7VvaNtEzbeRSv8fpN2Pe9/d6Z1JyeU=;
	b=c3OCD+qOB2ujwgbDdk6o+9sslpZDmSOLIbIKzgVpBwqGrn+yrugdFOL4C7/Ku58OBAnE
	 yaVpPl960H9LlJQPyl1MFqYIFtWJpVMSpmQPDFde8BDa3IO2ZQVoII7A2oBRprbS1nDEy
	 GLi76ZKgTvc0z9GCrcsNzjRZCSskEmsg8NOqruS+h5hW3EEwUDeUywdDUEWOcrbwyhWYu
	 tmQnCtH7YaFMVPmi5FJHdjFsa2uAcRMy5lQn04N6hQGBe5HN96Cox8sC77jVLrw2J78MZ
	 6M7Fy5CG6QQ3+MSHxKxvNy8sFpY9qe5GwWv1JclCVqifV2FCHczvB/ZE+ReLNdbqKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kiC3rlkZ;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62081606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62081606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kiC3rlkZ
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4d7034a99a9so1193587b6e.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797084152; x=1797688952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2D9L+AyzNTQB7VvaNtEzbeRSv8fpN2Pe9/d6Z1JyeU=;
        b=kiC3rlkZjz1Cv/XRPwXzFsmiLaLfEuDOtP9r5ACrRwTqk4v0ip2EQKs+0sF8wG53zg
         rCmDJF2qcm6Dt8KwKmG1abPrN17EBhZHHePXoNU6vB5vYJeBa9IiS0HXzlc9m1vQlUWH
         HVgvBeSWNu1ddJMmPjRedNNilfzoRJr3/xkVUH9h7+Oy/EGd3Gcv1xTBe7vE8ZOMXlT2
         2z8cok71HBzkEAHSB15YSNe0+dAe7qQNbb6J+ditvfzQc1hXsVGZ2BWNHPE9E1r5t5U6
         jwep1cAsgF5SKScl9HcoBdcwXtijGpoNmP/ZJZYUmWghZEs0OTbPh2FqNOXSp+Sv+vft
         pZag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084152; x=1797688952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2D9L+AyzNTQB7VvaNtEzbeRSv8fpN2Pe9/d6Z1JyeU=;
        b=B4ZWDjR6+plsMvwaCrQ7SgZxGusNHCfZiFDQsMJLFyy+O5cgMXNFGBrvJVifC38/bK
         7i4pL65syt5hPIbFqOmLigueoT0GEQvLTYyw/s0BZjDYCZoNAz6dLZa2WsXjiU5oIZdo
         9CCbZD8PogyjsB5HgyYOucsU/XOWjX7aXhr7UZZGJw5joVw1U4ruLHJ4aojlgZrxfcf6
         /6uq1OlmL23MXONdIZtqF3uykvZPM6hJTyXegxVQ7ppy06me+soLdK3+mqqOyVuMwBFa
         XO7cTITurggjiJ907j+R+8S9TPaIWXIbyPfbU/TVIvoAGGzou6M3dZChd72Hw5Z4kp7B
         Zg2A==
X-Forwarded-Encrypted: i=1; AL+hErEKrdLLliqxTcL4lu/ZUb8l0zvZeudpkf9jAlFM3/4HnqmikTDDnvII1wfNSzey9d9lV4km5pHMKXrB0k8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9btYWx+b0hlKts+d1kuqJf6cGfImhR4aZBXh48++Mur5Uoux8
	y9eQH73s4De6SGEMssyCZg7JMgr3QirWh3NVzirXJ0sTuUVSLhgjCFhNbVKLXeBZOpU=
X-Gm-Gg: AZFdTZdzbLqgL62UOXvjU8KNwlN8jekB9ueCZN566+RHXkuPH+t71+tgrskoIMRmVCY
	E0o9mss6JzJ1LaHMDF21W/wVt3L3gqI1wDt91YfNZrnoUZ/HGLsiPAl6BBdQow0XnzYTTUU/Q7g
	E4fNAlInLUy7tQS38JrrEp8froaKjmDug2FNs6PY08LWr3rCVgJr4hjm/6louPJ7Rf5VwVWLC99
	iQQOVB1xNhC7E1Ttl5TPlWuUEngR9H6jdNGgb4jyEUUELkpy1R3dhbT8rQfcRUZ55QzqnEPIBqe
	vLGwutW0OIV56OjgHKe8v9z1py3qH4sBONqCBeQSRNOsxuFLv9MvIUG20E3Z2XQlBu/aP0G5w4W
	V8t1zNaA284xh6AjkgJkoNzhTP6rI6gq0+zuL+0SAIwUdR2AURdFBXGB5vUTs/mfVUsjEeKH73k
	fFWAE2m7npuLkhp7sBk7Hi74rTiG/fz4nQiFuJcuyTsEUzqw7UzUNefiibqY8IV9R3U9nkGBdIJ
	erY4pGDSMByCRTAAy4oVXTilygdOpkn2yqx/y2BvL8RvCTlnuJkldBmDIZYKwiGtqVq9bK1CZYi
	H+6J5+mRojRAr2tSzHfNF7jum7Io1mArwg==
X-Received: by 2002:a05:6808:c2b4:b0:573:d802:fc1 with SMTP id 5614622812f47-57fedcda84dmr1303442b6e.30.1797084152032;
        Sat, 12 Dec 2026 06:02:32 -0800 (PST)
Received: from [172.22.22.234] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236faasm1358106b6e.15.2026.12.12.06.02.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:02:31 -0800 (PST)
Message-ID: <6fcdc23f-de01-4a9b-9b08-e2bde36e021a@riscstar.com>
Date: Sat, 12 Dec 2026 08:02:30 -0600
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
Subject: Re: [tip:irq/drivers 64/66] include/linux/irqdesc.h:82:25: error:
 field 'irq_common_data' has incomplete type
To: Thomas Gleixner <tglx@kernel.org>, kernel test robot <lkp@intel.com>,
 Daniel Thompson <daniel@riscstar.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org
References: <20261212004313.QTsPUaG4-lkp@intel.com>
 <f218fe1e-8b76-466a-ae46-41b70b08eb9a@riscstar.com> <871p7neyqx.ffs@fw13>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <871p7neyqx.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 1:36 AM, Thomas Gleixner wrote:
> On Fri, Dec 11 2026 at 21:37, Alex Elder wrote:
>> On 12/11/26 5:50 PM, kernel test robot wrote:
>>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/drivers
>>> head:   2204e3b351575f9afd192735f7fa7defbe48bf7b
>>> commit: fb28e33fb45cc12c33753b022f929f2c02eb2d8c [64/66] irqchip: Introduce TC9564 SoC MSIGEN support
>>> config: s390-randconfig-2200-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/config)
>>> compiler: s390-linux-gcc (GCC) 8.5.0
>>> smatch: v0.5.0-9187-g5189e3fb
>>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/reproduce)
>>
>> I need to do a COMPILE_TEST build on this.  I'll do that
>> tomorrow and fix up anything like this that I see.
>>
>> Sorry about that.
> 
> Happens. I redid the commit with a depends ARM64 for now.

A trivial but wrong fix is to delete this:

   #include <linux/irqdesc.h>

But that's where generic_handle_demux_domain_irq() is declared.


The real problem is with "irqdesc.h" not including "irq.h".

The irq_common_data structure is defined in "irq.h", and it's
required within "irqdesc.h".  But "irqdesc.h" does not itself
include "irq.h".  (There might be a good reason for this.)

I've become accustomed to sorting my #includes, but in this
case, "irq.h" comes after "irqdesc.h", and it leads to this
issue.  Simply moving the #include line fixes it.

I'm going to a little more testing, but I'm going to send
the following as a patch shortly.
					-Alex

PS  I now normally compile on a bunch of other architectures
     before sending code for review.  I did this previously
     on this code, but neglected to after making these latest
     changes.


diff --git a/drivers/irqchip/irq-tc9564-msigen.c 
b/drivers/irqchip/irq-tc9564-msigen.c
index 07ef7eccb4d4b..bf34f3c5648fc 100644
--- a/drivers/irqchip/irq-tc9564-msigen.c
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -2,9 +2,9 @@

  #include <linux/clk.h>
  #include <linux/interrupt.h>
+#include <linux/irq.h>
  #include <linux/irqdesc.h>
  #include <linux/irqdomain.h>
-#include <linux/irq.h>
  #include <linux/module.h>
  #include <linux/of.h>
  #include <linux/pci.h>



