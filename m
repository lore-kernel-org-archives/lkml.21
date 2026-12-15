Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327656;
	b=JneO2EsG7m8O2z4YEoGFsJHhoWTrHzJd+lYLven2Tj7roX6wEzPhr7sY/BpqfoVy94ql
	 +dk4tnkR/ysdjCvEuQ0+FjGdBhgDFINYN7ct5xnrVoVabW1oeH3VQmX12Dxyvvlp795QQ
	 /V0g0Tc1niLr3yGyhklFhzci24GPD6ZWNgzaDmpSJS6pY9gCQqFVFWoqwiBRFgy/cDjZt
	 qpYDtT0VB+n7vocnunAp9+V9yu4OkjMnYLGjEHWYRG49EMDc3H5gyYUXJLnGR0KSVKyyH
	 Tq2b2R1Ngu5jT9FCSM41FFsofYCM/Lt7MM1vKW+0wptsFXVeTm0iWx2928vX5sDKxIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
	b=zuF0N8cX4gw1Y2VIChP2JvrFMgV6SXkBIjwH3e7rNqZhA7DLZZNj4j1uCi18NjiDavCF
	 rfAOdnx6eTg1bvrUMvDnpcYdvEvpaq/Q/+grK9Ly2RdsMKnd8ySeIXzc5xuaqdxkgJWnK
	 V44x5LTiC1wxoNCvEk/SKuCvLHVMSEZb+fvdd966+c+rhTiiFMrWELQF7gYRiPooOhdA5
	 ibQHaYIrEHbSG4qyWHx8eRMyIZUrV1vJpusfpJo5vZYKE7JLtyNOaUqcAyHkMqGA/50Sa
	 hEvtxXvJq6tr5XzqP6GYp8/HNeGYiVOynF34PXBG4oTN9Yny3pEe6HszqYrqc5knyEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHayfZFn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzEPHA1i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3BB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHayfZFn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzEPHA1i
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Nwaq3215851
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=; b=QHayfZFnOBUxcqgo
	5xprwOl4aw35Ss34TuCj8+P2nHFBjtYcihvuNvlXMdHMkEcg+15b+EtUrHBREPSW
	aKqwyiW0UVaaYSR8vabwanJusqAesDh6IuZzYDuGD3i1ZvrytOEmoAr1Z/p4TGWY
	vDPWqYbdmi3Rxcg6X8SXyT3PYSadCKUpPMbPBtRsgbDfkwUqGYISBaJzSWGFyjqQ
	gc3ybRiXppdAoCTwVnHoKVGUHyE2RjUZlYmKoVQ2QQc9Z1C3W7+4Kn7dDYWMS27r
	gOuJLar+8AiVYjVujBY8z+YanJoAW0Hw2GReiKUzjWSFIZLxDnkAy1MilZPWrYWZ
	YRgsEA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gth2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:40:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so99343385a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:40:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327654; cv=none;
        d=google.com; s=arc-20260327;
        b=dWDv/aUQm2PWA/W6hETpE8xG7wCR/7DcfwlsIt5My0hb3Ce6B0ZkfctHJUhaU5uKp+
         5c2Lv7zNu9P/4r0LjRGKkyH2jbDL3ETdSMu7Uuuy1eaPF6h4LV3XQJCTvKE6ghzEaJs2
         FtdExDZ0xUmyGL9S5E7B5X4ySc+esyKXMkfpaad760p2YDsS0ts38rOxsxnMWxfKIVmG
         1I9fbc9l8oJ5aax3PCCBZ+Lqirv6F/+sr2KJFQ5H21mP8RFT++g4rH4JffUd2PjliJSv
         EkUg8r9Xqy2UlCrt1JoI0+7bTUs12Z+12B4ja3Im6GjWZqluDkjRSBPRG23jBMBlzMmv
         RRSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        fh=Mw4zH2f5wsY0LyyMgzSobLIGE/HTtXfEqJmpBA78ZPo=;
        b=oEOjN1kp0mQtVQMAXpdSvhFhglaXJh5ngpc/Z0MU6veraw1xYJTaQleY7TO1/5ru1D
         peb8hY8VDPBP4HWZkejxpnvLxbf4Kf2w2dnXoID1CHLLzbMSLPjfotuoQI8SjgDW8BEb
         DXU4LiuOkMP6uX3nvAvbSqrvkOR8VmCnrfkln4JmHLb3MyKZOeA09gJC/XSwWJcOj4Mt
         jE82R62UG8ZUeYdBw2o5v1k3jbn3IUUCll8C1CPhZwxifIrVvImIU9EXDd1gd8qvnCbD
         6JGDjPdz9C0YlM8q/90fzLhP/u6g91n7mSy94rnQN/6YRITYNBx5BAEW0dSDD+omoW9f
         06Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327654; x=1797932454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        b=LzEPHA1iP3Pp7ZBS/36U05RVCUkfqf2tqilHbYRVSY6XAKfRMPWiHM8SD90Yd+o8Aj
         TlV1NolI8vH/92cKtpBmaEhamtoeDyQKvVYGpdjz0ie8VlFRMA7VUGLUlj2Go2N5Vpv0
         +zPleb8DEARf9Pdfw0hltTa7cwTjxY2LqdALjkfEJL0tXiO9+QBH4Mxxvfs0o8aKN0A/
         PmkALr/tkN1fjxFdXkRdF2mgQXxCQuHg9r/0XeI+C9f9CkfmArpsRwgOBBx9mLr9D8Y8
         +/YGSekT/6pW/JP1rp1ixCFpWPYjbx4E13vU1cGplFDbe12nbzX5sJHRqDav0XnVsKwf
         1foQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327654; x=1797932454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        b=J6HVq3+KkepvgIaG1eZz2qSzKX7rKEyoM4t+M9ilBCgMlGUXJYFHpvoIOu2yxuJ1Wg
         LYT3N0CPxYMX4WSrpW3l5Tg0Vn4OqdYWAVj1GhDVyP2t175tpMQE/n7w1XdnmDS8fh1m
         Ql50cCGZZbVkQUJAmTS5EQNM3ue3/LKC3CuP9oUqNdIpyDzRe+Ko1TXxzDJqt9W5qyvt
         KK0mRvdy+TELvJjoEmxz9b9yP+9Cqviyaq+EIo5O1MNclbndGa0QOTszaXshh/0/u+i1
         2hWY9+CpIj8Oa1GL4LzzGPQlHphsRRQWppYkMncVzTP0Eg4d49tXh3HLk2YZkZQ2SCXc
         LNww==
