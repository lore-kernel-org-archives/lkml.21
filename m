Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670341;
	b=LLW9RBSH8xxF8MZxBObrB9nqmN8h7IH3O/6QIlLJsJje/ZBbCZSzTyldBo7P3eyX50+W
	 cnawptM1EX1cGVYfn9guIWAsEAgMT8hGVvsfEKruaN6FKWNLbJpPP+SNjXuUqF7wVcLIP
	 wLBU4JTLWNFvPSgYUI/SGiKMro7n+MRY9F6PS/42dqxdrG0fm3F5zPwnPfkWFGjGwjch+
	 Yyg+okpeTkgkQ9Xnbm/9MUANDHa7YPqNTmY0CaAKdSivUOAgnzPGkGdwDAANDP4CixGDc
	 NaeH+nIFyHxMvSvMvpA6c+kjXqb3yJhCcJlHUE4fFH0mR/hNVDszB/tGzDerzQ7FwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
	b=R+3+E63V1TR8CxL2OZ2YW78zc2cfeahv16lCQyuhGEkWDr7PW5RoYuM0Wo1ro/IAcnCc
	 7PaaBorGHxvjQ2AUK7zKygXX8f1hazMg9px2x8LGrg5pkXFAUixCdwKlPCGCOu1zl0PAw
	 vAdHDuW2Mh40aqEryYVgfo67tTKo5cr292pM5qbtVuY5vOO85DCfg8CKRz4ocWZkoDEX1
	 uU7RS7DpHyUYeDOnjrBnySWt5MpD1eeOee6RHSjsMGaVgvzuHnkrojQMonwtDcZC9fLt/
	 WvVomJh1CuNRErDWl0N2u8XCFEtKvypq12SNXyC2nRByKtdEJgIpzYMjbwgICHgm2sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhYZYXHA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAA5606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAA5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhYZYXHA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0dD0008044
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 19:05:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=; b=hWkUCphEcvmcvJ5D
	2BX4wh1Okv7fy6Hl7QV0+O1WLgOf/tUU2SlWqwP3PdmCGeHapUwS2NbgD+nfQZcl
	VlpwzydrlMbaJ3X79yWznF/M1c2uEt11ueShBuI10O5RzmzQmJl3g1F8KT1xqff1
	Xg1llCiYKm6mnN1UJ1QFT1eOqJurUVWElSEqI1JayGRsivBG1NxqrBUqQp/mIGRX
	gapA5ThHT0jGppQgcuojpnv0/j/lSreYhVn26q3FhdjxCC5iNuRhLCxbczOPMYLL
	J1KvlSZqknMWCcCGDHxZjkYiC+cBT2Ll5oXz5wv3PknAITakoE/zKJ3x6e7qP5GE
	X7En3w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayj7fx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:05:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso34815415ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670337; x=1797275137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=XhYZYXHAWOgbYJPyDU8habGTExOwAD82hF9a7e0H7n67kjaG1zsddci07wE987CC28
         YNBr4AgLZN+ZUX5Jf5glU6JMvV+dwnEVRJjoQdQhHOn5+Sia4FY1ZCRgbeOCTx9FMrkt
         zEbb7mjIno3NGIbbKtRy79culkRM0ggOmm+V9Hz3G5Xr3mOuB+NXMLuDpnrGZgzXR4O2
         pGsXlxQF+8j9Ebj8VM7ghnQQ+sgG+nfhrFCtCD/3+AyHk01e+T8fHtSvKp6xZ1n1qsLt
         iAzYGWlCcnJhjpCaC6XFxfLu5e9D0GwcZ8xG2LUG/YVZDwujf62r4bQDnTCkhYRG9hF/
         q3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670337; x=1797275137;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=aXoBpLgKvOkOSNVakFPD5mQ27MttwprFXXSrtJKrwjdBKIcfEHrL5U4tm8/BrCyjty
         k2NZ/PLinqyCM4ZqdLrXa/awkHWRWOlrzdS9eNQ48CdQrkouScy9blPBdYemx4W3DyD1
         krq9IQreRN9Pr21cHY3Tsl8j4hAXoleMhjT4D0itnm4OD+NMc+dQuGPSnctaPmUWLQZR
         yXPkfFa4CmD11BYjfohxz5YQdEtqOt4IQUsbg2LNMqBrYnjLJ32TJ8RJD93ySCCjsksb
         cz8RyfplzxMU91i/9UtWocXMeeuDHYB3Cf34AfgS2cD2/Ec+2ZSdUfzRBA35AfbiGsbe
         zwwA==
