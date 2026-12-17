Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518428;
	b=s4br182N9yJ1ky3zcqRaMRP65Q1N7vsyYOUHQz/HJy8xvejmEIsh4re/c2cSYAv8pW+D
	 GMjV1lmeYecqvJFS56LCeh9MDK33afNapWGrYhBlyP2JP09+WNi7R6c3Re4VBC5FX4gji
	 WR1GsOBappS+WdX7jq36RgOxF+aCZ536Zd0lSsizTbJpchFg3s2HldW5ozlNEgFYleuIt
	 oHzjj+yCyuIZLYA33CrgfW5TuRl5VaW7wqwldZkgahw6dI68ZazJvhlDBxIp9RnLptun4
	 45hbR7VSJ330O/5AAs0NxHrvbmqfnuckRXhmqPJLxRiBV+ux6aG7572VD9MihskRwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M3DPmeKbpaUkDkpAdYhubgoItCRSbGmfZAPKIm8ZQnc=;
	b=lpHhVPfi0KUxFalF3R+omf9jqF3L0VtRNAxKdW9xRNu5DKgYgitfOxUZ4hs2eNiYdlte
	 RHxNleDnqFQxnVPoPr1AV8acODTDGaIcX06dQ/rgv00HyyJqvwfUEYOF5OVYrPcbmksmS
	 zfVROWHM40WyORaM9vIM7qhsERUFIXWydA0TX65kWOa+hdwnjOeCl/f3709l1IVRohTj5
	 VMSU/Ejr2kuiAfGB2eG7v74nw2zzhNLFtN/UA89GezaRCvapMlwM8DXHqle1yBHl6llE2
	 Jsa0DlXhSC44X39LOQnbHJSUGqPIFUemlh7VZhUPPPafUY9/lVtJRvz7P7IMEtN9LtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElZS2tk4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB932606A339
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB932606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElZS2tk4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so103562f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518426; x=1798123226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M3DPmeKbpaUkDkpAdYhubgoItCRSbGmfZAPKIm8ZQnc=;
        b=ElZS2tk4/Up4G/Q6ZOfoL94EzjjIwKZWrFP0XC8ytea+b5VixOse43C2LvogOe6JtT
         gcFdDZzsGFu1I7XvTInvu64oGA7NhnY4U+dbikAudh+FmcX7cV123G+gkxdeg/YHIXb9
         cvJd/wUFlBLQJ8seQm2Fwq1uI5nyq+Q/am3tSsDxij4MsA31Qe+bW2JJGBfTJVhgo++T
         hAyNxCIXzmsVH5cLapcp80Ng88hqYp1a5rBkpLXdoedKo4E02FhoPtHtgT3avKc8lgFx
         bSPCrk1MWoIbb8Hs7N6Kk7Q5udlrjx/WJev85e8kDqxmP/YEyh3J58sh33FzSKSxY45v
         SfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518426; x=1798123226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3DPmeKbpaUkDkpAdYhubgoItCRSbGmfZAPKIm8ZQnc=;
        b=PR+6lQvRcKTGxPGqkXDQYm4mrhZXsP7/u7SLRKK6dsGIoye5HLgYQt2j5i5mQDbzxR
         tK2e0X4lVW9xcCe1MqpziKyjFm6RMvmkUDO+jeeYsaOrEdlFn78NequxNjKhipLNFoNq
         kdv4OxO15erKuFBSNM0U1ROKZziuaP+8bHwL8vBrmqo0wRUV6tghDlJl8buDHfQho+WG
         X96kdWdoDbEuaV0pho1zJtV1LLmwl/3tdx549/GDJ4e7LJHPPGHWsdTc3fUmmhxrf/Iy
         ftPbi14/Vb43mC/COyKVJuTltGSgwDCnD8Z094CfoHrbgSG7635r5S4PXlk5ncQsYAJz
         0fUg==
X-Forwarded-Encrypted: i=1; AL+hErGr4cATR66KvKA7meoSmbNjrTu5a1ghcmC2MmB3X1ObahH265puYpncTUM4Gv+QVVgQRAAWFbDAgfTYTl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRMdMrUE8Nqyojf4dE8wzpge2J+MyGHG7Wm5TvVLPHo+vB30FG
	FopcDimmvf5g0yD52YWmT0UoyWU2EiIqLDkOoItROcTgqzgbaizopS2v
