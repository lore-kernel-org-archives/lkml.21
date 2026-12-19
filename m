Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670800;
	b=KsHS7jTw1SNQlkIyhqaOtSLfTtmH8LPLj4ZhTLM6vNmP56lEHO+E/MtXrBseg/MJvIzZ
	 2RNsgy9mGN/oWqCnOTuj3dX+5r9xOFCJV4be0cpP2+THc8NxAojjknIWHmuhCuHc1kqyi
	 +haOoIWXbVdDHxAVzJEhFAbYrZlAo28mRQfTBbWHfA4CFp6OpBJZ31D9pVQQC2ure8vDD
	 xgHz0Q8zvRxTRS3SQySfetnd08RKZi6EcmcRcCTloh3eUmsCjPyXLPZngTj3GFD4GSiOc
	 DMFjrct5yXVM6F2PzSZ+m1B4kKC8L4qkM4K8SNH4YMzsWdVS4N9HKK/Po1NLz00zpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670800;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=e7dTq79qEv9dQGoHZP0H+uy1nxZZ/gtxTx+1m0ezOkc=;
	b=BaKHyv6FzrDkxkDESatyFkO3ziXP3wfQQn7b6LfFLoO3EAEc0orDsM4WX7cuzg6gpLTh
	 E6tx6xD15ESev3N/9x97ehSXRf+7eayWKfK0ABMZw4aTH8NAcYdSHplzmPfbZygTfCzFB
	 Ozf0p39eRfg1XhGxYZIOsjDC2YRaQy30gfNjOReXgZPJsf6dkUrrAuGMp1VcRYvLUnU0a
	 jIIa0P/y5SQsne5+klefpmEPsPkvjEaSVjfgnuPL8tLw7H1NMM9LXOZjECyEMnocAxt2c
	 BmzX3Cy+19oQ32nki0+45/0duKLSDkE//X5/5nSqbqXXcdsRK+NT8/XWcZ4ZsWNe2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=nbmVDdnW;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A12606A32F;
	Sat, 19 Dec 2026 08:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=nbmVDdnW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=e7dTq79qEv9dQGoHZP0H+uy1nxZZ/gtxTx+1m0ezOkc=; b=nbmVDdnWvnp703PAb8T7zWh2wu
	RwSWmVG1auvReNyhj5j+KfUGANp7V0N8FDnhzUYyhBjo++dcgT59tfPk8ckV0t1yFxzIJd5tmQH/K
	ddX04fjZQlAOVq+sUPzQde0jkeOMs4QUSvFdIwO7xFP5BGTQ8zBZNO5HAeQXsSjrZfKU=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xeqI6-0000000BWFs-0psL;
	Sat, 19 Dec 2026 11:59:46 +0300
Message-ID: <f761f022-bce8-4077-b698-93a55279bc1f@minlexx.ru>
Date: Sat, 19 Dec 2026 11:59:45 +0300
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
Subject: Re: [PATCH 2/3] regulator: qcom-lcdb: Add PM660L support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
 <8be2030c-a89c-47ab-bd58-c4ae8132785a@oss.qualcomm.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <8be2030c-a89c-47ab-bd58-c4ae8132785a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 13:18, Konrad Dybcio wrote:
> On 12/18/26 9:25 AM, Alexey Minnekhanov wrote:
>> The LCDB block on PM660L is the first generation of the hardware and
>> ...
>> For PM660L v1.x (REV4 < 2), also temporarily disable and re-enable
> 
> I'm not sure these would ever be in production. Can you check pmic_array
> in socinfo?
> 
> Konrad

I also immediately suspected that this pmic-revid based workaround might
be for some early revisions of PMIC that were never used on consumer
devices. First thing I checked on my devices were PMIC revision numbers,
but I used regmap debugfs to read PMIC revision registers [1] directly:

  # grep -E '^(0100|0102|0103|0104|0105):' 
/sys/kernel/debug/regmap/0-02/registers
    0100: 00   # REV2
    0102: 00   # REV3 / minor
    0103: 02   # REV4 / major -> v2.0
    0104: 51   # TYPE (valid, should be 0x51)
    0105: 1a   # SUBTYPE == PM660L_SUBTYPE

I've ran this command on e.g sony-pioneer and xiaomi-lavender, results
are identical. So indeed REV4 is 0x2 on devices that I have, and this
workaround for short-circuit IRQ was never applied in my tests.
But this specific workaround was easy to implement and it takes like
10 lines of code in the driver, so I've decided to have it to be on the
safe side; how can I be sure there isn't some PM660L v1.x in the wild?

The real downside is perhaps only change to "depends" in
drivers/regulator/Kconfig, does this bother you?

 >-	depends on SPMI || COMPILE_TEST
 >+	depends on MFD_SPMI_PMIC

This also not a big deal, SPMI dependency is carried from MFD_SPMI_PMIC,
and removal of COMPILE_TEST does not mean this driver won't be compile
testable, as MFD_SPMI_PMIC is itself compile testable [2]. It has:

   depends on ARCH_QCOM || COMPILE_TEST

so it can be selected even when ARCH_QCOM is not selected, and so will
be LCDB driver as well. Consdering all of the above I though it's fine
to leave this quirk, just in case.

But if we're sure it is not needed, the it of course can be removed,
and old Kconfig dependecies kept as is.

[1] 
https://elixir.bootlin.com/linux/v7.3.6/source/drivers/mfd/qcom-spmi-pmic.c#L21
[2] https://elixir.bootlin.com/linux/v7.3.6/source/drivers/mfd/Kconfig#L1293

--
Regards,
Alexey Minnekhanov
