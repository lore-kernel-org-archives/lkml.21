Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670419;
	b=L9RIxotL7RrWBB1vpvJ8PDNyin1SjYMo45ELhmNRUSauk8NxasFVrnZyeXOphp3ya2Uq
	 2ImOUbhifVQzp1am63aSL3J8DpnnQO4ezPlssVC1wZssJDfk7FkN9KyLO10sm5ZSY+93U
	 9Cnhq5wgHSdQaiLjdtFhEC8864737lI7krbs1cAe7p7jb9yb9qIX9X4NpRkjO3uVvTelG
	 a5mgSabXqb4DYqZ5EM7i5UVfRAsttZ0+6GTcDZuDP9eTg3Ehobl99nVZGadxHnzaWt351
	 hs8Bs5VccafxqExaAv3f+INzNTyLDWDHI1rOTD3hlAe5r2sQ9fdTphqOXABGf/07/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
	b=U+90p9VnsgytRkPr0tH7KUQHFJls5z7cIq7SH2y7+UwN7yAvdzYEyKtqz/gHXJksE8GS
	 ONBnLhuJyfFss1FlEeW+OmtJyqUP/kAqUBpyfFTGfWUf1VRVJPsQC0zd+MnLH+NCybimU
	 2zxqEAD3zCphXVLJq7HBNyakkS7GZ6WIB5ap4GgsZTZcS/VhT0W8KrwSjIy2NEFtlzGaS
	 5T+epGYQCqvW8/qBOgKzjgEmxHDBAY1JO3v6HLQzpV8cziwo+IByn0gaT6obAdwhIzC0V
	 HG0aOKqopzhCmSVxRLN1j+4V10v2DRVjBjMbq83U3vulWb74EJZmUB14bWV0X7+WTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EALfDnY6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57359606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57359606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EALfDnY6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0lYW2673648
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 19:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=; b=FK8HIKot/nmLFqLJ
	uGScMIT/aRGd9/xCK3C3Ex0MWH73dyCI5Gt/Eyc/kRUX8Aa+zw1EuVP/Jyx+U4P2
	CtaCIOOxmRBBNGSRgMb4KxOj2N1Cn285VZW7J1EEQOhYP7IxbsXUaujtbTP09nvW
	cthoCKnM7/nHPT1p+mE5KmP68f1SvRoGYARBmXcY3Um/AsfrhPSVxq/uLK6fB0zj
	1PujyQoARRN8jyrIsmCHExeZrqbxQK4vGXZyuG/x1xl79CAYnDjPIJebeA1YLYaW
	MlFgsOsVRxEcYppjrPQpIbcccNC0/W3qwalqzs7Zi5FfM/guZTT6bw9KdePrhXsr
	mM5D1g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsjamb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:06:57 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2273d58baso901516b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670417; x=1797275217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=EALfDnY6sg9qEX2I1yRRvjhi9YY7+8dpEmAFKhL84S4qBRK4A5uQPrEUbLpYaxHjJV
         TSqlGtM9LWAA6nE/E6/TWfBwdJhlyDFTBO2qT7GOHVQ8Q6YgY/0dq5VaMYfjNEvsBUbn
         iIBlh1D0GGvfCAB/DlLXyUZmQ9cjpG5gKamksgTGYlXfZo3GoBIS2zhjsp+KuIU93sKs
         mPQbGasToGsQe9Pk7CmMiVbFQQZ1fLLR7iGagKx1x3hO8pPdjvfto01vZht5LJGJr+Qz
         0OqCO0pdBwuJ1wXcZcF5lFAfCsTxR6gKFZhIYehpem8VdaUJfVGq6lHdEnYO9oCpfyW9
         IDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670417; x=1797275217;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=TqdlLebTk7vStiIUgqesD5VnGX+ThW0vfeZHmRoKdygFoAV4itx0AZNQog5KMEqAAb
         bSfF/BwmLh9FuftUEWbK/2dqc9Dv0N5NkGqX2pTR7XWHxJIzdIcaP5Pa7NcEtRfDehbK
         ko1R8g71KsIrRUG837WdRVnTiPaM6MU8tB078JPToyVf90dIsx2Y8RjbQzjtKKvJPt6P
         xVPqyPTCEta/EjyYCi3KRFdmxNtxSOfCrKMso43kic859+23lXig63HeXYhVDMhEW4DE
         gu5RqQ/HBrVEDHv44P9eXiajJNrb7hbwcXniiwd+n9xbsDB4BRgRp3fFlFu+Ue41wi2M
         qzLw==
