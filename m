Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930952;
	b=XOVneaXFg58YYyg610jLZmpf9fQ7/NzcVR2Gj59pLsMOkVvPSx85J388XRw49VE25Lkv
	 luHjrUMWMKFVHS4Flrc4TvGie9/VjNAiWYnLZLAyFp7KbCWbQvpfgJUrQsdVoMuArCCS0
	 KydhYUtCnQ7dbixCObJiXbYwRvnLqpI+0V+WcUrsg/SzxXPXCjgrNwQL2/BQwcZ4EXkhx
	 RWHU69tXGbIE0pKMwW5WC8UuJAldxMkYDF4yfmrOvf1weMFrCUjVepBBILs6vEfL27UYE
	 CE40m7LQp2AQxsenvApb65dz/ephXqj98PLwGieMe3DFKkMOm5ZV3YZvfhDJ9mogWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
	b=1ErFX8mrApO54BQORQygR3O6CltOYwJDfr2Ag/E63sLuuxLhFCX7HAFMjHZS8emGhAi+
	 gXHGsEG3zkNwYDsVqkRxLL+eDe5EkmipEIAuP8ULGLXs7fuIBJAI/hUrOuMQr0Gbn1wTB
	 yl6qEXJkQQj8ZNU6xyIUJNExOhBUYL6+qOtGgOhlR9UTryTG9sjXi34/VnC1wPlhmbzks
	 Ki622mb9IiTVSxCR3B2yrshyf9N5LfvcCa7aGkDO+UAowWZh7+Rke9pN8qRW4NMgXTUG0
	 wzETZ0Wvago8BnBGieye3l/mOYZnDeHh+nX1IyrroRVZBVwUKTfeYgxHK0k02WbzOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9gbrCiw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79081606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79081606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9gbrCiw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAILED51282625
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:29:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=; b=FNQVg9s6p2NLSAKp
	0LwAoKRxh94vh2GeUKWGRk9sal0SNUp/ri6aTLNPkceI3Jc/g6j0HlGpOGNLlV7K
	Y3/OcQT6kJMzH9zAQhZB6+v9EWUCO8oS3Mb85QUwv9NyAtiUnLRj1VC2bzxtIyrI
	wtjRYeMXwpovOl2z3UcgBWxEQai8YtpR21ow/P5m7yJpBvZcXvKaF4OiDZcIJk5H
	uurIf7iXOIL6Pdaufe22ifEzZ3es+9J8zBmVkJNKvX8TgTYnsDRbJQjeQd6THA5x
	jAr2zEd1xHnISsM1LvvQwOivmwFfpzHvvwwE6wTpQ1o8Ix+ZH/qiay0JrKCL9u8D
	wNdjCw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169v74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:29:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so119481eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930951; x=1797535751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=e9gbrCiwM9CKDE5waec9GwD7Nx5cdr25UeCx2CKhFxW3Xegr6sT6x4C06bF9Lz58Zt
         pMKdo5OrmfscVspqO9ht2tchCeUH7tHJe4DtMR/ZCOviZ9pJ0OhtEp6I7fgE/OLU1jh4
         H2I/cERDTEayLQ3GfEbvT3X7tSzDMfa8AVBm4GsGJCUZtepmSPK9mfBniN8PrccW19V5
         8GJSE3Zht6Jr3kfHwFLyzO5GfCcWWne4ga9OigzBxoImQ2uQdkvOU4ecFCauhKR1cU4i
         OqTaYFl55R5IN79GRfMqy4zzev7lUPwmhMvvT2/4U3q8qKLzORJ7VMQg/rrcDsa6/fwX
         542w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930951; x=1797535751;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=F9eZHn+Emt7lsHcJwEnEqlXnkveM3KwmWMYkTgZk0rY9RbLG4NCw1hPAZooaknAp3B
         c8YZAHbKpUJeXZCf5p7P2CTDBehH2Xd8Cfly5R+WDoCsdrNJynIuGwH+Uq1Y0hf3FV/h
         oMgiqDjwy+/VK1QAQOTqs/t8w8FliwfXbsAHYaWtIbNYTpk8tqwzclGtGx8ZjJucQmP3
         W/UeSAJMVEIMXKp4PTld9nLJVr488s8kHkTMe71GLXOPOW7uIvJdN9HLQU4RNJaSTPf/
         JiTGNEv1enNQ49Zu93Y+8BAbuqedwkXVDfd5JrPrqDbP8+a1qtZgEnrPUL0jazDHu42m
         xEMQ==
