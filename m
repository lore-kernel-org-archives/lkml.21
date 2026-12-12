Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057264;
	b=1VpAMxLfJPGIYSqOzxVRcJgU9Dp0f0LHdJVbZx/cVpVndud+FNmehzNECS0qJ7yTrDvQ
	 hBQbOnHu/8GSLi3TOqvOBKdzfprgYE79A/+ybYMxiGpLFc3jSTaQ/w0D3yQadupl68HIe
	 mIozexOas8+ZXucnFYn/yD+1X4O47ABP6/qFDM+u5QYbDp6vn0hMH0d2yLEsbChNX8/wE
	 UtEi0Gs4dLKpBeOJ3tumtClk9YftSPLt4Jj16prcSTaTG5/ffXOKmAzRCNLMsigpgDz/z
	 GjtgbCycfzAPHuzQA8zPrf+HWAj9Ps94WoKt6ZnljjNY1KrHjw/+Wybze+bbJMGp5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
	b=dLeF4jv+dLLAsYaI8luiJfdyzck06axyLF31dmFHkQrCOayd6sAXLtBJi4caZe2ZS61/
	 ymCEPa3tTwGjGjtbAihcJjlPMTgAkgMLfHggG1MNFTlI8l0rXvaQ+K9QGu9GtOyTMy5H8
	 0UTLNn6cSiLmTau6P27p78Onqtyx5ljnntImy+JSRcd3xpe2VKBG9/lLXTYkYoYuAHQAR
	 K6Z1fm2YczzKAxHGK4hkgfY7vwDHM5jmxmO0YghmfKrfh+vGGibvxvszX3uYICLc0lvaW
	 8DWowxvBWaAMv0naDLubs/h7Get4cR89efrGy3wp+y/tY/47zB6CKhrZ3tZSzN3vB4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJWSG6he;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC88D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC88D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJWSG6he
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58WgS1069434
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:34:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=; b=FP39cRQc8qlbaMK7
	TH1mHmdfWMWlhj+vwtnOy/UKiQJFBHmBQwb3IbOzlZWVZCvc6iHdMDxfDEpKOQ7G
	Fdcww7m7JgI98B0Dw5Twu18iZqiwqzcexR0dpADS4pnDC082ztJUwGS4DGAXNKoH
	QLpTRHtMhYP69gSvdASvXH8kQYM+uyByTXDqHbYNegFOmdBxHkEbwPOpc8ODT9Yc
	qIP5eZfns04L4C0orKoY0A+g3xgH6eCT1JZ1eT7Ir7ScEp9b7HjDT9XFtzpOepFb
	jrTMrGOKDhzZjVUlVfEzoI/CWlSYpYB6DgBBL0KJ8DQ1H1EJK4W6Kg/tbUPANyKe
	kT6pKA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnr5ku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:34:22 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6798fd97f3aso2967828d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797057262; x=1797662062; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=UJWSG6heE8x7iFkSrCHeV0dU8RaHCcd1BdBqi9SyUwBdLDo5prax3xjW+PUXnjRJmb
         +W97gu1qq9sbOKZ4mowbqtt4eTZNsY+Y/ho05FeKSsxysfBFZvfgRXSG+9OiJO8h9GBt
         dz4osVgIMgfetITcE0AiqgjGVNS6m27aBHgGlclnRtuQ//J+F8K6ZeBz9dWJXb2ZKcRt
         2B1KfGnmAbJYo5JQLfL+mAUD1GH+DHC5/eOqXSrJzJIySwOSDCD5obuuXurjiqPgP+M+
         E7jq/NsejO6FJ9pU0XEUVpFsa8o8vGBv7SLJT7ofnC7+pLHnQURSbiP8DTLKLCWAO76G
         oAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057262; x=1797662062;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=XHpMh9RDPqzhubBv/ZTJPcLLFFtpevl4GUCSCNTlloPk1SjZrUS837qLWJ8VfmU3t0
         /u8Y3xe73An6Cjpk4TkNdo4vgDvME6guhM2CksjS0Pxv9OJF+5LIOeA5PfuP/UHEwVvP
         KLq19CZIbW0FKnlLzrm7Lau/TPJVpvjO2rpfdERI/hPWjK75rfkTm/xzjolRlMaswV2h
         ym34jATPQJbjH1oezDPVRVpAEgpAVhhrkLmgYxXUQt1M1nxWolYq9gOhVJUnrTTqInXS
         p/hGJmvW+iKNr2AG7+SkPj7O7Ebo8FO4fjhWmhW+twgNrKBAB1cGnXndO+b0KlEcU1K6
         oDzg==
X-Forwarded-Encrypted: i=1; AL+hErH5gKIeEzACMH25SnUvelgFkOye3ziNXOpxodcswTen1WqDg7RfFcuHlWa7XDQ2qQAitVGIBRNDj/sVL7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Xd2cFIWh0wGRiDAAVAyPStpxYRS+zS1F9zJVHGocRg2Uo7cP
	oBfg/gtTDYqXjMnYOdrGShC+VD0AVG9/SHhK0ZQbPtawWUv2FNh7md6ujxIQ0HAdK7X3bljVpyn
	+fwoPLxkotRnMfy9GEEBPldkaIGIe1x/nvSw3CcTSIA3nFJtgZ3PJaQPZzK/pjG6H2b0=
