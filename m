Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126807;
	b=F2e0w3b3+fJV9kuPHmPi0mmEYxhd7afFLcb5og39n9DIWEsyDpy5LNmfdsQBcFeTMKo5
	 ffHyXcYnGTE1OKA6lLKh4EuuP7cEZFaJHr1JwvuNdNTI9mBFCRumGoIZjvfea91U5wf1l
	 FUUuZvGu+Xc5DCdNa2EKz5zQfMovnrcO56kQX4B1SUFLIZKME23l4BObnEG5EYcl7ktU+
	 VmFls1P54Cmbu0K2ZunsDkSubDbAwoEjzpEPwjHVss8iBQmsxx5wTzX2IoYo21ByZig9I
	 aQmq9peTHLUS3wNfnCEGwJFvRQMCwgHPkF8cDjWgjgjR9b7lBICnD/ph92WM+z67KPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
	b=y7JtMK9tq4hGHgZOQQC4924AAd+Z+WDYv5OITiqr0VhiGsd3pCu8YJbhQY3Yp1JEGKZ/
	 A4boFyDoBJlvmhxX0I3tteaCFsDyPc6E9dzvGxqxVde3fas8N4+YAHUCDma6fvdU+Ub2x
	 Stp3B6Orcj1JdRvllo282kdpPIjCRJWOSUBBa6WBWZkc1ugXGGv0hX835QMyuMFLWQ+Kg
	 K++zA0ygW2AtppQK4PCylM1GHuSJDdNJLVoCIOvMj3uxgseonnVx+JR/Q4gS+PulFmBSh
	 oFoIAPfTZK7UPmP/XfpqrwlOcraUa0XCNqrwVk4ogcYGkvvRTQ9418hutCVf1i3nPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F651606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F651606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQQts959323
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:06:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=; b=l4lWRbrhRgqjazuM
	DdIsOQXKeZgoqMwOLUU3kk9IvVYLk1myM+FR+Jo8gf3cBqI+BQpaAeOlFQM1ShMw
	f+vL/xSac7RZwVlLEfsHG/yCLKJ0PEB7GvG9WnaNB5cnU2bTF2Ah7SdBThgUWwXa
	YWRyynx3MMkcvBuQlt9Zwx35O0DjAZlGACaJWrd9YQDS9TZ5FWV+Nb7zV+Od2myV
	SfHEjYdgyM2/Z8QGdHVxDA2y/1ugNpBvjFRI+0W4IQuqzvwFmv8093wRoFu+YKKa
	Er2NN9j5jzcKrDnHFKBQqHQFM/GxcnPjPm5+yBw37iAkhkm+DvORpAi4GV68dEJt
	7ZWEnA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21aaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:06:45 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4d9d2e261so174567507b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126805; x=1796731605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=kv9RLVNvIFhzWrJV+QAMwHTnHPRaX0xpmm6xyEirCxxMF7eWa3MoVVa0iAcM7GsWhX
         U/8MDS7dcNPKZ7bcYLMP3Bux4VRovFv+QXc77dcfY8yLUCdMhbmXV9UZV61v4aV/H8aH
         ouWsx9//99/aCgLrcMGalnCKhyPfkZqM/LhcDk9wJ424L3OJX0R8D4TKmOsowL0e9mQX
         UqJDKbTQkcPJe5GwRpyrhPc5jtK3zHcNU7wAICTQkAQvXTq/kS+56hFeiEbgHh8uAULV
         nvziC2D/SAlvhV7T84cAq3weh/fBXOgapPSwXVjVvO6yXHXxy7FqRVXDRTr0X1Ud52Tk
         Cc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126805; x=1796731605;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=i7Z87kaacuO+ltKgOqspojR+Kedp+X0UB+psGRge1d6tD6klYeiGs2urNiAWQcJIO/
         tcKwYGn8wrBNi9mnGN+y8xxhTsPugo36H/3nM1dA1tRSHYUtOIHN13HUP1sfY7mcJOHO
         umhJlHIUZLr9f2XNMzv8PKLV/s0iTGFNpH4sx2xVf/5KFwdDQVakPjPp+qFza5N1jMhx
         qJNdKwC10VZUhWbmSOXW4pndhUIJLrbTxIhxowvVyfvGAwm/lIpSSJFjy3YConDQMkSk
         esEAEAmyTSYPTS7buRWz+mFk9LiFf2GTK7u5jaPM+ElzaM0rXOmHAURehWolq7XyTClE
         IF6Q==
