Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933362;
	b=H9+yK75EUfJI+pv/TKw2jOmdf8HCHHT87N6q0VNTfGg1+lODf2EQyNsXapPKBmQ18QZ8
	 Ze1cWJVN+kWNeez7M6P6B62w16vnOCVBxHd3kanNZUwwePBWgnsd7QSP4oLE/Ef+31fAF
	 OlMMEyJf+gVHbi0uclonUyORCEGaZavMr0a1naSk8/33CWfBAJzSitvYO0l0RwpYp4bIU
	 Xf1YeDNQOGaaUISIfP7Uhqm3OxLEdaYrmFAN+MSIE3WoQst9/XW5BaJctOilah9D06zCw
	 zam5PZaICvPmeXfj61lDjMKjykwAKujbNYwNjzkg9NebaRj+YVo6ea8yQAt5iSmFffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RBpTdSISXyfuXIQFGxoha1BWg/Yxh1QBE32bVPBfXJM=;
	b=45NJQPZtbDNa7J6ICg468E1MegtPAWp6eJkSesuNXjs2TjQb01KZyrMC0WtPEHivWVOG
	 pLXGDW7d7Bu48WxesIc3OHX5Ou8mGmeNsZ3CMT1dCZhEHuBWGAAKoIGdAZuGSVQNOZSXB
	 C6Zt1NHPllygdeRBmgC8bXWcgouqXE/H21PnOGGsp3o0HgSmpWGiOCd7CYdp3oVr1meEG
	 n7FaKCEh8P16edb+U8Z7bri2YAU+ZqdqthADVdRRmfbs7tMdHL/rkAIp/pQQw2GS7E7mX
	 JQ/StDsFqRkYCOazy5VxfdcV0L0fY/GP6xWN6BL08itmGlalJiwFDTrKfU2eCJoinOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C14Cjw6z;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF07606A31A;
	Tue, 22 Dec 2026 09:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C14Cjw6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797933363; x=1829469363;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=RBpTdSISXyfuXIQFGxoha1BWg/Yxh1QBE32bVPBfXJM=;
  b=C14Cjw6z7EHkcfYCEwmGWjWntZtGK1Zhp9ESByTj8kCJxc5emXePC37T
   jIJmXyOJs9cpOr0VICgKlFQYQR1dOjTzeBfsSmQEeYb0lN+WRXcmj+kWU
   ywhPf97GLEg8DXvK/FgxG7iat55jnDue+IVKC1TGw1BoXVk9dEZPxoX/b
   XisiUBH1EIhxVygFbX0032Iv/6MACreJvIuDo2iCObqIDQHnt7Z+nFY+D
   u7048OL4NpGLL4ofQZtAVKPdXUOB+7R6+ad+6n8aXWrezFRUA8rS3Ytws
   IuQo75eeklhFkgvv8K/eCHktlnHxSfNHM5cRl1VPpa+mP3t5yxcrjp1Ez
   w==;
X-CSE-ConnectionGUID: NKaOMFX5TGyocCGV2bJ5aA==
X-CSE-MsgGUID: e0FBx9hVSpuYxsEXH16Izg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7009520"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7009520"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: BVmGLOZfTamp9+2K1PWlFA==
X-CSE-MsgGUID: 85qZPNhHSZuvRu8P4tI5nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18934880"
Received: from unknown (HELO [10.102.89.42]) ([10.102.89.42])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:55:59 -0800
Message-ID: <1b767cb6-d8ff-402d-819a-c8cd01400a1e@linux.intel.com>
Date: Tue, 22 Dec 2026 10:55:56 +0100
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
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
To: Tan Siewert <tan.siewert@9elements.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
 <179789345360.504257.2224707241935657841.b4-review@b4>
Content-Language: en-US
From: Dawid Glazik <dawid.glazik@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <179789345360.504257.2224707241935657841.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/2026 11:50 PM, Tan Siewert wrote:
>> Describe the host BIOS SPI flash connected to the SPI1 controller, so
>> the BMC can update the host firmware.
>>
>> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
>> ---
>>   .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>>   1 file changed, 19 insertions(+)
>>
>> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> index 8eae2b91feac..3cdb90ff999a 100644
>> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> @@ -300,6 +300,25 @@ &sgpiom0 {
>>   	status = "okay";
>>   };
>>   
>> +&spi1 {
>> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
>> +		    <&pinctrl_qspi1_default>;
> 
> You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
> to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
> explain why you can't use bus-width 4 if they're wired.
> 
The flash is accessed in dual I/O mode on JNCRP so the QSPI1 group isn't
needed. I will drop it in v2, together with SPI1CS1 since only chip
select 0 is used.

Regards,
Dawid