X-Gm-Gg: AZFdTZfrQDPaGDV18X4Qs7djXSwKZyrzV6Smy2nZY3vQsqC+zajI1NFZ27hJkDRhPNh
	icdaiGkrnDXmDt2VsFNLy/PUBQHXS+/UHiRRAZxDLlxHG1oYYGhoZsJTYB9RwOuMamlSkxKZg80
	AYaD6bNhxodJapU5XAWE77TFhLiXMT71pLXLWqpptj0huNzOnEdzcIz6EAOZxx9EMJPB2Qoj1Lj
	wR1wdTiDsFKhHmaH02Srlunss/Q0T5pfD9dWdfeMB3ZLheLsDL1FBwhdVXE4WZGUhUEJDZlAKhK
	OCwtkEh1r/MaM59eCMs09S2JOsxa7kruGCIARE2qL2p1n5K3fQoSaCzxtHGrrrZ33h+GXAy/Ez5
	0prbL2E/hGBtNM1VqU8ssmR+Kya/rvh+7axhWpFpM8v/Ns6kjxihy2vr2q49gcPzogw37H80wbX
	lhO8lnD4SMrbDNERLYlrxZ
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211276d50.62.1797057261699;
        Fri, 11 Dec 2026 22:34:21 -0800 (PST)
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211260d50.62.1797057260994;
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050af3802sm2352790d50.12.2026.12.11.22.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Date: Sat, 12 Dec 2026 01:34:11 -0500
Message-ID: <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Yixun Lan <dlan@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
In-Reply-To: <20261207074256-GKA170650@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
 <20261207072305-GKD107080@kernel.org> <20261207074256-GKA170650@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX8D8cs4Rn9F9M
 M23JPF4tNTRPbKgc2Yj+EXOyoGJrp8ocKUWEYqNtwR40m+jlS1LFxPCIiu8J1qBsafVwjUkU+hR
 XQ02zCk8fZPY1N+r2JJhQRf4FKJSLt+/B84Iux+jd+RI6zkCJWWp09WZiXKUCd0+TcSs2EJ3Mt7
 WtUfB9T/hqdhFWb0dvcx64v2Goug0PADWWOaqbIlxKIVl2gOpzP1bKC8Hn5Ut9Jd+D3KjrGSG9f
 1wfevNE+r6MEFeLcwXxEXqxEZxt0fQ9JkRCe/aUeV+n6rGEghGGQ87fofTYm8cC0snaApP8YvIm
 GeIyeZPWWiY23zYVBlVFIVgaConDsJ+tyfBkjrY6E80hgMyQiYEYy405iZIr3DGH02VwHTrmSpq
 KJNFl0puwOHyBBs3f5071A5XRQn474QyAEH2/7f65ex2QJK53zoiNbquiizwonecGXaeVtmYL7o
 OJ8K/wCQi39XPAz9pJw==
X-Proofpoint-GUID: IKXh4Lz7Zr81zhR2IrScmEhPRwHr602d
X-Proofpoint-ORIG-GUID: IKXh4Lz7Zr81zhR2IrScmEhPRwHr602d
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1ceaee cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=qiASNBr_GpeWl76xmWkA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX6Ran79jgTAKH
 SL+fhyq5Qy/uU5jg/KRqJrzyXV7nNx3IsmSOClQnjegfrpTyzHA3lUbhMHCMmDaxbu50sddhXWQ
 I5vmIATKNPDg4R1PvZQkWi6MGJ/vgQ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120025

Hi Yixun,

On Mon, 7 Dec 2026 07:42:56 +0000, Yixun Lan wrote:
> On 07:23 Mon 07 Dec     , Yixun Lan wrote:
>> hi Guodong,
>>
> ..
>> > >> +			status = "disabled";
>> I'd suggest to set as "reserved" status which mean it should not be enabled,
>> and can you add a brief comment for it? To let people know why we are doing 
>> like this

Thanks for the review. Will do in v2: "reserved", with a comment.

>> This approach could also apply to aclint_mswi and aclint_mtimer, which are
>> not used.
>>
> Correct myself, aclint_mtimer is still used by opensbi, so keep it.

According to Junhui, aclint_mswi is used by OpenSBI too. His commit
cc6371a7f519 [1] says:

  "MSWI and MTIMER for machine-level firmware such as OpenSBI, and SSWI
  for supervisor software interrupts."

and his cover has this OpenSBI log [2]:

  Platform IPI Device         : aclint-mswi
  Platform Timer Device       : aclint-mtimer @ 24000000Hz

OpenSBI skips a node whose status is not "okay". Would you mind if I
keep both as they are in v2?

[1] https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech
[2] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech

Guodong
