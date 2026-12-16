Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420875;
	b=c8SujEM2pfgvZWHLZHbvrC+g3d7I9ETZhZ66P+fjAEe4sCpkbswTgra11fzTW6Sq52kw
	 obVaLKgLKWfFTPL/WM+PbLtySf4zqSjZ9Tk4QAhR7LXsdJiHchfF1jG9Agk/3nzjXJ12k
	 h2OnfuYGzUwhYaWEfhJaa4ulul4zZmZLZ9TDxDsXUhG0Gh2hETMwzlXCyf1jwNzAX0tuF
	 vyAmwFlcUIc7b/rktlkTZp1nWCLhSmBQzAjo1w7gPXU9JiLmdcYF66LGiNGqTy9kIkDM3
	 VcIMnsE0YftmSZeW6GV3R6uey0SPbHJCZqEL4kna69cngbJU6cRdc+oIkd6kGJIKofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
	b=g5OTZQrbp7FB6hyAnMCnYJP8byJjfevQrVvmDez2C6pTnbh9x5LohsZAX8fX76QP5ovk
	 rH4nlMhTt83Jau2eBk3kv/mCtiY3ht3/dROigyf/x9rRnxwTgrepxSTEB4qLm8EAFrlnf
	 H9PIz59ccaVlJ9PmsM9xeHMnewBtqVyYTC2ycvannBQ+7OTozkLtgy7y27waVGtYXsl2M
	 mAGqzZ23S5lh6FTt1ff+o3wiiKHgxmgf0jPZ+RRS2zeqBpPal8RK0QTkPXJY5LgSqJu5i
	 1KLfenPIyZdIpcKCEDHbHVEhvRGVRf8v9jIVzWCdUfzsLCwulH7nEXH8gfuhP2zYHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4F7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB2u1u1372709
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rhZJTQk5uPz6hD+ml4xvZHd+
	5QMT5lyrZ9MZQ8vLiRI=; b=BdKy329LsKYTuvLmbku+TbGWXRbPDeuovkz2ezIs
	1cTcbvYJSibmjXdSX7T8YIKsM4OEC079SjQqoAaOqlObidgDhPWv/OHARZYgM2Yk
	cgqRNP11Eie/PSkl04FitH24CRHnavTRTOxCUBLc1uZn1pXoJ4E7EFFzjoFHvNOt
	NIaj/RJlQCzwQFkYVsN6NTEPFG6sp5KqifsD+ks6956jPCbnmthTedUiaeQa0/em
	Ev0XLtK9cL5y6lFZZpXEGYmDooaxRDun+G9j0CFOk+JtsdxWUdqkR5X0ssIRwcPi
	jTb9tELeGJIcZ+IHXAB0aU268tKfsRRPbA8tp7/kbWm49Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse704mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:34:33 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so21716721cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420873; x=1798025673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=kiJvUZ0tJpoS/WeFEewPDi+uzdcuDgoMZfZDVbb66regOHl3zPUifvO6JOSadvkYvV
         cNQQODYVIyQj+Cp7vkbzMozb/y+D+ymh9c4jkaqmjL/UCN+5MHNpShNbpl++p8uCEpxZ
         ycTSATxyTapNoNJXYhseWQHKnSFM9ar8N7bPBU1TIBCUXcLRbRVy74G+LbhpO0XAo2UE
         iCN4wLqQSitk78EipHoF6OcnPNntLFa5nXY8dBvHKZJx+Juv+Fd4CXJfsqsdSbZrXSsy
         TVKukA77rf5yDcu6aD00EPIawIJxrZ1/s9rBAQYZUzzgvu3GmsZ4LQupGalLAHJ2q/xi
         yEjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420873; x=1798025673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=T2wouClSckRrcjVHJXcIQGxYcUeS4XQLmdxbDe7k92bgjebF3svh7Zs9tGqVs3MWf3
         4ZnLLxT5EwmkCusINgK+qDqVnS4WIBhhnFTQ/uT4lHJRk1QUJxB4RQF7Q6BIje0FBJ7V
         drBoDjFurv7T0Ug2LOWZSHBWel5fF4dVpFIcLbtRYmSmAsJ+pTbV6QoSXm80NW0WkdG3
         6GR5ieVrwi6iU8juWw0fSgLVhPohcp1AoPiHhUDDrcAKS+nT9wrqW18TPcsFoAZ31F/2
         DDTBscjBn5NQsLP9iXVj7CdLfw7HojH7q8Hab3/YSITwc+SVI9N7PaFmXJK/8MpPvd73
         o0GQ==