X-Gm-Gg: AZFdTZc06IBN5nmkBwAY5a953ZiwXE8CS/tGsMiFDr5n0Rs+pnmMvUTYQ+veEHA/bv6
	Q3HLUHvrwXoJnd63oqr0ckm3Y1un+SLaJE33MxueVP6cp/wxS0S+UDswI13t739RkVIeYVNp7ed
	K0EE2tFEpDd48uNd0hBl+rhP8nLOrzvKkKucDjEhFIgEVbS/zWKmiibwcgFSIuHd0yMYzoSR8bD
	GsoW1menW39yvGbXhSQ4h//ZtADQUXlHcd86lXlZCnOmpRZvaN2zxfyN7HBX3MHK7MkNzkXRrRN
	vrLLo3+fADclvrKQ1cdx9eH/h72foAZu6H0341r9QufWqfWuiT4MxzyMgJ1SJkvTKdlexEj0Dlh
	oKOp2DFrQ+1X6SemgN8WQbXgezA+ugZTAbLVq3HaQVPrU2ekGTX2AYE4H8CPl/UbDvXh37BYebq
	lZoA31tYVcsrqiN4gTEnccwH8Cgrz8emXc4/swJqJ0Og7SnnsKvFIuwIrF1EEaZOpWCBhEXHVU6
	f9uTyvqa5ZoJFE/2ERb3xhhSsYpvE7Gv1bofW9e5vLpXk8niIsm8o61g2gRIoLnFEuh8lJR7U6z
	xxyMjiSKMqZA9OUrq84Ck4RptC9byTJVQGg6TgHMPUI=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bd9e0a41f4mr33668035e9.1.1797518423499;
        Thu, 17 Dec 2026 06:40:23 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:cab3:127d:5571:8ee0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm117838375e9.3.2026.12.17.06.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:40:21 -0800 (PST)
Date: Thu, 17 Dec 2026 16:40:17 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: chan luna <NicoleBarnes6102@outlook.com>
Cc: "akpm@linux-foundation.org" <akpm@linux-foundation.org>, 
	Jakub Kicinski <kuba@kernel.org>, "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>, 
	"jacob.e.keller@intel.com" <jacob.e.keller@intel.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net v2] lib: packing: fix buffer underflow in
 calculate_box_addr()
Message-ID: <ayPy-NeQIz59V5hb@skbuf>
References: <DM5PR20MB2134B234F3251239A5187812D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DM5PR20MB2134B234F3251239A5187812D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>

