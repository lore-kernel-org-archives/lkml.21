Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760194;
	b=KdrqhdEZho8ELLcs4mUpLk5FUxP66abImCjMueIFThyqovy4PtjZyXQBo9u2Z5b6w0rg
	 uyRKuWteV3cH2vJLtGI6K2ixH24JMGrD+pggerWsEYY82VYV36ND5tO6LimHzG26WGW6q
	 5IGYCm8yxXnr1rrRavtsm1D+MZtn1IXSi3vdlAYMbkZFyXHTBMMWsTlcOwPuqJkqBMtms
	 hpFjcAg6FSgLKNIe52dya7figewoe+nf2dyngsY43LwN1bkzx7wZpvIgADrVtR9W5CulR
	 6amFMkDeLSOHPtpL6rzfSiJ68y+GW0f2eUCvEnacQ2k+zdrESQuxBoHXCPdA46rh7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
	b=CzbztWiaP7dcOFTcKou8FlBN8ai9uRWIvRcYmkBaNq5BdWC5DlEWIMIFiulvD4DXkCyu
	 FrdAefLbXdzjHwv2ZecFcC1mAM5OZNDrkBR8p6Eui9Xwhor6ACdJa4TWiWCBgIFRoXP6a
	 fzBBMEKrmB9Kdx/EGLHVHPWlFW3QapShT16q69STtQzqIDYxPGfMuvhGZaCS510mWcJ6I
	 U4pjb/TWw/KXTGBwt0fI0YTTzmZ5lhNz79H+nC2J28eHpPcVUKNsqvjkg/GYGD6ZAaRkF
	 RQtmVQeSuGK3SBq68PnKIgF5S0DXlf8KQBY+Adi4NQ7CrRtm6whyRpDMNnio30NSEVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIa85zIS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQlK5hvF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0728606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0728606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIa85zIS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQlK5hvF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8JrJtN3647671
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 20:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yOg0zTXZn3z
	5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=; b=LIa85zISa681w12jbz717GjF6mZ
	sqzPcp1fIIRiWm0cGKSm8jI8VBDliwlYXvp4RWTrKPO2sssRPld2Zha380ov/hDZ
	oq1OrSS3MVkOmoaADc4VjhBWQiG3WZIxkANjWBYbFN5dz9vqEBnHKcub7xtU6UPO
	mqxhNNcD9VNobhAC9sAj1yKpBfeW8fwG8S2rP7bqG7Lxk6hJNMjDZ1kXLEqGswBf
	eOVj+39cVjot8rWYJ54Xy7JXVEnzL/cOmP0ZXqW7fEsSkkfQLlli/1M0akNTVUBG
	2Hupt3Kh35IkAAIOKdeID/CAhbS69aySR+VEh8BdwGa5kEjnuhwDopNaLAw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres81gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:03:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso81673a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760192; x=1797364992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
        b=bQlK5hvF78OMkrXEoM2BhavhZCQqrfMJT4+jL6Jg05CgosZ4YtuA19fURlHQv5lhek
         FyqIZSSQocvIsT3nx3bUmoIdzL1K4gBixyVxGycvh5sgI3stUNuvWqddkcBAUfeiYyb/
         youyIacrGkarpyEGI4J0+sl5nS79/EBNki6GHlb0rDMKm445RS8aOWMind8bII4p3Ts+
         VvlAtFpEZr560oObiLLZwBhUHqxx0mp6Kqul2wZwKT1EgXi/3Jv6f3ePl/bZ9EXF2Twi
         eP3Zd02bbRujQ4gBG5O+27gk2Wo1uC93u1nwIgk70SZlPqycS90tq+e81k+7blUJtfth
         4bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760192; x=1797364992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
        b=YdG6fO4WAQKJ8X/o3H6uepOyUAmqmHTkxRyxprhUer5shnkjPN2ssc3lYtdE3ivG+V
         XPWR99mx28eJj1IgWstngHveGEz4MnrqCIA16gUCUhvVbHuEGZbQ75/A9n5t9OsyPCPH
         97wClpjFjs6gOIhjN9XXh7Xl1q3tUOHLYKyHs4YHC8XxJ65b4Moh324GyQlsJ/TF8isT
         pqapLSNiYUjRHDGYSpdt13tIXTcRR4WmwVGhaFbQJ5AKYZp5bvzNvW68lv5b7/dY49Z2
         Ny4vWrmdcHPHHmoZJmJTOHx2I5BnbzHt20f3MfiId4tWcbGuFCyEU+3Yhtv+MCL8irjt
         00LQ==
