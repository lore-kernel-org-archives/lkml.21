Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728548;
	b=2Kb4W55vqc+ahxsU0jdJJIkSnNuQtRMZzEGzD6FGMDfiPg9znYzEOi79yabYSJivpqSJ
	 EAoTk0Oe1i4mVfxHSeXpDKi1gTqLaZ+I3g1JqupIUOiavmYIYiT5t8LhHFzQbR0Ts79+b
	 a0UHRBfp/yXiadnQW50wtgCxORuU/pIQ4ctybqeliMSfGKdyVhe5adRYuItzPust/9etW
	 S8eemQQnOLlHVTR87tvcX7TNoDCb1Ca0b1T7wF2GMWCaudStB+w9QDztfWQgIZtwJnEOp
	 ywe9PLgRtu5/jplNp17HzspV+nU8JLYaXR51xZ89rZ8BOcofT59il+D83jL+xOdYNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
	b=CfH6C16Dg/tlU8jCLI8Qy0beqebKQfzpAZc5nWZ4FXVBF2xe6S80KjECgTI9T/OOS5FB
	 No5gNdNh2oQkytM5TVA+ljnD+I1WNdFM6hJ0cWrng84/I0vgPARXzfbB39QnTRbEJlqNk
	 8Raxj9uriSQNChgJnMNfsVZobmO9yvO+cH17evfLsQbcwhX74iErLFDDEczJaPkpt/LaA
	 Y4a4MS8nT8VbsAYyFeQ4BZQ6tH38IqoF3qTKmvMQ4rJWdlxH4zYUie1Yj5JFjYz2cE8qb
	 stBXJfuksDSfQiK6uJbdIOHf8Evlb2MAA9chd1ZTcWVP4ROxICDYwKb/bdu7fq+pMyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YACD2spc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpoGWuLf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E9B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YACD2spc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpoGWuLf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GbRK135827
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:15:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Upyzph+nhNRNyHRT4FVibJMV
	e4WJW8NVZvzrSyXJqVM=; b=YACD2spcxPNErLAoun/dEeO8BezH4L06B73ujUcL
	CClFRB14C42NxlHUecdCzHA9hx5UJF9ebn8p0den3TzdJ04MKdWMNH8Rb6awHXW5
	j0rRqCBBNeVTTt6jKv52laqq/6kksuILZ2sfeC74ynFAVuXizD7Lq53PCPb5UUA4
	MMO2rNwQi8/aaRJLmUJjXCamjXMgFHK8LjwH5wCTuYqcOAJhVn0bXtMzssdge9YN
	EeyGWPhSGrSgrcd4dlN5m+9tEonxkrZ3tFBwvMv9cxVOTSFxZzgXzzjU1xIoEmMh
	KPJNIjf+MmJEUdP4yjOTzWTTZjTNToeujdKlCfhbWgk7Qw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890m75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:15:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9493e89d4f9so607300785a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728545; x=1797333345; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
        b=hpoGWuLf/Y4OmA6OyGZh0ZWBljvodzuKkHZMOg5/28yWLZbKXlcmAxKlUIle7iHuVN
         WSDqktaUe3bgtFlzmHskZylcQg5AIlartahcL6T+qfVtv55kNkl5TVGj/HCLYNU0r7uU
         evdci3sxfxjR1bCV/W3ukj8ZSWj3LfhRTvW6g0iyVHAAZF9twmvTjGlvEBtIVikUg4Qj
         EXTTrtOhlu6jisex5GE26kKw0YJbS+1QznjIRZwYL6o74n35XbRRzo/ak7pf9OHfoQc4
         94GQinDQ3NhyNgsDmnxhjc2UMvOIhIMydVvXN+NvUeJuNXJI9AI9iIow9K5HGlyIaDeX
         baxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728545; x=1797333345;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
        b=0gwqoaE7isr6FnsRh1CPQ7rtNqh2RsZcdr71nFIIeKA1bCBLXeFpaF/y79G7INT2yQ
         HtKSGfeeCrAzzfJmJfpitUMIJAT7vgspu7UsOfPkHvgO2SQ/aONm9M58TBpKtlCqKc2C
         vTlGwJ3ofhR9X20styuInpPIuOyTo+ZEKjubJBpxo9QQ8R9dc4H3v/Xcxy74arhokrRY
         Bo19wtPlV4GXJZ7cshL8yb2j1mDmwKytizn0Uv7uGEpcf/UR6QiU/qCxwnWJsbPRSqEV
         5wir70/Me24rCXHEDCmdOkHbffpl99NzmCrpsf9w7dN0bLkcq98WwswErLNO7YSmE6XD
         51wg==
