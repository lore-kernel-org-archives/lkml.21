Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253068;
	b=Q2viBrIfDVo1WEb9WkAfk7v3tyuuvGYu2YQVzGlNSVoerKrE4/flpbWb3PJx0Rpncwgp
	 DKA+4TGgWtN+zkVZRux+mtU46ImtDSkKMgM25hE1nwq17I2sIkf4uEIQUeClYZQ3TnkJ0
	 uZXLxeUwFKGhwgafgU4u3tg2ZdiLDVf7Gzpkq5IFv5bPxN+EgXzauNuw12tLZ9tQbmmud
	 TbTiI3j+9sVxh6q9V3m2FXfHAIL/29bJoHzgsJ2UF245MKy3iP2HRRCaYf5+fhr81Oipb
	 gO5U0LIqxkiYmuFgRFk4ag0rVLVWqWoZulKIO5346vtfBIXmNQ4Z0z4uEnBPv1zrzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
	b=rscwA+1CInU6JM5nVuQj8f/XIDMRFpfMH2/1mFg3+YK1XAVayom6oCzurt829e4eXXCO
	 BU8Oc6fpHFKab/MJxCgZEPqhtCKTtgDPBWwtfST9XNfRljbPgQj9Bx3hI6yYGe2F7aNlc
	 kqoIHpCXBtI/0vH8nRp2Bu9D4s/BmpvL6/jzYx4YRmdsafQrkaJjJiAValJ76lExPGEjf
	 0GrIq7ZiDMGTGXAhdvi885W1e4KWI5UiSmd+cZN3DJBVJqpFXhZydE3EeIRjjlrj15gli
	 rvn5dc+JS7aSoEWbXWwSCsH3fyREDKhfbsmg8vPpudeA+fOLZ/RCRBn20o/T9qGR5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaTvqytM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4418F606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4418F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaTvqytM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHpJk3345684
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:57:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+Bj+4evNLXg6oOEDAyEZe9pV
	Pb7y9gPVHdrlai9+Rjk=; b=FO4bRkVIv2aJMeEnvzMRphbBkrP3KLrCyy0HjU+Y
	uOupObGJUiOKJ64OHsz6nijuNNixxymZLFZZtjKyy8PTKal7SA4SLh3t1uUU08SU
	fNww0SlgWCdmxyAgGJ5eXav8pfmaXzgdyfNlocVugsbo+6dQF0qaFSDsyw6vaxsP
	UjO4oNRTvdWk/ruXbNxXpzPTvOQmnQr2C0uUa7szwKJzpARW/KwkjS7BvoDqDJws
	Z1U8gD4AO+qNQTR5qLv51DtoarG+oF0v6rV5SJ2xpxBTnnn8AkwAdQv8/lOSY3LS
	U6XCGb6sIYfDZXOITNnpHGT26Cil+cZBjNFJlGCZubMJ4g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krdhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:57:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ed4f0a7b0so26457031cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253065; x=1797857865; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=iaTvqytMOQuscGAhndv++j5dNV2My3b1XyBA7jx0lVlqvU3+NCN5wdfKR1DsTkSgym
         30Bd3dnRcWkQ0fT+mGxXHMVBptn7Mf1+faRtNxsqehF45b6uhFirajutLX/r/aXd6R1A
         KaxEixh49UdBlm3fEH5uN1f7NU8M0UVOmhhCApyI5XDPnpjvMH5w4Rl3agtklcdSL7js
         YURof1Fw8uFYNnlHkxAh9zz+OWh7BG2Lf3yL1aUxAA7ZR0zJEaISWz16iOzr/4rBHK+5
         SK35b7k4nr3abQOXQnotCqbQPLq9FPHrm5xQ/u4uN17SP1x0cyZEB1oMWfaJzhMg8+Fr
         3dVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253065; x=1797857865;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=cWYsm/F8D1IFFvJ9l2AuAf3nxY5E4np1aDAwLow3RzUY2wYA6g19pgRGNp/jW08Guk
         Nz316VGv+Lfjw0Isa4uAZmfD3A51JfdRWhmdvtbws7S15h/idSBB53BBTMbCtgQoKMVe
         mP9AwiC2uxHK5m7vRnvx3CNT6WoY/+nyRF/3Fk3YfES9ms4A30OkR+kgwzzpcunICfym
         mXYC9yrTmminKs6rNqbBAeKnccWsokgyxa3akJqOodrK2YH8P0/hq4Ah20j6pzIVHULy
         ICa/HRj4P3mz/FeA078BgFP1xHGJjJBdl0BfGmiFB2q8CQC22gBjE66DVhq1fo3DcI5Q
         brVw==
