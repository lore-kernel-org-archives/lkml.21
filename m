Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728752;
	b=pq0lIInqKJb81ImMNSSZGZS8d3AayaNQYsfEZNyJouWafsd1gWRJMjs2NomqssT60/Nv
	 4PgMfqBhcP8YaMJ2sI1P2AYr0uH4RY/2cbT0X0DA0QKsTXFAueL1ZOHbQX4rJGXkafT0s
	 z5g/5naxLLpnvXbRvtDVwzmqvutg4Ejs1LLOGptwMbY+cpKpeAo9E1/AoKZTU8eALdugw
	 K5F8a/zQlGeBZcpGQjTRncO2RpzWc1tBupuG3qdtI626dVD21UVi1gmRCQJ1rW2q4PDVt
	 QW3/cLk6lW8WT2NDCd827zAV8XNGyocGnOiPHpDn7MMRkYyFZkmaiGwtIlcuh/pMjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
	b=YurIFMjKEyFCEh6vKAm6WAos6l3BhesjF3rFMW4Mr+mMnuTSaahwfMfc3WyaDzUpeTMf
	 roMsW0cSI+8mPzEiQtgwmLJ4Ymis3vsPHyN7v3iCJx/WO4r9qg2OX3bvOwNafRj9Y4kxG
	 lepcy1v//rZSDSCnFPtYgny7gfeX9LtS2AQ/KjH9J2IuIRrm6yaWFg/V0fRabR4XWF4dK
	 76u3OlY95N2NCp/X1HBKTYTKwmWKovaYrAIz3n3e9znqIe1QX6iDpzaPpt2AZ3XGQqK+G
	 aFa6zhnznuXULELK5STq/mh5/dDIErV/kjwOxpvS0laPWsEHa5I+jOIbEdeDuVakDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEllfB8n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCi6Vr9t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8CC606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEllfB8n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCi6Vr9t
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886mog1745464
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:19:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bNl828+hL4Fx7KLf17ynn1K/
	upf4CrvpzWoghL3Hq6Y=; b=AEllfB8nRZux3oe7F/JNnLnzTIavh5ApcbWMFCLb
	HrV6VplgUTS+Tlg+S6BtSCGuTRwV77EFq7xzgJ2keiZ88JsbXi5gJ3+CWkuf+v6h
	Q4/1URYQgaYfTvj6flicTHPEJPSGt8my4fOJIgmXWoUSqqTVeBSLnYJcn82vVk3C
	5IB/905by/MVfZbaY27xW6MzGPDTNWRTIc0yxzIb2+6vHju5B0EsWlAvsu2Zt4mW
	cFrpb1pHucxbHKJWBhkHJrdOTrqkt6AQw84UJUVmHkeO/JAEZlWj06DkZ2B2Jl+H
	V5bWfwoUKXstx4ZuCRE+xV5NwCs3HMlDvoUG8783i62ExA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erndd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:19:09 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db196d1845so1746365137.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728749; x=1797333549; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
        b=iCi6Vr9tboqtx84Rn6VeXi9cxnu3wafen4dHOmCVLUn5CgM+NhlzZovE8QCspf+lvj
         d2dpFXcVxczmonJOugPh9Fv7/lxJAMoBmz1flUnao/+/uKJxVfrvRlXDrR/Hu+4+GWAb
         zMyWm73pzcY8gR+ptVLiOut7tL9bfsVLXcKbKicoLak18FykrDEKbrdkgb68GbZ5cDAi
         rCmULLZg/kKMUFTdO3mkLEEYOK2EfxDBI76+9OHjWyX/Hr2nyO5Rfl4k973v3aOkAfVu
         QtBTcbEER+UIhz6FnvL/CqOAsMidfmO7d9OnfqEVfFPHn0zB/NvsIDDt+YXbvixIgZ3p
         P/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728749; x=1797333549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
        b=ay2dkZ97Qxrpdoae/CPIynfj8YKlCbO18Ec46pVZmVDcQtbxkdxiUqYkJXRNOdIgNI
         Fbv21mxtQnQ/pJjpT4P2+ff/lnz3f6kBokXo+qFFACLbZegcaevG4siGTugL23ZvGMjr
         em7ngeZ0ihItPxZsKba8eGUX/lZaZT78X2zScC2BiBFXU/mtFXEFH7exR++u1e5KHfzH
         HJp0sv0GCRy4scZft+O2ZugvJ91Fk8LZByjqq2uCBdGFJgI1JIpcnKfkd12HqSG9v/0G
         ka1DTjt1BH/fAmpBDEAC1GNqDiAgKyTRyF4dfAq7QTTeAKDVgDMIoQhc8DdtUvkBgkD9
         hUWA==
