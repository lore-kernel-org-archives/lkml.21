Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606065;
	b=xYPsbJ/jhWsodqG39gBzz/R9aesmemTBECthk13iEPDb28Ibxkt2sX8efhxxiN/5fbcs
	 6aEX++agy3bbM3Yy59vrpzMLhs5SZww6I6a/HVch0aYjuzqwMlCi1iHRW1o463xyoiLmh
	 lyknddtkUSoBs+vzOUnUVCz+x3Us8bqWaryQ9T5o+yCFx+8CWEpiB43645048AG5iZUU5
	 BgoVKdCNZ8QM8nYQY/qbGyHpncEZ3SbaIF4m6JLYgLqiRNh+eM2ZxUIStwaVpPdcsG9Gy
	 KAlfDUaVrzrIlDxk2gWAb8SMRIWf5ITbNQj8hFTpGO43FuxT2GMIHOhrgoCzWX6REQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
	b=uqq7uYOwHGaG/gPNqHQk66/VRzJ9lQmWGL0PemTgBPvw9QMF44FG3pmVugizpTLwrw8m
	 jqFunC7tbV8j4KynXL25dXeuGZIwf7a29Sbvw2V7w+3mZErIKNGvyP3R8KZJMzMPPYU+1
	 MaPkHp58KXlZ1YtigPoG8wGZiriU7nrtDJOGwPyohaMUYaWh2JkZOZhmzZB07MOrkI1om
	 yOBZsqYCP6PpbsyqRVAz/pJD3a8SUa5qmkUoY3qzp1DAlLD2yeSUC02+D1l67rEqxeIL7
	 omX9MAsN03RpgIwk3rW8h8oa+y4qG4OHX826/oVpabAbu6alJa8NKf2aIo9ppPfl+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMcdei+h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hs4R4Bi3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6531606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6531606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMcdei+h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hs4R4Bi3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706ji21664885
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 01:14:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=; b=dMcdei+huOGIx7jF
	dZZhb+z+RLOn976g0QHDj7oH9l1RbwT5U9s0TbTU/A+PMFQNPaasFdMwrkvXx6tl
	/ER46vj018AZoehyDXuMB54diU39z9i0eUq2d4fP0I2yqPUChQljBHWP9PdNrUzG
	4e5ICAZi+2loZ7680URsN8QiKXhgff0HxytlguY/bA2k7CsSOT+cCVH0+kQsomfu
	/m+V/aoVzvpPcXz2Yxb8k3GWVLB392LLQRmU7EnFSgcrc6Yg1kgabX4/3v4yNqH3
	Dn9NKcDSg5NyEnuxB0dLzwgG96s++sK0F6ohh+BVkgDL25HLdvvRn7xR46l5O6kE
	wVfZig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtmy74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:14:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4393108a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796606063; x=1797210863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
        b=hs4R4Bi3YzgjPKLTnmT0PGsdkzl9rhFjugoEomEeY3hB40y3K8TSdc/8hoLZTV+5qY
         PYTbMm0dsrsa6WkOPVQgKXTtP83+JnFL6TIkDBE1f4YW7qiW3UPTDESxdesZQJDz3H7Q
         yC/EC8i0fBolYejVbJYIq8FwhKDce8FsSTAizKPisKkK0zSrLPYW7GPTL4+Br16j0AOv
         fs+ezN5LKwNPzVUc71qcuwZNpv0VO/tfYfyliqqoFb7khv7yJ1hlojYIyE64P4xjpFMB
         Q12wGdjudovbjVcYfS87yW6zy/ZLGBtDl6YPDKZp1IvqaSH94pk1eRa22dfWrOoMIB0s
         ranQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606063; x=1797210863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
        b=gTgRPZnqH6UpQugaJ2K9sKbuBAgl/Lx6+Or+dw4D5PB9hqPaLbySRBoaeFfUJhiS4L
         HkZ9h+fR0n9atnDo/w3J4XVHRNYSxPcRno1r8hMgkqVKVc8ps/oaT+1728spVTKcmUN9
         bfy0Clkhl8BkG7O91nMMv+AKhkXZTi3s4sdTxqHfwUOmKsrSSwq/1MvxKFVfPAG7gMEV
         lvlOW8wCT+p+VGlSvIoAaiNblmtBbAJgnMu7MrMyRnURroYV3tZ04QzjpRg+Uqo4Ug6J
         +8LgNSm/e1vAEG2Xu5xSZDYHwOrh1o7nLSggrspbbDQIVTHYUZSJlTdKo/NHl8y8olvd
         4pMg==
X-Forwarded-Encrypted: i=1; AL+hErH7wQfCw0Vn6ndNyySDLzy4UVOBEF5F6InrIokfCNRk2ui9eQlAWPodNzCKIVS6LzEy+dCVbdH0HBPKWgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2x1KX9Ypcz3enMqCYoeoTxmhA85LWiexLWwSLwX1gsSLGRQjf
	F2qTJxAcjRBfoEUargpxXsnIf15o4CG3BeZgF4ms8GLNx9vzleFDxg3IK1hlb5pyjJwlYckvFJh
	cZzXLFaFHSvYbDHEwaxhpFsl6RVAvYUnMTMYxPIm48IJZbKbyNtgWzXNVf1+cc+TEDu+HIS53zV
	0=