On Wed, Dec 16, 2026 at 01:15:15PM +0000, chan luna wrote:
> From: luna chan <nicolebarnes6102@outlook.com>
> 
> calculate_box_addr() computes offset_of_group as
> len - ((this_group + 1) * 4) when QUIRK_LSW32_IS_FIRST is clear. When
> len is not a multiple of 4, bytes in the truncated most significant
> group satisfy (this_group + 1) * 4 > len. The subtraction then
> underflows size_t.
> 
> With QUIRK_LITTLE_ENDIAN set, adding offset_in_group produces a wrapped
> index before pbuf. __pack() and __unpack() then access memory before
> pbuf and shift the remaining bytes of that group. Without
> QUIRK_LITTLE_ENDIAN, the underflow cancels during unsigned wraparound
> and leaves the computed offset inside pbuf.
> 
> Compute group_size as min(4, len - this_group * 4) before selecting
> offset_of_group. When QUIRK_LSW32_IS_FIRST is clear, set
> offset_of_group to len - this_group * 4 - group_size. Every computed
> address stays inside pbuf, and layouts for 4-byte-aligned buffers,
> QUIRK_LSW32_IS_FIRST, and big-endian words stay unchanged.
> 
> Found by code inspection and verified with new KUnit test cases for
> non-4-byte-aligned buffers touching the truncated most significant
> group.
> 
> Fixes: a636ba5e8682 ("lib: packing: adjust definitions and implementation for arbitrary buffer lengths")
> Signed-off-by: luna chan <nicolebarnes6102@outlook.com>
> ---
> Changes in v2:
> - Add missing CCs (Jakub Kicinski, Przemek Kitszel, Jacob Keller).
> - State how the bug was discovered in the commit description.
> - Update author and Signed-off-by name and drop non-code notes.
> 
> Tested on RISC-V QEMU virt with KASAN and lockdep enabled; all 92
> packing KUnit test cases pass.
> 
>  lib/packing.c      |  6 +--
>  lib/packing_test.c | 93 ++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 95 insertions(+), 4 deletions(-)
> 
> diff --git a/lib/packing.c b/lib/packing.c
> index bb1643d9e..8daf19489 100644
> --- a/lib/packing.c
> +++ b/lib/packing.c
> @@ -61,14 +61,12 @@
>  static size_t calculate_box_addr(size_t box, size_t len, u8 quirks)
>  {
>  	size_t offset_of_group, offset_in_group, this_group = box / 4;
> -	size_t group_size;
> +	size_t group_size = min(4, len - this_group * 4);
>  
>  	if (quirks & QUIRK_LSW32_IS_FIRST)
>  		offset_of_group = this_group * 4;
>  	else
> -		offset_of_group = len - ((this_group + 1) * 4);
> -
> -	group_size = min(4, len - offset_of_group);
> +		offset_of_group = len - this_group * 4 - group_size;
>  
>  	if (quirks & QUIRK_LITTLE_ENDIAN)
>  		offset_in_group = box - this_group * 4;
> diff --git a/lib/packing_test.c b/lib/packing_test.c
> index ce3b83d33..33e69bc3d 100644
> --- a/lib/packing_test.c
> +++ b/lib/packing_test.c
> @@ -364,6 +364,99 @@ static const struct packing_test_case cases[] = {
>  		.end_bit = 43,
>  		.quirks = QUIRK_MSB_ON_THE_RIGHT | QUIRK_LSW32_IS_FIRST | QUIRK_LITTLE_ENDIAN,
>  	},
> +	/* These tests pack and unpack fields touching the truncated most
> +	 * significant group of non-4-byte-aligned buffers.
> +	 */
> +	{
> +		.desc = "little endian words, 1 byte",
> +		PBUF(0xab),
> +		.uval = 0xab,
> +		.start_bit = 7,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 2 bytes",
> +		PBUF(0xcd, 0xab),
> +		.uval = 0xabcd,
> +		.start_bit = 15,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 3 bytes",
> +		PBUF(0xef, 0xcd, 0xab),
> +		.uval = 0xabcdef,
> +		.start_bit = 23,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 5 bytes",
> +		PBUF(0x11, 0x55, 0x44, 0x33, 0x22),
> +		.uval = 0x1122334455,
> +		.start_bit = 39,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 6 bytes",
> +		PBUF(0x22, 0x11, 0x66, 0x55, 0x44, 0x33),
> +		.uval = 0x112233445566,
> +		.start_bit = 47,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 7 bytes",
> +		PBUF(0x33, 0x22, 0x11, 0x77, 0x66, 0x55, 0x44),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 18 bytes, top bits",
> +		PBUF(0xfe, 0xca, 0xef, 0xbe, 0xad, 0xde, 0x00, 0x00,
> +		     0xfe, 0xca, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
> +		     0x00, 0x00),
> +		.uval = 0xcafedeadbeefcafe,
> +		.start_bit = 143,
> +		.end_bit = 80,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "msb right + little endian words, 7 bytes",
> +		PBUF(0xcc, 0x44, 0x88, 0xee, 0x66, 0xaa, 0x22),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_MSB_ON_THE_RIGHT | QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "no quirks, 7 bytes",
> +		PBUF(0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = NO_QUIRKS,
> +	},
> +	{
> +		.desc = "lsw32 first, 7 bytes",
> +		PBUF(0x44, 0x55, 0x66, 0x77, 0x11, 0x22, 0x33),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LSW32_IS_FIRST,
> +	},
> +	{
> +		.desc = "lsw32 first + little endian words, 7 bytes",
> +		PBUF(0x77, 0x66, 0x55, 0x44, 0x33, 0x22, 0x11),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LSW32_IS_FIRST | QUIRK_LITTLE_ENDIAN,
> +	},
>  };
>  
>  KUNIT_ARRAY_PARAM_DESC(packing, cases, desc);
> 
> base-commit: e1a93c1918306748a44cba93fdb3acc0cbfc2c68

The code is correct, the tests capture the bug well, but I'd drop the Fixes:
tag and reroute to net-next, because there is no impact among mainline
users (no one uses only the QUIRK_LITTLE_ENDIAN quirk).

Additionally, while reviewing Documentation/core-api/packing.rst, I
found two more unrelated layout issues which you might also want to address.

  No quirks:

  ::

              31         29         28        |   Group 7 (most significant)
              ~~
              typo: should be 30

and:

  QUIRK_LITTLE_ENDIAN:

  ::

              30         28         29        |   Group 7 (most significant)
              ~~~~~~~~~~~~~~~~~~~~~~~~
              should be: 28 29 30
   24         25         26         27        |   Group 6

With the above addressed:

Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
Tested-by: Vladimir Oltean <olteanv@gmail.com> # sja1105