X-Forwarded-Encrypted: i=1; AL+hErFgBGEPLqd/soyR6PLaWvDo3mKqkSqoqJrlHTtNpXWC+mj7JsQONGO5XpUI4l3NiShhgN7ti3MNolfy1e0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+12Q8bjcvhHfdEjiMGt5Esz/Qz/t9bPPNm87sOr3sM4lRSsF1
	BGgcH/hUsv19/L2G94O3gXHfdUZgLaDKPU1O7DcZMHrde7ecKt2FrvidbHwmfuIfH3h8XUZXVWy
	/uDon4wUh1bI+WAVDMAgf74y9BFs9vz+2ht6XOJWPMuuUGJPYwsfDQOZ+GPeSKW4pysE=
X-Gm-Gg: AZFdTZfsmkIves26eM50QPEe1nra9WNhUXyENWGnnwPElukw5/eCWkA1kezOnXm7xcm
	7mik/I6Zvqc4L2PfDWUnNSJWnb6W9Vdo4OCeLnr4KpkrWpKfNBSknsVTtrJ/A+hCafbNlRRbVvO
	cXHIARbaM+Sb190hzQcpussXF8DStKknMCO6V8ocmexB5gpOvCIEaqQWlHNaHgCn0Tzi5uX6T8Y
	G1Puje+1nRmO9PvRzFaZ+9Kk38qRamA9fJs9/MZq4FhqquPMiaC+JvqXbnGymBblsnQUQvJBkKL
	ePJX0cJyS03TzCD1lFjrszG9Z66K79SqRvxj9dNYn0La88FS7atvd2Vnl9jVSylq4XKyCCH5kL5
	kAGIy6iPZSY2/SLDar+ijKjfgrw2HXgKICUji0e8/hDLwgHwE7wA/bKlvNOE3
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id ada2fe7eead31-7db1890c0c6mr6283590137.9.1796728749013;
        Tue, 08 Dec 2026 03:19:09 -0800 (PST)
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id ada2fe7eead31-7db1890c0c6mr6283568137.9.1796728748412;
        Tue, 08 Dec 2026 03:19:08 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm29566098f8f.21.2026.12.08.03.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:19:07 -0800 (PST)
Date: Tue, 8 Dec 2026 13:19:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera
 3.3V regulator and CAM1 pinctrl
Message-ID: <an6zfnptzaqs3jvka7fdtxkcxxafhfcgrh2f3k4wrqheomjin2@hf6sqgt4wdet>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-GUID: IqUGqzYQKQFD0bGI5xzirhd_2DUvkm8c
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17e7ad cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=OO9A-ilKZZ42odHBnCwA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXy4IvNTP47ROi
 6SSjWO4sbXpthyCMgnKr5JUvIYKn6losjiQrx++in6dersXwdUazEHo0MvaeHUkhK4JAhCJSGvP
 wAPtfr2Hwq987jVxl+NXlZxwx6ZuiLg=
X-Proofpoint-ORIG-GUID: IqUGqzYQKQFD0bGI5xzirhd_2DUvkm8c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4V0h8dM30k8Q
 vfIFoU4j0BYOT7dRj6PqhQ5V4GYrDMgcbpo9wLGim6+ykwWaGqq2GtABrqJrFoGieI4lHwSLhOg
 lGUmw4rh/E3rzlEl+gZc8G7ydlBjavsalU7WqqjRC+wptTiA8sSLE0hOq2U4xgXDWB++qBCFV/U
 yJ29qR5wrq/BBCxXiWs7ms/clon7YSgwspMuT4CbsgZaoG9G9FrdJjfjamuFLWHNvsWS7BZxiYF
 UXAtLS8gqAJ7PYCiZM9be5RJw20yoIwddkDgCe3q5/3imCOEmyt7gi2jDO0gCs//yshhsY6n3ci
 2KLSgVa7LTdMzU/UuNOs7EkrCQFpUEz5+c4+WnxfFEtuZLAB4DttUfG2r6CRP2jUpWAEWFpu2lX
 XreduNBGTDTO2BzFgUK4/xqaWxUIgfO6NLz9qiKWZ0W3cESAzIWA11YCV6rWq8EzmG9r70Q8B9v
 dxHHsRaAh9BBpJ7cCMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:55, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