X-Forwarded-Encrypted: i=1; AL+hErFReBftqem4cm7eVvsDBu4VXp2Wm7bKswzv7tevReS0f+gobRfn5+alEePhHzTyHeBLn92/t9edgNW6wTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tnfzSjO2FyOEaI4iWLKV71A0KYKUzufESvWoLTYosNJQS6Bze
	vRfMyvVY0DBeEf1hH2rhX5mEt120N++UbPeD0IKhZSnRp0RsLmfvZ4qKTK2rpbLHCi/EclHYFiJ
	Eg3raFAvFCU5dyb7cvzQmZqXpZJoBrF4SJZRIYpQnzyQoLx0RPcqIMUb44/4VOzensjA=
X-Gm-Gg: AZFdTZcztm9rXNM4xwByWZ4oRWMp7i+ZoqTN2m5bjYtPUpoCe/SoUcB4/qxXxIPD1vN
	Osenxxbm71UZ9/zMwBVT6WljjlXq0VnX4t0DwUAFljfQxWR/Qm/8QKVFBrAImgzXpJzYro7AIsm
	jKFobRNnRtINsO8TqsxjMItIHTUKoELJXXiYGyzeTTXu+p3/4oNibmXI+kc5XwWVS6pMh/dobfd
	InJnQRGYwz6u1h7txua37ZbDy+Cqvli/xHDq8mDldpn2g/yPYYp0ZBgyZ3ftFX3CY4URyPrs9Ov
	0ifaMCUavxpp999PpgjD0SWlWMZo9Hn77d08ibHDMaUbJpJy9E490w7UD5vSTy3ZBmoA7b0DMta
	1ig7UOWlseX2t86Ju16SUXo3bqVvz/EeBC03i9zK91Xb0y+DFBctifpnW6PZt
X-Received: by 2002:a05:620a:880e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-94a82e196b7mr2007567885a.49.1796728544913;
        Tue, 08 Dec 2026 03:15:44 -0800 (PST)
X-Received: by 2002:a05:620a:880e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-94a82e196b7mr2007565085a.49.1796728544294;
        Tue, 08 Dec 2026 03:15:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm70813515e9.9.2026.12.08.03.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:43 -0800 (PST)
Date: Tue, 8 Dec 2026 13:15:41 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
Message-ID: <mothktnjvw5f5f2cjtu53m2fg6adb6gn2mtedsvnrasmrmy3sb@e2tlhdj2fpwj>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-GUID: NRB8iBA_NIYeTos944x1SdQye6nCqBYc
X-Proofpoint-ORIG-GUID: NRB8iBA_NIYeTos944x1SdQye6nCqBYc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+bDnUbZYK9dV
 Oec/Uh6HLUk/GB3TGyxNS+zQlxVuP+xeNJeufhTbPd9nUysZt7bjW1YrrzPEsV3740TsQbDrJK4
 o71LxtfDC2F7wwy7jXI/0bxxkamRSTbTROXPNSVBl7hHo8zQxkI2uoHGtBgAn+JjVb5TiKRaLpb
 Ph1i8QJxBsWJqRFDlE3UupygTrMXr/XgBjo06chyPxsMGa7EE1hJwFaIg0t6/seV/tri17UyhAD
 1JXK/Q7FWsBU7eBKu26bzPS8Ttj6EI9ikj2K1+G+X6rUCrcs7nD1g6Gi57MYzQoTNrB1kRDqF6A
 JCL/stqj+VxULw7Tt6NdrI5m/Cy0StKW8HPBWn45GTHB5N/fvJVMfWm8/BGXM8Xs/lKPq5V+fsJ
 jzJn2MqT4As2dYFlnHLepgOb1AoylzbdyCIiNkofhx5+aKZSmSOxj45WqJH56u+6KlwSYBRNNoF
 V+TPQCNHo4X5k1YXBxQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e6e1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=avuCgv1gdLDoIW46jtoA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1se54gFPaif4
 1hrsF/QfpGRvzRE+gIPKpaU+hF5nP87249ILwUnEoAJJxiNMrCb8rJ5CjAaf0DplOxqPwvp9Tl/
 LkF82/PL4yw3qpnvCeFQN1m2EExG1bk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

On 26-12-08 18:23:57, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
