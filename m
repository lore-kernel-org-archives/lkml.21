Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436257;
	b=k3kBMod1va9oE1gG3JU95l5tzZrTWn9QSfsBLYd6rRHNf0bfXB/fyDFmczD83K2rnyBz
	 PEKIIzyxaWBMT6PAR7UCiZP0gMm3llqjYTjGZsVxs7epM/vmXDfUgXD3SuZMMizD5dQVt
	 oD5nqh8beK58Tq8I/1mYCxZdK8qn45XxIaML4nN+fkjjpG44Oee78hBTa1e2lKv27XYsv
	 VsGF3e7kx/ShoVq5hBH1qdV2dr/2EYt+7FXj5m3B8HAeFjKh/D5J9BW/RZ72fQbQErWvC
	 R2CCQYWWAGM6i4gjiNRWI9s7UU3ZG/UMIx35/L1JcJhcJ7JJwgRbyhf/9KmWDsX8EDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
	b=EtILG2zBgAnzmrfj2Cl0BEy/vmR8rWiyZDOR+oC6eMQt+VjMQvzthFPlGFmSSoKnioT+
	 pOYgAmhCNvM9sZmKaOOmx13zISAvKY2eOXb480m7x1+gbrkrjn0N/lV3ouFjwmXGmwZz3
	 9A6Ryrr8+ZXLWNcWhnhh2TyoPd0NOBS+FeqMExo1CFNzj3Z+2Vw8gd9QzlVHdyGXxqQFy
	 aD5eOxMY7Yb6mLbD63cCKepkuBUxXgmwR7PiTvx8UiArB1JZWhcHmSRL4vAoBPdlokHk2
	 uc27stFvi5c4iO0bKafgAIWrIwAsQ5PaE3Rhj19HT9GXqAzUnSw6EVrsANmqwzq2zQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fkvjiS/3";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F03E606A684
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F03E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkvjiS/3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDjr088760
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=; b=CXdOma1KJnLHfxuC
	paXroRTLU+ZL68qccG4xjT87nZshZlNPGuSdbpH/aWMy43GTzZF9/DluaxkBvSi/
	mrIP6HGSwpkfViiPTjukY03sZH+jIqgfJN2vFjfwIgAv2/Dc5WTKCRisOwyGzPrd
	/WqSmfvlBZnN932Ptqh7eshHw4bKWYKM6oeKoXQFV1N+WuE3FjqSPt6RP6ELpTpr
	vgIMT8u/9KFbGdviLX0Pxd62tWVtT+E2S072454kM4jUeBkiQVZsG8woWDIxk7PT
	V7X+kHzDge506vw4k1QtHxL4Aaj17xGFExtBog7/nUyxAb29rFjd3bbZcT1PezLS
	bE6uNQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3dwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:56 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1210f6638so183295e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436255; x=1798041055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=fkvjiS/3cXEXg7K8x95sX94pvn9IJjPzqIhKYvLljKPTZYfZaE6jVSOD4rP05cNNoN
         tJfL0Q6D8vJLvzllJpgDc6He3/TqlH0TFhMU+NojSfQBgobsT2lkP/zIM9WU4TSOgQFX
         488LNyqaI+QSQgCLzMWIi/j+fJ2ofuX5Q8uCcufE10kpAUUEHaUBWpVfe1/N/+SeMBhs
         2aQgDSIv2M4bQSWfjYEYHre1ttEF2JHqPuJJplOPXNBk2aIyqDaK2Mf0oLAeNumI2LSl
         2kT0HGgCxfHbbMljha/q8Rmjo37gfuvoDR67Dvp/y4Q8SRGDxLl4Tn/at6Jw2vuZCmZI
         qXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436255; x=1798041055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=THpUKv5qpw48LEgvDoJ7RTAMG+o6wYdFHhY25lwD0gc/hEnyJkc/Ea6wrD2rb/8jTK
         sfr3Jzg2PvMDgNm6HYsLzvMGCX3bVuILDQoV2MMkyVoGisYt/MZTspt54bZEA/LfDeSu
         zJjKnR8N+MQBOVQPj7Nj/0COQmX7d05idK+80jzzXkjoUq6IRlRzF8qDZUhicFKDsVXE
         XVtEXJpyugqMV5X775wFsNIoHB5C2Mp3dgRmsZJTnNIqxe+DxmkbyEF7Nl50HuUneCUQ
         +ZfKHGFvfs7YlmFCqn4zUaN40M90+WK4/jsrc2xqmva1PEIs44zl1On4YtdULWB8N+WS
         sSZg==
X-Forwarded-Encrypted: i=1; AL+hErGmGPtmkBai1/6DD4xN/WRwGaHhLKv78neCqOB4Y2Uz+5Dq6jHlqQ1HVtnMFQqfTuK+AqrA5yRWrCaGyCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFydiEGdRh0IEj0RPDnGsxo67AhwUOTTjFryRzr5FqvZig+4OYz
	gpSpYIS5VqClI+QBQ3ppg6oCqtzpu+oZo+Phes8EeFt45kvs08hEOC8jxsG7rdv8FevoUreEk03
	nviYIgZOBWP8JOo3L6KoiJrKtcEU6ZVgjoJo7/Ad2oFx4n4ShWd/ic22KUqmUxykjIfI=
