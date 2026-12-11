Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994598;
	b=anT/OwDZPf+l3LP1pPWukig8FMgr4J/Wg5J78TbGPGGxL/1lPWID14DDtmdYmUDlxkyg
	 zz3jda5w9QfgZw0cFKIgCz0gGVQ6eWtG+adcuuaZxn4LTTBNdt1d/mcPyD+JXA7z6Buy/
	 /XkiP5+1LOfPIFxYbcAOIfSlM8ibz3JbQaPLPBJza6b7XQPyTEx1WteIddOtPKmBfGNPP
	 iIrDL4b4FHxP4dGdfXzzGXj/XkBEaSSGcCqyboTcTG99RPwf3FWN9ZMOdwMyfZExsY1cQ
	 BBXRDyfnZOLKExZh+UR8J2eJ/Du0lb6RhzLlLw6qpfmanZSgJv+WONVEhD0ogKsh+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=;
	b=qzqcSKXxnGgXqO/2kECZJoHFAi6uHfEfTkr62lYHUrs5mk3MEiPai02mP8YldXmW/bPv
	 u4KuiuvQpQkUCZF/x3lapP1Q6ZM1IBx8vGJGbH9xwbzvQQC0zJP9ob0ZPuPNHFK9nu8Ul
	 2pRKAPHChg1upoKGgCJSbKNbwOAN7deHKsT7r0nlMoesIcYxp9yI6npEFLAt01fXrFSZd
	 bEz6hRPyXNvx1eyH0HHI50p5d9k6Yvl/uIYVhx0RL5X4JZ9PYm5Lb/eDQv3A5h8ed1GUO
	 r6MWR1PS8WZmiLeE2GDmsVC5VUBuOehxzBjpdhGl61mMndmzAQ/AiCogR6Wa0IkLLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cebekWyz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KquFFYlX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD75606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD75606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cebekWyz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KquFFYlX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCla2380337
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=; b=cebekWyzCmXNGom0
	1hHOv2RRmMrT5EZJ9UAbsxa6aj535ttH7c8X6pNZTASiaXJ4D5+vXtlIqGlZvCDt
	dAhSYrxYMnz+lKx4t5aakyhM8RnREjWuItAkXqWi2Vm9IqwfP00PfFx1GsHmLE0C
	0zRWKvB1CE2IXMNJekl9faov9+JoXfubdVbePhlxIrcnYOCsd/79zr5tNs1HOPnL
	Nh+IFxXOrDaPB6XtLisvDj/OEQFb8f8Gj3jaUpg1iuCPzrbHWOlNj+PAKkoaZW96
	pJGiG8aWW2HLk7TmklfFkhsSnv8owZoN0XSA2ZsVuLQdNeWUzzeIw6Y0kZpnpmwZ
	AhWt3g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbag3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:56 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso21218137.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994596; x=1797599396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=;
        b=KquFFYlXlXAxqrzbs0Z/5XKGXvaaWrQ3Stq8yJAbKFd0qUfK1LcmWhzVnEcEoULJkT
         7RIsBgrk5vx7U+eXF7FW9um1ld0rAoJ46CEEof3vKK9p25efVZVfeNvqbbDcgSskfsaC
         akWzhOE4w0BcXJJftUz6mfei/1CL+Sdv2orddZegBl3VuF637KTzM5UX0jHiRT/lvK0h
         FUFDq6CYgFBTOErpDWe0R9UcyCw7iWeADlrc9/eW7LOTPn7HGy6QNGlaDb4dNCpYTv/b
         0E1Hc20+q8walPHTjZ6IovYubhPP5f1RnCcSnl+cyxa4PyZCYOnm+H8rwl5zET8dvLf5
         HfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994596; x=1797599396;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=;
        b=lVST8BlVMbIx0FV+D841IqVqKmAddo2dMQFzLJcm80o7M0eZaQmaa0LiulGbB4FqqG
         ljF8A8DXnzJAcEoPIjVcBrEM1pPKtzfTGq0RldqXo3M8DDW8Wt90LwDlg+fYQR8Jl2xP
         ZUcIxuoZxQ/RRgL4bbhL0bRi5b9WSEjQ5PMACmkj92A4Xl9KiZkokIaVuhN1qwd+UdhQ
         4TkQ+5CrJsQ1hMIsCao02QaCZv2icTyfr2275poUfu1jzr+kgDJyTmv664MMAofSx+i5
         UhUF0vnT60f8UEWkcXqM+u6QGrU8SVGJ4r7qOlZSZaI2zFW7b0LCnB7KO9mF+vmEdz3W
         nhQw==
X-Forwarded-Encrypted: i=1; AL+hErF0JPDLnmmEcNyjuQl704wmvrE/0GhMeXg5G69h4o1Dx+yV4iEev+SbVp4wARgJ/ovZPYuAe2CrrlaPswA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2k0i5mkKgqZpSLSaOWD1gC6SzqGgWPJSUUH+nRgrc9EmxHNND
	6CeT4MC9rpb/hO1xJqpa7JRmRYRw0piCP3XuxAfSlQhnEQ+IE5MU6ZjHuS1E6Pk9hGHbnx7WZdC
	45Ug+JOlHWs+Z/RisUon2Rplz7IKrfiWz8ij8ueQ9VvYRNVSdU37aGocXAx33lWUNBdo=
