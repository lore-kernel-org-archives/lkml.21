Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817816;
	b=yl+LiYzsosiYtCPhnQkYyMAfanxraYisDsbcKmuUD6l2r0bhD8P0RV1M/rRoAmFM/Olh
	 oktGF82/MHnDUnBSHZRRNU8FUXRKPXP6+EnY6WJwwiNPkahuqOSDRUFbX7c3eN6JXMklL
	 5bHX729JtP8AnGWw7cYrI7Ofpaee53IZjDFQohWF8O0ZFte4veqVo2Ok2h++A+kZAWqhq
	 PtTX7jaNDVG4jClTl6cCzDOEZZr1+W93vlj/D3pmU1HG4VeImkmTiMzDj19MBiRFpO03P
	 AB0u53SnDF/I2VAZwuuYuTPytgmoVymkriXgd0euXc13Jo1l2X/+cjraXVsTsHnLjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817816;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PuiLOKAYSFldGKUHKfopwhlwOIHrWKrlfkGm6Hgwhhw=;
	b=2N1QPUVxTzOvljIgWKVqIG5eGhfBKEQ/TF8lk8/djvJLOArUSuZx9UcQqcPcvZXoh3T/
	 QwdSDIa5tcrTIWtAp6R8G6oV2RSDI9sR3o3AJermeokPEfI+grhpmxp1VuuyrbNbq6G4q
	 Mn2Je4UfWt/3dODWotFJWXRHX2IPmovaqj/Lr4CHeNHwpnS4lyDRZqF1ndjRH1xgBt91y
	 244uJIAZPIZ/Kd+/Ma94ETD6qjdDaNzDPiqB1cY0g1LWz63DnaUXmezjaU8BvaXXRBvg8
	 cG385VS0SPZBbuP19jlt5AiHCcXdAxNDZLpFGZEbnTpCAj1lpSkf7QcsmF/hdbVWl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5EC606A31A;
	Mon, 21 Dec 2026 01:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1538851|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0935535-0.00563609-0.90081;FP=18443120997235224919|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kSLDmqu_1797817809;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kSLDmqu_1797817809 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:50:12 +0800
Message-ID: <34c67d57-b2d9-4cd5-bbd8-59b2147c2e6a@motor-comm.com>
Date: Mon, 21 Dec 2026 09:50:08 +0800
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
Subject: Re: [PATCH net-next v31 0/4] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 Frank.Sae@motor-comm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
References: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
 <20261220083640.0b9f4616@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <20261220083640.0b9f4616@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 00:36, Jakub Kicinski wrote:
> On Thu, 17 Dec 2026 16:49:50 +0800 Kyle Switch wrote:
>> This patchset mainly implements the phy8824 driver. The phy8824 is
>> an Ethernet PHY that provides one 10G SerDes output to four 2.5G ports.
> Sashiko findings seem to relate to v31 changes? I could be wrong but not
> enough time before 7.5 merge window to investigate. Please try again
> after net-next is reopened
okay. thank you.
