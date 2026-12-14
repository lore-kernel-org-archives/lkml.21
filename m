Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234525;
	b=HoeA6xwPYYaMsfUHcVnKGIzOkW0Yf5gGqHno6dl0giiZveJlQBmayPC0surpnbG6PWzz
	 Xv9E1vWlz27qVEKFetauHp5yH6XTYKj6nW0NsNpZPL1Txanz4mo4GrMlOLTsaqzks8cNG
	 6S9YD1wL3A4jyqT6Kdv1HXBRvditf5hxwvut5K0djrpk2wj/rl7pdUpbYVkQZ9E5MjlBE
	 H429zAcycI2AIPBfZI+YOHANKzCaEommlUOr+7NHyGoVY7yl92f/sQfJe2Zzu18bkQKLa
	 R2M+NMmChoh1oRPsh/6wBn/DwgqpmTmIGy7MnIGh7ptJJ77oAL0scBxUPNNmV/WqlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234525;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mwhGZAMx309bpVYslsu7ydKmGFyD2IvFSabV860zJTQ=;
	b=qrMwP+3ba5Vub0zHftWFHjm1E3mwL1HDhy1HWSBZ6ek6k9lvgPZGSCCx3ydX3Ov51K6b
	 6+9UkH6f11aPr2ny6lzj/T4anTH4tjFNYH8o2mUBc9YzNI3XRHB2uovRf/uoCO6zdSq8x
	 wOtX7YTRFa714dvaphuwGxTmxh/hP11FB6ZuB7RrRAzGRSdH9zDwOAvUERXYfZTMG2Dib
	 Qm1Q1KJHpNtcLccBFGwuA7hF69RV3Byi3xPmem1CgkGIdb7YpCP7D/ZKJ1fTHparXRSBS
	 YWFfBotte1AVinN3X1cGDlK5819wa2qNe71kUbCdg/KGrBUMM+9Ik8P/UnQoPal2FXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iV3ZZ3xt;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3C4606A327;
	Mon, 14 Dec 2026 07:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iV3ZZ3xt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234526; x=1828770526;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mwhGZAMx309bpVYslsu7ydKmGFyD2IvFSabV860zJTQ=;
  b=iV3ZZ3xtNlZ0vAA0c9CcgiIMGPkt1BQnPUj8oZkCrzyC4Jl0pt+7pSIU
   waS4XO/YVGqGOzL2cgEyaSTp6HCLnf3j5xnDs972y18cTZcs/d0Zmy0cU
   6gPnp94dmXpy5w6mPlF4CQQ7vJe16XGaf9AisTGlakFkeq/SjEQFR+Xpa
   fi9kGT8aUXxXeDWvGozzcAQ37xhzFeQylNeZ5geOl5J3CiunLXAFVfUPu
   1qQU8w7t+MWJXIqKOAfbZzapVLb43r03ditAC+Fd/HfnvU+1mDfoqvf59
   jVx0s445ZAkFbIXgQSX5MfNxV2Sb/OaU9v8XJ1RYNzURuV/mi9cmyP+Xa
   Q==;
X-CSE-ConnectionGUID: FsKdrUZLS32Aoz4fEJxk7A==
X-CSE-MsgGUID: z9nAufG7TZ2AaskvzlJARQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6240401"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6240401"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:45 -0800
X-CSE-ConnectionGUID: TU1MH6lqRCmdQI00uk8jkQ==
X-CSE-MsgGUID: SpYN4mjTT3220rQZb7UsPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16717291"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:44 -0800
Received: from [10.245.97.97] (unknown [10.245.97.97])
	by linux.intel.com (Postfix) with ESMTP id D7F0520B8CD1;
	Sun, 13 Dec 2026 23:48:39 -0800 (PST)
Message-ID: <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
Date: Mon, 14 Dec 2026 08:48:38 +0100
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
Subject: =?UTF-8?B?UmU6IOWbnuimhjogW1BBVENIIHYzIDAxLzEwXSBkdC1iaW5kaW5nczog?=
 =?UTF-8?Q?i3c=3A_Document_generic_bus_timing_properties?=
To: Frank Li <Frank.li@oss.nxp.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>, "tbevis@amazon.com"
 <tbevis@amazon.com>,
 "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
 <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/2026 8:34 PM, Frank Li wrote:
> On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
>> On 12/11/2026, Shulzhenko, Oleksandr wrote:
>>> Hi, would you mind submitting this binding separately?
>>
>> Sure. I'll post it on its own, with Frank's Reviewed-by and the
>> description style fix he asked for, and Cc you. The AST2700 series will
>> then depend on it.
> 
> Needn't post it single one if not other person depend on that.
> 
> Frank
> 

Hi Frank,

I would like to submit the patchset for implementing the same properties 
in the DW master driver. Since this particular binding was reviewed, and 
HCI submission may take more time I asked Billy to submit the binding 
separately.

Would you prefer that the binding remain part of the original HCI 
patchset, or is submitting it separately appropriate in this case?

Thanks.

>>
>> Thanks
>> Billy Tsai

