Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495628;
	b=pdkPfVzLUmBP0OdSEFPlKEI5p3c1G/vGNfSpK8gKIfeli8OAjNKs6LFhwGrAgP10K3jP
	 FBh/AqutJPAksQxrQaNxVvh3Jrp4Ca0ehiv1oEs42vnKT79Nkh7pHfoXBkl8dTKB+4gdU
	 CYtPDTqLjqC9qby1bt3ByPC0hLy7hWgqpUKFFtpg97GGZwN8N8BI17z/2+BgBWOmKMyYl
	 wBlF984MGkR9w3QngqVBSJEkSTf/5H7l1tJI3H6K9PQo7hvShGFVq7Euyc1ht7Wf9ef0g
	 wMX4/HE7Uo5/ZJ4OoM24VtLo5iVoLz+P+fFjQmcJbUXvW8CESabXrRFUV7Te6ViUcNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495628;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DZEkcLm6uqNuv157eOtNNYSG/yxKrhfgQY9PJ0jSIG4=;
	b=Xq0lPViKmgctdtashfga7AbXXo3llhvmjmZbISvEBRU4R9Q6F+Rgj+IiVBV0gw5sxw2z
	 SmxzYL/k8kVWryZKwiBLyxk5ZqN+y6QTryu+j1Aq/XYzPynBRr/FHXioIYz0L07hUMWcG
	 1kpxj4ib4Hgx+5/fCO19wST3CAR1I81RFKmVM/p8lbkk8QVvQMjocv8ubE8EXZ3HzJe+q
	 Ih/A+QCkK05YEuWpuSCELfFCv3P7qn5KwX7oWQlJZU0u6RUymbDkL03xiWQbTbf8SuOUY
	 DHSfJcDK6Q9GARF9AITCkpt+L+AKEBPYrcClv5ESOFnI8Nyd0IllVIXACuSB6ss+FjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.173
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com [115.124.28.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346D0606A31D;
	Thu, 17 Dec 2026 08:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1351395|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0118902-0.000177375-0.987932;FP=8061743345130683729|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kPxdOcS_1797495611;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPxdOcS_1797495611 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:20:14 +0800
Message-ID: <26aabf73-7066-494f-9449-3f2fdea049da@motor-comm.com>
Date: Thu, 17 Dec 2026 16:20:10 +0800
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
Subject: Re: [PATCH net-next v19 4/6] dt-bindings: net: dsa: add Motorcomm
 YT9224
To: David Yang <mmyangfl@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com,
 wei.zhang@gl-inet.com, sijia.huang@gl-inet.com, robh@kernel.org,
 willemb@google.com, mail@tioan.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-5-kyle.switch@motor-comm.com>
 <CAAXyoMOV5sZ_kEuZa4tpcvZTkUrddovuq2eVQP3b_S41dBgL=w@mail.gmail.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <CAAXyoMOV5sZ_kEuZa4tpcvZTkUrddovuq2eVQP3b_S41dBgL=w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/15/26 21:03, David Yang wrote:
> On Tue, Dec 15, 2026 at 2:40 PM Kyle Switch <kyle.switch@motor-comm.com> wrote:
>> Add a device tree binding for the Motorcomm YT9224, a member of the
>> YT922x Ethernet switch family. It has 4 internal 2.5GbE PHYs on ports 4-7
>> and 2 SerDes ports on ports 0 and 8. Any port can be used as the CPU
>> port.
>>
>> The YT9224 port layout differs from the YT921x family described by
>> motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
>> give it its own binding instead of extending the existing one. This
>> also avoids the dt_binding_check failure caused by yt921x.yaml
>> declaring compatible as a const for motorcomm,yt9215.
>>
>> Also add the new binding file to the Motorcomm YT921x switch driver
>> MAINTAINERS entry so that it is covered by get_maintainer.pl.
>>
>> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
>> ---
>>   .../bindings/net/dsa/motorcomm,yt9224.yaml    | 140 ++++++++++++++++++
>>   MAINTAINERS                                   |   1 +
>>   2 files changed, 141 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
> I think sashiko is correct, add compatible to motorcomm,yt921x.yaml
> and fix the descriptions for mdio[-external].

okay,The next patch will merge the yt9224 definition into the 
motorcomm,yt921x.yaml file.

