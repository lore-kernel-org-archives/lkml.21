Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647793;
	b=NpMjTdMxEGhD6ELfuOCzzJG1jAvtFOsGIEL+pGn6qwwNAcJf868sVQXkGcWzEF9EaFAY
	 s8893inLq3qAUJLXPk6Byi/odGMvHhMohorTu5Gg6NR4gdFiIEgFOoiI6J8iMdN0i0cBS
	 lDBIbhLOTjZTw9cVU/cBHhQD5IggMBpPrdysZsv3eCHhgW6btOHNsZZhLQsxvtvtciJHb
	 V1iZhgkZMJ33sslyXk4Kyw9TYD7cRAH/zpLx4Yhy8hjGhxpDzpk8tw9EPU1/GyKgL9FJW
	 ujarE1i6hzKVrHxGqwuVsueQYClUign3RHknWpGVqQFBC1N4BgSf5tFjefP/KgQ8+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
	b=jDxttoEt2HnNS+FgP+CFqP7wnHvQ9EMV/7I4J++qxHd5x4+HEX7AHMYfg+MdyDrOOJNY
	 CTw1ZntMlKXVSMecp5Ps3qETxfbpl/19h0IQQjghnFHkq66Nwe9IQM8LJTwtTZjwOyQv+
	 Lss3syMOHT8anRzUyVjhpmTRGvnVpv4m0Zdb55/GsvSgdFHjmj5a3H0uzKYWbRu4XvfwV
	 MFWRCGGCxIBakdiY7kE8CvFp6qmEbLgUuFv+hpdWMwVd6VmVHc8x9YmCA/EYTmATkXrqB
	 5CV2agLhRqWhuM07U2V7KKjJygD6r4eZ2BE0RwpNyY18YFOOVVbbKQx8DkSTiygckJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i7U5qHE/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A604606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A604606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7U5qHE/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ARAWF840517
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:49:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=; b=RveZ5ujZdczMfKuh
	+klrCi//2VljpjMWjIlWOQkynvUIoUFZuKIsMrAiDJ+/027YdUMVQzfneCJ4HgOx
	Bzi5DRZllvUNpC5yY6yo6KU33OFDM9CYk8obNviwHr9B7L0iD2DyvzyoF7m1Qmfu
	DMWjaVO4XicKF00x/0mPbaJBBZMaB/FKeCVNC6BQF1W+SCXgMXEz+q8aJoPjU703
	LN6iB/r+ynfsCNaE0ctK3KcG0Qw3PZuBauPbS7vFi5J7tlr/aH5TfhBN3s1Zci3V
	jOMXyayg0oGl6Pug71KqKye/IuLfwb39PWKmyC2qr/JQzl2WbwVq+v7Z4Zw7E4mw
	f35S9A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hmvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso7336111cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647791; x=1797252591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=i7U5qHE/kAwJDZu/Vtt801yIibayGveVWcJG1Qb1cuuRch3mSNHbSYG/dUqUy9aT28
         HHtXW/L8a9Grj9FlwLsTnqZbYKfCMiAupMhGPVcA/PHtjMZ4vIO5JU2xgKfcc6NdjqO3
         DMF2oSCFIykNlZGrT1D6cWjOUbs/Hi/nIYFf2w8Lmqe+8Ye5s0vFA3zc9qg0TUKVApki
         CZYy93ijBJDx5er8Yt82ZQyzpsSCljq2BW6oI3clb6f8he1Gus1t1URCNQkm2Uza9ecm
         KZjcojV7u8Br8j3UkfeLMvM+QMLNJ2D6Skh8Fy9Mr+Krq7Ry6ba2Vn1mUYnqYgwMrJW+
         V/Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647791; x=1797252591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=tp9K3OjMAUf9cX3dVILFVGAxFf71BTTMSHgb+HaNnfRWlw4VdZK8cLPTg3FdzpmBg+
         qfjmEZ4X2yvQx3j3qsZhRY3APZUOsKc33sWekNxopFA8vhj0VBLYAFEclsqHpQmisn7X
         23Faem7Ybf7J88rFiYdIXGikostFtsbTm0GOHEGtyD7jpR88XhsqrmFFLcFm2lMloL4A
         JbAPIC25Au1VV0jLcrRdOvExiFgIbj3H6S4IKzf6XcnM8DF/0t0ona+d3evIUH0+I04o
         4arPVwwlssZ4ULpa4hQN0DFazUqmZYNIGwm4/zRzxIhC4d4oiFc3jAxestsJdfwobTcc
         wuvQ==