X-Gm-Gg: AZFdTZd3BU1YqFbHHwk5SnUA24TxxpdAyNKrJVhIqMotgCagYoqM7vme6YRz4vNi3Fd
	VRG2XbdL5TpQnf9SIiQIATTUP7tA2UbE97LKZ/PLgvZ8M3fk7GEeSrlNlG4j+ZEU19A46BfXwQi
	WOODabTnOEj1Ib1o5wXQWNUhtaXtiVE69vzFfm2is3Qa1mh8ZWG3YhJ75fcmUBztK5hzya2UjFa
	kucydTHgwl5oThvxiRfjQek3PnhadIP4ttm8eclOCRJW0G/7MVlTkYuQmetcZavxG7iuMX3eVZx
	sbzIr7390cj9WBPyZDIxCgV2Vf4mgnUWOp+ZXLSf2tVtz+58weI0IGsnUoZh3FbYf74kgteuTNv
	E/+xgDlVIzS635r2gPe+Jz3ruyHcW/0gmWua0Cmo3dR752FkD3fhUQBIxBIvFJb/kNGlQ
X-Received: by 2002:a17:90b:570c:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr7851859a91.51.1796606062677;
        Sun, 06 Dec 2026 17:14:22 -0800 (PST)
X-Received: by 2002:a17:90b:570c:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr7851837a91.51.1796606062162;
        Sun, 06 Dec 2026 17:14:22 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm12775892a91.7.2026.12.06.17.14.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:14:21 -0800 (PST)
Message-ID: <23b75541-4f1b-4445-86d2-5ef47305f13d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:14:14 +0800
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
Subject: Re: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as
 failed
To: Joonhoe Kim <26rote@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: suzuki.poulose@arm.com, mike.leach@arm.com, james.clark@linaro.org,
        leo.yan@arm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204202341.1456-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204202341.1456-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX0oG1NOK/5BG1
 dcDeIrmupcFhfMbbxvw4FZm/Ol6s6DKtfDW8WDKnKMSUFuzWfaXY+rUvI3y1t74/Cxud7d3pZuT
 lg8ErOmTQ/tjP09Mx1cTGa08QkeIa9ZQFdSI3uyfbKUK3LDl77B4cxLsXWwQrk0+vEkwsyOBdr9
 qiHlwyRQkZfNvr1vBDz//Cge5krAxQ6TkIFCJDtgYf4Pf3tZNRwa4gGGlN54oswvD64tAFhiydl
 q01V4ALkaPdbwCK35JpLUirZ7db6mMtJ8183Rr0L5+I7xy5d+7xRKIG9zi8J1uahT+2XreP/M6/
 Y5eGOlhqnTeondtp9Q6dTmjLpGAQdmrRz2N3xhQx2788EPASI+bn1MoqQdRFi9LJiE3Zz9fizxq
 nb5pHlRgfjN7c7CKNfKgkuMvbBpfXNk9aCfT8vNQkGh74q24JyOG1hyEu5Tn+Areo6M2M02GxPr
 6Jq0nR7SAFuzpwNqyMQ==
X-Proofpoint-GUID: oxsvLTe6E07_QnOiWVbe8lkEf8aq0gCj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfXyZEe4C7bk8EF
 lsw/d6RRww+07RvjWsrhsHGIMnilQoCnfFtuJ+dGos/qkKyYKY1D1Im+WjYF7N+ZPPJHAO5jy17
 oxcdBdlxT4XQRcjTF14olbLiTeZJRvQ=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b16086f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=LShDUBHrZ0l5q9Uuh2YA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: oxsvLTe6E07_QnOiWVbe8lkEf8aq0gCj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001



On 12/5/2026 4:23 AM, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
> AMBA bus reads them to match a driver, so the boot stops there and the
> watchdog resets the board. Older firmware on the same device allows the
> read and returns 0x001f0e04.
> 

The TPDM DCC device has an issue powering up on secure devices, which 
prevents the AMBA bus from reading the PID registers.

Mark it as fail is a correct fix.

Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>

> Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
> device is created for it. Boards whose firmware allows the access can
> set it to "okay".
> 
> Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
> Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
> Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> ---
> Changes in v2:
> - Mark the node as failed instead of setting arm,primecell-periphid to
>    0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
>    match (Sashiko)
> - Drop the dt-bindings patch, no longer needed
> - Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/
> 
>   arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> index 132577d540bfb..aa42f236a6926 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -4768,6 +4768,8 @@ tpdm@10003000 {
>   
>   			qcom,cmb-element-bits = <32>;
>   
> +			status = "fail";
> +
>   			out-ports {
>   				port {
>   					tpdm_dcc_out: endpoint {
> 
> base-commit: 799dd936553182df5770dde7f38d94c8337df75a