X-Gm-Gg: AZFdTZdtgL4yI43cF17Bz3b6AxPY9+c3hcGK5BaJGA/Ul2UfHEUjiaWJWkP6Qk9zVkQ
	z+vlJJNKtpLbHeRMdvj9//0djDdEl1jBVvhse5gO5dcExTy6MRYC7yLCBgO9SVaf9g4B5ecl4MW
	mbhMmvZ3iA/cvl0KH5lu3sfqDpDlEeEKszdTnTj2sc03ds/TgtZHtVt38Y0Q5UHj2xBtBl12/Pj
	wsnq+dKd2Xw6/hRY7/HhS6peA7iZOUBIGypXKEVbtVHUqyszaCCFU4v1YXq+GAaM11JKT1zRq3W
	1c1YaQrjwSfwmdUxfqKxB4xRqMMyAsynlGdE+BqQUaZSqRg8WXCwntrNDc+tj+JMpNWFSI6TqwR
	mkMelto9xVl160aQyHebYrv4yb+qVItcBxOFf8ogHXgxC0Uj1ZXfzwojRUKFlp1D64xzsbIw=
X-Received: by 2002:ac5:c003:0:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f0675d2b12mr1824179e0c.3.1796994595820;
        Fri, 11 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:ac5:c003:0:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f0675d2b12mr1824150e0c.3.1796994595341;
        Fri, 11 Dec 2026 05:09:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab1118sm79773066b.61.2026.12.11.05.09.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:09:54 -0800 (PST)
Message-ID: <651be4e0-e3c5-4fb8-a549-d862ea4076fd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:09:52 +0100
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
Subject: Re: [PATCH] firmware: qcom_scm: Keep VMIDs >= 32 in the
 qcom_scm_assign_mem() bitmaps
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Kalle Valo <kvalo@kernel.org>,
        Elliot Berman <quic_eberman@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX6a5VHhA00S30
 UP0atTwt/K1E6Ir593Lc1XibpCE15RTGiDBHXJSFHRvnLPFtDfJ48k6/nXnoyCT9taSVM86kxd/
 WGAioPVoHmfVjxiZz+sFWtjUYAaHxSo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXwNcKjaR7K2s+
 mILFhzAlhugW+nD5stBvlkoN1dRQg8KXUZGM8/ITmdRyyWMmod2JsRfLHDxL7HGnRrg26StSA+Q
 NzsoEQ/e64Jac22qUQOHEKkuPkslntllcuNKVYRvdZWSJEgaPQ+7J6PKIbQXKkaSrutEQ96l++j
 reVm452yicBGCZP5tEoUOO7mNxw+U00rox1GP0Kteizn4AsESkj1XcrfjJazT4ov3MMlPdur770
 y3dyjk20f6VtgCgEhH+nn4Y20fedbjqWz1V6Ib2/Qzxhoewndly5kXIfFpXRCM/OSfb281wvBdB
 T15p8bmrb42Amgo5Ty1bHb3QfRKbua5/UkapJiYZjacC28rX9SBCZak76ZNbCZ+yIpgBvr+EIok
 upVGu0tYwe5F3wcRDeDFXGB6mefPggcvCZtheMrXsDOer+JyaDkQG2s275FwQqmN4iFXklCCNTs
 NmmXwaprbPStYLjjW1A==
X-Proofpoint-ORIG-GUID: XhZTqMhS2iRDLN1QO0TViAGDojxrEkFh
X-Proofpoint-GUID: XhZTqMhS2iRDLN1QO0TViAGDojxrEkFh
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf624 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=zWDqBrHRVChb4MYwvHkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 12/9/26 7:35 PM, Ramón Jesús Miranda wrote:
> Commit 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm
> bitmap") made the source VM bitmap a u64 so that VMIDs up to 63 can be
> used, but qcom_scm_assign_mem() still builds the new owner set in an
> int:
> 
> 	int next_vm;
> 	...
> 	next_vm |= BIT(newvm->vmid);
> 	...
> 	*srcvm = next_vm;
> 
> Any destination VMID >= 32 is dropped from the value returned through
> *srcvm. On arm64 BIT() is an unsigned long, so the bit is set in the
> expression and lost when it is stored in the int. A caller that later
> hands the memory back starts from a source set without that VMID, and
> TrustZone rejects the reverse assignment or the region stays with the
> remote VM. VMIDs above 31 are defined and used (for instance
> QCOM_SCM_VMID_ADSP_HEAP 0x25, QCOM_SCM_VMID_NAV 0x2b).
> 
> The source loop has the same problem on 32-bit builds, where
> BIT(b) for b >= 32 is undefined.
> 
> Use a u64 for the new owner set and BIT_ULL() for both bitmaps.
> 
> Seen on a Microsoft Surface Pro 11 (X1E80100) running Linux at EL2:
> assigning a memory region to VMID 0x39 succeeded in TrustZone but
> returned *srcvm == 0, so the region could not be assigned back.
> 
> The bug was found and the fix written with an AI coding assistant
> (Claude); the change has been running on that machine since
> 2026-11-27.
> 
> Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
> Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
> ---

The diff looks good. Please ask your agent to pull the last 10000
emails from linux-arm-msm and adjust the commit message (paricularly
the verbosity) accordingly and send a v2

Konrad