X-Forwarded-Encrypted: i=1; AL+hErHkEbvL6xAp/iJsZFoteTDaKFYbVuTABaJfb5Cp4sqUEXyHyNE/0jNqSr0mJmVuHlJcQ6Ne+MAba39wU74=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a07nyw6wnE4L1tCA58astA8j0TAOKkot3WYE+35ezHCOeC+L7
	d3vvCkaaPIGyTmKFidxshZJVAo+qNjgEtsI8oX+dVK5jZao6zAvEAqaRBuZKxGgSI3QDDp5xd69
	pzMxgOI8NCvg9qiU5e7W8VilzgQ4FUxNEz/hmXP8/OK6pLCIs5mRKLKYjBGRTcoLOtEU=
X-Gm-Gg: AZFdTZd+POqUnhLDDvkeR4nOJyVBaSGMOrZ8JKyMX1IY9KfRLVIpWoGvZcS5+SeJaLw
	IZDx9dRio9NAwc2y26AGM4Ojz4uyJX4jv5pQ/rnSn1IqpYhw4VsLYE3Y/zWFEt6CdBH9ihFazLv
	zNav9lsJ3RBUMNjloHXDVELxAfBn4EK7xIZUbPvrVevQgcbLQq0/F5DBqSpb5V5mFbeRmERCOwr
	dj4hYw/GRyIDRZZX0Dmy5Es2RbFfIVf5LECG3/E2W8OiKqib7clulls5PbZFCi4RVd+VdQ/+6sm
	Gxn1yfzdwHSNqIG29daCFwLNNY24DezJ8sNFyH3m+hcb/KS8gNGIR/oooQ7En8ugxbCyVCLFJ46
	56drm1/dPRmlXBX3a87nelEd0vSQUQ+zHxN5supIj/IRdZcNEAwBsAIXKIBou4MCh2AE4CA==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123372061cf.0.1796647791127;
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371531cf.0.1796647790659;
        Mon, 07 Dec 2026 04:49:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:49 -0800 (PST)
Message-ID: <41651753-9fbd-4559-ab1f-ef7bf130e2be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:46 +0100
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
Subject: Re: [PATCH v28 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXw7kuZ9N7n38L
 RTfL40j/DM9g0t7gUZTVpAwrqAuEr+Tg9P1LSk0/4GduMq3+f/qm543dHMeqbMz66HvI5bk8tAH
 2A7kxGcz1+VXcb90juNOffYztqAeoFTCu1OHqFjobRSr6uiCiE/2i9XR1uAzuLpKJUZ8wX4e8mu
 oqg44/cYKvAK8jAQS2iqbqzpmxx7r8ghBbm85aafaV++9O8On6zCzkY2eCs99QQvOsPjTTkD2O7
 N4tHQwco6aeB5T+ocpgHwICY0TCabJMzMySDyPOyms4Fjn1U1czHESWEnpY8B4aPiDv45aASgZf
 Yj13VNSwsQDbXurIxUJ2Z8dFcQ6wC7eU3QVY4/bFBb+f1jioMprsiDWj/NudtXXuxsXJgBDD7LQ
 bpQBuL4l/nSBEPpNSpOJmieg7rfvzBh4peMINzfC8b/cSfsNxUROFn9lEzbv28GmNQwpY39VXgy
 3I/4ifHeJbVxuICVBjw==
X-Proofpoint-ORIG-GUID: Ksskv13JC6AWWDKGAY9-soLFs5fsYLC9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7lKBxIi03ydb
 aMvoKyY8WFFH+pWiO5In8Q2+Onsv+7sd3FBQUmpB0m7u3GK8gLcWgTyfRQL4nEJBJRRleUuTGMp
 9XsvLu8tBTM9fxmU2o39o4zj4uzO6o8=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16ab6f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: Ksskv13JC6AWWDKGAY9-soLFs5fsYLC9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
