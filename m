Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336068;
	b=ogC65d3yVFQnktUNwA0xOPTsmXi1Fv+8HcQc6OsJAReKknKbnojzCOgDyxouYRQpc/Im
	 6Exb6xPFYCmXupn2Q+Q/nLFaHAtPxmJZ4xRv9dNhzntuDnzQ5qKMR+wvPY3Dlz3V3NUXq
	 ZOGROfaP38pQKwYLr4B5tg2Xhgc18l7cnqL13MCB6ZYR6F7i3YEVb7iwJrQc8G2sCZCn5
	 OAfu6Itq/6kfXg6e6t0TLrrW0d/Mbg73faH4MWWySSsulzyspw24poArEs7kqoBn3k2YR
	 DIosg02CvpRNdBa+hl86R1xDr9xRDLAjnTYMdu5Ym9yEwqmtztuCykOFvu+c8INJS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
	b=cF4yifAN7JyWDmN2UePkzVu0gBO1selCxXVCjWWhroZu4GTJ6gOdvbmbt+SEnAdU0KCo
	 +z+cSjm9zxy8x1PouMEOrXifkz5ZXRGaGh2eVCorg+FLavPRWq+Lz+7quJYg2AE92sY4b
	 /4jnoMXpIRSx2AG6VSyDss87q6yeVxLUFD0eNSOkIjovYT9ytz6r6mF3OGUycQE8O7GeG
	 DqJi4RZsD9N8zjfKoGdKMlabbCXflT3tEF1EXgzJqSmuLnzJp6ECNE+xoI+VqIgixO8L0
	 TI3GVsIGbLGaYek8YAi6Tcj9vvkts9o98+7n07dKsvQSvcLSK8oJfSYH865v3MwqYRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz3Kb5Z+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0E3606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz3Kb5Z+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9IeVT2170136
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+k6fQ3EpCbIfQd6gTTK/Zgqv
	wKG2E9Zp4dlQ1x2SrO0=; b=D4AY7oj9p/+jZjN5HBzXZuB0W2t4G4qA0d83MsoM
	kYo+Vb4fdyPPrbMKHARV6FZdoNWFk8hdHGCBKMlP04hBWVVbyu3HglUZ23cUN4An
	lZqsbNolnIVEoEEkmFpy5oZ+mtCq44pDxIbWVUUXzulpJrr/Umpe4Lnz3zMPAv+h
	6PPpxDZouuoc7mFrWqIPlsvDwemaRsa8EajFkG08H4xhxQCkTcauGe1ZmlR8BYLG
	wifQoHEwd40G7WhDX7/UdEZ0juN/gGJq1nvmN80oLCA7n1psb2vN5C1NG72tNfap
	EO8fP6TLkp441GrwhIgn0bZiAvmIxOdKC6wUuJfWlji/CQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa8p3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c1fae708so17792056d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336067; x=1797940867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=jz3Kb5Z+q/URxGWiXtigVjprF63DbH1mnVwm/kchONVq1GFurdfe935O5LVl2Sc7xx
         60pZVNDp09z7R0jMDvghvLWbSnKRUIkvqLoihBDVYEA3RHIztQGxfArU7n0KfApTLZDL
         QG2t9APEAn2RtmhHL3dSg85717XgFOSRljtWJA5J7ehXGOj0BAmxLvvLv/nMj6Biv8t+
         lMh/KEOY4ufwXHC+3UFlTa7qwOt5qIL22PiKSfS+SD6lWvALn14oRfOFa7MAeZb4KXUP
         DpMx6XqezYmyDiN75k+VGRbI7DflnieGaBSYFLEKUZqqytl7VkJe3vgq8+g8L9hS/FKt
         Kskw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336067; x=1797940867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=IvZbRbVoiht3vEvevzTYZ9dVHjFildDJOizXMF4bgKLbqjtmVh41yRbCFwvns4z+IL
         ku0UzwpL8m92Zh9Lu5mAhZeXbZFHxaWlwmGat21oC1wPefjRv4uqhhdOPlUNeME4gbFT
         T4oCl7ExX5+zkgKc3Uz+F8TkX+grwxCpDsOmUV6ylaDZ5LwpUThYTC10U/JhVRbQU7Uj
         I1JkHq4Xin6tKIqU8VynOXqlVjmi2qr5+832TEoemdw86IWNhS6tf2W/ky6sczITL+fv
         +LgIJQeReRJPF2MlmmaTodu7i0HIxm/rr3rUGBYW7Q8lkMTFV7WPRzQUPLRYq3e69rCp
         aUvQ==