X-Gm-Gg: AZFdTZcK4N0dV860dJdWouR/tp+69SWX4tVNqHwX7sA5uPmUefABFSEu2hX+Q+HyZGu
	rt3iBOh9NSEqYNnSAF5hCtXs6J2B4oVANmXYFhRmLIo0+JJWcBaziG+6Nk6e+2xhXuBtRQu4PT0
	rW6DnVKLdgJ+JyeJh6sx0iYesV/3OuKCPS0A9vpSA/xGldBkiOsj2m5pdPB/LOVoPyTO4PsYzga
	h+9rjRynvmwqJqfIRn250qLufponsvByqpZ8jg/QNbqisi5iarugWQb5ok0VLupdL7L2h8gtXQd
	0Ley18Lsiu0Tv8Cpks823KntZugmUS9uHi62xuuGZjQHA9gSghWVaoPWfrMEd2tJwuO/phpMg4Q
	sC+V3r1rjIKXF3i0ZZZgKOD8CJLLt3skbDkyXkJMeWWL79dUZOqZo2YX5pAlg9tCAi96LckY39N
	cNI7+MHA==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702657e0c.5.1797436255155;
        Wed, 16 Dec 2026 07:50:55 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702620e0c.5.1797436254585;
        Wed, 16 Dec 2026 07:50:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm92471266b.9.2026.12.16.07.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:50:53 -0800 (PST)
Message-ID: <95b99275-e63f-4bcc-9e40-c8680caf16f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:50:50 +0100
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
Subject: Re: [PATCH RFC 2/2] remoteproc: qcom: pas: Unbind the remote
 processors across hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
 <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22b360 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-6JnGd8Gj8usJDHp5KEA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: iC7shgGtXP5RaIKcCOHJRGM8-CBaQ5Ck
X-Proofpoint-GUID: iC7shgGtXP5RaIKcCOHJRGM8-CBaQ5Ck
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX67tiFe/XQrAH
 QH3jkxHgqTjk5MD2D+I8neJ6kd4XR+6vnroQtRDxHscdyuy0ZCz+sqAHtZns4zZxysx0zPSmdTi
 DoknsYdE/f8FPx6mbQrVNcAY22TNguo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX8vKXsRh1tbLU
 k++r/XKFyNyZ7Zsha9JI514rxSTVa+QtPsix42dgWNSe02F/H3Nwp/VaWf/2BUr/VXbt3CAKFnH
 I7LrnWkHlvcbbrwrmE/arVZ6xjUY898ccUUJ3Li0tGl/E4A+mTECqDAtkw7azj66zv9z3Z+VQ/i
 BfaIsiugxPgDntuwD8JTMvQJrMQWC3/xOiZj3U827USbPE06N/uPIT3sALzgRZJ0Jtf3jTA85kp
 zCnznbJRtrFrNix65fAlJW8uTblq4UMnRyRMQwJUT/Nu6BCyWm/8z2VXOD3sl6KFFk+4p1kmnrr
 eceSIlnBsPY1n9GJJviXQUky3LRubG0Z/+uUj3kFRL5sPbliBXgJrF1K0uOV7hb0iDAhTkBZOq2
 JbcHyvkYiPF7Uy+XqIOikU2ITNBJu2kpsfankksUM1Ttyi78Y+VAyJcXVK+n+sMXsU+aNb4it5u
 oc7c4yaPN1q73N8YNZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/7/26 5:17 PM, Abel Vesa wrote:
> A hibernation image is restored after a power cycle, by a kernel that
> may have started or attached to the remote processors itself. Neither
> the processors nor the shared memory, smp2p and GLINK state they use
> match what the image remembers, so the restored kernel cannot talk to
> them, and cannot stop them either:
> 
>   qcom_q6v5_pas d00000.remoteproc: fatal error received: xport_smem.c:709:Assertion 0 failed
> 
> Make sure a hibernation image holds no session with a remote processor.
> Before the image is created, and before the kernel that loads an image
> jumps into it, unbind the remote processors. The ones we attached to
> are detached from by the remove callback rather than stopped, once the
> devices depending on them are unbound, so that they keep running. Once
> the restored kernel runs again, or if the hibernation or restore fails,
> bind them again.
> 
> If a remote processor cannot be detached from, or the devices to bind
> again cannot be remembered, give up on the hibernation. A remote
> processor that probes while the others are unbound is not bound, it is
> probed again once the hibernation is over.
> 
> Unbinding rather than just stopping them matters for the devices that
> depend on what a remote processor provides. fw_devlink makes the
> remote processor the supplier of the consumers of nodes below it, like
> the LPASS macros using the clocks of the ADSP, as those nodes only get
> devices once the remote processor runs. Stopping the ADSP alone takes
> those clocks away from under the macros and resets the machine, while
> unbinding it unbinds the macros first and probes them again once it is
> bound again.
> 
> The kernel that loads the image must not have attached to a remote
> processor that it cannot restart, as that processor will not accept a
> new GLINK session afterwards. For the same reason, a hibernation that
> is given up on after the remote processors were unbound leaves such a
> processor unusable until the next boot.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

The idea seems good, but as Sashiko points out this implementation
is a bit wobbly.. 

I'm wondering if we could """"simply"""" use PM ops here?

Konrad
