Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015383;
	b=odlBvzGfe0B9cvcwYBwqV6QnVKqWhSocP4kVwSWEjex6A5Xj2v2XFqu6jDBODUn4+n5W
	 G3/vkIu9/VORKWnSp0+XaJyVTwXTPE5//Ki4iysx1Bo81OI0I64fhcVMViHtCX7SJYZmp
	 FQEJ9O31p2KwgT+z3vHObnhF/XOPHnjc1zMqhsgbDXnx2iuj2fxmqiz2/MlUcW5F0oEU7
	 X/speSv9GaGnD4wXpWi9etgwv+/OmSBbT4kN1TyUwq8OdQ0B1l1hkPcHuplFtJNDaxpl+
	 R9Z/SojVsDaOo979Eu1H6kynQM3aNmg9YxEC1bFMRAlV5LkO6tLEsi3lUiY/1EjBCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
	b=tUdUX7FJYj+a33j7NHpgnEl4TIv2nbIam5kRZ1rRvRO9esOlCrdWeXz4ElzOFuKqkRkN
	 DubTesnkorEzvkAPvUguY6yyMK3iiWv3eg54RwJ2sBm6rFvjLLQdOgQu/05ld7I2WZYTb
	 4KsIBuVp9S1odaEVdOAcghusSLk+iMZ9yHluC9KlePiOOaAR3O7AKAAJx7HJ86RhXVN+t
	 vbENTXvvGw8//7IyU8HKJ42w0Hg/xXRuuOH1wytg8TFxhTcLNJUXHAff7R43fKnZ/U3uJ
	 HkV1KF/xfl1gHF+695zTiDSCJNdTWaocmvcJxlal13euXA/HYk/OpINXm+VzUPeox0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGqs2s9h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdM+U5dm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF6B606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGqs2s9h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdM+U5dm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4nZJ2014690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=; b=NGqs2s9hixJhWKAD
	hOb1VBmwFlIzkQ+5184qmgKoz5oX8M0GWCIWD1VTV8pBgkmuNSNpZCiJeCaS25NJ
	GMKW36qrVX+cMhqIi2PnhwiNfJHTNS06rkoaekmU+cgBGcO3gcQ39oTTaFRTAKqG
	Fu8Vc9W8ZJCrk8fSjSIIP5CyEz/vROTZpRJzifzhYQLsAgYLadsQo4udj+Hk/y/5
	sOz5vp1rKX5y2GmiMXDDEU/3lS3v698rFOawdn8i3VmG6o4uaRqv/UtggElg+evM
	r8Wzdg/w+KtQ2GFHpUqPZnHpJbycj4jygeksJkRG5UNN/qmHwkOJZN9CkYCDa1d1
	AZNImw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nre62-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:56:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea074cb4fso8637171cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797015381; x=1797620181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
        b=SdM+U5dmM7Qjz+hIKnc3KcPhZrJBECn9vexPTr8GSwBKDXD52TTmaEMDM16nv9z911
         ZvOQHIAT0QK3i9hicP5Du5ggI2HnvTDYJBgnscwJCbccRNgKVx4UqZryaO317g8rJx2R
         9Mn+IPfUJNeVROlRxtiTf7381HWT2HKK71VGTfEKWrqJpFxpdTUTiK0gdM/eoCWays2z
         ePTK6FTvuAtBtRxfidCBuEkj265D8SMRZmC3ASS+yEbm/IgaF6VBpODY6W1X1WpPGSPg
         UP/tqjimLOnBHfk2mTfG2yT+uX9JNgyWaz/95jNE0nVNT3LeaSAvQGDgyZP+xR9Dyj9g
         O/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015381; x=1797620181;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
        b=ugt6MyB6Fr39WScpV70iUv9v4+7zlxs9RVDpfx8iw82gUStw8tF/x+KlNiaInxdggt
         opTinRXOixjGF+LioCeciYmjnsuDPlHzNdzduLHhtXDU0LNPIgKqW1duBd3fASTROt/r
         YhK8YfFH15HIYuZ6modgmQx2WnQGY6yWqHGZd8qV1Dwfz7NBHN7WzjbHIN60jj5BplV8
         VF7XLpyB4C2/E3BAHFl8WNfV6XonqbDnw+9bHSHVH1SEUNYqEfZNt/MkThoGeesnaOz0
         /IAJ6oBUk8Mx1VdR0LPg3wkQodQBWjYhSotWhk/Jhz8yOblfGqxLIWzrscR7HabUDjp+
         wc6A==
X-Forwarded-Encrypted: i=1; AL+hErH711KcdJnsl0/rHtDrqJSXUWYXtzstpADkeEJw1gYwCx0OZYZFOlL4uDADwYb3Mlm8xI+4Up6wzk4tcdI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2kfUPU1fmn6scE9kl7Qk+NCy9276Un7iR6TEhfzGtwYmzgR6I
	T0+VTtb+3DkgdnHLdDcbQrqVzz7e1DeGmzKAdDuhvUeg2IpEPpa2zaTxdCdJDLycpvjFEZRQ1uZ
	CQPvWzaxBg/OgA4lk4FISqJKE8X2JvGo0J5pax31EkpwPPivOcRu6niODumWJSVreasY=
