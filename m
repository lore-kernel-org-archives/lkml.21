Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074364;
	b=KGREK9M7/nwPHIufM3V+BRObFqtGs4C8t/ixcbROH5/K8/+AgcaoGfEzGC0sRoOnprnN
	 cCgrA7SNgX3t0ny7fc6yqBRzGpfbpB64bVmDA3Bq5X5waja/8gLAcsLDOYy/6P5qbpxvq
	 DIK5qNfRG9Q+/hTdvRImWiOMvF0bhoHR4k+Pchkb0L7q8cYwiLGKWhKwWD+iCnH2RGJEi
	 ZmxxQvadc5YmCj96deED7qwLCeAwXKRLsXF40kDQHbGhF7VTxsa1Yv4tNdQEE5MqQAejP
	 VwkAqyzM6AslsjzGuf1w0ulxHchcCfuGpeygCOByJsfl5yh9SBFQBaerZONdDUhkfgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074364;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cXLjmn0VFTrQAwek+YsSrKIU6SWoRFIYwPkoM4NPN8I=;
	b=MTgAY9n3xTD+KV+dpaczHq2saOFUFwr8dA9Wg9VdyWu0S8v2of6cCt2hCneyaIRei2R5
	 pLmF+S9mRPEp+dAAFF3Udcw8IRi193J1NRJYsq9tWV9TX0AuRIrocqDnWnhjxf3CYwNnM
	 f0qySX4wUBA7z6tXQ4goGsDmvpcERdL7gbgjxIzGF87XdVaVCr1flopK4foyYm5GjSLxP
	 RKT245q5DtkfoR7h44c1Id3wqzrzut823DoY6pWaWG+LXr8CKO9iD4JAxx7twqYxdHQzL
	 RD1DBvpc9NsnbfG0ANdPgaDVbdf+o6d0KWJTsf/ivpIUBfpTp7mvfJNyVlVlUYXFT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE535606A31A;
	Thu, 24 Dec 2026 01:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE535606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07190402|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00655274-0.00054002-0.992907;FP=17253458390444176880|11|2|17|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kUqBKKW_1798074358;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kUqBKKW_1798074358 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 09:06:00 +0800
Message-ID: <b3fa21df-1665-406e-9ff1-8ab775758773@motor-comm.com>
Date: Thu, 24 Dec 2026 09:05:58 +0800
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
Subject: Re: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm: merge
 yt9224 into yt921x schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: linux@armlinux.org.uk, horms@kernel.org, pabeni@redhat.com,
 mail@tioan.org, netdev@vger.kernel.org, davem@davemloft.net,
 krzk+dt@kernel.org, andrew@lunn.ch, ming.xu@motor-comm.com,
 sijia.huang@gl-inet.com, wei.zhang@gl-inet.com, mmyangfl@gmail.com,
 devicetree@vger.kernel.org, conor+dt@kernel.org, olteanv@gmail.com,
 edumazet@google.com, david.laight.linux@gmail.com, willemb@google.com,
 xiaolin.xu@motor-comm.com, linux-kernel@vger.kernel.org,
 jianmin.wang@motor-comm.com, kuba@kernel.org
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-4-kyle.switch@motor-comm.com>
 <179795139914.22312.10468827932307138781.robh@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <179795139914.22312.10468827932307138781.robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/22/26 22:57, Rob Herring (Arm) wrote:
> On Tue, 22 Dec 2026 15:12:49 +0800, Kyle Switch wrote:
>> The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
>> and its devicetree binding is structurally identical to the existing
>> YT921x binding: both describe a DSA switch with internal PHYs on an
>> internal MDIO bus, an optional external MDIO bus, and ethernet-ports
>> with the same required properties.
>>
>> Merge the YT9224 binding into motorcomm,yt921x.yaml to avoid duplicated
>> schema boilerplate:
>>
>> - Extend the compatible enum with "motorcomm,yt9224".
>> - Update the title and description to cover both the YT921x and YT922x
>>    families, including the YT9224 port layout (4 internal 2.5GbE PHYs on
>>    Port 4-7 and 2 SerDes ports on Port 0 and 8).
>> - Keep the YT9224 example as a second example in the merged schema.
>>
>> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
>> ---
>>   .../bindings/net/dsa/motorcomm,yt921x.yaml    | 116 ++++++++++++++++--
>>   1 file changed, 107 insertions(+), 9 deletions(-)
>>
> My bot found errors running 'make dt_binding_check' on your patch:
>
> yamllint warnings/errors:
> ./Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml:288:7: [error] no new line character at the end of file (new-line-at-end-of-file)
>
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.example.dts:175.36-177.23: ERROR (duplicate_label): /example-1/mdio/switch@1d/mdio/phy@4: Duplicate label 'sw_phy4' on /example-1/mdio/switch@1d/mdio/phy@4 and /example-0/mdio/switch@1d/mdio/phy@4
> ERROR: Input tree has errors, aborting (use -f to force output)
> make[2]: *** [scripts/Makefile.dtbs:138: Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.example.dtb] Error 2
> make[2]: *** Waiting for unfinished jobs....
> make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1711: dt_binding_check] Error 2
> make: *** [Makefile:248: __sub-make] Error 2
>
> doc reference errors (make refcheckdocs):
>
> See https://patchwork.kernel.org/project/devicetree/patch/20261222071251.3430711-4-kyle.switch@motor-comm.com
>
> The base for the series is generally the latest rc1. A different dependency
> should be noted in *this* patch.
>
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
>
> pip3 install dtschema --upgrade
>
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your schema.

thank you, I noticed this issue and will fix it in the next version.

