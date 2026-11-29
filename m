Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990001;
	b=WTG2dgRCHaeC1oqdMVd7wnV9KXdTq2gPa2fj5QkRBUS7qHyn+O1nnjh/OC4khWzeeHPH
	 06b04dJyDzzKQHLS0bQvUCGG2aYZgv+Yc1iIU/neDnh6Pgwf7GktCU2JAUAaGvP7y6KcI
	 SCLGanTH7nnmoKT7j5Zs15wgUT7QTFFOlBXqpxAqRguHhgxEJ3EsiVyFmy4egqv2LNixk
	 oOoWkejKpR3y51KU+Xd1jVwlU1y/dAPV466+YGbzACrS++G3hIssb6y1c4hqaAMjf60uJ
	 WxnghsJp2DvJQsOcqOE3xl2TSZDI26sELTJY6jOBA/B54thlYoPThh494TSxx/YDwmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
	b=vVH+QfelluRSLdf4bHIfAt8aKT6NLep4aclTJVwOOgRfrVOKDNoHZwsSPeYM+FocVxi1
	 iANhJPBDFqc2rOYuSrNazmSDEhV4s7xg2VQ/SNdTvLkqZJGkzqK0CDXi0S5lrg8L5Mw9X
	 01pI+CB9cMk/hdyw2SrMtrWChx3ztaeOTOGrUgVTy7QhkRBeSbgnSGkwpKzxnaMjdCNTl
	 iFCOci05XVoQcAwGnUIlfF8RAo7k1loshNgDye51nVO7ZtPT49v9pwLvKt5IcTmwMF0or
	 p8C9U8F4JowDosQ2cCIfdMxqyrasCAdmwVP3qi7axxoeXkJQN+e+tof25GAvPN8Swzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2x+vmN6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9F1606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9F1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2x+vmN6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLtDU931821
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=; b=UvegP5xqKZTwsLfG
	+K8jShwycjJmsxvVIxsMrdR9f2s2uSEvCsndbhRYx5MEzDJB3Ve6voTLXy3QavSY
	EtNlx8qw5EaNs6MU1bVwi4Fi7aU92kzlqa59wppsm2TVEWN4FdT8bNQIMMaLTLVN
	nftaO1Orc6LgmLO6XE5ln8DG6720pfxk4+FzT9QlcF8Od3R08hgQB6s1KLU4KHCI
	lrNkcrgSGs2L3uAXMeL/RX4gWHKbdByYJ5+2mdKsk9n8S7A2QYIQsVz53V5nvH8X
	TgKaek6BPi4K6ZZwex5i7KQ2BxooQlHrQR75yPZ4hCpIyGy1wRldcJYeSyWtTf+4
	YfS6qg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwsv2ek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:06:40 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so105401395ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795990000; x=1796594800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=B2x+vmN6X8Jfm1/dydtlkML3D8NzTnjevQ2gtLJHhLqttWmiJrd5esP0gdtUnPUWid
         vIrItbgE2DSIHJCWun0ntgDCmlzA3HhRMrIzc9gYsB6W1k7sBpf8JJSMVjoQcnMDn2O5
         Z7JRPwe6cYw+qZQ7dX3r8tpvj2muuXFOztHHQY/HyMDP5nAPD/KA9Cs4+w2+5dJq3eld
         kWFkPOgSrNXYsUQvdBaDpr3UQE/HO6GV6c2uOblmfQdE8RNfCaRsSKtX6XpR6IkDO2VX
         Zt/USpVPvt/ucH2uEU5KEWZuO46MuLnUryBMf3mvh7upPM8Dt7QbReJuaLy+C7jvbCNm
         57ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990000; x=1796594800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=YZXI0OVqFpA4XksIG3hTmKzDPbDHouBzyThxfEGWtZh3pZ6rdIe171MWKyaW46QMGN
         ivBcxsKT7H0ISLo5pw/wTt0TnqXGDEkuB5peLDIUCWpaq1HrCDv+cNcxZMvwcWV5p7WC
         oN3XDww6uWgu2m/dgDj8Zsjqn+7yb1+oZnBeLTgArHIYC+RYbThN2Mef6Hw7rx+k1ONi
         SWzIeGjtFfiuH4IX+zILSTwRGqXn+PIHwleWwxT803PPoMA26KhbpbsvPxC/SHQRbNSD
         IRAwrxp6hndPgnLcva3nJ8s7/XvnwWxhtqvwIeId8JlHLe85dRHsPzV8P1t4M0KtWOwF
         QrGg==
X-Forwarded-Encrypted: i=1; AL+hErHXZq/oQ5qz6MVeskh+S26QR0Ahi5mg9miFO3EQT5e8ymx679oLlL9TRM/KmlTXQWgxkUxDjw0qfTAhBEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z80Iy3BoRne2OyqdIV+8VTF3vs+bbZT47v8vmWkk7skt8N3C59D
	KQ8bwjhtknoqY5ulHXlANdYdn/KoyrA6ELxx67MmisftexWA8zIurwIMBgpo0P41/ihvQCYnkUa
	76AhwsqEjz4PcmwKtg2zWjLfqSahZvOHwS/fb5wBJTsXVrFxi9djQJV9kOjJsnK+EFw==
