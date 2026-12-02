Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201558;
	b=aXSmhC4z2txRij1fQhD9GHMrGPo/diWySOJXMAMz/h0J8LfCIxjcly8OIrqwckTAJy/4
	 av+QR4ZfmkQQUOV4+RR6E5lxAyYepM991Z9MFwXWSgKsz7fWzE7NgHAtAjcFZ0CLDJCEK
	 uzn36eKr3WZ6fZOrEUSwR9/hClIXV/EIYeOUfWuv+tNKh8lKel/4YDT5rV1dN4WtGeA8f
	 DVVef1YzVhXSGpHOIcagIXom/mpwVeNUzNrFXDwO60pOjx46hFS6Lp4IETrPIkPrf8hs0
	 Vj9dBVFdmSeiwO1BYTaxXvu7uyE8XCvvq/R3kZ0yPItBZsX4wNc2mdvbldp6tVmxjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=;
	b=HXcInqtmmw6NsTvffEud76ovgZei84WvGsvRZ9x+fVT4us480IRVoDWyhcOZ8iJ5iuQp
	 PpZGKjUg8D1asIQ6+fBpoksOvV9Y8vzu/kdPwla29/pAKjIJhhAUOHmDYjFof8sOFzTHt
	 E2d19ppTOPwChSVAqoeEW1NY7gC1TdJ9vhuuOpo5DjJOY5ftRS0eAWrgQnEz609DBSNXC
	 mpf9vUMCnT55vIpdalMhGBZ0xFDyZr7HODTduwVgIQ2PMMy6jGIWtBjyKmCKmx5w7CIH+
	 rK8I80bE35G8MuOrp7CVDFH54dOL6RtArVTvS/idiIH/mPrGcnZoi2VhiIa4+Pz5u0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+wa9Pn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBhHIPhn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62615606A683
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62615606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+wa9Pn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBhHIPhn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMZq672553
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:52:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=; b=S+wa9Pn8fScteO3h
	Lx4mrKCDPEkcIWtitYdD8/3GoAL5zuoWMi6Koy/vH6p2wbaTLsnIlPYymHaE8gzf
	bO9a6Dk9/ELLf/1+UQsMjuEpxJw8y64+IfVJXRqUsBI5hASyieV6rmPdfyftD4ix
	yTYKDMkA0y8y57WDG0/rX7Y5jJ28QykV7oqhpo6rcIOj6drRyQBStw22RrSIRzS7
	VvUc5sU4SjjZYEHKEhKWwUWtYE0vtpB7bh37/uYuLr8uVPnll0969Ds4Pyfsv3Mm
	urk2LH7crzJfKi9brPL1x+U5wZM0kau0zGr7XKCWmz8gQslP8oBdVh/vnZMhzAlr
	8LS2fQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2njv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:52:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso410600585a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201551; x=1796806351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=;
        b=UBhHIPhnCEmF++6QWxXlOpbR7dSqoKGpKFVU9DNIDhGrK0rLlGFXd0++vtt2qp4EQ4
         lHKePZ/iogJIndwVaaqWEGjjN5m8al6zQL7BasjE/uhNNAY2Zq5PO9jDvsjzD+TpE4A+
         TQet/ek3S+wP4G+s5EdRt5UaTykCOE+hWRHl+ur+vX2xpG84ET8cPtdT7vvMPpTBRZ8w
         QSJyBLndhmEourt+KaWIZlAO23vb5Lswop9lVXPhca+I6jMBem9hv/L/8GxozMIdbVC1
         9zUOeotTIYM/zmNFcCbTKpFDrMwNBsDaZs605Fwl50zLxDJXRfdVyI47t1m5hcGuS8He
         JYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201551; x=1796806351;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=;
        b=odjZDS/Z8MPNgf3VAI5G2P/y473phypzwAXkyRxg5vwAO/vaZskLFQDjcI3BU4P/Cv
         mIJhV7u3oupulEu6vifmdo4gy8m/4lVt2UnlA3i67okMTaHlt9FZX3EXHSXCHlo0ylXQ
         Bv5jO8vNr3O8kZLbAqCussmjfisTVnUXOzmijuU6A983gNfzhXgR+e9EKBWtnfDoID2J
         754xf+Stgk7EuQdjMO505rKHX/OuAA3cQvxlUtP80ZyGFyTcSSvWdn5n9Akh/RxBrm3l
         mEh+qI+w6qreA4SShoaoj5TJhVsb2VAnJkkADPKaWgAotN6MRhbpez/CUrvx97I27vWv
         ANMg==
X-Forwarded-Encrypted: i=1; AL+hErF9w3kRjteaAa1Kin67zOAQUQYjRNBMSidLZc1aL5ROu/5ZhdmylWzBcbROKEdDCr+dWQvrnerDFkjW+Ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qxOnwM3j5PLmdp3lPgdlX9oh69iAWkgh/ktZOJuex+/bwlBBk
	rsdcy6myO7dwtb4Z5lGbEzS7hVP3N4xaM25Xjma0uJU2PCDLu6CwVtaoAWy2S3ZGaSKz4CJ2VYe
	x9D6wvkeCG1cVN9SADiWZ9EMLJ6RVWMwXG9lUJXcnG9Nn+bAHH+O0p5lYrpwCn4TjrdsRvBXIuN
	k=
