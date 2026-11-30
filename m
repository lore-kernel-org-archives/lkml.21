Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062433;
	b=4ie/IG/AahqgH8XhYSj33Bw1O9S2uO3Ss+V/uhbeeBMq8VYf7QuanqM0TxYvIHIHUugh
	 pu9mCPiER+dVZU1Ge8nG2hvSBJEUuOf4GFunNrhbsVeRTekrkpX6KHYeJM7QpVP0R5JvQ
	 ca3R+SdD1f4LU/MsNHvuJ8+e92lCMBpCIXRrsVcDiroL5SIxs0575ja8z7y2xmVgyYff8
	 1pZA+dKKztx4gzocJqfif9y++NRvyn8ydPZPcqTrIkL6Srq6xCVf7sQLlOI/AP2mmWroe
	 +M4aK4my08xPE9plM4CTwuESDll1NOTGMghmOnVzjdZYIOun4xaST0gDJa+TUyFumUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062433;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=e9NqH62ugchJhSmEZIxRyj6ajuHFV2ISKhqDH9/eJCE=;
	b=uqQm4FyR7ZPYjNygUNp5HglOmAGMDAgpnrt1wg5190+VEL6LmsBdoJwEhypJZalqs0D2
	 2/zzCWFQaIX7hKsHv0uiO5ZlUnFc4EjntNo4/0y76XkKtbIF8r3BQU2Y3PEg0aaYN1e8/
	 Bp0aL+awPWl4XRJQhc9tmNpbQuwuOTSQgDSCxcGx/n81PbJTMNX6Q07cfkA6F+HYnNYkH
	 S7ZktOCqDnLqBwuyAFQY8fmsUOQyDv+H3eMTYOXcfdB79dC62bu6q2+KKFRFwkLdgWE7S
	 WZf/v6UJlveJOo/+jsU9bqSLbBqUgCCMc4/jnZhqAPKGmxgE4lkXgtx66t1ckabUY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn0Ftxvt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C29606A31C;
	Mon, 30 Nov 2026 18:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn0Ftxvt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6BC1F00899;
	Mon, 30 Nov 2026 18:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062432;
	bh=e9NqH62ugchJhSmEZIxRyj6ajuHFV2ISKhqDH9/eJCE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mn0FtxvtcyrCpUqhvWPOrgfymKPj2ws6cNZiSRfHXux1zeifJ2OWcCjERkFOn5Rg0
	 FUGB9V0IPKSPc2AEIjUJVqVg/sFozwrpBmSUc4tjfeSTldQEsp+OZwntNRT3Eam2t5
	 FnSaPtyhkNMZMJ1Ce0RSdXoh6eUIVRFJeUDOgyl7MwicoD/s91rhba0xgVDCfz+6Rt
	 fWsn+kbesJBgy3BmsUfzn+o72sO+wazvXF9c10tU/K4CUw7B8OyTfnf5+rIKI16yCC
	 srdExVujHMPaKc39Nvi9dSLgsuakZ705MRsiJk7CbdWPrUaDtu7h+SOMid7unHtWaA
	 2QrzWPy75JHZA==
Message-ID: <a66f3a0e-4724-4b73-9768-4b9d8305ed55@kernel.org>
Date: Mon, 30 Nov 2026 12:13:51 -0600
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
Subject: Re: [PATCHv4 1/4] EDAC/altera: use flag to differentiate 64-bit
 platforms
Content-Language: en-US
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: bp@alien8.de, tony.luck@intel.com, rounakdas2025@gmail.com,
 niravkumar.l.rabara@altera.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-edac@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261116202854.3087673-1-dinguyen@kernel.org>
 <20261125203753.GP2156781@yaz-khff2.amd.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261125203753.GP2156781@yaz-khff2.amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/25/26 14:37, Yazen Ghannam wrote:
> On Mon, Nov 16, 2026 at 02:28:51PM -0600, Dinh Nguyen wrote:
>> In commit (d4486fc3098e "EDAC/altera: Use ECC manager compatible to select
>> A10/S10 IRQ layout"), it added a way to only differentiate Stratix10 from
>> a 32-bit platform. In preparation to add support for Agilex5, it needs a
>> way to make a further differentiation.
>>
>> Make use of the driver match data to hold a flag for different platforms,
>> specifically Stratix10 and Agilex5.
>>
>> Signed-off-by: Dinh Nguyen <dinguyen@kernel.org>
>> ---
>> v4: no changes
>> v3: no changes
>> v2: use enum for altr_platform_idx
>>      use SOCFPGA_A10 for A10 platforms
> 
> The first revision had a cover letter but the follow ups don't. Is this
> intentional?

Yes, I didn't think it needed one. I'll add one to v5.>
>> ---
>>   drivers/edac/altera_edac.c | 20 +++++++++++---------
>>   drivers/edac/altera_edac.h |  8 +++++++-
>>   2 files changed, 18 insertions(+), 10 deletions(-)
>>
>> diff --git a/drivers/edac/altera_edac.c b/drivers/edac/altera_edac.c
>> index bb95dab847b3c..78f4a1b0fc64a 100644
>> --- a/drivers/edac/altera_edac.c
>> +++ b/drivers/edac/altera_edac.c
>> @@ -1489,7 +1489,7 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
>>   	int edac_idx, rc;
>>   	struct device_node *np;
>>   	const struct edac_device_prv_data *prv = &a10_sdmmceccb_data;
>> -	bool is_s10 = device->edac->is_s10;
>> +	unsigned long flag = (unsigned long)device->edac->flag;
> 
> Why is the cast needed? 'device->edac->flag' is already unsigned long.

Will remove.

> 
>>   
>>   	rc = altr_check_ecc_deps(device);
>>   	if (rc)
>> @@ -1538,7 +1538,7 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
>>   	 */
>>   

<snip>

>>   	{},
>>   };
>>   MODULE_DEVICE_TABLE(of, altr_edac_a10_of_match);
>> diff --git a/drivers/edac/altera_edac.h b/drivers/edac/altera_edac.h
>> index 9387056fd65e3..4a9da28fa96ba 100644
>> --- a/drivers/edac/altera_edac.h
>> +++ b/drivers/edac/altera_edac.h
>> @@ -351,6 +351,12 @@ struct altr_sdram_mc_data {
>>   #define ECC_READ_EOVR                     0x2
>>   #define ECC_READ_EDOVR                    0x3
>>   
>> +enum altr_platform_idx {
>> +	SOCFPGA_A10,
>> +	SOCFPGA_S10,
>> +	SOCFPGA_AGILEX5
> 
> AGILEX5 isn't used yet, so it could be added in the patch that first
> uses it.
> 
> Also, consider having a comma (,) for the last entry, so that new
> entries can be added without changing multiple lines.
> 

Will do in v5.

>> +};
>> +
>>   struct altr_edac_device_dev;
>>   
>>   struct edac_device_prv_data {
>> @@ -394,7 +400,7 @@ struct altr_arria10_edac {
>>   	struct irq_chip		irq_chip;
>>   	struct list_head	a10_ecc_devices;
>>   	struct notifier_block	panic_notifier;
>> -	bool is_s10;
>> +	unsigned long		flag;
> 
> So it looks like this 'flag' is used to store the 'enum
> altr_platform_idx' values, correct?
> 
> It does not contain flags.
> 
> Consider using a more explicit name and defining the field with the enum
> type. Something like 'enum altr_platform_idx platform'.
> 
> Also, '_idx' reads as 'index', but these aren't used that way. So you
> could remove '_idx' from the enum definition above.
> 

Will address in v5.

Thanks for the review!

Dinh

