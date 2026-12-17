Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490254;
	b=x2bbl7az7t47YMCbYGAxShDGFnlTn2y0UlF1R+yh+Q/8fQmWHBGXU7S73RBAotq3VXjG
	 gvx+Y3GIDnGZYaD5WPNtni16ei9itHqtjynrQfPp54bjvSD7TBEQBNAheZQ+zw0uqsBBt
	 osdIFcdr+LsQvkfbZispG9CokoaShb2i1gJ7y1d1JYSB2jP7rWxvHkroWVd303mxl9gzq
	 dxEMDloNfafp+TOGA5+e+Hf6ApkzWILQrkhGFewDRHqKQ9JHT7SEu8vyzCYdE98NSgDnH
	 II6wMOhBTn25maRi8IouTF3/GD/eWf6oZY1C0Kp+tNhQEw8jncH4JZ/HSBD7VeTDULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
	b=NJ7nVmkIppOJGYwJpX+Hf+VER+iTsC950bYumLxO8idehWjMN5YRFDR7HXDsI7Jtwdpb
	 6UunB5Z43aaFsZdISbiaJ3CB2VIMWKvlqk8IzL4s55LdIXauwn+o2rHs4NPKs4wjlSFj2
	 eUe6yXeE93dgYwYYagZles28538uU4m6KxsKBW6+0gdIP5+6+AAILAHp92Om2Nqlb4eB+
	 pZJScVoiyPafkiWbxrH8+FKuNcaZCSy8LR37DuZhVLItN82Kn/YstUMHc273XmOhLu0J+
	 wJVvdA7UpRyIpzaEG2zN4avq6US9AlIde9xaO85O309trHIoX0OAt9jmvj9H3BGSnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305B6606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bIUk3584458
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8dAJL4oh1yVugMquBVq7wQlf
	EhaUaCm5qHkQyY4oCQc=; b=XkOFJ7xKomg1zSeNRLYAvIA6op8gIUJ4Fgrqc8TG
	SthcVLMSLdN+dHNr8bKV8WH7T27lVWMZjs6N2KW7J9ZWZNdBdnd+02zcgROuIEgQ
	tfcMtIpUVaVUUYil+lKR04T0mCeQZEi5xtrCP63LqtWp5j1kCPvh4DvM/ZSWYXez
	8jZBxUQdZ3GwN57Uuw/uio/fezfQfRakBf1/V2pbmxmMoZ+4olqvonjc/TJ7puHJ
	fBqEJuoFd5GRK0RhJY08V4o8D983cf/EPTVSeUENuvPXyKgsevX/KQpVbD26sVs0
	Rx13KRZG5mbZBlnb/69yigWuHYOhPoArKK5WsvpFbGvPpw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74dqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso593925b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490252; x=1798095052; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=ImcayR12PowJQ2VsQGHsbnETmiKgHkKKWrg+jNmHgStHUPkhb6UYGPxHcfbnMqfRsB
         8C4ebU8PvkjpJ1qIwPLSOuFpk4Lxe/tDg+z3Ycxr3j9L+oumUrrMuD7GEjGjO8CTEbx3
         9vLDdjpG9x9Eg05ygjuVkTB6CGdUnz8q2B5N/HaeL5Ldn41Y5hWKCFn/xtildAXqez25
         LN/2CPcrA7u+ONWX4PSoEwBKuXz7gP1SEL8vmNvDXrcZBgpIr7oWsFxbF5x/vokK3Xz4
         0SLAPSdhPZR8p5Gb6GC0t3+uSEsGcB5ande8P4ifZoR/4C7wb7wLaMO7GNqj4gLBAaT5
         SjcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490252; x=1798095052;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=usOSExNq0kwC3h3ut+PaZSuwMXxxDJBnDYXraDI910Z4+POK7dU9wbKlCzaaZoM9eZ
         JyKgHDsyRLT9gmcR9ohpSQC5XkPDE+C84QnfkbRd8V9KJkXz51REojTH8/Glpx2A0Qod
         egaLeFa6Fi7m5nHwtQgp/6d6KNQL6a7V2sgvGOktY3NRACA+fVwWkKePhIjKEWXWJOXy
         bqo7cCoxEHX3Hc6MzKx6AGD9sAg8xWsD+kY2/7b/0YkdfGbMzr494E38OmKaMqwGeDk/
         KoaOSd6z7wF/m/5RhVJDli1I8nm+nT4fSmO8pUAcMbQ30EmXcBUWBONCedc2dxsgoNnL
         j48g==
