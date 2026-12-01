Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093029;
	b=vXDvm1r9zlNaORlXlkdQV9C5/IkIpN5qSnE46c+SDkOzWsU0JIXa+xGCoGhI+v9jfs/A
	 PcmmJlXDUOqIVLiP88TIQJMhAwdvgOCZLrIVTipv1Qu2fED7hCOIYNOcTZP30NnXXdOYL
	 3d6zToBiPZxkq/5B06xFbEuBRXP8aNXJT7n6RNgz4/TruZkMeiIa9mW4Ymmy+lrOklqcw
	 Gdbzp+Z3/I+vFr8bLPN7sRGIQSYXlpftLHntKJSe+tWdOQdzaA+k3Q1h8GKD1QumsCyfI
	 69RR+lzZAem70HrSTsHvdFE1fkRfIjoReQ3xW1X7iJKQ1XIsWzWwL7MFyBk9eWx4Waw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093029;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=9fU3yoQRXVe5iyOp4GRBqVnNJBmTs8/02J/X/rnfVXg=;
	b=NDMdCVnH16d9kMEGpCVFRfwNlCGyi+uBr3B8KD5WPJBF0Ng41VGoya6h7R0VJDBBwx2o
	 Vo//lVHyvZDPWKmUSXvVOAJ3oBTOOeUh9zTKue4yQm+r4Cp1DhhvZ2OR3p/6pqsXcTrWw
	 xCy5P99u/bnm8Mwvy4dLavinJ9AtKlad7z7Pg5jy+PJ+afNw+oKaOFFSisG91lIXFtF10
	 RmX8YYUD2vqX+t3qB74lBCV2QhNzamozpD8Nes9D74Wlvzg/R/0/klZFAjw46StcPucOm
	 e3YNPz/KElcb6LcZc8ka81KyYkHP8K+bjO83ul85o0QLHqyHuSHIxuXL37Ujq3GUMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A75BF606A31A;
	Tue,  1 Dec 2026 02:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8AxntJaNA5rVIUkAA--.36989S3;
	Tue, 01 Dec 2026 10:43:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxf89VNA5r_Gc4AA--.47700S2;
	Tue, 01 Dec 2026 10:43:35 +0800 (CST)
Message-ID: <b5fa2b84-2d42-4f56-b1e8-4c4bbc69ec9c@loongson.cn>
Date: Tue, 1 Dec 2026 10:40:43 +0800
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
Subject: Re: [PATCH v8 4/4] EDAC/loongson: Add CS4-7 timeout filter for
 cross-node access
To: Borislav Petkov <bp@alien8.de>
Cc: Qunqin Zhao <zhaoqunqin@163.com>, tony.luck@intel.com,
 linux-edac@vger.kernel.org, chenhuacai@kernel.org,
 linux-kernel@vger.kernel.org, Wu sheng <wusheng@loongson.cn>,
 Wang Jinwei <wangjinwei@loongson.cn>
References: <20261118030330.25779-1-zhaoqunqin@163.com>
 <20261118030330.25779-5-zhaoqunqin@163.com>
 <20261127232542.GRawoRdgSyv0fBqyXb@fat_crate.local>
 <3e501ed9-799f-4542-b4e0-923ee7ad3de7@loongson.cn>
 <20261130184232.GCaw3DmLel3MXp5qrr@fat_crate.local>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <20261130184232.GCaw3DmLel3MXp5qrr@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxf89VNA5r_Gc4AA--.47700S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxJr4xWr43Xr17XrW5CFykWFX_yoW8JFW8pr
	13ZFn0ya1kGr43CanxWry7AF1Yk3s5GF98JFWrWas5XwnxXas0yw4xt3WDZr93X3WrGFyU
	ZrZxCryq9a1UXagCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvCb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_
	Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWU
	AwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8hmRUUUUUU==


在 2026/12/1 02:42, Borislav Petkov 写道:
> On Mon, Nov 30, 2026 at 11:25:50AM +0800, Qunqin Zhao wrote:
>> "Any further SoBs (Signed-off-by:’s) following the author’s SoB are from people 
>>
>> handling and transporting the patch, but were not involved in its development. SoB 
> This says "NOT involved in its development" - "not" capitalized by me.
>
>> chains should reflect the real route a patch took as it was propagated to the maintainers 
>>
>> and ultimately to Linus, with the first SoB entry signalling primary authorship of a 
>>
>> single author."
>>
>> Perhaps I should do it this way:
>>
>> Co-developed-by: Wu sheng <wusheng@loongson.cn> Signed-off-by: Wu sheng <wusheng@loongson.cn>
>> Co-developed-by: Wang Jinwei <wangjinwei@loongson.cn> Signed-off-by: Wang Jinwei <wangjinwei@loongson.cn>
>> Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
> However, you're marking Sheng and Jinwei as co-authors and you're the main
> author.
>
> Does that accurately represent how this patch came to be?

Sheng contributed the if condition inside read_ecc(), 

Jinwei added the handling code inside this if block and prepared the initial patch. 

I added the remaining code and posted the first version of the patch..

Qunqin,

Thanks.

