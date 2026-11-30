Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009330;
	b=CRiLyEWwSeo11DdY7R1SPBjiRXYZSHKOfpm0w6lA8dx2uEYqBWwtuwMGvdhDo3IsfCL5
	 usYkL+NgggOVXYUJRVl/qWnXXAc8iZWwLddRt7zci1iAulIFBc2RqD2XkLD1S+LpHDpKn
	 C0dj8tonlpcRWBrvF1rW0ntUYw31WZP7MVT/vsoTJcxiDOpaprPZYNqyeXqS8UXZ0H+KU
	 /AVEcpYuh/SaREg8DKQ1/0LOSLfIXcVTKyovD/2FrdxyGSMFagehSP8av7WfY3GgjzMle
	 6Wj2EvCzxm9nUcrcWruC9GswlZ8EXsfA5GEqGJU0YY6Vw/kd9376loJ5n5sAHtgE6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009330;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=WzsYHjh7lQCDdyqDH29Eeg03plVeNITgEMglQsdUmsI=;
	b=f6R/CQ2jdzccR1creBuMyiasV9/YmDd4EQ5beeGLLtalBhEfIL3Lf5HdoI98xqkSHhL2
	 kktWWIbVu6iDlkaIAcTE7CrLQnKpE4HrfTSqkFv1s5RXXUtJHvGKXcXJ56TbI5ODg2/EX
	 bony7TaEJ+AdU3lY/wkyDBF3m4XLtjakFVEj6rOm9I0lF5F8oIf8JnQL/GybcLG1l+dm1
	 gW0ExK8gcLKumGBmxiYW5VcjaSYb/B6i8A5mwqk8AbmGk8/9MajGrcTnlTXE+LXWF9eRQ
	 ukUSCQ0jmApvD38dNzxON4do1ivXM5jqa9ke3Kt4cE0kyFpg4Cyj5Sfb/A0hzd9xjjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2B22606A31C;
	Mon, 30 Nov 2026 03:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B22606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8BxLNJu7Qxr5yQkAA--.36383S3;
	Mon, 30 Nov 2026 11:28:46 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxFs1n7QxrySs4AA--.53551S2;
	Mon, 30 Nov 2026 11:28:41 +0800 (CST)
Message-ID: <3e501ed9-799f-4542-b4e0-923ee7ad3de7@loongson.cn>
Date: Mon, 30 Nov 2026 11:25:50 +0800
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
To: Borislav Petkov <bp@alien8.de>, Qunqin Zhao <zhaoqunqin@163.com>
Cc: tony.luck@intel.com, linux-edac@vger.kernel.org, chenhuacai@kernel.org,
 linux-kernel@vger.kernel.org, Wu sheng <wusheng@loongson.cn>,
 Wang Jinwei <wangjinwei@loongson.cn>
References: <20261118030330.25779-1-zhaoqunqin@163.com>
 <20261118030330.25779-5-zhaoqunqin@163.com>
 <20261127232542.GRawoRdgSyv0fBqyXb@fat_crate.local>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <20261127232542.GRawoRdgSyv0fBqyXb@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxFs1n7QxrySs4AA--.53551S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW7ZFW3CrWDCr1rKr1xurWkXwc_yoW8tr1fpF
	WfA3Z8Kr4kKr48Cws7K34xZF15C395XFWkXFZrt345W3s8Xas0ka9xAF4DZFZxuFyrK3Wj
	v3sxGr4jk3W7XFXCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvEb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_
	JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73
	UjIFyTuYvjxU2MKZDUUUU


在 2026/11/28 07:25, Borislav Petkov 写道:
> On Wed, Nov 18, 2026 at 11:03:30AM +0800, Qunqin Zhao wrote:
>> From: Qunqin Zhao <zhaoqunqin@loongson.cn>
>>
>> On Loongson 3C6000 multi-node systems, when the EDAC driver running
>> on one node accesses the memory controller registers of another node,
>> the read operation may timeout and return random values. This causes
>> false CE error reports because the random values in CS0-3 (low 32 bits)
>> are misinterpreted as valid ECC error counts.
>>
>> For cross-node accesses, check CS4-7 (high 32 bits) of the ECC
>> count register. If the valid-cs-bits firmware property is set and
>> the high bits are non-zero, it indicates a timeout or random value,
>> so skip the report and return the previous count.
>>
>> To avoid undefined behavior on 8-CS systems where valid_cs_bits=64,
>> guard the shift with a bounds check (valid_cs_bits < 64).
> Do NOT explain the diff in the commit message!
Will fix.
>
>> Signed-off-by: Wu sheng <wusheng@loongson.cn>
>> Signed-off-by: Wang Jinwei <wangjinwei@loongson.cn>
>> Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
> Do you know how SOB chains work?
>
> Please refresh on the documentation:
>
> https://docs.kernel.org/process/development-process.html
> https://www.kernel.org/doc/html/latest/process/submitting-patches.html

As documented in  https://www.kernel.org/doc/html/latest/process/submitting-patches.html

"Any further SoBs (Signed-off-by:’s) following the author’s SoB are from people 

handling and transporting the patch, but were not involved in its development. SoB 

chains should reflect the real route a patch took as it was propagated to the maintainers 

and ultimately to Linus, with the first SoB entry signalling primary authorship of a 

single author."

Perhaps I should do it this way:

Co-developed-by: Wu sheng <wusheng@loongson.cn> Signed-off-by: Wu sheng <wusheng@loongson.cn>
Co-developed-by: Wang Jinwei <wangjinwei@loongson.cn> Signed-off-by: Wang Jinwei <wangjinwei@loongson.cn>
Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>

Qunqin,

Thanks.

>