X-Forwarded-Encrypted: i=1; AL+hErFCwX1QVSk9kg5YaAaolttXEa/O0/dBBo0t3BgBbUNR7P2I9u+kYbGFYffsKkldJGbJPxjCcF2K9pWgtLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t50+b3xS3kd5u1zhPQg72WgarZBv0ROIQy8uxQeJ6GsC0hLla
	FV3cEGeR0D3u/WMiXRWqwE7UOkLS2aOu+JlV1N8xjbBh69hYn8nBlfjd5z6VWSwgFcf4000SLwO
	LSbMLKwWuNAu844ce50+Fs847DlxoRptDN7xPAzQIY8w+887WXfcWafRQMYk0hrKGH7yp6lDk7t
	c=
X-Gm-Gg: AZFdTZeWzQSyBWpDdIY7jIbFw5854nLdDAEraiRW2TBvN0801BcXIKJuCM+Vrx6dK2E
	N4cG3tNlv326xo92xvCWvqGM0+qrh+Th+TPHygktPpcIm+Q2u+6H+5qR4LawqDHIdo4uVAYwZl5
	7oKtnHuC//iF4aqc/5WnHVdTzDcRlUlHCa8NkF3DE0BmS8cW5ArYNi+LOAUyU4VWqVBDCM8KeRD
	QCO29ggiWpbiBOUMrOSe3XLudf/KadAdeLFxOz5iEoTsd97yKsr1vjyXrAQijmjPOyTH23OpU4b
	RUmAor5JgMoox+evXzvbAFLna5StkPR5H1mnwXAc6xIjTPZb8/KbNsPo9gvu+w0eKemvjQOx8N6
	zyYAVYtnTV3JVi+kfkDd6OJ9rMAiXAsmAJleaFTTEcmdIKrqa/LbxlJnvu0m5FegJyvjZTdYfJQ
	==
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61616321cf.73.1797253065292;
        Mon, 14 Dec 2026 04:57:45 -0800 (PST)
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61615961cf.73.1797253064691;
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm10396132f8f.49.2026.12.14.04.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Date: Mon, 14 Dec 2026 14:57:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: maili: enable iris on mtp board
Message-ID: <s5qi5ivnfrhzktcj6vds6eeyvaca4w5vm7hehieubysfobah7d@hwatp4pl77ma>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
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
In-Reply-To: <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4VBz6aMTsLt3
 aH6uCuCO2UsG0ctf0E3z1PfO8JskiPMfYgM0JOHuo0Uv3QP10KnNzJEQYQNqldKZt/L34YhpH1w
 CDk6zMnBhrbU4OWVRt+8tS/PQD1IqWFTFJP7MYBOb7jfEuawcVqbA8t1ahhxzj7i1gCSppfw+FE
 pVxUWyykg4yiX/z/fcGYClLBf7nFqIQEmCwKiywpHz+GvZ4VVM///dqvuA8l4aeBUU4S8l7l+M/
 SV0yEUdWRTcGtWv6KEQV1XihsWViO1ynNCySOuorxxwIffsYB1D5S+GBb/qLzT8XBaHu+MaBXrf
 VH+ShdHg5mQZHhI+bPvSL+Q70YNsAGM9jbjFLUpviUlXSl6RT7SITjMnRGlul9i8PFb45kEJ9bd
 S2Ka7r7Qmq9nv5ueiCI4+DuWuLs9+rnGkPDjOYl2KGyVcam0S9OvT0krI6qywyDYX5Rpthpo6oc
 8VYZRN7GHOv7GuNyhSg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe7ca cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=PFFbzcrH73eprBMZM_4A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: omQlDQwk5sAiT8j4m-LtS7Hwr_E0E_mN
X-Proofpoint-ORIG-GUID: omQlDQwk5sAiT8j4m-LtS7Hwr_E0E_mN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2HtVAzanZ4v5
 O7IheA77pR6MEO3JiJtOEGFTbOol+uT8k+fKF+VUt1kPNYOj/jdFoN1Pp9YmZ/UWQQMpQqzrVId
 Z9UO10MO18iryvq9Sb1Pdlr6wgzw1og=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-11-19 13:13:28, Wangao Wang wrote:
> Enable the iris video codec on the maili MTP reference board.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
