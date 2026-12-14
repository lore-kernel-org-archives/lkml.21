Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254769;
	b=J26LH+Ucs52s6K3UlGzJGY6+jw7GmCvb6b2lUoYrqcgG6d5+wmt/CqE2KdxY5sMfWwl0
	 R35vf36bx5WjvvZm273bpeA/wuHbeqKosnaBEmEAn6lquqN1i849o/ktJL2JcmagWExlA
	 HFt8F38BhpQyaRMl4yP610R3/iTae6VZM8KNETw8btH52rF0J4ZLXooyd8L0GFAZRbl/M
	 8z7vEECbUUBDTZunsbT70kzcaipZKbZsauDompt2mbo7iok+0RyitmWna6X97KHaBZYVR
	 JRoGICIPwUrnA1Rzh0pCCZMATAu4pkhsbjZgZ8u+4BDcQ0teMTlr0thTyDqMr0wZdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
	b=ElYlGKpU4RSkThat0bijg468XBgCXch8dJHzEuiAbrjmm5Ge8icqMvLu5tCkMhkYTPhw
	 i6wjc3GZ73+IADrOqz3Crpeb9IKURsvLlF+k1oA0cv322vHU+Gk/sj0nLaSmjAt1yXbKB
	 6HXTRCsbqRkuN1zM1qsKiWnhMMN23Nlv08gnBAukuyDdlqwaWvdvS78qRuwKD14J4JSfo
	 VS6XkyGa7za31VtenhQcy15gdE3OChxWyoXbUh2ENF2KkVK8m8LXbLOurs5NIqLCog+G9
	 jcn5bpCeiqb6vQmvpnK1fb9rkOh2fGiZQ7cjY2plRajH6XgbWbLgSwOqWmb7O80IPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E1F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHT77633807
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=; b=OpgPFylSOHomGHPM
	QSzHIUOcGz0LeS1o3IeSeW7e7BsVfZ5Muysoq8MoVgaSYKQv6VPaXrBWOPAkJjWO
	w0hAK9iwYk72ks7WrbI95rc4p+s8+HLJc0gqBkECn2FfwFyxMHUPKPPbw8SA5lA/
	MKGMXqH7FHXQ5Z5GXAVKtrC1Ly3vOYZtvpEA3B11CRcEufoA46Yp/K/15D5WS24s
	0f/zqF8mJ4xMqoiwODBklDOo+Z6D/EifjAG5qFNtcw8uySsZqOK2JKvCcPRIcrHz
	Mnmr93HuI6sMQOWJLb1j2bSNq5nImCdGwth3kkOl/JVPSayBNQrXJ0BHZtByPzbK
	V2oOyA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjc67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so5833931cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254768; x=1797859568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=bZugX299fn/bR9HKbAHRo/6jVH3tFFVre+sF0LrZ2zPQ0IKFYgmbW26QqrVVQa5aW2
         NDqPaYlReMhAfkXqZc98pgucbnoaY/3S0CxeUe5HUX+IHMcZ3wRYIiggnv+GdxK0r4OT
         y5fBcgsmQB+UU0RKwuYmtjS5oy8HzQ6E3i0xtZgrsaiwsAimmvl+0cptj3aouijJYcAo
         /x4EQX1PTtAK4Fw27vHnUZRfH5H/wT2iTFEhsxG6MBepw1XCmBqhvNNHlIC+3X9wwYMu
         AOqf4i1Rf8ie05YG3kYtX0B9mx03PoHAa6NIimjTLhzw3F5mK/Iv5SflubqWzsL1i59B
         Opxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254768; x=1797859568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=xKVMv9DyKtMShEGLRXhWWEzYvbQ+aaO9LYSHJgscYH1KS3ayFLJhqGJSGG1Rm5epG4
         e0aqvUwou9+6diAkei+RTGzGLhtyDFPLL67QL1jDOPy/GUZ4HAubLOvd9uk7GlDJTxoS
         VfpxLBnAUCojz2DX6f5Zu6azoqjQgGXNfNKRSNWgaeKDLOERH7wW6MUlGU5skrYUk9Te
         LSHnrhqLXwXSFplcd2YR+dx2ESDBo21WGQ35wyxfGyRE3CXcRtzl1dFWtZrhRatW/GcV
         wBD40i64rEkaCohCNfH9k1Gd4Wh8OdQW6wO6EK7b8GZ8X3HrGWDC0rRhFzxD1KSAJaoe
         XLWg==