X-Forwarded-Encrypted: i=1; AL+hErGIOmdXWjaQl6XSLcOXhCjaXdyEDj2pqmOqUKS9GVtge2/Cnf+bEXDaJZirTeY5q5KvlYeFzooyPFhcGjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfn26slslcm8HUoIQPu7k0zFj015AF7RYh/fXjM2F5r/lV3KX8
	AjSmoEHBkgrZCTW0MFhDNHRJURiwIi2irTwpAo4jwr4ILDsDq09qFtfJ1C5bz3raNCwrdzha+mv
	16egXgAyUem3jJun9grITuKnOuh3K6UhPbGQIpUrrIS+07CfixTaIJ4UTaqs2f0jgdb4=
X-Gm-Gg: AZFdTZcS1leuwv1l5PwLAE2eIVEeuA/3kkt914ZnaHQEbZt7DrNnDLgFkXxAE5BIlC3
	wNDMn29WUWUxqvQ290PU7XOese8+gLLsMC9CgdAJ5wOztGcUw1S0AlLddC4NiHedBstYXtQdXgM
	Aji7+KNs3ajowOT/bees2rdek2F9Y6llxblFraEsZVLy6VyukXu0IOsSjzA+yxwmlyCFAUrHX3v
	XHP+U/t606vDqKatJcfP2wIAHIvwKoRM6xL5ITDdOh9ZhnSci1APpSHu4iwqU9JWjX85ipsip52
	QAbvJADHhIa/hBKmbNMCRN/jc5/fI5akqzcw+ZeevYRK6rYYI9wfGcCU+xIRe7OdQn2vDzrnQZn
	wlxiXsEHsxsKr2CeMGwr/VU3XqymdFwkLer/h2HtcaURXHHurnmIVrFs/6ayDzF63uVxek/oN
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666578b3a.39.1797490251701;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666561b3a.39.1797490251234;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm6999263b3a.34.2026.12.16.22.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:50:50 -0800 (PST)
Date: Thu, 17 Dec 2026 12:20:43 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Message-ID: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX/5SMhLvZU3s6
 uCGf5vy+GFwfUMpl3bTrNbaz0HOwA4v6x6xIazrW3OiXXTlCl5MZSFuYgjGwAoOx2ib2V50orl+
 bB/zyKLfQw8kWSGHFGlW7Od7HCWFIbg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXzb3lDaPptoMm
 AC79ZZd/g8J0UxxJ2EkTAeRrQzynISuYcgIF+KVG/MQMYHtZDxxZDFSnupNj8VPKy54Uihxm5IK
 N6EpgucJO+8laSx8Kvo/Ev1/n2O+ccHv9C/KxitxiCa3/7q3QeHOYd5yX80qXd+I62JDfZm66UJ
 jjgtohnTriRJb/JrYgjgAKjPiZK0pHNBR/NuNWQ/WpyE/DqY+O1hVw0wZJ2Rq2Eop7lzaepBzv2
 EJPo7yrYDIBgDTkV7fGb/sxVUhMkQFJ9JKNPxTFWssXdFJpOKQK850Zthyb3CE1jSWczFAYthfH
 T4a7kKG/rdKqYykotEWxx5dGbT+gt3/PRqE3CgrtA4fDdfVqlPXteCTmsODjasVnlNlw1Y2St4g
 ju15swAXR/C1HhgWhXnRCqo+O/iyfTvs7u5BCDJw1wdUxYCJy/ucLvszIOJJYiJoGrY1yhBuUbE
 l20Nt7mP3h3NBcQg2Uw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b23864d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=ee_2aqc6AAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=eHPiN4gzVGcp_sCE5DwA:9
 a=CjuIK1q_8ugA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=VOpmJXOdbJOWo2YY3GeN:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: pKrk09VVGf3JkmA0PMuB_7clMNJeGEQz
X-Proofpoint-GUID: pKrk09VVGf3JkmA0PMuB_7clMNJeGEQz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
> From: Daniel Thompson <daniel@riscstar.com>
> 
> QCA8081 appears in embedded board designs paired with GPIO controlled
> regulators for its power rails. Add logic to allow these regulators to
> be turned on during a probe.
> 
> In order to avoid the complexity of tracking state for suspend with and
> without WoL we take a tremendously simple "always-on" approach to
> regulator management, essentially relying on BMCR_PDOWN to conserve
> power when the phy device exists.
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v6: - Added Maxime's Reviewed-by tag
> 
>  drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
>  #include <linux/phy.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/module.h>
>  
>  #include "qcom.h"
> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
>  
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] = {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev = &phydev->mdio.dev;
> +	u32 count = 0;
> +	int ret;
> +
> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret != -ENODEV)
> +			return ret;
> +	}
> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);

Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
not a required property in the binding.

I am fine with both approaches, so:

Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

	Ayaan