X-Gm-Gg: AZFdTZcKqmCAdM7BCV6cwWQ2LrwwbD1flG8Pene5iVILJjVH+UXsQWwrks3rrc7cOQQ
	brU1DrXZ6IivWzHVI3mXfnuFkUVk+8Vrwubf/1Z5IlLwyiUTJxaRUjrXJ1YimbQRYIHdESgB5l2
	JqrbKJpfirnAnhLzJfT/GWmkIggF+YZB0djWp+lCI82DZerc0FOu0Eh3mfqTRo1K1Vsw8w5UeZ5
	0f7LIBQmolyIkRRyYwXM8sLqZSKj6TyopF2VzpVn8NC+LNOM/kGwkviEWdwL7IV7esKkC/LQC4h
	LdKMZXVuGXGXDNw1qxC5otU8ZC+jNMwOUyIAZ1ctPlzfEkxWsN+mgFr4qST18yzGdESxruxc/vP
	wmhverohB9DAxcjb7CztU+Qfi65koYj45DLbMMsH1XLdMf62beKneyU9h7KlNqqj41GL6FBliSC
	aBOxLnXXVSEoeOoVeWEwaLRDpvjWjYrU6/QmSHf2lvZUdsbuNhc+2lnow2wncqDnUrRAEnY/BNH
	0uFWbI7gAB89OAveWKi+s7jnRPtWYjapjm6bs8V6dtbInv8ykqRRQ==
X-Received: by 2002:ac8:5f0e:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e99112fe3mr61587501cf.71.1797015380698;
        Fri, 11 Dec 2026 10:56:20 -0800 (PST)
X-Received: by 2002:ac8:5f0e:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e99112fe3mr61587181cf.71.1797015380240;
        Fri, 11 Dec 2026 10:56:20 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm110145566b.31.2026.12.11.10.56.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:56:18 -0800 (PST)
Message-ID: <56920106-65b8-445f-b94b-90fa906442ba@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:56:17 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
To: Andi Shyti <andi.shyti@kernel.org>, Kennedy Cheskaki <kkituyi@hotmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
 <axsdWBTF57fA8VTU@zenone.zhora.eu>
Content-Language: en-US, nl
In-Reply-To: <axsdWBTF57fA8VTU@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX+LfM3ogqsffg
 h6gSnqU2tstA9q5LiDjfWkLzAbRjWoJmlmANT2ZJtUR/GGPf7Xud46evTAM0wNquIJupwb6K9wU
 NqjO3HuvGAH3fZ3zcZ7JhxLDDX6NCwk=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c4755 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=69EAbJreAAAA:8
 a=Vb95vKTBQuLr27NvtmkA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: SgqwvKM78XmBugv_bSPm6r4ohAcSgLzT
X-Proofpoint-ORIG-GUID: SgqwvKM78XmBugv_bSPm6r4ohAcSgLzT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX7/ssy+4Ky2xf
 OOVin8uG34XEx+FzFKNFUmbTbBf2g6kLpUJN2RDE5oe8dbnyX4iUjZiyWidldoH9eUd8jSHies1
 t0dpeKWMnYsaSsBijYR36JXOiSmuiw19XS1nRat2IJ4I3C1K3XrwXb0xQEvYfyS0YMEEH+1hufu
 F3pjV/d03tzuvMqgSkUzElQ8dAwZ2E/0VAofE8W+BbYpoG0Tc+ICuQ5JxfQOzMAAjjMWNlwiA9R
 PNV7pl0Jb2N1GLfvZ3IrLWb6zZk70ZxqKkcOecj2JgyU2gPYTp+k7IWKd3hza7oNP89UuOfCNVP
 eZrhbtfk7iK8nW6wsW7qEbge34X019Xt+IKVUTJ5bdfVl7aky7O/jn9VP196Wdq+uST0IOk2O2Q
 98ScTdR3JS7Dt9sQncXkf9i4ugVYafog920Xbss4QO+0okAAln8/XgSUnqg31JeFHuDRrrfGj8g
 g6DZElt7sHlz4bG9LcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110075

Hi Andi,

On 10-Dec-26 22:46, Andi Shyti wrote:
> Hi Kennedy,
> 
> Can you please resend this series so that all the patches are
> properly arranged in a single thread under 0/6? Something went
> wrong and I don't see the rest of the patches.
> 
> On Mon, Nov 30, 2026 at 01:08:22PM +0300, Kennedy Cheskaki wrote:
>> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
>> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> 
> Please leave a blank line here.
> 
>> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
>> ---
>>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>>  1 file changed, 27 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
>> index 0f1701b..22bf83a 100644
>> --- a/drivers/i2c/busses/i2c-cht-wc.c
>> +++ b/drivers/i2c/busses/i2c-cht-wc.c
>> @@ -10,6 +10,7 @@
>>  #include <linux/acpi.h>
>>  #include <linux/completion.h>
>>  #include <linux/delay.h>
>> +#include <linux/dmi.h>
>>  #include <linux/i2c.h>
>>  #include <linux/interrupt.h>
>>  #include <linux/irq.h>
>> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>>  	.platform_data = &bq2589x_pdata,
>>  };
>>  
>> +/********** Athesi RT80 charger IC settings **********/
> 
> Please use read the coding style documentation and use the proper
> commenting format.

The ACPI tables on these x86 devices are incomplete and lack
info on the charger chip.

So this driver has per board info to manually instantiate
the charger chip on the few boards which have this chip.

These lines are used as a marker to differentiate the
different blocks of code for each board.

There are already similar lines in the file for
the existing 4 supported boards. So this is consistent
with the existing practice.

Regards,

Hans