X-Forwarded-Encrypted: i=1; AL+hErHlz7u8JXwPSoBW51n/4s7+8fFTPvwY5C4KcsnsLL1GhI5knh4Sna5WozxWXF1kvCtpEcvXiqrWWkwxH6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z85Y6zqfbij2DKEaB5jTwAfGB5a97ddMepyzlcgXT7htGYCGk1A
	oGtivzXM8W+bI+IIxPZRPj6Ke+CZqSZ/ZOjwyz2ETj5/i6xi95qclAryzmqWCAlVwF0jVSZ4oQi
	3hg2Blf2D4JXqXptQI3daNGkGfN6RRXGXewz1Q9ZBLGSYv++xG4FuqwoTD3bEtc4BoEQ=
X-Gm-Gg: AZFdTZcfSjOwqWtukOlus43DiFe6i5Odm71d/THnBC1oqeIKrWVQLM2g08CX6+kcxXN
	VFlurJl26ZGvXW+7rYHUs6mJ0DL4xILv3JuE+0E5qQQ8qu6KtyPCXIofw9KydQaO2W1bzQdiZ4K
	kAiOBP8Ltgp4yjrvbLf8S0HTyfR/9vqzBHfXEvNCJor/HcIUJC+yhGU3233nF48PqKNYQWuo4qz
	tgdiSlEcvaZlL9aq3aoycgEG7ujaqWof0MkBllp6XCY2jsAmRdTlpASDutT/ybbABJLvnVBZeYh
	2SBUbP8ro+UbkZ0+PxoWy0oZEHkQtLMXLnxJjPKnGWK4hxqDmIdulj0MarbnW7EdpgFwA86NztP
	Pt5o+eb3AZotSxpJNAA6/14AaDuh+WOEREhQlAI1D242Gq6sHKqn3a7VfvmgeQrRTeSmlcXbdBQ
	==
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419988c88.20.1796930950536;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419967c88.20.1796930950008;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615774fcbsm470013c88.14.2026.12.10.11.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:29:09 -0800 (PST)
Date: Thu, 10 Dec 2026 11:29:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <20261210112905.000038a7@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX+NpI/CsT7Ep9
 rK1IWfzpMwgyxsv6czrVrVCxuSmVl0PpVu/A+km+CwMCecF6Dyr2K02AINtHppYdw91O+mb5g3+
 UIPikQisTSXHRoF3P/wBCoZI2HDCNwg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX5TGV2+DqIRmN
 5l18t4il2GRqXdwoaGaNV62pj1p/vKg8yqqiqTzi33H4yEdx6dM/btL00fZsAreptrbdtmwN876
 os+0HSyEkX4/BmVLDir/Xd6clOjy3wmT/+KhTRUxNwFWGh03CE5xBIarx1C69E4RcHrR75HCaC4
 FmbKMgNvxau1cAFtP+tG4vrUpXjlMcX5VSI+BpmbKwab3c9Nmw0k2g2fkxDdAPngXtMXBSYryY2
 hY5Ba9B8+6+9+ViRZ3jrFomzrAJrGipsrl9w/U8aeGf8GjIGzaEu7Ib5kUK9IZQMlbpZ97GS0yk
 3KzSqi//FT6AeryPmw6IkJ3rzQdzqlyD38hxHYdmdFW5eNc+1GZJ94R6d9dVilx25YmsAHlBzBd
 D2LOmzNEic7NTrSosRT4jViLzCC08jdXgeaS1i/gSMSIUcaf2II1rEDqYn3MVpKh33jgEzNYTVM
 zuScSYr4HgZppu5h5hw==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1afd87 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=WbP_ZxFIo42xTGbIn0YA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: eblcdFPKcpIhqycvwIFSkClAuEkzS1B9
X-Proofpoint-ORIG-GUID: eblcdFPKcpIhqycvwIFSkClAuEkzS1B9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:18 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.
> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

This doesn't look like a valid sign off chain to me.  What was
Andre's role in this? Either Andre needs a co-developed or
if they handled the patch on the path to you, the SoB should
come after James' one.


> Signed-off-by: James Morse <james.morse@arm.com>
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
> Huang Yiwei: reworked to provide typed msc_read() and msc_write()
> operations that build the MPAM-Fb payload in the protocol, instead of a
> generic message transfer operation.
Other than that, LGTM
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