X-Forwarded-Encrypted: i=1; AL+hErEoaXMZUHtYCLOnkbeCTvqtgmvlP3mhyskMsjtdYxoDIdR7TZYZ7fHmvPcl3r1YPJEWIhMqlBmd/dTQMeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eM/P8/lWdsyrnw7NN6SAMBDd63dLFnX+t8oUSKtljjCWuoF3M
	krJJjnf8HfU8xXPYTQ7tEyLA93Q0x0T7hdlOV6CBHxS7wavwzOZDoMwtZqfLslBD4czLrwcJYLj
	quH2K/zXnloAqZmej/xnGBE7omnpexkwX/Vtq52IXzEcfkosdE6kz3/fPL5Fgcg6J/Cw=
X-Gm-Gg: AZFdTZcku57ZkE+F6/7a2ivYyF37V3u1uvy/W+Rb317Xuk/0x0bTkytfhvgpr4DXGBs
	0w/4Au07FHVXEnHOLfJwKlWBk5KFaY9lqwr/Y0Jt8BeU7E/iJF07GWG7d65eGMdHvczLARfpgrM
	RNVkjKp1P7LO9uk0qiWxlKz1cYxm6rYjDA9K4oFtWnMKaQSRtmtOZzqcr6DtDwvsRz0eXwIBBSQ
	dM2vG3s0QGgwRy9mcoA/2VHBOcAvRCgH4Rb9DPHn6FHvj+tcdHltBZw+DQUZIcpBpIlGkgo67CL
	QXOI7PUjJ4n5wQcfFMS9wLg5PWeCYmE+FiA9qxuopevL9N/2pJejJuBxA0XdEEFMAscrDBfZo1A
	9nRpyyslU+dap/PeE8oX4y6iUpb0mM/OiFhwUWxt8yhccHe4ymN7BjKaQrluwn4R46mpmiT0b31
	2jqW+k0mk8Y3jTyobG3i7qbosNy/mRQA/TzZ8HVcp0Xlf9Xi84SnjSZjU=
X-Received: by 2002:a05:6a21:103:b0:3f0:9b9f:f29a with SMTP id adf61e73a8af0-41c56ca4c45mr391994637.2.1796760192328;
        Tue, 08 Dec 2026 12:03:12 -0800 (PST)
X-Received: by 2002:a05:6a21:103:b0:3f0:9b9f:f29a with SMTP id adf61e73a8af0-41c56ca4c45mr391949637.2.1796760191816;
        Tue, 08 Dec 2026 12:03:11 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm108749a12.24.2026.12.08.12.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:03:11 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc: Document Seca PDC
Date: Wed,  9 Dec 2026 01:33:01 +0530
Message-ID: <20261208200301.937195-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630527077.127483.6572019673222177957.b4-reply@b4>
References: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com> <179630527077.127483.6572019673222177957.b4-reply@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfXzdS7aclPh1J6
 9IOiwvpk0buOMmyE+OyfK00whM96fk1BoWec5PscKzrdw8a1ErISXeATtZ/XVx6JDUjDjwuiy2r
 ErmlwK8jBEeZq0WzFTH5GAsgwimteSE=
X-Proofpoint-ORIG-GUID: Cuf8CzzAT5AllhEFQwCdwvLzinffozZw
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b186281 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX2QxBlRg7Mx6s
 gdNjQbMF8OEis05EIv9MvfTld7f+AiksPbFpPJy80UJhBTIfNXdDENvwt5ZpnmyawhDwB2KMngo
 e2+omwvRTbUio5EmJZ3du1rnQzD1G/puFon5cpY1MhDH84NhgOO/1xxzLv4f9RLkgHur60C/+AS
 wyqyshrchtP5Mco7APF78wfvM9LPOfVe28X0tXK6X5mI8XiL1ReSnkC+E4YSXCKBkFswxlE9cJX
 P7lVU55KHjIkMiNzfXZnB9D8bZb/EAfXYDj2tlNZVi7kuz2pM2E5lAN2iEJFPw69ZugP/cUmCgC
 1IYbd0CItpb50QV6Ciaeq/Yco4zGqRNer24HdXKIV8Sc0WR7jA3Ze2BE5LzS9bMCxxj6U+59OBs
 Eslfvp1+K3vi6pvkOXt29MGWH/eIDuO5zaaXQfM5Nzx3870T8Qjy9sLnu+zM89g1FX/6iQLyeZv
 AqwOb/E0qyr5Q/PfELw==
X-Proofpoint-GUID: Cuf8CzzAT5AllhEFQwCdwvLzinffozZw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080072

On Thu, Dec 03, 2026 at 02:41:10PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 17:52 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Same questions.

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