X-Forwarded-Encrypted: i=1; AL+hErHaC66lYxXHGi2Y/7bLvhjjo+d33+D3LmLaGREnn5dEpQ3sjjLm0/ZokbhR8WEsva5ySqFnz6ezCxwEMUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y1CRIHysB51sve7OIJP5pkP99tjAHj+sixCA+f6hSaEOf4Z7o
	EOdYtidCR3+YF/JGNWGebjiHlu08c0qtEe6Y063Zlj4FvlhJcU4lBpFd4zGJpIsKFH+qeVAwaFK
	fVgMifdU1nIeBbPQnYXlxDoNd1BrbMg+IznAqoqFsU4dGafrDze8Yhe+ALyH187G6TOU=
X-Gm-Gg: AZFdTZfUm64dstjgu1dKlPxoVB2WfyAJEG9VOt/aztStFeax5iEIw8wH1yij5UfuRiQ
	CvrRfdRabNYk7LkoTCjF773dGoTZ07GAjbQBF9lXpP9Jd+KC+DKSOYFkrbBOZMXcI3coJmwfBEs
	b9dIQdoljTtExNyIC/mnR9i0PY3c4bH4Z9Ddr8+XQ57FHyqhyB+fwaLPBuPshZnVvBDKnYhmo8k
	5BvwbDHyaKQ3ACg31KVycqOgJ/NrhZM0DhZgUEbj2/A6DKCUXkUrqo9J/kkATs8mD9/0AaqzF9P
	1B/tJf6WUQIl4pnmvx7BrMhHmMOP6HlZVBGT8FRNslktHDAHj+ibfMN6pKq26AM0Gj4OfuKrIj4
	IsL5mjiXJdASwigyXvl4T+Em7I0nRLWeauiOeFdf0p1UG1S1gJhCjm6ReQhC8PyD7Ln6sJcc=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589611cf.1.1797254767671;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589121cf.1.1797254767238;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789316sm177465166b.24.2026.12.14.05.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:26:06 -0800 (PST)
Message-ID: <fb923a67-5df2-461a-8da0-ca56887fff90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:26:04 +0100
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX1XCvzjnpC2VC
 05ncrg2G8pI+FCMC9bfKztHgSL7vPN9ephMS0WSPa+xeVapGQpl7zi6EI+gqGSoYYZ8k308d3g7
 aMl6giewtfH2ZzhbKTN2IoRV1MUv6Es=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXwm558VzXqpRp
 BV9r4/7wiH+hWdOudeKxUR0G+gTBa0kL1Kt0EWdlCnMGYeP4NP9zibWhGMXjE76Ync6zAuWbkuS
 mQDB32/FmGu9K1N7ZUoBjOi+gi5jK/U5IbH3DAFJW/CYLcoEuMtFs2LusmvYYwtryUBQxg8RSjR
 VXJHw1bKWwE/05mf6rYoYECQs/JMu6Dk193KgHTtfXn3jKBqqpa/xyQLUfrFupQ9O37irqd4Wr8
 1jcXLKq0ez44OSC3tj6/y0PgQl+r0FoA1dJtmTDy0rpH7PMz133ynmyD2+CR9rFx/bGrBpMTQ+R
 wZhKsPRztSCHC40KWx7pK07esS2cVqMRyH3ZCo1rvQyjKp7NFU4n+tACwsGdMq4mCHvnUFrWVA+
 87vrGBy3dvpd6xY/7k0TO4tY55p1OQVoTl02y9X5XnXZ07KzsjPoudJdsm7jh2fyc25e6Q7a4MP
 vNGhUkl2wItzHSAdDAg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fee70 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KXGLyoiwQHmIBpZKRX0A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: FhizqiLXAsnVFdW_jPM4VcMhjZF1dwEM
X-Proofpoint-GUID: FhizqiLXAsnVFdW_jPM4VcMhjZF1dwEM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 12/4/26 2:49 PM, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.

No, the current table is correct. The div2 clock definition is missing
a CLK_SET_RATE_PARENT 

Konrad