X-Forwarded-Encrypted: i=1; AL+hErFfN/ku+qg3coxxMm52KetViD9HvbZI9U4bTzpiSHZvJ7VC6lCqEeAeWC6smSaW1sF6CGZDlepGJH8vZSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF29YP+iT/J70WhhIC0Kx9dYcsTIiaisgbWtzGaP4admPlevZbw
	i1sysq+l7wemx0nuabTz599poTZYqG2pCXyUDrqljNX4naLOjg3IqHHheUrzM1mtHqU7QGONw4N
	7M+KQVMcuXStH4p1yW9mUqEMmsM+JqX3sL0cjOXR0Z8zI5O15BESuqHfq9wVE6a4puzY=
X-Gm-Gg: AZFdTZc4CzANI/WWWRsq9ILeSnIR0sI7FNQ3MEcpyPriuUpUNbU6DuOjR1hOOiRFqXY
	Eww1j9nOCYR8DFG0WkCW9vUeZmFUzwjgtNZBkXqcOSJcSiqCOgXzeXoe3ybaf+Y+IuFRteZDw7d
	IjgPQzeSs7lh2jNWxPWzPGvJ5gZZXr1qj08s4SZl6bg/SLQKBxjUAa3Rge/77B0PKkLabpe8mU6
	0FGEvBtMJ2sQbxEnhjKKUISbASGT2qmgwp39OO4pUjHumak5OZgh6IE/6omg/QW04EIdPjdlgy/
	FBGILW6kfK6NXddx9FMVnGyhKHkeYf8L8eYuXZLmVYabJgCaqoGow1koaYYfPN3sT5QubwSQrzE
	hVjM0TI5/zF/Yw1SppfneL9p/sMDZpQnSBi3Fy9rQAAaXBxD43/Zs/JXPMfcm9Q4iy/YSr+wN
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311745ad.35.1796670337390;
        Mon, 07 Dec 2026 11:05:37 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311415ad.35.1796670336960;
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm16837865ad.59.2026.12.07.11.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Date: Mon, 7 Dec 2026 11:05:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver
 Upton <oliver.upton@linux.dev>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey
 Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to
 the lower IPA half
Message-ID: <20261207110517.00001ceb@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-8-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-8-steven.price@arm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfXwgh/YGv43zHB
 anYRU+/Ddapr4XGNnGSfQax8Oe7ojmHkl1zes6/tdW+NRUZEDlt99aKGKBVZWSY+3vF/KmaY8l/
 2RG3Xmm+syI9wzf94sTatrfDS1BSUczXC9Zgx47I8eGRhJAbpXuWEGj5PbndOHIFFnuIOGAcfzL
 cFuS1L5L/5LXew7l8pTyXwc2GnhiZZggjl0SgfNGKfgFIHNdT/qKhotkqDyR4rlb7f8A4XYM6WO
 q/7MZRnORIvGssYpUKzP+GAmu4tZb9ccERvrGFvPBVMQTxYtvsloGno1udozqNERaB5XRoFPp6k
 nuo5D9esdX/ePLGWhIQoPSRi73xjGdTSckwMs+tKS3N/dcJatbnAdZMK0nIxJL+P9tvzpobT6qw
 9HtYmeS7T71J+jkAHXXzxm2VTREEi922T3JS5YFYrilF73mgo+W/j2+7bPzhCOzRyvCR3OCB8SS
 XywTK18ReUr9hmuYCbQ==
X-Proofpoint-GUID: HGBcuvmWsIPGK6k1gANdlqVZ9w7cbOtz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX6GMR9RVaOTap
 TsMwBwOd95GvwtdxNZLXy2Pu9CLWBwInXe4a2hdabkuHhlqsVDZwM1Urcrsiv1yXJ/DjdBnHHUY
 tM0fUYKPXTUpR11yLS21twOEQ8/iMEk=
X-Proofpoint-ORIG-GUID: HGBcuvmWsIPGK6k1gANdlqVZ9w7cbOtz
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b170383 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=d8koIlE_4gfH5wxemY0A:9 a=CjuIK1q_8ugA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070065

On Fri,  4 Dec 2026 11:57:14 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
With the change you've already agreed to + ideally wrap a bit
longer in the commit message.  

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


