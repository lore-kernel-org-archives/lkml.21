Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308353;
	b=gxctzljsnON6E0bRIq4y0nl6T811H7fR+cg0Tjil8XUhzNRwaVfsiTfiXzW1m+UfrOjq
	 yiXU5Qj7JhQkPn+GEY6faoR8Utzjc3IeYMK6EBbpRMq1+xwlPcQoQbR9xnl1jUoXKhXg+
	 paB0Dpm8tu62kkVrdyIvEs0aW7vqpes2KG+cUml/EH1i7qSaehvXNkjh8LlmqsNZvj/8X
	 zBmZ8Ivy5X94d1D2/15ZUwgRWbYHQAuTJilEw0ym+QNDSnZnKFBJwisQBgqSutZx41IQq
	 C7zVdHOM6ggWeb7l8nMPVrtQHySPbE7fSD40uonGnno8Ku79BRCxHSbzusma4U5gCyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
	b=xunXNYoD5EnL7fKC3UALFQs2hLaAUejFYSG0/vBNYOP0EaBb1G96DQIAXwW476DU76Ao
	 nkJSU+U9APavFbIGVFFF45NjAwlys0yG7QesXRZqqQ3yaSsAWDZL3rE3fM8InaDYDi/F2
	 oyhfaYO2F+ohU69eC9O+4J8ouvveV3ZsZUvkItsGnjjkybdInFHISw+NEqIiQu55M8MZ+
	 mjYjW1Xgwnpk7Q8XW3/zu4FMEEN9iPYVasb9M7v4Zwz9IAT5vBe5jY2r1fw1OLxbTldD2
	 bTb8D7xpjyH2HYOM3mLresyzM9rzMr8v193Ly8iuFK1U7T/7kv8aQuNxQtoks9M+ZTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2c5Qbet;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0Xjajeb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570AA606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570AA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2c5Qbet;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0Xjajeb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EBIHL046852
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=; b=X2c5Qbet6Hvzl/Mp
	kN3kdOCkVfvauAlTnAnoCvgCNhFvE9raaNKHdOGiPxZ5kuNw52NWTCDlyQncuCLi
	TUM7GwGsIlAhUBLETAKOvj+OO/P964fFojsZ3GSE9Iyi2npymiGQjkJXYqcYjHHj
	cU5m19EfjOXPdMiyCVe2iRdIfbsoiv4CYT5UGpzY1SrFt8H/dMwCi9DoRhnTFA6e
	zQGjtYMhlgr3Ako9AMm0NxKNW2E5kXdcbmbLOmwrnh+cnSJ5/D7ckdNntFkiBQzP
	wQ8BAPXPtb+DI4tHxGqvU1RvtzP4iLsddKNUci58AZxXemN54IKKHJyK29cGw/YX
	dW0RFQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s9j4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:32:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so290102601cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:32:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308351; cv=none;
        d=google.com; s=arc-20260327;
        b=QawEUwvevvvitEspRFAIT4Dgk1dZ7zdnRWD7RE88+eWrEN37Xdh3OR4Z7AiBP4sSkn
         3FyJi9UGio4mVWO1ZWVCpUZEbgUvVcDAor9yGWOonx1f9w+UVLwBEwuXRg91r7zI0HQ9
         wqgn8e7kOvKStVtUH76zDpBuGtONZWYyFcCqGbs1vEeu/2O1gh8PHmzx/2bR0rtF7jgr
         h1CRLAl1JgU+KwTcUdz2fX8cBOQM12uXwGyHKGenD0IoACyV5dUohKgY4jVmAy04DXyl
         Bqc39cTMMceVgFW0tA3xiXFMkhe80u5rOJ2oCYt3AMVskdY4SkSMipu3GOzW0f/uAR2W
         VokQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        fh=WgbRZPVjmmoRvhmsNuMesmCf7ybWvOKPdEAgFiGQIFs=;
        b=TfmhbXCcbvbLP4FxTI2twNQ2APvdEo/bBnVK8A/ZaRhCze/szScUX3sx4IaDQaYHMA
         QCMttm58GGdd+nCSdLuxATGIqLGUdiI9KvqQ+EU+TFVOD21yWTE+DBGtzu8XtA8wn4qn
         G8ePRQMZ4d6NzxzC0lRJcpVfVbgqkfGxXCRB47rFBsmdb1GL30hW7Dldw093eM3c2A1n
         E6JOwNN6q08FWmk/MGNLQDMsQakuc2t06Mv6W7+P0gZi9zJt1hh2G2hFQ6L6QGtvFnaL
         PpC9OE0y4UcVT7sFW9FiEDrN1XCfqwMYMOjsV+WL6btmUlObWFoYJUEj/HYsa+fKTaM0
         Hvlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308351; x=1796913151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        b=O0Xjajeb6TtCWAke920so9VtE7RK1HKj/9Hy77tuS2o4NpJLbgnhyYHky549cW+27E
         Xp9X1ACJsIg/VdZ6xZVcOlpi7Mg0Hzr+We1UoNkfZL1xNCfSlV2Bubw96hhJkwpmURto
         bJoYNrFclkI14SMDWaBOcCEqpakMgpOnXRjT/0HbywGjmfUz6POsNsUmZoIHArl9KZa0
         L0IstTOl8+kKjRHAX9ZXj/tE+yIGDItFwq8je1dl0RYSTCPxHA9PERlkdHE2Z2m7FrYr
         VWQ9APOZ+ul3FmnEmn/z2iZ5xfUyrYAfTQ1jWNFlh84fV6gYtkLQ3jhKFvJeBbYUdgAT
         eNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308351; x=1796913151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        b=SK1Pli/ELXpivSJ2nOosIQQF8aysjGkSn2uPWuGEgPCz1LNSctc+2EjnbWQ1Euxa3F
         k8aBmespDxqJDcoeqSp3Wg5Ab/Zw3XNZbwNQYzOdts3eCqZF2EE1zwzbYBlqJ0TkrqFx
         97gWaHaAT2/NC6luV13M+MIYSkeaLMxv+pdAfmG/k7wfb0Qe0IfGJ2Uc4apLLCThRTIV
         BJXn+mi7dhs3WNpVXjVPYwEZMUy8a0nWYI9Tz6r6yHqntWjB7oCXcRSANamX76dKzLo9
         0Cq5XqprZJJYDIM9OPy9+BcfED/0pnn/NCYxgAd6l6usXkBuxtxQVbG7Zg8VKQ4Q1pqP
         FPvg==
