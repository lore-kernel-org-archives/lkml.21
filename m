Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426532;
	b=JaNstWTsUhfsB2eRnkPN7NvrlVNqJGXK2lnzZBkw8LVp/kJsQK4VSa6QlANPIHUI5Rqt
	 AN0jbqjYF9EwnI5zqa6VfEPhTCpwufE7SmNrIjxNzr6UMEVwt0j2nqUcLkQzJVMKY2pxk
	 m4qafG5G5QTG+MK65b+FVIJ53kHY8pSxw3e+sIBRMxGWQK70/7M3zljEmk8c2YhhsK391
	 8G7T0vfWNElD9LyoInLdyUlIZkkjy33tfIH/7dGUE0/P8hDkev4EPtW6HSpszLAAUsDAm
	 SYxIqJXK6laulMCFydC+MHU/IIIF7LBdBFXgLH/6N7w29fUfc4u6tNZd5BE+qHZ5J0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426532;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=9R9qoxk9++dk17YJQ4lbXQjmcTQVoTbWPhf6RZQD9C4=;
	b=DpPBzuWsUtPz7Y6L2z3z4EB/loIdnP09PRYSaDL2vsmscisd3HYG3RmQDM/j01MBrY5m
	 7ZDZsajMxlphTO9N0POFOnJ7g7N6fMXqiUALa0M7JY/pNfaUqd1tJSwnFSkDan894GWno
	 Fjk5oThI9IKGqSgq2uIrChfTdFdJK/QI1MTr76J7zLACZqihezGAirevRQmOi58F3I3VZ
	 4HlBXs1BDFTkXveX29t8ZNqq3akhWfECXInjZcNO+Ar2BwAp8Hqq0UUwQ1q766RKeeSCP
	 D+/ODZl4y7DQyHqnmz2R7TkOauPgXWDxd4C2UCZwsIf6QAnqXuXGg38G2sL14MkU0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=O7YSntkU;
	arc=none smtp.remote-ip=212.227.17.10
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B806606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B806606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=O7YSntkU
DKIM2-Signature:  i=1; m=1; t=1797426529;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:DnNKBvrGg6QyZsMVYpWdE3tzFvmp
   fm9dCDYCyDn6Nj2zVvxrIJz2giX/jMMSpGQSv3ttmud+dZsMR7OFhbqGZHMl++eilZ9LVVhi+CP
   vM7hLn0IoROl+aJFip9NVeHJgRRsDdKyXCWRDQEcLxiWzbCWVB+sclVd8NjJLOZgP2fuKnvc7yu
   4RRFwa9k/o27jGR7I/IbC60PY7Mb9N2dBBeGOWpsgGXNHUGfmq9XZj8HR4PFcA+pyEEJENKn4pA
   WgaFhB7hxBc6LXq2collhO0cQ6QTEzkvfurVzzmb6Wj7dku4wwhVR+33O38YfpDpLdeYVSFqBVm
   XG21bMg3rMDtjw==;
Message-Instance:  m=1;
 h=sha256:
   I40fEAUH9fSO95vrJKlnGfkbYCnddPVZ5v3m/1TaAzs=:
   9R9qoxk9++dk17YJQ4lbXQjmcTQVoTbWPhf6RZQD9C4=,
  sha512:
   /6qlsriUHgQ0C9cEHxftBd9FUDO0mCiphYmvNCWdujJsXrjpGUKcoSXvLqNmB1bZG17p54I3Lqs1dWggh6KCBg==:
   n5/tJHtiHBGlVUeH0w2YvhgX8owl9FhI/v80YZzjxxou1jnZvwOcbG1JjVL5qptIh5BGvRbXBGOpZKSsVAQe0w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1797426515; x=1798031315;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=9R9qoxk9++dk17YJQ4lbXQjmcTQVoTbWPhf6RZQD9C4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=O7YSntkUlAI2eaWuesgVpO1mWsMo/y1r43IrlAKDWWd195zA3mYYkJzmE+s93gnC
	 uNLHCj1qNQjtwMrp/BTAWauAfIFxoYwylze7KSYIXU3pKhuQWlOu81KXNzYkN36Aw
	 GK9dzULz738dybsB2mvElWzD3VjzhXptVRdXt1TnmF4AIOjC17Jm7964DWfAAZNkZ
	 2N0S44g48Zoefy9oynHLrNl9sbt9TOZNVtu04t8cl9cBP2amS4Jsm9HyAe79xCYzd
	 UbQRAkmJTGcUReMkBB9cTS8zbUG9CQlw+yqNJC7w7IqUtbjUee6PVZ9R1cl60SGp4
	 H7hQN2gFSiAYEUAwqQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue106
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1M8hIl-1xiVZT3lcv-002Lt0; Wed, 16
 Dec 2026 14:08:35 +0100
Message-ID: <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Date: Wed, 16 Dec 2026 14:08:33 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
 <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:o8ByBr4HaHPg0St0klQjR5DFRPqrV4kl9PLfeRnB+axEa2Iwwml
 uMhdd2KupubAT0EZHELok7pO2jCgN4AZHDJcyQ7lOQmnuGs95IWSsqn4DBCHSaPf+MBEjPS
 RBEzlL8DX2jvc9VWbfVV8uVeUNnx5E2YgFq2mCsRVdfES3JJKUmwj1Q8X5d0boLdqCGu/rt
 ZFFI7gC2wyiP7/9YvUUHg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:MrP2h6+DbiU=;Ai4159OwUIOoV4J6+/yXxGL47Pp
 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
 admpzCdtNQ==

Hi Konrad,

On 12/16/26 13:31, Konrad Dybcio wrote:
> On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
>> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>>
>> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
>> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
>> drives, in pcie6a and pcie3, stop responding within a second, with
>> completion timeouts on both root ports [1].
>>
>> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
>> as vddpe-3v3-supply for both pcie6a and pcie3.
>>
>> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
>> populated; both links come up Gen4 x4.
> More importantly, did you do a negative test? Do both fail if
> you toggle the leftover pin?

Yes I did, TLMM18 ->0. Read I/O was running on both drives.

[ 1330.516273] pcieport 0006:00:00.0: pciehp: Slot(0-2): Link Down
[ 1330.516292] pcieport 0003:00:00.0: pciehp: Slot(0-1): Link Down
[ 1332.772808] qcom-pcie 1bd0000.pcie: Device not found
[ 1333.844677] qcom-pcie 1bf8000.pcie: Device not found

with best regards

Jens