X-Forwarded-Encrypted: i=1; AL+hErGaFfTJEV41QVgr4iEFBm5h+f+uiBMtzkeefwaMr7K+f1zx1XI3W1SCKZDv46KU3iGNH1tqaQR+HEl+/Ss=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aIcrXtak1b/F3GAEKBBeA8vYmNarUVMbWhqTLloFVbaR2yMXC
	RHGC7NJ9rnmSeC23ic7h1c6nRdamcceSgWu8P05HIpyQ0ZpN/obCzCNGpGQYZO/7m/fK2sgp/Ay
	b4ymBRobnqoijKWJIzDL5GrzTFVi9AmJHb6eG98ccoQdMHDnZsj3Qpqwtoy/SdivtRikQNUm1po
	mQWqusYcuquWM1Rq0mV6o7dvEGcx8oPZBgXJgmq02pSA==
X-Gm-Gg: AZFdTZc358wxjuKlpIbYF+EzYaheyzSMuDZkVqsqHT/zv0l+jRgQ6+5eYvu0JW9mwZf
	6qPgupcKh/x77PEvQ9dKXLuV6dt/jDMjLMUxvWE9T7SxToGSxC77KvIxYmL+DvY2oHBbbiRYvBB
	SoMIkPf6PkiGhVzBldcAn7jezE5L1Mwv4ruI4HX1YTGhLTzL9ut5wVWkmP6ZWe7mnNUFUCMt8Ky
	Flh2zOQNxBi7L28GAboJ3D1nSsXKWnShXpTJM4D9bu5BJ6v0AEQ6pkQsW+jQCMqo57/tSekUibQ
	iBYpcN3QmxQKr/OCSNIOAVVoZj5IZopZ1wV5Cj4=