X-Gm-Message-State: APuU4Z/M3auEsd6+dJs78YOuB9aSchBd0pqq2EaOB4yKL44oq64dwGdX
	R8JaLk6xYejK5TNkCS6Ln6DDlt4lpwYbNJURNsMNehCd/PTOS5B2MD/13uWj25VB+tQcFRfPxV8
	HVsiwx56zP4FMjo8vUMPaaxsQOAWG+Gs3GVmTIAGoIW9g9akIxjXS1YnlxRhMk7170DDqqMPdqf
	br3tsw4fa0dFUjgcljocbkGhBHfJgtw06GCxWvo62IFA==
X-Gm-Gg: AZFdTZdQxZm4LBCldU5ec2yoAXsiSSXLa1PkGGBSJJLqyeNU7FiP/D9wczNQJMou7AX
	20uBs4KDi1lTXatQKWDKHyuXqM9zXPvlROVNQijffbFEOtYDwRFhzoF2z0Q1HNaAQCcC16dYjzW
	qwm/wH2tDDWI0yAtb2LsHLQjix8dhx6xLHR4QeUvdtLu+JbA27E4OjbBW2fjsDRnIq3AeR6Pb7s
	D2Pdo5eR8tGFT/6eQ==
X-Received: by 2002:a05:622a:58b:b0:533:3192:7a8e with SMTP id d75a77b69052e-55d76a76454mr828706001cf.43.1796308351116;
        Thu, 03 Dec 2026 06:32:31 -0800 (PST)
X-Received: by 2002:a05:622a:58b:b0:533:3192:7a8e with SMTP id
 d75a77b69052e-55d76a76454mr828705341cf.43.1796308350553; Thu, 03 Dec 2026
 06:32:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
In-Reply-To: <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:02:19 +0530
X-Gm-Features: Aa3M54pg-9JLNSKaVtZaDjitbAAFKLVYK21MJoRpc7gCIWlqpW04S7EnJXodVh8
Message-ID: <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>
Subject: Re: [PATCH 03/10] mailbox: riscv-sbi-mpxy: Protect per-CPU shmem
 access with irqsave
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Anup Patel <apatel@ventanamicro.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, linux-riscv@lists.infradead.org,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: WZWdZZ1IXfUOT49umO3Zf34uApWfcxvy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX1/wt7JTsqtZM
 hYP0ApY2R7n5rU9MktjW9VUjILF7lRT52HavIQmFWtzAFVaGzwpl/NjBAhZOIOZTKK2viwKB6ma
 LDmw9xiGFoDWAfBnUgXDguQYnmivMTMnG0kJWYD7dbiI14/ASPy8HGRf+iXOw8qb5sBNf+/a1C7
 dFbBN6LgKbmno2A4hLBNgpkKMVeZRRfK1aBzunDGZ41ysgWfiWjhL5wnlWOdTXiqAx0BX+7p2oS
 R2UXZ1/ApVrToVdVcJKfVrx+ZWqEU5aFfMevqxtTPXcBDZyT2x1Oh+1lsSr5kztNXEjPUjHMthK
 VIRkICx402mczjkP3JJijtxYr0GBBTpONqqH5Ej4wB7T+X9SV91rxZv/MtdA1jDvbNVQQppVOxZ
 QTQ0/NvzDvbCrsExPwbAU1aqsgfQax5lcPcg9i2rSCZ/oEIQ1LF8b4N1xHOrzqPjsrIa36/cQ+Y
 Y7JNj1L/J82zT3iRCxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX5UsqcDhgbDQr
 j2ITgUh6D4pkw6kD7vOopk0K9ZWxSI2ByJ58T8UI2+BZaOhBtookq9r4pE4wo0YprFHJsbjQuuw
 OrZKIvpXrP1LwLCvP1pXYvmTReyE16I=
X-Proofpoint-ORIG-GUID: WZWdZZ1IXfUOT49umO3Zf34uApWfcxvy
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b117d7f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8
 a=wiiQepDmbUWUMcuP6bEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On Thu, Dec 3, 2026 at 1:59=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> The SBI MPXY helpers evaluate this_cpu_ptr(&mpxy_local) before calling
> get_cpu(), allowing CPU migration between computing the per-CPU pointer
> and disabling preemption.  They also leave local interrupts enabled
> while using the per-CPU shared memory buffer, allowing a hardirq caller
> (such as mbox_send_message() or mpxy_mbox_msi_write()) to clobber the
> shared memory buffer mid-operation.
>
> Use guard(irqsave)() across all per-CPU shared memory helpers and fetch
> this_cpu_ptr(&mpxy_local) inside the IRQ-disabled section.
>
> Fixes: bf3022a4eb11 ("mailbox: Add RISC-V SBI message proxy (MPXY) based =
mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-d2c1eefe-4777-4ad6-94c5-504e347f3=
add
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>

This patch is not needed as its being
already taken care by earlier patch sent
but not yet merged -
https://lists.infradead.org/pipermail/linux-riscv/2026-November/104034.html
