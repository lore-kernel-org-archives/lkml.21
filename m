Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833526;
	b=UeycCTkDXm+W3XHjTiJExSSd1DLAaQho1ZLte/6cXlHT26svj8sjBM3uaxhF3S22OVNr
	 Z36bKamUKOjAdGYcZ1eSXxL/HsOBYZ4VX2pSDyGVdgDuqoeENP3VXvBGllaB6jd3xG7uI
	 zpRhbE31ltjSc4tNORh3xNcBqHNsZK11MM/kdn1kwIEalCmQITM0Y16q2fXVw4AMRBRve
	 +26YcjuQlnLnEsCOvA5o5VKEQ1BInZShEYsS8Rbc0luy7IVcrUMGxAPybQxEvNWh9X5M2
	 JEdSTcbcHrtlqByXL6dTO2wo3otMMR9+ECxWp9Gz/Sr7NPgArhkvO8rJa0NtHXFaJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833526;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=y50MyCXj+9wStwzuSji50l0PS7Wk3ph0bNLHUigE0NA=;
	b=BfAbIuB9ChFfbdBrUsLNrzG8ud1ZTBpVUrtaaLBPc/X24vghm4wQ3Z2DJbQo8pNB5sRn
	 QyU96XyaihGeN04CnDLPO343N3eVVmrCtumh+/pNTaCKobHLKavaYNstiTrouYS6rXZ40
	 jR3vn+3iC0PfAc1jjpI0rRMGdkxuCM+RCG2IJKt2w6wR1vUtulsxqqz23H5cmOQXQ0YhZ
	 S9+3hV+vJcr8pXO8eP2GwXXkKZwJm1JMvhytpuuhyDRh544HDfWfVVHkmKWxDDvbzHod6
	 gY35mNftoHsPirxNgB93Ukai3F3aHlmzg+IVXjNGmJiasMfL5vYFhywPOIVhcSkYhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qM+aTfAo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C41F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C41F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qM+aTfAo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7BBDF143D;
	Wed,  9 Dec 2026 08:25:22 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E3383F7B4;
	Wed,  9 Dec 2026 08:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796833525; bh=Rd/Nv/N1TS9DVykOkpFTJng8sVwQ7x93EDAS1RgVy0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qM+aTfAo5XN8bmHff0ovdADxCv1Mg5OuoV1qZBu+D2xCQexAGY5DU+y9H3xvIP9qG
	 Uy1BpSwAHp5i4VNxdRBX8j+Q6TA44JHgYFNhwQLW0vjTbFFTZim96o4ipLjZb9fu9F
	 grWmDtwt3rrMnMCsF8iiyfH8fi4R9Ll51/Tz9U5c=
Message-ID: <b1fd3223-5a6c-43ef-9e90-4078ac506938@arm.com>
Date: Wed, 9 Dec 2026 16:25:21 +0000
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
Subject: Re: [PATCH v4 09/13] irqchip/gic-v5: Clean the allocated linear
 device table size
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Timothy Hayes <timothy.hayes@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
 <20261125-host_gicv5_fixes-v4-9-0469743c47d8@arm.com>
 <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 13:34, Fuad Tabba wrote:
> Hi Sascha,
> 
> On Wed, 25 Nov 2026 14:40:31 +0000, Sascha Bischoff
> <sascha.bischoff@arm.com> wrote:
>> When the linear device table exceeds the kmalloc limit, the driver
>> caps the DeviceID width before allocation but keeps the original size
>> for cache maintenance. On a noncoherent ITS, this cleans beyond the
>> allocated table.
>>
>> Recalculate the size after capping the DeviceID width.
>>
>> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
>> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
>> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
>> Cc: stable@vger.kernel.org
> [...]
>> diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
> [...]
>> @@ -594,14 +594,14 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
>>           * kmalloc limits so that the system can chug along with a linear
>>           * device table.
>>           */
>> -        sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
>> -        if (sz > KMALLOC_MAX_SIZE) {
>> -                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
>> +        if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
>> +                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));
> 
> nit: the device_id_cap line only changes whitespace. Better left out
> of stable fix?

Done, thanks.

> 
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

And thank you for your reviews!

> 
> Cheers,
> /fuad

Sascha