X-Forwarded-Encrypted: i=1; AL+hErFLGp85JvGEhCbCj6vXiDI3ZUOgC5k+IH5L0Cj68RpYKqoCe6v2yRsDmUhC5KIslS7FG6uT6fe+4E+3A1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z83b+zEh6S5aHN6q5sSXD6fSZfMa85PUdEuScf64AlIK2YbH8St
	7zp+BTzzPovSPsH4TI3PMwOIUU4Z9pkTkIuAs1F1+nWeeA8c6hDD24hPVqcqhrIkbEqZJXRALsW
	lTJK5R7SkCzZRRqunzLkJ4Y0S+vjkWUYoxD/nNmKWbPUZJFcYvw1QB/1zTJv4QO7EL1g=
X-Gm-Gg: AZFdTZcPP4aafJPlkkpfFrPkU5N1/r3VNfWCbYNZ2joNcCt6n7UtCzNlERbULwl8TAX
	EfyKuwvd8RdAICzPiWCR1sJ0Ds5NaK0svho2UXS9natLuQIeTxGJeQkwpIlzYBpXpHigwlWIfOp
	PuLyLD2P0EAZpVkUWJS8CyZhUQM2HUUHdpl/FpZ7+CgdmajS4Uhh1ZoidcbVuaiqtNfehafa9jM
	7ipny/Z7x4MfXAzCLD9oOtYPpLlKrDqosR7RhPyl9u+/y7ns/vnV+yiC46L3bHbtgvW6CfPAkR3
	uPPZ0qIMc8i9leNu1Gvi3zVmj+0les8taHI0hY9hhXSI2A6eaMTJmQMKOi7HMY0u/rjb2IehPKM
	sYV8r5/AXsGlNu5c724kA8t6VMzMPopz5ObPaNy3szaJBtTBqDoxp0njIEtFmdkpQANW3h1U8
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094058b3a.21.1796670416760;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094030b3a.21.1796670416325;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6655589b3a.34.2026.12.07.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 11:06:43 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Message-ID: <20261207110643.000058e7@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-9-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-9-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX1K6kQixZflpZ
 vNFsl6P3LlXDRsX5paz5bp5S9C3ztqmNzYwJtwMjA/mF0WCHwsjNBq6y8FOAlPNEepq3FndWM9a
 RnJ1iTe8X8ezrJJxyfS4B5x8HMAXStQ=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b1703d1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2Y22e6xi06-A1RESWDQA:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: Wwb5S-aR6sM-BkAaVN-uJjUEHyYZZxB_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX27Mt7pTrYjgb
 +ATr0WlUsb7yCpXO69NgBxzeAB7q/OAJawbWn8+mNphjpmRKvX8JA4YZo58SCDj9IzLgSJ0pTPC
 E0E+vXLiCrWVNJt5XKyL/hJyYcDHsIkpkIk3YvF9qRhCSCkPCsMC38CLp8rg86oJbrrHr7TgDWG
 Sg/7lNC5AfwgxCXFHNEh1zfQFzZaxw7NY8NUg166ZuPX4XxqyvnYkQ/hZRGgb2BMW/RjP93f2Ip
 qSXmXfH3VX6UMQEJpDU4uXolT3x+cgrMeP7JekJn0yj2cobEMt8CRcH+HgkeSUXZAhP6mZX+miI
 MFQ9gx6nqZgq0vmnG1y75oKI9nXQy3UbXGB1cfa1dqN0g0RhdiTUjpsIm0RLFxpF52silnWk/Ft
 vrk3fDD2B0lmRoWlXlsbrrVopgx9LkoDXNl2O1LwtmeIKb2pR6BJTrEveLBxf2+lFNhCIugF1Cu
 /txqqxCRprZgU807gcQ==
X-Proofpoint-GUID: Wwb5S-aR6sM-BkAaVN-uJjUEHyYZZxB_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070066

On Fri,  4 Dec 2026 11:57:15 +0000
Steven Price <steven.price@arm.com> wrote:

> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
FWIW given it is so trivial!
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