X-Gm-Gg: AZFdTZcsX3SkExII7bI62sWXC9o8MNmDANC20VtRv5OeGANACwlb1BceubaqIb7oOKr
	DNUgq+sCOSxABJb7jSo1PxSWphYmAOVj+gORrk3k5GeNLUVJ4C85OhiKa0SG8UZYgvDKEz5/tQp
	hur/b670cAwxOjUqwz5saY2QB6bxsGuQuxvhIA2ycAHPIZroptrWGbJEjUBeZ031Q5tMMgW1GC5
	/LJjsFH7tkMOZ4EOJlgg0SGoQcOrU6zOObT6dqhf1Fkhwq+cvZLbo3BOe1C22yM3lHCWLLDCGn0
	89Ne8GCifYnutn4dD2m0MnPX02eVS/SWA0voWy9v7YaFG8/z1NMpRAqhCuB1G61FAsFcCCPr0HL
	HvRpim2iXgISoJaWb0oMXxKQQBSo8KLyaC1OF6kekWgPAoreY36qkL+gemHPH/VeORCozwmgUoL
	/DtNzH
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319140095ad.54.1795989999915;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319139835ad.54.1795989999249;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm96567535ad.0.2026.11.29.14.06.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:06:38 -0800 (PST)
Message-ID: <70d0aca9-70a2-4e24-aded-511b4284568e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:06:33 +1100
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
Subject: Re: [PATCH v5 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX39peXXg1kb8c
 E3QCvyOttrEOErYRDHQQc16QV930DO8SLMzDntgOR5raREFgtDt9hWSeSKvJJNadU6ROAbkLNlu
 qrA2jDd8QWlQfxLa8bqgvuSPbMm2dtwN9PFTUo4WKRmh3SoUHjqcdQdJyqqqukd0pZkm21xC4Vx
 QauiFXaG2CkV/5YkZkBd5U018uSsiHVuFGW4nwLMpQh+uZgvgyztDFckBwRKZqEgDKb1qOPeHrW
 pByf95T2Ia3tL0qLx8LccmFcDgJpUmcO87O7dTIQCCexw/rAsXOolDwNi6as89BakoMrYkzkaAa
 SIpFDW/CxRmcX8PS5eEMAFS+GkBfeSKSe5RCOBDQJZcyHObYaWlnYq3cp2CSWrOIdf+eBzTZaAM
 innBqvULrbPMG5d+BWL32ivlMEIxSoSkvliqKf2tkVk7SAXcl8VyKflKzDyjKagsvT/f4aZsMEs
 LRp5KJEJI7GpjcR60DQ==
X-Proofpoint-GUID: cdtMcozoAhJeGQQCBCDbggRD7cpLP-sn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX74r+HIgyTvR5
 kt7br8m8WmpoPxtiElhOjPi1P8W2feb/+YbT1IPXtmuvIgoq3KlGlcM//XB5qJ9zYvj/0tnQwgt
 rAPaL8G77cBrSuvtNlhhW+NIDWWnS+s=
X-Proofpoint-ORIG-GUID: cdtMcozoAhJeGQQCBCDbggRD7cpLP-sn
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0ca1f0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIGAOsSgX-vrdh4HXBUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290088

Hi,

On 11/20/2026 9:53 PM, Kuldeep Singh wrote:
> Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
> is enumerated as a TEE-bus device, allowing a client driver to bind to
> it via its generated UUID.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---
>  drivers/tee/qcomtee/call.c        | 4 +++-
>  drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
> index 96badaf98795..0c9fec95c9aa 100644
> --- a/drivers/tee/qcomtee/call.c
> +++ b/drivers/tee/qcomtee/call.c
> @@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
>  
>  static const struct qtee_service qtee_services[] = {
>  	{ "qcom.tz.uefisecapp",
> -	   QCOMTEE_UEFI_SEC_UID }
> +	   QCOMTEE_UEFI_SEC_UID },
> +	{ "qcom.tz.tpm",
> +	   QCOMTEE_TPM_UID }
>  };
>  
>  static void qtee_release_service(struct device *dev)
> diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
> index 9278a361dc70..9fff9dc5fffb 100644
> --- a/drivers/tee/qcomtee/qcomtee_msg.h
> +++ b/drivers/tee/qcomtee/qcomtee_msg.h
> @@ -106,6 +106,8 @@ union qcomtee_msg_arg {
>  #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
>  
>  #define QCOMTEE_UEFI_SEC_UID            413
> +#define QCOMTEE_TPM_UID			81
> +
>  /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
>  
>  /* The message contains a callback request. */
> 

Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

- Amir