X-Forwarded-Encrypted: i=1; AL+hErFBUoPkj98qz6aiKtitHxiZITrpWX1eg/ei0E9r2SWbKEX9UgX5JGujXiz2ZkoV+GRgR+JevXmbkliAB58=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zsd+fgU/PkLj2bAUPKLYtuNSbLTr8mb9uqraxiKGxeAR19+M5
	qYo+hckINtwwvl+QsAIZ8Mu7vIwIZUWl/8PllI2EP8tx/uwd08FVQH464X5LW1EtNYTa55vDk1H
	NhNLBMvpk/XM0e1raBQg12ko66BtqczcGGxb5Gk7mmfcnmh/r7GuWNXo+kwCl2yBL9jg=
X-Gm-Gg: AZFdTZfeicumLtJA07NOs+qJfITnRnRm169rESzzCGtVzG6NxsiAFWfXfjDPDWBrmTc
	nDjdzrsb2eGTL5++JYdUXpgJOPRqNMdvMqshTTud+0rRl4NBGbmg5nbRo4Gq0oq+hWH2m0MNdWw
	HAUKl2KlNRK1rzKOt2i9qbC7NaregI3dX1h0eyUZAW8AW31r8ody4N4fbZ1fgofbtRAVvQNp3WR
	BFwEmmoRVwhh9LNawibkzlbxaotDepgOvm5wWjFzqY7sgsJpEbv2O3qIAuxKA3ICq3D8DHto5UP
	QlHnKRzpNUfW9z4e7lfS2wLwJ3gfhR0jWLqmOdKsiZHGbA1C13tACyB/VKl/wsbprnXWCBdX2JF
	O35ewvWXrwpJJNIyINI0QJ5TDk0QlMOepSQjO68SMEGALipgk4+k1pbbYvAqBy4zKN+f6JRQc4I
	9h
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620107b3.48.1796126805488;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620017b3.48.1796126805067;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm73187904f8f.11.2026.12.01.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:06:44 -0800 (PST)
Message-ID: <e10d380d-8d05-41a7-a369-092cee4388ac@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:06:43 +0000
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
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: Mark Brown <broonie@kernel.org>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eb855 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=tgImvmuW8_RmQlDDFqEA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: qhaBXfkGEk4eqbJtfq-VjSckQJLNyYUl
X-Proofpoint-ORIG-GUID: qhaBXfkGEk4eqbJtfq-VjSckQJLNyYUl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX2dRgKPGlEYY4
 OHlQhXCw3R0ZnE28oKcT4YL0bbL71cmbMoMPLuxFT24HemMF71IIy56VpPb/lSlZWLsGbhI7Khc
 UzOmi3jLQo6p34aEb+YjDySj4/sj/GA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX0UlN1lEIESnW
 1c5DMSH7RHf3vlwjQADfR9zF+Yo4p8GM8C40dADhqiEbO8s3orB2RGhiWuqtN4/sNhPdhdLdUgc
 b0kT9+vyyWk7Qy2gDD+iA7YwZNilA47WRVuuS11K23j8H8z6bB0AiCtRHIpJtW+o66zlLVxg/dW
 yVYncPzD+G7/c0dEVFRG3Iz2k9SFMSLNlf4Mam+RA6UzVvwFwoQIuNk3VMrl9ouBUXXdSXHAW7W
 uIU4VHsdseCqv/yMEywKIaXI+OzHmZnK4ziPuHyUFw86752S/49K1l7wt7S7+eRbaFQXzsUpPb1
 v/GX+yckgGMEjELFcF2Y/d54/WjDJ+2ortQ7QfwAVfISDuAq3uxMTfPKJ8Qqgh1Y5y5OBYmvk2E
 WTmP17At0ZwB4lL98XPz0YrZvdNs9SyAJ+5EfOm0KarEyUHx4Ye9r3Antxz+FamolK/hrAQ3UAG
 HdaYUDz9YsbJd+cEntQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010048

On 12/1/26 12:04 PM, Mark Brown wrote:
> On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
>> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
>> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
>> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).
> 
> This doesn't apply against current code, please check and resend.
Will send now.
--srini