X-Gm-Gg: AZFdTZcfLV73pK9lOdGhfKM95CudPzw3oIy2LUqz/WxeQGFYfjSwesqzQAvY1AMPTTk
	eo9A9bg1hRZs7iPUAsB1xV0RkbNZiGfoAkOFvhnTOy6GLOFX0L4/NwNgAf+B0skNqfGhwRjw6z3
	6BvqszwhlOUTNNVCNI/OP0Xkxyevm+9NltVNxcCF5ZCnUOpv++elUfnaDElqVhMyYgIbyZPkVmb
	D5iAVFauEIen3IoD/AJ7biS/Gb+jYUY44GUxE4JqRkg0AjdpbLtzs6Ce5V7VYy7G+CReTa7EuOs
	5w3jamq49RgcSnRY05dTE2We/O0fQ+B9hdjfJJCdqgAnsrAkHgD9eQgI4noOTdZGQTAw2E96Yoo
	UqFjBWUAVLCwwIHvb62hGHRpMUx7CNKaNaYwLkHPGybwrol0uKlSyFQBQiS8DCxsh/Zxi5j5T98
	Lalup2vvq0mkQNECTYVQjmXjVUqC7icCV6+SDwU4ge9isduO30naa3tyRnFd0Ssg==
X-Received: by 2002:a05:620a:28d3:b0:93e:c12c:f11e with SMTP id af79cd13be357-949bab3291bmr7352746485a.74.1796201551386;
        Wed, 02 Dec 2026 00:52:31 -0800 (PST)
X-Received: by 2002:a05:620a:28d3:b0:93e:c12c:f11e with SMTP id af79cd13be357-949bab3291bmr7352743885a.74.1796201550905;
        Wed, 02 Dec 2026 00:52:30 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm73585646f8f.0.2026.12.02.00.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:52:30 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, paulmck@kernel.org,
        Zqiang <qiang.zhang@linux.dev>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpiolib: Use srcu_dereference() in gpiod_get_label()
Date: Wed,  2 Dec 2026 09:52:28 +0100
Message-ID: <179620153259.7024.1196814595281330256.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127023123.28459-1-qiang.zhang@linux.dev>
References: <20261127023123.28459-1-qiang.zhang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfXykEQ3d/XaU9u
 2Qo7r44Hj/Ve4kI1GlurhTJaV01+IiAGED8fxQxlUjYAfBwB3/RGv5pI1NNDim+/VxyUAiRg60t
 OUTbE69xPANfKqB8h73dVR0v6wLwjSM=
X-Proofpoint-ORIG-GUID: QO15JPxKgPUuJWyeDt26msy_TJ-VB3zr
X-Proofpoint-GUID: QO15JPxKgPUuJWyeDt26msy_TJ-VB3zr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX9D/Ik2Ukj+eo
 Yy/UNt1C0yAhB5qupTXz7aUHG0vg/EcT6XAJmcGSFlFrD4YF3u2Wf65RU/o/NbSZa/gqQ+IM6/e
 ZtifK4YaHFPcYkrD4yM6UWWwra1b444ybalTzvTEXiBO3/3STvHMtbDO6fyD4ghygDkC9yCO9oV
 1rLk5K9nxecIl2aAfdD4Ng9iqtJ2MjosB8P2aMNbNFa+wLJHECAco6UoAFPyIOm0WSxcfDIHA1N
 dfuPfb6HbEIbaiwj98B7nuonixYsmh5zPV/WcD33NtnFEvJnIuyjQnZQvkWG3Uej04/bTV6pDlH
 23WRP1m2ijS31CK/fbAQmKb9XSjOtC3GxCTNkgeCXFND+qe3thDHtNd7oV0FZG+qw2gzmiFwlDu
 czb3qj9f7Mi+yufBBVeimresTL7+S56aDAwZdGbzWKmuB12j3w/DHWm0jtAl8zSwUChEj2slZZf
 9BW+ksdt2Iy0WQVnbpw==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fdc51 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ej826w3iFZJ7LBreMM0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035


On Fri, 27 Nov 2026 10:31:23 +0800, Zqiang wrote:
> The srcu_dereference_check() already evaluates 'srcu_read_lock_held(ssp)'
> internally, so passing srcu_read_lock_held() as the extra condition is
> redundant. all callers of gpiod_get_label() hold the desc_srcu read lock,
> so replace it with srcu_dereference(), which provides identical lockdep
> coverage.
> 
> No functional changes.
> 
> [...]

Fixed a typo in the commit message and applied for v7.5, thanks!

[1/1] gpiolib: Use srcu_dereference() in gpiod_get_label()
      https://git.kernel.org/brgl/c/0e320f0c98b38bcea61b4ccda1bb1d929342b8f7

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