X-Forwarded-Encrypted: i=1; AL+hErFHbW8RduB0VQe9R+w+aSfhVXqvo17QJVsJBrDVQV4Wpt04bs/vEMFLxg79SaorHNU9XZzxnpb9A11BO4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9niUfvyp5L+7Hly/AN1432W03RjEg7btY3aNnUJlGMgrAO8FI
	/xHe8NMAK7SWD+zASbxKIK15XbBmMFZcvRfm9zfUq9K8KLkZf4afq/QlUq/RvdS/yBU5Ilo/W5D
	/23yHNEs9B3Ls/BNKP+KsBSJKb5c8+EtdElvWyjne6RNQEmcCjM5cime6e1DG/SukOGA=
X-Gm-Gg: AZFdTZeGmr7b/+ULmqrPL5HrMddz9Nuy18mpclXzoMOi6Ym2FXIbsk88fWEPuc/N/HV
	fQHyQaKDWovnbKW0A3o4nQlfBl+ajfZ+3Dj/VzxH6ySy+f9A+mNNSwhWk0Oe/5+NWPaDfCT2HzA
	arKVBayywHaNzsakny4jZnHLFmr9NRkVKBMr7RiLaqWoF8mXZRFI/Snh5JrUvt06/wvJnBXuaMI
	S5dFdBjc2YUd9sLCVUpKhFlZsc8S0NkZ2JGDKR/YIpoD17SbPYIH79mFPaZEPRZKoosW1UAAZHv
	ewGLKSq+02xQpOU4sqvW2ZVuz7L0DR0F/CUrO6dstZvlZG68SxFXU18mS8FpAhxH3QQvcwEOIup
	pINLXqnvey+TIQffJJCk8ZpIWPO1496I/22iNRvvnsnjhR+zWRxLPVxOQKYl1RRsoD/3EF+Jm
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37200451cf.7.1797336066163;
        Tue, 15 Dec 2026 04:01:06 -0800 (PST)
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37199841cf.7.1797336065558;
        Tue, 15 Dec 2026 04:01:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e9eac2asm2816069f8f.32.2026.12.15.04.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:01:04 -0800 (PST)
Date: Tue, 15 Dec 2026 14:01:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Message-ID: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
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
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX7DTGKNQzhgrn
 XIWFxTOYk0LksqlMTNi4oJsTnF/RzTu9Ef/snckktddRLkWRsv5nAAP2GoWDaXku5zTqVSOy2Oi
 WrDSP3pV1ymfLsGt62GT4SSasAXyZl8=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b212c03 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Piwy3_x8gJv8BfUlGC0A:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 1KypuA8e7HNiVCBMoD5qBoXIWDNzyiRs
X-Proofpoint-GUID: 1KypuA8e7HNiVCBMoD5qBoXIWDNzyiRs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX4Df4xZamIFAw
 VKKniHyueLwqoEPUEF1ZSRj8uvXnTTJv2L2sntUtbMDkL9+It18lmbxsRXtkTF3UtRbsiRpv7OV
 7iD/hoAd9RxKDVMAqBl+JV0S0Qg93tqxMQO92POcszKj9n3ZEr8AY5t9aFo1xST6t9bPSSrnJGy
 8VOh90MsMfaitYtXEuwOamMyjItFkoXLmgfc6WAsEE3tMn/unwcs8wjDcAWO/WOjDE+LAsqOalw
 46gYl+Qjzz4LbpW4ZYRcBIucPjMScHKZkyw17hnCNJExSQRUO5uaLBwBOo8MChWCX++RGy4g9EG
 NcYI2OfT3rRHwR8h7UCo2+o4LVuNOdbqrIRDl6KmbTG7XaXL8sSQ5x0GLWH9mUSed/VbbR/nU2Q
 hOdPhsUlPLi0bJSssoPo7O8KhUlAKpG1hrObZmoExJKZflTVyAGhB1FQOnBQ/oJmZgPw++DZsmN
 Zfy0+yfzUoNDDCB7XeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-14 18:44:58, Neil Armstrong wrote:
> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
> 
> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
> controllers, the HM, audio and AON controllers. With the audio
> and AON keeping their iface clock enabled while in use.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

I'm a bit worried about what Sashiko is saying about the CCF
prepare_lock related ABBA deadlock.

The patch itself looks good to me otherwise, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