X-Forwarded-Encrypted: i=1; AL+hErFGTt500cwyoRq8nfshwG0/Hd1fWebNSAij3MdcQoY8wWGRSx32edTKGz4VEn7yd8pUn1YFSFRiisMsuys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUZEt5aXFri2q3KgXIpwl5DeI0H9adm+qYqzz9+FcqiGQFsbIj
	JMBE+MfuXt4S5zbXtUbxd0kRmR+iVaKmJoL+4K2zwQd6vewyoCiSouZYPob/dsh5EvTihzPY5z2
	QLKUSChOY3RVHCZSUNkvdNm6ffuj2/lY/+ZoCX21B3G6KHW/Zp/eini1jFBD4M5L5KrI=
X-Gm-Gg: AZFdTZc4NITwWPw26JT4iPdKMqUbaeGxgN7uTGjjrSepZ4eBIpJ+RHAvO7EZ9CCR75r
	vpNcoUKVTg6dvN4Myk7RbJRLi9X8KCqe6rjWbbK11Jr/WXb38Y7myVhBRl9Bdsp3eS/fYY8N4Fb
	JbIzD6xWdHiXrd8COYXnhrdeZNsKJ1GOwYKAdtWi4ebN4YkJNbky3CNyQR5XWDL6p8zp6ynGYoP
	kjBC/WvrjuaGB5BXyh37jEGXvQ7bgFaCwJ23UvM7t5PV3F3C72YZUTtn1ZT2WypmhgL3ddolw8K
	uMETpkMmAEIALUredw2d3CkOpYGa3zqHJsWp0IE1lcV4jnCWSOjRtV+uca6OXrS7dDB5KhB/E66
	b7G2ai0OOJag29frKL1hfQtaV5mxfZG/Jk2Fu0NmgQpWbhvZTEyeuuL06u7A5PevtM5XkXj1s91
	Q=
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209491cf.29.1797420873020;
        Wed, 16 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209021cf.29.1797420872321;
        Wed, 16 Dec 2026 03:34:32 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm115733105e9.3.2026.12.16.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:31 -0800 (PST)
Date: Wed, 16 Dec 2026 13:34:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <hc5lq2u7d3neekqstmbnqazblzfvlilelbckelaaebg3lwagvl@pv3gm5aawppp>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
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
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwpDNgFkLblP+
 hAw7hzbtbiqyVczDRfFGFRRTLylJpDU1qM2YNLdfNk9tmjuEftrM/DMRvDlYOcpq2LkrB3HX6GR
 qGdRYrNmX2iwxT2A1vume8hVO21pQxQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX/YbXFiDy8CJ7
 Zjp1TJyne4rrnv7B1AMUPiXs/mY80heeTHHfpcyEyWBqHe50VziEURZ0Kl9wyuLjk7W24JSfe8O
 Y3jPRm8L/rGSF11JtsQoFAY+Ztpq1dp2Xk/38LqevQIVsPyp4mELN09CspXzSHGZLfwBW40LGvf
 MOQe2ygzHQgLH69W2QDXPBp3RXucxaP91DGBI3bGhsrT9TepLJXJkdcAMEYxYjh+JAvCXIok561
 wLgG24WMLfzRwle6CZusmvoimOhy8+aUo5CsQOJ3NDHAOawh0GOtGKgkHsh5GxxbobrIhCdswF5
 ztUpzstsVKhiPGWRJ/iOrR2sYzj3QgOQ/YDvyUKDcQ/HudTZMdQWmSqbI9IheGnygEUcIxohAin
 YmRjkXYJJ/+n8kvlnnA5LMYxFgcHxk7NBINdbDTsdGOz5LNoyEWf+uOxtZYxqUcc7n+XThXbcpB
 0qHWI8a1WU7DLXtYuQw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b227749 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RinT45Mr5fC8sfKEf8IA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: tg4K9TrcT-Hsma_UA4fkFRJ7o6dqpxn9
X-Proofpoint-GUID: tg4K9TrcT-Hsma_UA4fkFRJ7o6dqpxn9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-16 10:07:39, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
> > On 26-12-15 19:00:36, Akhil P Oommen wrote:
> > > From: Taniya Das <taniya.das@oss.qualcomm.com>
> > > 
> > > Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> > > Kaanapali fallback compatible so the node is bound only by the
> > > Hawi-specific driver descriptor.
> > > 
> > > Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> > > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > > Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> > 
> > Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > 
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.

Really, register layout difference doesn't warant this fix then?

Or do you want a better explanation than just "register layout
difference" ?