X-Received: by 2002:a05:620a:700d:b0:94c:9f1b:829e with SMTP id af79cd13be357-94c9f1b89a9mr680686285a.4.1797327654084;
        Tue, 15 Dec 2026 01:40:54 -0800 (PST)
X-Received: by 2002:a05:620a:700d:b0:94c:9f1b:829e with SMTP id
 af79cd13be357-94c9f1b89a9mr680683785a.4.1797327653623; Tue, 15 Dec 2026
 01:40:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com> <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
In-Reply-To: <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:40:42 +0100
X-Gm-Features: Aa3M54qZyZZH6IMSYmMgpuQOsUidae8ESDpx6HC2Bw02kIvHFZ40nVhnnHipaDk
Message-ID: <CAFEp6-09MMQYG3EY=8mhDv4Z1uFwNRQ_Bvpp7==XqoShUHHyfg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] PM: clk: Release clocks across runtime suspend
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: rafael@kernel.org, pavel@kernel.org, lenb@kernel.org,
        gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org,
        linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, nihal.gupta@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX2+ck7IixsHV/
 pcXnxHKUJFBitBTkVyIdAM6YP4ElnkXdLSmfG7wr6e0+FwYS2lJM7KsY+4Ej7U7htwVi56TTYC8
 7rwPNDIwnApniL5VVkfAqXHER/Kd5kQ=
X-Proofpoint-ORIG-GUID: Fd6qTCUSzHgrxSC7zuMVn_58zDqJ6T2G
X-Proofpoint-GUID: Fd6qTCUSzHgrxSC7zuMVn_58zDqJ6T2G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXwgVwHWh2UN57
 26ft1kx+Xfywq4JAw6T4xnY+5H0M1zYNtNh5aZIIFAXMspwJDSCRI9POZw/nEN6kJJEgohtKfcN
 Rsjesc8lTOGuDRT0YHBeFUmdeX2JT1K/Hlv093ig892xI3fRJFZJLbFBK6nsPZqOqiat5JFcKVO
 nnO2ZSAwykPRgg28nJd9Q8iNA2p1o9ZKTIKmcfKuLXP7BeiZr1hSMEcw4dVw0FLoczEoGoR51x9
 lyBtOhAINuvVOjmm0YutnOs4rTyBt9uxL1wA0GE1AuARvHhzhpNspX+XRstwzEnvQ8oXMHuGBvd
 3ttVFvRBH8XUToockMCI2kEVQNZpHd9uF4Phi0ulfHqe0FBYoFyc+KM10eyhgoeTd5tlENHZlYf
 CQwp48XvoYFNWGfnvOC+lSpnQD8UBiNdryErdVnzY2i1yyqLXSSS5q0Uofo78x+2YA5HlwZqU2Q
 khX08B4vJtMpjPQpvYw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210b27 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=_Tc5YG0JWsqvjDyoAAgA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On Mon, Dec 14, 2026 at 8:25=E2=80=AFPM Lorenzo Golluscio
<gollusciolorenzo@gmail.com> wrote:
>
> Hi Loic,
>
> I tested both patches on a OnePlus Pad 3 (SM8750) with CAMSS using
> pm_clk.
>
> I toggled power/control between on and auto eight times. The prepare
> and enable counts for cpas_fast_ahb, cpas_ahb and gcc_axi_hf went
> to 1 on resume and back to 0 on suspend each time.
>
> I also ran three s2idle cycles with RTC wakeups. I sampled those
> three clocks and bi_tcxo at CPU idle entry and exit during each cycle.
> All four were unprepared at every sample.
>
> Tested-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Thanks for testing this Lorenzo!

Regards,
Loic
